
<?php
require_once 'includes/config.php';
require_once 'includes/functions.php';
require_once 'includes/db_connect.php';

require_role('admin');

$allowedStatuses = [
    'Open',
    'Investigating',
    'Resolved',
    'Rejected'
];

$error = '';

// Generate a CSRF token for status update forms.
if (empty($_SESSION['complaint_csrf'])) {
    $_SESSION['complaint_csrf'] = bin2hex(random_bytes(32));
}

// Handle admin complaint status updates.
if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    $complaintId = filter_var(
        $_POST['complaint_id'] ?? null,
        FILTER_VALIDATE_INT
    );

    $newStatus = $_POST['new_status'] ?? '';

    $token = $_POST['csrf_token'] ?? '';

    if (
        !is_string($token) ||
        !hash_equals($_SESSION['complaint_csrf'], $token)
    ) {
        $error = 'Invalid request. Please refresh the page.';

    } elseif (!$complaintId || $complaintId < 1) {
        $error = 'Invalid complaint ID.';

    } elseif (!in_array($newStatus, $allowedStatuses, true)) {
        $error = 'Invalid complaint status.';

    } else {
        try {

            // Confirm that the complaint exists.
            $stmt = $conn->prepare("
                SELECT complaint_id
                FROM complaint
                WHERE complaint_id = ?
                LIMIT 1
            ");

            $stmt->bind_param('i', $complaintId);
            $stmt->execute();

            $existing = $stmt->get_result()->fetch_assoc();
            $stmt->close();

            if (!$existing) {
                $error = 'Complaint not found.';

            } else {

                // Update the complaint in MySQL.
                // resolved_date is set only for Resolved complaints.
                $stmt = $conn->prepare("
                    UPDATE complaint
                    SET
                        status = ?,
                        resolved_date = CASE
                            WHEN ? = 'Resolved'
                                THEN COALESCE(
                                    resolved_date,
                                    NOW()
                                )
                            ELSE NULL
                        END
                    WHERE complaint_id = ?
                ");

                $stmt->bind_param(
                    'ssi',
                    $newStatus,
                    $newStatus,
                    $complaintId
                );

                $stmt->execute();
                $stmt->close();

                $_SESSION['flash'] =
                    "Complaint #{$complaintId} updated to {$newStatus}.";

                // Redirect to avoid repeating the update on refresh.
                header('Location: admin_complaints.php');
                exit;
            }

        } catch (mysqli_sql_exception $e) {
            error_log(
                'TrustCart complaint update error: ' .
                $e->getMessage()
            );

            $error = 'Could not update complaint. Please try again.';
        }
    }
}

// Reload complaint records from MySQL.
$complaints = $conn->query("
    SELECT
        complaint_id,
        user_id,
        product_id,
        seller_id,
        complaint_type,
        description,
        status,
        submitted_date,
        resolved_date
    FROM complaint
    ORDER BY submitted_date DESC, complaint_id DESC
")->fetch_all(MYSQLI_ASSOC);

// Load products indexed by product ID.
$products = [];

$productRows = $conn->query("
    SELECT product_id, product_name
    FROM product
")->fetch_all(MYSQLI_ASSOC);

foreach ($productRows as $product) {
    $products[(int) $product['product_id']] = $product;
}

// Load sellers indexed by user ID.
$sellers = [];

$sellerRows = $conn->query("
    SELECT user_id, store_name
    FROM seller
")->fetch_all(MYSQLI_ASSOC);

foreach ($sellerRows as $seller) {
    $sellers[(int) $seller['user_id']] = $seller;
}

// Load customer names.
$userNames = [];

$userRows = $conn->query("
    SELECT user_id, first_name, last_name
    FROM users
")->fetch_all(MYSQLI_ASSOC);

foreach ($userRows as $user) {
    $userNames[(int) $user['user_id']] =
        trim($user['first_name'] . ' ' . $user['last_name']);
}

// Filter complaints.
$status = $_GET['status'] ?? 'All';

if (!in_array($status, array_merge(['All'], $allowedStatuses), true)) {
    $status = 'All';
}

$list = $status === 'All'
    ? $complaints
    : array_values(array_filter(
        $complaints,
        fn($c) => $c['status'] === $status
    ));

// Calculate status counts.
$counts = ['All' => count($complaints)];

foreach ($allowedStatuses as $st) {
    $counts[$st] = count(array_filter(
        $complaints,
        fn($c) => $c['status'] === $st
    ));
}

$pageTitle = 'Complaints';
$activePage = 'admin';

require 'includes/header.php';
?>

<div class="container-fluid container-xxl py-4">
    <div class="row g-4">

        <div class="col-lg-3 col-xl-2">
            <?= admin_menu('complaints') ?>
        </div>

        <div class="col-lg-9 col-xl-10">

            <h2 class="section-title mb-1">
                Complaint management
            </h2>

            <p class="section-sub">
                All customer complaints in one place.
                Each complaint is linked to a customer,
                a product and a seller.
            </p>

            <?php if ($error): ?>
                <div class="alert alert-danger">
                    <?= h($error) ?>
                </div>
            <?php endif; ?>

            <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3">

                <ul class="nav nav-pills">
                    <?php foreach ($counts as $st => $n): ?>
                        <li class="nav-item">
                            <a
                                class="nav-link py-1 <?= $status === $st ? 'active' : '' ?>"
                                href="admin_complaints.php?status=<?= urlencode($st) ?>"
                            >
                                <?= h($st) ?>

                                <span class="badge bg-light text-dark ms-1">
                                    <?= $n ?>
                                </span>
                            </a>
                        </li>
                    <?php endforeach; ?>
                </ul>

                <input
                    type="search"
                    class="form-control form-control-sm w-auto"
                    placeholder="Search complaints..."
                    data-table-filter="#complaintsTable"
                    aria-label="Search complaints"
                >

            </div>

            <div class="card shadow-soft">
                <div class="table-responsive">

                    <table
                        class="table table-hover mb-0"
                        id="complaintsTable"
                    >

                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Customer</th>
                                <th>Product / Seller</th>
                                <th>Type</th>
                                <th>Description</th>
                                <th>Submitted</th>
                                <th>Status</th>
                                <th class="text-end">Update</th>
                            </tr>
                        </thead>

                        <tbody>

                            <?php foreach ($list as $c): ?>

                                <?php
                                $productId = (int) $c['product_id'];
                                $sellerId = (int) $c['seller_id'];
                                $customerId = (int) $c['user_id'];

                                $product = $products[$productId] ?? null;

                                $productName = $product['product_name']
                                    ?? 'Unknown product';

                                $sellerName = $sellers[$sellerId]['store_name']
                                    ?? 'Unknown seller';

                                $customerName = $userNames[$customerId]
                                    ?? 'Unknown customer';
                                ?>

                                <tr>

                                    <td class="fw-semibold">
                                        #<?= (int) $c['complaint_id'] ?>
                                    </td>

                                    <td class="small">
                                        <?= h($customerName) ?>
                                    </td>

                                    <td
                                        class="small"
                                        style="min-width:180px;"
                                    >
                                        <a href="product.php?id=<?= $productId ?>">
                                            <?= h($productName) ?>
                                        </a>

                                        <div class="text-muted">
                                            <?= h($sellerName) ?>
                                        </div>
                                    </td>

                                    <td class="small">
                                        <?= h($c['complaint_type']) ?>
                                    </td>

                                    <td
                                        class="small text-muted"
                                        style="min-width:220px;"
                                    >
                                        <?= h($c['description']) ?>
                                    </td>

                                    <td class="small text-nowrap">

                                        <?= nice_date($c['submitted_date']) ?>

                                        <?php if (!empty($c['resolved_date'])): ?>
                                            <div class="text-success">
                                                Resolved
                                                <?= nice_date($c['resolved_date']) ?>
                                            </div>
                                        <?php endif; ?>

                                    </td>

                                    <td>
                                        <?= status_badge($c['status']) ?>
                                    </td>

                                    <td class="text-end">

                                        <div class="dropdown">

                                            <button
                                                class="btn btn-sm btn-light dropdown-toggle"
                                                type="button"
                                                data-bs-toggle="dropdown"
                                                aria-expanded="false"
                                            >
                                                Set status
                                            </button>

                                            <ul class="dropdown-menu dropdown-menu-end">

                                                <?php foreach ($allowedStatuses as $new): ?>

                                                    <li>
                                                        <form
                                                            method="post"
                                                            action="admin_complaints.php"
                                                            class="m-0"
                                                        >

                                                            <input
                                                                type="hidden"
                                                                name="csrf_token"
                                                                value="<?= h($_SESSION['complaint_csrf']) ?>"
                                                            >

                                                            <input
                                                                type="hidden"
                                                                name="complaint_id"
                                                                value="<?= (int) $c['complaint_id'] ?>"
                                                            >

                                                            <input
                                                                type="hidden"
                                                                name="new_status"
                                                                value="<?= h($new) ?>"
                                                            >

                                                            <button
                                                                type="submit"
                                                                class="dropdown-item small"
                                                                <?= $new === $c['status'] ? 'disabled' : '' ?>
                                                            >
                                                                <?= h($new) ?>
                                                            </button>

                                                        </form>
                                                    </li>

                                                <?php endforeach; ?>

                                            </ul>

                                        </div>

                                    </td>

                                </tr>

                            <?php endforeach; ?>

                            <?php if (!$list): ?>
                                <tr>
                                    <td
                                        colspan="8"
                                        class="text-center text-muted py-4"
                                    >
                                        No complaints with this status.
                                    </td>
                                </tr>
                            <?php endif; ?>

                        </tbody>

                    </table>

                </div>
            </div>

        </div>
    </div>
</div>

<?php require 'includes/footer.php'; ?>
