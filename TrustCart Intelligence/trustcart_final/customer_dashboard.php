<?php
require_once 'includes/config.php';
require_role('customer');
require_once 'includes/customer_actions.php';
require_once 'includes/db_connect.php';
if ($_SERVER['REQUEST_METHOD']==='POST') {
    customer_post();
    $uid=(int)$_SESSION['user_id'];
    $fn=trim((string)($_POST['first_name']??'')); $ln=trim((string)($_POST['last_name']??''));
    $email=trim((string)($_POST['email']??'')); $city=trim((string)($_POST['city']??''));
    if (!$fn || !$ln || !$city || strlen($fn)>50 || strlen($ln)>50 || strlen($city)>100 || strlen($email)>100 || !filter_var($email,FILTER_VALIDATE_EMAIL)) {
        $_SESSION['flash']='Enter valid profile details.';
    } else {
        $conn->begin_transaction();
        try {
            $q=$conn->prepare('UPDATE users SET first_name=?,last_name=?,email=? WHERE user_id=?');
            $q->bind_param('sssi',$fn,$ln,$email,$uid); $q->execute();
            $q=$conn->prepare('UPDATE customer SET shipping_city=? WHERE user_id=?');
            $q->bind_param('si',$city,$uid); $q->execute(); $conn->commit();
            $_SESSION['name']=$fn.' '.$ln; $_SESSION['flash']='Profile saved successfully.';
        } catch (Throwable $e) { $conn->rollback(); $_SESSION['flash']='Profile could not be saved. Email may already be in use.'; }
    }
    header('Location: customer_dashboard.php'); exit;
}

$pageTitle = 'My Account';
$activePage = 'customer';
require 'includes/header.php';

$uid = $_SESSION['user_id'];
$me = $users[$uid];
$reviewed = array_column(array_filter($reviews, fn($r) => $r['user_id']==$uid), 'order_item_id');
$my_orders = user_orders($uid);
krsort($my_orders);
$my_saved = array_filter($saved_items, fn($s) => $s['user_id'] == $uid);
$my_complaints = array_filter($complaints, fn($c) => $c['user_id'] == $uid);
$spent = array_sum(array_map(fn($o) => $o['order_status'] === 'Cancelled' ? 0 : order_total($o), $my_orders));
?>

<div class="container py-4">
    <div class="d-flex flex-wrap justify-content-between align-items-center mb-4 gap-2">
        <div>
            <h2 class="section-title mb-0">Hello, <?= h($me['first_name']) ?></h2>
            <div class="small text-muted">Your orders, saved products and complaints in one place.</div>
        </div>
        <a href="complaint.php" class="btn btn-outline-danger btn-sm"><i class="fa-solid fa-flag me-1"></i>Report a problem</a>
    </div>

    <div class="row g-4 mb-4">
        <div class="col-sm-6 col-lg-3"><?= stat_card('fa-receipt', count($my_orders), 'Orders placed') ?></div>
        <div class="col-sm-6 col-lg-3"><?= stat_card('fa-wallet', money($spent), 'Total spent', 'success') ?></div>
        <div class="col-sm-6 col-lg-3"><?= stat_card('fa-bookmark', count($my_saved), 'Saved items', 'warning') ?></div>
        <div class="col-sm-6 col-lg-3"><?= stat_card('fa-comment-dots', count($my_complaints), 'My complaints', 'danger') ?></div>
    </div>

    <div class="card shadow-soft">
        <div class="card-header pb-0">
            <ul class="nav nav-tabs card-header-tabs" role="tablist">
                <li class="nav-item" role="presentation"><button class="nav-link active" data-bs-toggle="tab" data-bs-target="#orders" type="button" role="tab">Orders</button></li>
                <li class="nav-item" role="presentation"><button class="nav-link" data-bs-toggle="tab" data-bs-target="#saved" type="button" role="tab">Saved items</button></li>
                <li class="nav-item" role="presentation"><button class="nav-link" data-bs-toggle="tab" data-bs-target="#complaints" type="button" role="tab">Complaints</button></li>
                <li class="nav-item" role="presentation"><button class="nav-link" data-bs-toggle="tab" data-bs-target="#profile" type="button" role="tab">Profile</button></li>
            </ul>
        </div>
        <div class="card-body tab-content">
            <!-- Orders (CUSTOMER_ORDER + ORDER_ITEM) -->
            <div class="tab-pane fade show active" id="orders" role="tabpanel">
                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead><tr><th>Order</th><th>Date</th><th>Items</th><th>Payment</th><th>Total</th><th>Status</th></tr></thead>
                        <tbody>
                            <?php foreach ($my_orders as $o): ?>
                                <tr>
                                    <td class="fw-semibold">#<?= $o['order_id'] ?></td>
                                    <td class="small"><?= nice_date($o['order_date']) ?></td>
                                    <td class="small">
                                        <?php foreach ($o['items'] as [$pid, $qty, $price, $itemStatus, $itemId]): ?>
                                            <div class="mb-1"><a href="product.php?id=<?= $pid ?>"><?= h($products[$pid]['product_name']) ?></a> &times;<?= $qty ?>
                                                <?= risk_badge(product_risk($pid)['level']) ?> <span class="badge bg-secondary"><?= h(ucfirst($itemStatus)) ?></span> <?php if (in_array($itemId,$reviewed)): ?><span class="text-muted">Reviewed</span><?php elseif ($itemStatus === 'shipped'): ?><a href="review.php?item=<?= $itemId ?>">Review</a><?php endif; ?> <a href="complaint.php?item=<?= $itemId ?>">Report</a></div>
                                        <?php endforeach; ?>
                                    </td>
                                    <td class="small"><?= h($o['payment_method']) ?></td>
                                    <td class="fw-semibold"><?= money(order_total($o)) ?></td>
                                    <td><?= status_badge($o['order_status']) ?></td>
                                </tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- Saved items (SAVED_ITEM) -->
            <div class="tab-pane fade" id="saved" role="tabpanel">
                <div class="row g-4">
                    <?php foreach ($my_saved as $s): ?>
                        <div class="col-sm-6 col-lg-4"><?= product_card($products[$s['product_id']]) ?><?php require_once 'includes/customer_actions.php'; echo saved_form((int)$s['product_id'], 'remove'); ?></div>
                    <?php endforeach; ?>
                </div>
            </div>

            <!-- Complaints (COMPLAINT) -->
            <div class="tab-pane fade" id="complaints" role="tabpanel">
                <div class="table-responsive">
                    <table class="table">
                        <thead><tr><th>ID</th><th>Product</th><th>Type</th><th>Submitted</th><th>Status</th></tr></thead>
                        <tbody>
                            <?php foreach ($my_complaints as $c): ?>
                                <tr>
                                    <td>#<?= $c['complaint_id'] ?></td>
                                    <td class="small"><a href="product.php?id=<?= $c['product_id'] ?>"><?= h($products[$c['product_id']]['product_name']) ?></a></td>
                                    <td class="small"><?= h($c['complaint_type']) ?></td>
                                    <td class="small"><?= nice_date($c['submitted_date']) ?></td>
                                    <td><?= status_badge($c['status']) ?></td>
                                </tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
                <a href="complaint.php" class="btn btn-primary btn-sm"><i class="fa-solid fa-plus me-1"></i>New complaint</a>
            </div>

            <!-- Profile (USER) -->
            <div class="tab-pane fade" id="profile" role="tabpanel">
                <form class="row g-3 needs-validation" novalidate style="max-width: 640px;" method="post"><input type="hidden" name="csrf" value="<?= h(customer_token()) ?>">
                    <div class="col-md-6"><label class="form-label small fw-semibold" for="fn">First name</label><input class="form-control" id="fn" name="first_name" maxlength="50" value="<?= h($me['first_name']) ?>" required></div>
                    <div class="col-md-6"><label class="form-label small fw-semibold" for="ln">Last name</label><input class="form-control" id="ln" name="last_name" maxlength="50" value="<?= h($me['last_name']) ?>" required></div>
                    <div class="col-md-6"><label class="form-label small fw-semibold" for="em">Email</label><input type="email" class="form-control" id="em" name="email" maxlength="100" value="<?= h($me['email']) ?>" required></div>
                    <div class="col-md-6"><label class="form-label small fw-semibold" for="ct">City</label><input class="form-control" id="ct" name="city" maxlength="100" value="<?= h($me['city']) ?>" required></div>
                    <div class="col-12 small text-muted">Member since <?= nice_date($me['registered_date']) ?> &middot; Status: <?= status_badge($me['account_status']) ?></div>
                    <div class="col-12"><button class="btn btn-primary btn-sm" type="submit">Save changes</button></div>
                </form>
            </div>
        </div>
    </div>
</div>

<?php require 'includes/footer.php'; ?>
