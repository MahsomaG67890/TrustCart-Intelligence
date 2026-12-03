
<?php
require_once 'includes/config.php';
require_once 'includes/db_connect.php';

require_role('admin');

// CSRF protection
if (empty($_SESSION['flagged_csrf_token'])) {
    $_SESSION['flagged_csrf_token'] = bin2hex(random_bytes(32));
}

// Handle actions before outputting HTML.
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $token = $_POST['csrf_token'] ?? '';
    $action = $_POST['action'] ?? '';
    $targetId = (int) ($_POST['target_id'] ?? 0);
    $note = trim($_POST['note'] ?? '');
    $adminId = (int) ($_SESSION['user_id'] ?? 0);

    $allowedActions = [
        'review_product',
        'warn_product_seller',
        'remove_product',
        'warn_seller',
        'suspend_seller'
    ];

    if (!hash_equals($_SESSION['flagged_csrf_token'], $token)) {
        $_SESSION['flash'] = 'Security check failed.';
    } elseif ($targetId <= 0 || $adminId <= 0 ||
              !in_array($action, $allowedActions, true)) {
        $_SESSION['flash'] = 'Invalid admin action.';
    } else {
        try {
            $conn->begin_transaction();

            $targetType = in_array($action, [
                'review_product',
                'warn_product_seller',
                'remove_product'
            ], true) ? 'product' : 'seller';

            // Confirm the target exists.
            if ($targetType === 'product') {
                $check = $conn->prepare(
                    "SELECT product_id FROM product
                     WHERE product_id = ?"
                );
            } else {
                $check = $conn->prepare(
                    "SELECT user_id FROM seller
                     WHERE user_id = ?"
                );
            }

            $check->bind_param('i', $targetId);
            $check->execute();
            $exists = $check->get_result()->num_rows > 0;
            $check->close();

            if (!$exists) {
                throw new RuntimeException('Record not found.');
            }

            // Update the actual marketplace record.
            if ($action === 'review_product') {
                $stmt = $conn->prepare(
                    "UPDATE product
                     SET listing_status = 'Reviewed'
                     WHERE product_id = ?"
                );
                $stmt->bind_param('i', $targetId);
                $stmt->execute();
                $stmt->close();
            }

            if ($action === 'remove_product') {
                $stmt = $conn->prepare(
                    "UPDATE product
                     SET listing_status = 'Removed'
                     WHERE product_id = ?"
                );
                $stmt->bind_param('i', $targetId);
                $stmt->execute();
                $stmt->close();
            }

            if ($action === 'suspend_seller') {
                // Never suspend an admin account.
                $stmt = $conn->prepare(
                    "UPDATE users
                     SET account_status = 'Suspended'
                     WHERE user_id = ?
                       AND role <> 'admin'"
                );
                $stmt->bind_param('i', $targetId);
                $stmt->execute();
                $stmt->close();

                // Hide the seller's listings.
                $stmt = $conn->prepare(
                    "UPDATE product
                     SET listing_status = 'Removed'
                     WHERE seller_id = ?"
                );
                $stmt->bind_param('i', $targetId);
                $stmt->execute();
                $stmt->close();
            }

            // Warnings are recorded in the action log.
            // They do not change listing_status or account_status.
            $stmt = $conn->prepare(
                "INSERT INTO admin_action_log
                 (admin_id, target_type, target_id,
                  action_type, note)
                 VALUES (?, ?, ?, ?, ?)"
            );

            $stmt->bind_param(
                'isiss',
                $adminId,
                $targetType,
                $targetId,
                $action,
                $note
            );
            $stmt->execute();
            $stmt->close();

            $conn->commit();
            $_SESSION['flash'] = 'Admin action saved successfully.';

        } catch (Throwable $e) {
            $conn->rollback();
            error_log('TrustCart admin action: ' . $e->getMessage());
            $_SESSION['flash'] = 'Could not save the action. Check the PHP error log.';
        }
    }

    header('Location: admin_flagged.php');
    exit;
}

// Load action history from MySQL.
$actionHistory = [];

$result = $conn->query(
    "SELECT target_type, target_id, action_type, created_at
     FROM admin_action_log
     ORDER BY action_id DESC"
);

while ($row = $result->fetch_assoc()) {
    $key = $row['target_type'] . ':' . $row['target_id'];

    if (!isset($actionHistory[$key])) {
        $actionHistory[$key] = $row;
    }
}

$pageTitle = 'Flagged Items';
$activePage = 'admin';

require 'includes/header.php';

// Preserve the original risk calculations.
$flagged_products = array_values(array_filter(
    $products,
    fn($p) => product_risk($p['product_id'])['level'] !== 'Low'
));

usort(
    $flagged_products,
    fn($a, $b) =>
        product_risk($b['product_id'])['score']
        <=>
        product_risk($a['product_id'])['score']
);

$flagged_sellers = array_filter(
    $sellers,
    fn($s) => seller_reliability($s['seller_id'])['level'] !== 'High'
);

$csrf = h($_SESSION['flagged_csrf_token']);
?>

<div class="container-fluid container-xxl py-4">
    <div class="row g-4">

        <div class="col-lg-3 col-xl-2">
            <?= admin_menu('flagged') ?>
        </div>

        <div class="col-lg-9 col-xl-10">

            <h2 class="section-title mb-1">Flagged items</h2>

            <p class="section-sub">
                Products with medium or high risk and sellers
                with low or moderate reliability.
                Each item shows the evidence behind the flag.
            </p>

            <!-- FLAGGED PRODUCTS -->

            <div class="card shadow-soft mb-4">

                <div class="card-header d-flex flex-wrap justify-content-between align-items-center gap-2">
                    <span>
                        <i class="fa-solid fa-box text-danger me-2"></i>
                        Flagged products (<?= count($flagged_products) ?>)
                    </span>

                    <input type="search"
                           class="form-control form-control-sm w-auto"
                           placeholder="Search..."
                           data-table-filter="#flaggedProducts"
                           aria-label="Search flagged products">
                </div>

                <div class="table-responsive">
                    <table class="table mb-0" id="flaggedProducts">

                        <thead>
                            <tr>
                                <th>Product</th>
                                <th>Seller</th>
                                <th>Score</th>
                                <th>Why it was flagged</th>
                                <th>Status</th>
                                <th class="text-end">Actions</th>
                            </tr>
                        </thead>

                        <tbody>

                            <?php foreach ($flagged_products as $p):
                                $r = product_risk($p['product_id']);
                                $s = seller_of($p);
                                $pid = (int) $p['product_id'];
                                $history = $actionHistory['product:' . $pid] ?? null;
                            ?>

                                <tr>

                                    <td style="min-width: 200px;">
                                        <a href="product.php?id=<?= $pid ?>"
                                           class="small fw-semibold text-navy">
                                            <?= h($p['product_name']) ?>
                                        </a>

                                        <div class="small text-muted">
                                            <?= money($p['price']) ?>
                                            &middot; typical
                                            <?= money($p['market_price']) ?>
                                        </div>
                                    </td>

                                    <td class="small">
                                        <a href="seller.php?id=<?= (int) $s['seller_id'] ?>">
                                            <?= h($s['store_name']) ?>
                                        </a>
                                    </td>

                                    <td>
                                        <?= risk_badge($r['level']) ?>
                                        <div class="small text-muted">
                                            <?= (int) $r['score'] ?>/100
                                        </div>
                                    </td>

                                    <td class="small" style="min-width: 240px;">
                                        <ul class="mb-0 ps-3">
                                            <?php foreach ($r['factors'] as $f): ?>
                                                <li><?= h($f['text']) ?></li>
                                            <?php endforeach; ?>
                                        </ul>
                                    </td>

                                    <td>
                                        <?= status_badge($p['listing_status']) ?>

                                        <?php if ($history): ?>
                                            <div class="small text-muted mt-1">
                                                Last action:
                                                <?= h(str_replace('_', ' ', $history['action_type'])) ?>
                                            </div>
                                        <?php endif; ?>
                                    </td>

                                    <td class="text-end text-nowrap">

                                        <!-- MARK REVIEWED -->
                                        <form method="post" class="d-inline"
                                              onsubmit="return confirm('Mark this product as reviewed?');">
                                            <input type="hidden" name="csrf_token" value="<?= $csrf ?>">
                                            <input type="hidden" name="target_id" value="<?= $pid ?>">
                                            <input type="hidden" name="action" value="review_product">

                                            <button type="submit"
                                                    class="btn btn-sm btn-outline-secondary"
                                                    title="Mark reviewed">
                                                <i class="fa-solid fa-check"></i>
                                            </button>
                                        </form>

                                        <!-- WARN SELLER -->
                                        <form method="post" class="d-inline"
                                              onsubmit="return confirm('Record a warning for this listing?');">
                                            <input type="hidden" name="csrf_token" value="<?= $csrf ?>">
                                            <input type="hidden" name="target_id" value="<?= $pid ?>">
                                            <input type="hidden" name="action" value="warn_product_seller">

                                            <button type="submit"
                                                    class="btn btn-sm btn-outline-warning"
                                                    title="Warn seller">
                                                <i class="fa-solid fa-triangle-exclamation"></i>
                                            </button>
                                        </form>

                                        <!-- REMOVE PRODUCT -->
                                        <form method="post" class="d-inline"
                                              onsubmit="return confirm('Remove this product listing?');">
                                            <input type="hidden" name="csrf_token" value="<?= $csrf ?>">
                                            <input type="hidden" name="target_id" value="<?= $pid ?>">
                                            <input type="hidden" name="action" value="remove_product">

                                            <button type="submit"
                                                    class="btn btn-sm btn-outline-danger"
                                                    title="Remove listing">
                                                <i class="fa-solid fa-ban"></i>
                                            </button>
                                        </form>

                                    </td>

                                </tr>

                            <?php endforeach; ?>

                        </tbody>
                    </table>
                </div>
            </div>

            <!-- FLAGGED SELLERS -->

            <div class="card shadow-soft">

                <div class="card-header">
                    <i class="fa-solid fa-store text-danger me-2"></i>
                    Sellers needing attention (<?= count($flagged_sellers) ?>)
                </div>

                <div class="table-responsive">
                    <table class="table mb-0">

                        <thead>
                            <tr>
                                <th>Seller</th>
                                <th>Reliability</th>
                                <th>Evidence</th>
                                <th>Account</th>
                                <th class="text-end">Actions</th>
                            </tr>
                        </thead>

                        <tbody>

                            <?php foreach ($flagged_sellers as $s):
                                $rel = seller_reliability($s['seller_id']);
                                $sid = (int) $s['user_id'];
                                $history = $actionHistory['seller:' . $sid] ?? null;
                            ?>

                                <tr>

                                    <td>
                                        <a href="seller.php?id=<?= (int) $s['seller_id'] ?>"
                                           class="fw-semibold small text-navy">
                                            <?= h($s['store_name']) ?>
                                        </a>

                                        <div>
                                            <?= verify_badge($s['verification_status']) ?>
                                        </div>
                                    </td>

                                    <td>
                                        <?= trust_badge($rel) ?>
                                    </td>

                                    <td class="small">
                                        <ul class="mb-0 ps-3">
                                            <?php foreach ($rel['factors'] as $f): ?>
                                                <?php if (!$f['good']): ?>
                                                    <li><?= h($f['text']) ?></li>
                                                <?php endif; ?>
                                            <?php endforeach; ?>
                                        </ul>
                                    </td>

                                    <td>
                                        <?= status_badge($users[$sid]['account_status']) ?>

                                        <?php if ($history): ?>
                                            <div class="small text-muted mt-1">
                                                Last action:
                                                <?= h(str_replace('_', ' ', $history['action_type'])) ?>
                                            </div>
                                        <?php endif; ?>
                                    </td>

                                    <td class="text-end text-nowrap">

                                        <!-- WARN SELLER -->
                                        <form method="post" class="d-inline"
                                              onsubmit="return confirm('Record a formal warning for this seller?');">
                                            <input type="hidden" name="csrf_token" value="<?= $csrf ?>">
                                            <input type="hidden" name="target_id" value="<?= $sid ?>">
                                            <input type="hidden" name="action" value="warn_seller">

                                            <button type="submit"
                                                    class="btn btn-sm btn-outline-warning">
                                                <i class="fa-solid fa-triangle-exclamation"></i>
                                                Warn
                                            </button>
                                        </form>

                                        <!-- SUSPEND SELLER -->
                                        <form method="post" class="d-inline"
                                              onsubmit="return confirm('Suspend this seller and remove their listings?');">
                                            <input type="hidden" name="csrf_token" value="<?= $csrf ?>">
                                            <input type="hidden" name="target_id" value="<?= $sid ?>">
                                            <input type="hidden" name="action" value="suspend_seller">

                                            <button type="submit"
                                                    class="btn btn-sm btn-outline-danger">
                                                <i class="fa-solid fa-user-slash"></i>
                                                Suspend
                                            </button>
                                        </form>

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
