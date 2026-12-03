<?php
require_once 'includes/config.php';
require_role('seller');
require_once 'includes/db_connect.php';

$sid = (int) $_SESSION['seller_id'];

// Generate security token for order updates
if (empty($_SESSION['order_csrf_token'])) {
    $_SESSION['order_csrf_token'] = bin2hex(random_bytes(32));
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $token = $_POST['csrf'] ?? '';
    if (($_POST['action']??'')==='archive') {
        if (!is_string($token) || !hash_equals($_SESSION['order_csrf_token'],$token)) { http_response_code(403); exit('Invalid request'); }
        $pid=(int)($_POST['product_id']??0);
        $q=$conn->prepare("UPDATE product SET listing_status='Removed' WHERE product_id=? AND seller_id=? AND listing_status='Active'");
        $q->bind_param('ii',$pid,$sid); $q->execute();
        $_SESSION['flash']=$q->affected_rows?'Listing removed; order history retained.':'No active listing removed.';
        header('Location: seller_dashboard.php'); exit;
    }
    $status = $_POST['status'] ?? '';
    $id = filter_var($_POST['item_id'] ?? '', FILTER_VALIDATE_INT);
    if (!is_string($token) || !hash_equals($_SESSION['order_csrf_token'], $token) || !$id || !in_array($status, ['shipped','canceled'], true)) {
        http_response_code(400); exit('Invalid order update.');
    }
    $conn->begin_transaction();
    try {
    $lock = $conn->prepare('SELECT co.order_id, oi.product_id, oi.quantity FROM customer_order co JOIN order_item oi ON oi.order_id=co.order_id JOIN product p ON p.product_id=oi.product_id WHERE oi.order_item_id=? AND p.seller_id=? FOR UPDATE');
    $lock->bind_param('ii',$id,$sid); $lock->execute(); $order = $lock->get_result()->fetch_assoc();
    $update = $conn->prepare("UPDATE order_item SET status=? WHERE order_item_id=? AND status='placed' AND EXISTS (SELECT 1 FROM product WHERE product.product_id=order_item.product_id AND product.seller_id=?)");
    $update->bind_param('sii', $status, $id, $sid);
    $update->execute();
    $_SESSION['flash'] = $update->affected_rows === 1 ? 'Item status updated.' : 'No eligible item was updated.';
    $changed = $update->affected_rows === 1;
    $update->close();
    if ($changed && $order && $status === 'canceled') {
        // Imported historical orders never reserved prototype stock.
        $oid = (int)$order['order_id'];
        $restore = $conn->prepare("UPDATE product SET stock_quantity=stock_quantity+? WHERE product_id=? AND EXISTS (SELECT 1 FROM dataset_provenance WHERE entity_type='order' AND entity_id=? AND notes='Synthetic prototype checkout; no real payment; stock reserved')");
        $restore->bind_param('iii', $order['quantity'], $order['product_id'], $oid);
        $restore->execute();
    }
    if ($order) {
        $oid = (int)$order['order_id'];
        $counts = $conn->prepare("SELECT COUNT(*) AS total, SUM(status='placed') AS pending, SUM(status='shipped') AS shipped, SUM(status='canceled') AS canceled FROM order_item WHERE order_id=?");
        $counts->bind_param('i', $oid); $counts->execute();
        $c = $counts->get_result()->fetch_assoc(); $counts->close();
        $overall = (int)$c['canceled'] === (int)$c['total'] ? 'Cancelled' : ((int)$c['pending'] > 0 ? 'Processing' : ((int)$c['shipped'] === (int)$c['total'] ? 'Shipped' : 'Partially shipped'));
        $sync = $conn->prepare("UPDATE customer_order SET order_status=? WHERE order_id=? AND order_status<>'Delivered'");
        $sync->bind_param('si', $overall, $oid); $sync->execute();
    }
    $conn->commit();
    } catch (Throwable $e) {
        $conn->rollback();
        error_log($e->getMessage());
        $_SESSION['flash'] = 'Order update failed. Database error code: ' . (int)$e->getCode() . '. Check the PHP error log.';
    }
    header('Location: seller_dashboard.php'); exit;
}

// Retrieve order items belonging to this seller
$stmt = $conn->prepare("
    SELECT
        oi.order_item_id,
        oi.order_id,
        oi.quantity,
        oi.unit_price,
        oi.status,
        p.product_name,
        co.order_date
    FROM order_item oi
    JOIN product p ON oi.product_id = p.product_id
    JOIN customer_order co ON oi.order_id = co.order_id
    WHERE p.seller_id = ?
    ORDER BY co.order_date DESC
");

$stmt->bind_param('i', $sid);
$stmt->execute();
$my_orders = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
$stmt->close();

$pageTitle = 'Seller Panel';
$activePage = 'seller';
require 'includes/header.php';
$s = $sellers[$sid];
$rel = seller_reliability($sid);
$my_products = seller_products($sid);
$my_complaints = seller_complaints($sid);
$my_reviews = array_filter($reviews, fn($r) => $products[$r['product_id']]['seller_id'] == $sid);
usort($my_reviews, fn($a, $b) => strcmp($b['review_date'], $a['review_date']));
$stock_value = array_sum(array_map(fn($p) => $p['price'] * $p['stock_quantity'], $my_products));
?>

<div class="container py-4">
    <div class="d-flex flex-wrap justify-content-between align-items-center mb-4 gap-2">
        <div>
            <h2 class="section-title mb-0"><?= h($s['store_name']) ?></h2>
            <div class="small text-muted">Seller panel &middot; <?= verify_badge($s['verification_status']) ?></div>
        </div>
        <div class="d-flex gap-2">
            <a href="seller.php?id=<?= $sid ?>" class="btn btn-outline-primary btn-sm"><i class="fa-solid fa-eye me-1"></i>View public profile</a>
            <a href="seller_onboarding.php" class="btn btn-outline-primary btn-sm"><i class="fa-solid fa-list-check me-1"></i>Listing checklist</a>
            <a href="seller_product.php" class="btn btn-primary btn-sm"><i class="fa-solid fa-plus me-1"></i>Add product</a>
        </div>
    </div>

    <div class="row g-4 mb-4">
        <div class="col-sm-6 col-lg-3"><?= stat_card('fa-box', count($my_products), 'Active listings') ?></div>
        <div class="col-sm-6 col-lg-3"><?= stat_card('fa-receipt', $s['orders_total'], 'Orders received', 'primary', $rel['fulfilment_rate'] . '% fulfilled') ?></div>
        <div class="col-sm-6 col-lg-3"><?= stat_card('fa-star', number_format(seller_avg_rating($sid), 1), 'Average rating', 'warning', count($my_reviews) . ' reviews') ?></div>
        <div class="col-sm-6 col-lg-3"><?= stat_card('fa-warehouse', money($stock_value), 'Stock value', 'success') ?></div>
    </div>

    <div class="row g-4 mb-4">
        <div class="col-lg-4">
            <div class="card shadow-soft h-100">
                <div class="card-header"><i class="fa-solid fa-award text-primary me-2"></i>Your reliability score</div>
                <div class="card-body text-center">
                    <?= score_ring($rel['score'], 'out of 100', true) ?>
                    <div class="mt-3 mb-3"><?= trust_badge($rel) ?></div>
                    <ul class="list-unstyled factor-list small text-start mb-3">
                        <?php foreach ($rel['factors'] as $f): ?>
                            <li><i class="fa-solid <?= $f['good'] ? 'fa-circle-check text-success' : 'fa-circle-xmark text-danger' ?> me-2"></i><?= h($f['text']) ?></li>
                        <?php endforeach; ?>
                    </ul>
                    <div class="alert alert-info small text-start mb-0">
                        <strong>How to keep it high:</strong> ship orders on time, upload at least 2 real photos per product,
                        write complete descriptions and respond quickly to complaints.
                    </div>
                </div>
            </div>
        </div>
        <div class="col-lg-8">
            <div class="card shadow-soft h-100">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <span><i class="fa-solid fa-boxes-stacked text-primary me-2"></i>My products</span>
                    <input type="search" class="form-control form-control-sm w-auto" placeholder="Filter..." data-table-filter="#myProducts" aria-label="Filter products">
                </div>
                <div class="table-responsive">
                    <table class="table table-hover mb-0" id="myProducts">
                        <thead><tr><th>Product</th><th>Price</th><th>Stock</th><th>Risk</th><th>Status</th><th class="text-end">Actions</th></tr></thead>
                        <tbody>
                            <?php foreach ($my_products as $p): $r = product_risk($p['product_id']); ?>
                                <tr>
                                    <td>
                                        <div class="d-flex align-items-center gap-2">
                                            <?= product_icon($p, 'sm') ?>
                                            <div>
                                                <a class="small fw-semibold text-navy" href="product.php?id=<?= $p['product_id'] ?>"><?= h($p['product_name']) ?></a>
                                                <div class="small text-muted"><?= h(category_of($p)['category_name']) ?> &middot; <?= $p['image_count'] ?> images</div>
                                            </div>
                                        </div>
                                    </td>
                                    <td class="small"><?= money($p['price']) ?></td>
                                    <td class="small"><?= $p['stock_quantity'] ?></td>
                                    <td><?= risk_badge($r['level']) ?></td>
                                    <td><?= status_badge($p['listing_status']) ?></td>
                                    <td class="text-end text-nowrap">
                                        <a href="seller_product.php?id=<?= $p['product_id'] ?>" class="btn btn-sm btn-light" title="Edit"><i class="fa-solid fa-pen"></i></a>
                                        <form method="post" class="d-inline" onsubmit="return confirm('Remove this listing?')"><input type="hidden" name="csrf" value="<?= h($_SESSION['order_csrf_token']) ?>"><input type="hidden" name="product_id" value="<?= (int)$p['product_id'] ?>"><button name="action" value="archive" class="btn btn-sm btn-light text-danger" title="Remove"><i class="fa-solid fa-trash"></i></button></form>
                                    </td>
                                </tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
    <div class="card shadow-soft mb-4">
    <div class="card-header">
        <i class="fa-solid fa-receipt text-primary me-2"></i>
        My Orders
    </div>

    <div class="table-responsive">
        <table class="table table-hover mb-0">
            <thead>
                <tr>
                    <th>Order ID</th>
                    <th>Product</th>
                    <th>Order Date</th>
                    <th>Quantity</th>
                    <th>Unit Price</th>
                    <th>Status</th>
                </tr>
            </thead>

            <tbody>
                <?php if (empty($my_orders)): ?>
                    <tr>
                        <td colspan="6" class="text-center text-muted py-4">
                            No orders received yet.
                        </td>
                    </tr>
                <?php else: ?>
                    <?php foreach ($my_orders as $o): ?>
                        <tr>
                            <td>#<?= h($o['order_id']) ?></td>

                            <td><?= h($o['product_name']) ?></td>

                            <td><?= nice_date($o['order_date']) ?></td>

                            <td><?= h($o['quantity']) ?></td>

                            <td><?= money($o['unit_price']) ?></td>

                            <td>
                                <?php
                                $statusColor = match ($o['status']) {
                                    'shipped' => 'success',
                                    'canceled' => 'danger',
                                    default => 'warning'
                                };
                                ?>
                                <span class="badge bg-<?= $statusColor ?>">
                                    <?= h(ucfirst($o['status'])) ?>
                                </span>
                                <?php if ($o['status'] === 'placed'): ?>
                                <form method="post" action="seller_dashboard.php" class="d-flex gap-2 mt-2">
                                    <input type="hidden" name="csrf" value="<?= h($_SESSION['order_csrf_token']) ?>">
                                    <input type="hidden" name="item_id" value="<?= (int)$o['order_item_id'] ?>">
                                    <select name="status" class="form-select form-select-sm" aria-label="New item status"><option value="shipped">Shipped</option><option value="canceled">Canceled</option></select>
                                    <button type="submit" class="btn btn-sm btn-primary">Update</button>
                                </form>
                                <?php endif; ?>
                            </td>
                        </tr>
                    <?php endforeach; ?>
                <?php endif; ?>
            </tbody>
        </table>
    </div>
</div>

    <div class="row g-4">
        <div class="col-lg-7">
            <div class="card shadow-soft h-100">
                <div class="card-header"><i class="fa-solid fa-star text-primary me-2"></i>Latest reviews on my products</div>
                <div class="card-body">
                    <?php foreach (array_slice($my_reviews, 0, 5) as $r): ?>
                        <div class="border-bottom pb-2 mb-2">
                            <div class="d-flex justify-content-between small">
                                <span><strong><?= h(user_full_name($r['user_id'])) ?></strong> on <a href="product.php?id=<?= $r['product_id'] ?>"><?= h($products[$r['product_id']]['product_name']) ?></a></span>
                                <span class="text-muted"><?= nice_date($r['review_date']) ?></span>
                            </div>
                            <?= stars($r['rating']) ?>
                            <div class="small"><?= h($r['comment']) ?></div>
                        </div>
                    <?php endforeach; ?>
                </div>
            </div>
        </div>
        <div class="col-lg-5">
            <div class="card shadow-soft h-100">
                <div class="card-header"><i class="fa-solid fa-comment-dots text-primary me-2"></i>Complaints about my store</div>
                <div class="card-body">
                    <?php if (!$my_complaints): ?>
                        <div class="text-center text-muted py-4">
                            <i class="fa-solid fa-face-smile fa-2x text-success mb-2"></i>
                            <p class="small mb-0">No complaints. Great job!</p>
                        </div>
                    <?php else: ?>
                        <?php foreach ($my_complaints as $c): ?>
                            <div class="border-bottom pb-2 mb-2 small">
                                <div class="d-flex justify-content-between"><strong><?= h($c['complaint_type']) ?></strong><?= status_badge($c['status']) ?></div>
                                <div class="text-muted"><?= h($c['description']) ?></div>
                            </div>
                        <?php endforeach; ?>
                    <?php endif; ?>
                </div>
            </div>
        </div>
    </div>
</div>

<?php require 'includes/footer.php'; ?>
