
<?php
require_once 'includes/config.php';
require_once 'includes/db_connect.php';

require_role('admin');

// Handle admin actions before sending HTML to the browser.
if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    $action = $_POST['action'] ?? '';
    $userId = (int) ($_POST['user_id'] ?? 0);

    // Basic CSRF protection for admin actions.
    $validToken = isset($_SESSION['admin_csrf_token'])
        && isset($_POST['csrf_token'])
        && hash_equals(
            $_SESSION['admin_csrf_token'],
            $_POST['csrf_token']
        );

    if (!$validToken) {
        $_SESSION['flash'] = 'Security check failed. Please try again.';
    } elseif ($userId <= 0) {
        $_SESSION['flash'] = 'Invalid user or seller ID.';
    } else {

        $stmt = null;

        if ($action === 'verify_seller') {

            $stmt = $conn->prepare(
                "UPDATE seller
                 SET verification_status = 'Verified'
                 WHERE user_id = ?"
            );

        } elseif ($action === 'reject_seller') {

            $stmt = $conn->prepare(
                "UPDATE seller
                 SET verification_status = 'Rejected'
                 WHERE user_id = ?"
            );

        } elseif ($action === 'suspend_user') {

            // Never suspend an administrator through this page.
            $stmt = $conn->prepare(
                "UPDATE users
                 SET account_status = 'Suspended'
                 WHERE user_id = ?
                 AND role <> 'admin'"
            );
        }

        if ($stmt !== null) {
            $stmt->bind_param('i', $userId);
            $stmt->execute();

            if ($stmt->affected_rows > 0) {
                $_SESSION['flash'] = 'Account information updated successfully.';
            } else {
                $_SESSION['flash'] = 'No account was changed.';
            }

            $stmt->close();
        } else {
            $_SESSION['flash'] = 'Invalid action.';
        }
    }

    header('Location: admin_users.php');
    exit;
}

// Create a token for the admin forms.
if (empty($_SESSION['admin_csrf_token'])) {
    $_SESSION['admin_csrf_token'] = bin2hex(random_bytes(32));
}

// Reload current database records after any previous updates.
// The existing config.php / data layer supplies $users and $sellers.
$pageTitle = 'Users & Sellers';
$activePage = 'admin';

require 'includes/header.php';
?>

<div class="container-fluid container-xxl py-4">
    <div class="row g-4">

        <div class="col-lg-3 col-xl-2">
            <?= admin_menu('users') ?>
        </div>

        <div class="col-lg-9 col-xl-10">

            <h2 class="section-title mb-1">
                Users &amp; sellers
            </h2>

            <p class="section-sub">
                Manage accounts and review seller verification requests.
            </p>

            <!-- SELLER VERIFICATION -->

            <div class="card shadow-soft mb-4">

                <div class="card-header">
                    <i class="fa-solid fa-store text-primary me-2"></i>
                    Seller verification
                </div>

                <div class="table-responsive">

                    <table class="table table-hover mb-0">

                        <thead>
                            <tr>
                                <th>Seller ID</th>
                                <th>Store</th>
                                <th>Owner</th>
                                <th>City</th>
                                <th>Joined</th>
                                <th>Verification</th>
                                <th class="text-end">Actions</th>
                            </tr>
                        </thead>

                        <tbody>

                            <?php foreach ($sellers as $s): ?>

                                <tr>

                                    <td class="small">
                                        #<?= (int) $s['seller_id'] ?>
                                    </td>

                                    <td class="small fw-semibold">
                                        <a href="seller.php?id=<?= (int) $s['seller_id'] ?>">
                                            <?= h($s['store_name']) ?>
                                        </a>
                                    </td>

                                    <td class="small">
                                        <?= h(user_full_name($s['user_id'])) ?>
                                    </td>

                                    <td class="small">
                                        <?= h($s['city'] ?? 'Unknown') ?>
                                    </td>

                                    <td class="small">
                                        <?= nice_date($s['joined_date']) ?>
                                    </td>

                                    <td>
                                        <?= verify_badge($s['verification_status']) ?>
                                    </td>

                                    <td class="text-end text-nowrap">

                                        <?php if ($s['verification_status'] !== 'Verified'): ?>

                                            <!-- VERIFY SELLER -->

                                            <form method="post" class="d-inline"
                                                  onsubmit="return confirm('Approve verification for this seller?');">

                                                <input type="hidden"
                                                       name="csrf_token"
                                                       value="<?= h($_SESSION['admin_csrf_token']) ?>">

                                                <input type="hidden"
                                                       name="user_id"
                                                       value="<?= (int) $s['user_id'] ?>">

                                                <input type="hidden"
                                                       name="action"
                                                       value="verify_seller">

                                                <button type="submit"
                                                        class="btn btn-sm btn-outline-success">

                                                    <i class="fa-solid fa-check me-1"></i>
                                                    Verify

                                                </button>

                                            </form>

                                            <!-- REJECT SELLER -->

                                            <form method="post" class="d-inline"
                                                  onsubmit="return confirm('Reject verification for this seller?');">

                                                <input type="hidden"
                                                       name="csrf_token"
                                                       value="<?= h($_SESSION['admin_csrf_token']) ?>">

                                                <input type="hidden"
                                                       name="user_id"
                                                       value="<?= (int) $s['user_id'] ?>">

                                                <input type="hidden"
                                                       name="action"
                                                       value="reject_seller">

                                                <button type="submit"
                                                        class="btn btn-sm btn-outline-danger"
                                                        title="Reject verification">

                                                    <i class="fa-solid fa-xmark"></i>

                                                </button>

                                            </form>

                                        <?php else: ?>

                                            <span class="small text-muted">
                                                No action needed
                                            </span>

                                        <?php endif; ?>

                                    </td>

                                </tr>

                            <?php endforeach; ?>

                        </tbody>

                    </table>

                </div>

            </div>

            <!-- ALL USERS -->

            <div class="card shadow-soft">

                <div class="card-header d-flex flex-wrap justify-content-between align-items-center gap-2">

                    <span>
                        <i class="fa-solid fa-users text-primary me-2"></i>
                        All users (<?= count($users) ?>)
                    </span>

                    <input type="search"
                           class="form-control form-control-sm w-auto"
                           placeholder="Search users..."
                           data-table-filter="#usersTable"
                           aria-label="Search users">

                </div>

                <div class="table-responsive">

                    <table class="table table-hover mb-0" id="usersTable">

                        <thead>
                            <tr>
                                <th>User ID</th>
                                <th>Name</th>
                                <th>Email</th>
                                <th>Role</th>
                                <th>City</th>
                                <th>Registered</th>
                                <th>Status</th>
                                <th class="text-end">Actions</th>
                            </tr>
                        </thead>

                        <tbody>

                            <?php foreach ($users as $u): ?>

                                <tr>

                                    <td class="small">
                                        #<?= (int) $u['user_id'] ?>
                                    </td>

                                    <td class="small fw-semibold">
                                        <?= h($u['first_name'] . ' ' . $u['last_name']) ?>
                                    </td>

                                    <td class="small">
                                        <?= h($u['email']) ?>
                                    </td>

                                    <td>
                                        <span class="badge bg-soft-primary text-capitalize">
                                            <?= h($u['role']) ?>
                                        </span>
                                    </td>

                                    <td class="small">
                                        <?= h($u['city'] ?? 'Unknown') ?>
                                    </td>

                                    <td class="small">
                                        <?= nice_date($u['registered_date']) ?>
                                    </td>

                                    <td>
                                        <?= status_badge($u['account_status']) ?>
                                    </td>

                                    <td class="text-end">

                                        <?php if ($u['role'] !== 'admin' && strtolower($u['account_status']) !== 'suspended'): ?>

                                            <form method="post" class="d-inline"
                                                  onsubmit="return confirm('Suspend this user account?');">

                                                <input type="hidden"
                                                       name="csrf_token"
                                                       value="<?= h($_SESSION['admin_csrf_token']) ?>">

                                                <input type="hidden"
                                                       name="user_id"
                                                       value="<?= (int) $u['user_id'] ?>">

                                                <input type="hidden"
                                                       name="action"
                                                       value="suspend_user">

                                                <button type="submit"
                                                        class="btn btn-sm btn-light text-danger"
                                                        title="Suspend account">

                                                    <i class="fa-solid fa-user-slash"></i>

                                                </button>

                                            </form>

                                        <?php endif; ?>

                                    </td>

                                </tr>

                            <?php endforeach; ?>

                        </tbody>

                    </table>

                </div>

            </div>

        </div>

    </div>
</div>

<?php require 'includes/footer.php'; ?>
