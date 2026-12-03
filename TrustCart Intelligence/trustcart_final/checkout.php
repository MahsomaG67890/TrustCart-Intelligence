<?php
require_once 'includes/config.php';
require_role('customer');
require_once 'includes/db_connect.php';
$uid = (int)($_SESSION['user_id'] ?? 0);
$id = filter_var($_GET['id'] ?? '', FILTER_VALIDATE_INT, ['options'=>['min_range'=>1]]);
if (!$id) { header('Location: products.php'); exit; }
$account = $conn->prepare("SELECT c.user_id FROM customer c JOIN users u ON u.user_id=c.user_id WHERE c.user_id=? AND LOWER(u.account_status)='active'");
$account->bind_param('i', $uid); $account->execute();
if (!$account->get_result()->fetch_assoc()) { http_response_code(403); exit('Active customer account required.'); }
if (empty($_SESSION['checkout_token'])) $_SESSION['checkout_token'] = bin2hex(random_bytes(32));
$error = ''; $qty = 1; $address = ''; $payment = 'Cash';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $token = $_POST['csrf'] ?? '';
    $qty = filter_var($_POST['quantity'] ?? '', FILTER_VALIDATE_INT, ['options'=>['min_range'=>1,'max_range'=>100]]);
    $address = is_string($_POST['address'] ?? null) ? trim($_POST['address']) : '';
    $payment = $_POST['payment'] ?? '';
    if (!is_string($token) || !hash_equals($_SESSION['checkout_token'], $token)) {
        $error = 'This checkout has expired. Please try again.';
    } elseif (!$qty || strlen($address)<5 || strlen($address)>500 || !in_array($payment,['Cash','Card'],true)) {
        $error = 'Enter a valid quantity, shipping address and payment method.';
    } else {
        $conn->begin_transaction();
        try {
            $stmt = $conn->prepare('SELECT price, stock_quantity, listing_status FROM product WHERE product_id=? FOR UPDATE');
            $stmt->bind_param('i',$id); $stmt->execute(); $p = $stmt->get_result()->fetch_assoc();
            if (!$p || strcasecmp($p['listing_status'],'Active')!==0 || $p['stock_quantity']<$qty || $p['price']<=0) throw new DomainException('Product unavailable or insufficient stock.');
            $price = $p['price'];
            $stmt = $conn->prepare("INSERT INTO customer_order (user_id,order_date,order_status,payment_method,shipping_address) VALUES (?,NOW(),'Processing',?,?)");
            $stmt->bind_param('iss',$uid,$payment,$address); $stmt->execute(); $oid = $conn->insert_id;
            $stmt = $conn->prepare("INSERT INTO order_item (order_id,product_id,quantity,status,unit_price) VALUES (?,?,?,'placed',?)");
            $stmt->bind_param('iiis',$oid,$id,$qty,$price); $stmt->execute();
            $stmt = $conn->prepare('UPDATE product SET stock_quantity=stock_quantity-? WHERE product_id=? AND stock_quantity>=?');
            $stmt->bind_param('iii',$qty,$id,$qty); $stmt->execute();
            if ($stmt->affected_rows!==1) throw new DomainException('Insufficient stock.');
            $stmt = $conn->prepare("INSERT INTO dataset_provenance (entity_type,entity_id,source_id,notes) VALUES ('order',?,NULL,'Synthetic prototype checkout; no real payment; stock reserved')");
            $stmt->bind_param('i',$oid); $stmt->execute();
            $conn->commit(); unset($_SESSION['checkout_token']);
            $_SESSION['flash'] = 'Order #'.$oid.' placed successfully. No real payment was collected.';
            header('Location: customer_dashboard.php'); exit;
        } catch (Throwable $e) {
            $conn->rollback();
            $error = $e instanceof DomainException ? $e->getMessage() : 'Order could not be saved. Please try again.';
            if (!($e instanceof DomainException)) error_log($e->getMessage());
        }
    }
}
$stmt = $conn->prepare('SELECT * FROM product WHERE product_id=?'); $stmt->bind_param('i',$id); $stmt->execute(); $p = $stmt->get_result()->fetch_assoc();
$pageTitle='Checkout'; $activePage='products'; require 'includes/header.php';
?>
<div class="container py-5" style="max-width:760px">
<a href="product.php?id=<?= h($id) ?>" class="small">&larr; Back to product</a>
<h1 class="section-title mt-3 mb-3">Checkout</h1>
<?php if ($error): ?><div class="alert alert-danger"><?= h($error) ?></div><?php endif; ?>
<?php if (!$p || strcasecmp($p['listing_status'],'Active')!==0 || $p['stock_quantity']<1 || $p['price']<=0): ?>
<div class="alert alert-warning">This product is unavailable.</div>
<?php else: ?>
<div class="card shadow-soft p-4">
<h2 class="h4"><?= h($p['product_name']) ?></h2>
<p class="text-muted"><?= money($p['price']) ?> per unit &middot; <?= h($p['stock_quantity']) ?> in stock</p>
<form method="post" action="checkout.php?id=<?= h($id) ?>">
<input type="hidden" name="csrf" value="<?= h($_SESSION['checkout_token']) ?>">
<label class="form-label" for="quantity">Quantity</label>
<input class="form-control mb-3" id="quantity" name="quantity" type="number" min="1" max="<?= min(100,(int)$p['stock_quantity']) ?>" value="<?= h($qty ?: 1) ?>" required>
<label class="form-label" for="address">Shipping address</label>
<textarea class="form-control mb-3" id="address" name="address" minlength="5" maxlength="500" required><?= h($address) ?></textarea>
<label class="form-label" for="payment">Payment method (simulation)</label>
<select class="form-select mb-3" id="payment" name="payment"><option value="Cash" <?= $payment==='Cash'?'selected':'' ?>>Cash on delivery</option><option value="Card" <?= $payment==='Card'?'selected':'' ?>>Card (simulated)</option></select>
<p class="fw-bold">Total: <span id="checkout-total"><?= money($p['price']*($qty ?: 1)) ?></span></p>
<p class="small text-muted">University prototype: no real payment or delivery. Use a fictional shipping address.</p>
<button class="btn btn-primary w-100" type="submit">Place order</button>
</form></div>
<script>const q=document.getElementById('quantity');q.addEventListener('input',()=>{document.getElementById('checkout-total').textContent='R$ '+(Number(q.value)*<?= json_encode((float)$p['price']) ?>).toFixed(2);});</script>
<?php endif; ?></div>
<?php require 'includes/footer.php'; ?>
