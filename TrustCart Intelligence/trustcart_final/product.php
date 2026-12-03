<?php
require_once 'includes/config.php';
require_once 'includes/functions.php';

$id = (int) ($_GET['id'] ?? 0);
$p = $products[$id] ?? null;

$pageTitle = $p ? $p['product_name'] : 'Product not found';
$activePage = 'products';
require 'includes/header.php';

if (!$p): ?>
    <div class="container py-5 text-center">
        <h3>Product not found</h3>
        <a href="products.php" class="btn btn-primary mt-3">Back to products</a>
    </div>
<?php require 'includes/footer.php'; exit; endif;

$risk = product_risk($id);
$seller = seller_of($p);
$rel = seller_reliability($seller['seller_id']);
$cat = category_of($p);
$product_reviews = product_reviews($id);
$avg = avg_rating($id);
$n_complaints = count(product_complaints($id));
$price_gap = (float)$p['market_price'] > 0 ? round((1 - $p['price'] / $p['market_price']) * 100) : null;
$similar = array_filter($products, fn($x) => strcasecmp($x['listing_status'],'Active')===0 && $x['category_id'] == $p['category_id'] && $x['product_id'] != $id);
?>

<div class="container py-4">
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb small">
            <li class="breadcrumb-item"><a href="index.php">Home</a></li>
            <li class="breadcrumb-item"><a href="products.php?category=<?= $cat['category_id'] ?>"><?= h($cat['category_name']) ?></a></li>
            <li class="breadcrumb-item active" aria-current="page"><?= h($p['product_name']) ?></li>
        </ol>
    </nav>

    <div class="row g-4">
        <!-- Product information -->
        <div class="col-lg-8">
            <div class="card shadow-soft">
                <div class="card-body p-4">
                    <div class="row g-4">
                        <div class="col-md-5">
                            <?= product_icon($p, 'lg') ?>
                            <p class="small text-muted mt-2 mb-0">Representative image for imported listings; not verified product photography.</p>
                            <div class="small text-muted text-center mt-2">
                                <i class="fa-regular fa-image me-1"></i><?= $p['image_count'] ?> image<?= $p['image_count'] == 1 ? '' : 's' ?> recorded in the database
                            </div>
                        </div>
                        <div class="col-md-7">
                            <div class="small-label mb-1"><?= h($cat['category_name']) ?> &middot; <?= h($p['brand']) ?></div>
                            <h1 class="h3 fw-bold text-navy"><?= h($p['product_name']) ?></h1>
                            <div class="mb-3"><?= stars($avg) ?> <span class="small text-muted"><?= number_format($avg, 1) ?> (<?= count($product_reviews) ?> reviews)</span></div>
                            <div class="d-flex align-items-baseline gap-2 mb-1">
                                <span class="h3 fw-bold mb-0"><?= money($p['price']) ?></span>
                                <?php if ($price_gap > 5): ?>
                                    <span class="text-muted text-decoration-line-through small">Typical <?= money($p['market_price']) ?></span>
                                <?php endif; ?>
                            </div>
                            <?php if ($price_gap >= 25): ?>
                                <div class="alert alert-warning py-2 small mb-3"><i class="fa-solid fa-triangle-exclamation me-1"></i>This price is <?= $price_gap ?>% below the typical market price. Unusually low prices are a common sign of counterfeit products.</div>
                            <?php endif; ?>
                            <p class="text-muted"><?= h($p['description']) ?></p>
                            <ul class="list-unstyled small mb-4">
                                <li><i class="fa-solid fa-boxes-stacked text-primary me-2"></i><?= $p['stock_quantity'] ?> in stock</li>
                                <li><i class="fa-solid fa-calendar text-primary me-2"></i>Listed on <?= nice_date($p['listing_date']) ?></li>
                                <li><i class="fa-solid fa-store text-primary me-2"></i>Sold by <a href="seller.php?id=<?= $seller['seller_id'] ?>"><?= h($seller['store_name']) ?></a> <?= verify_badge($seller['verification_status']) ?></li>
                            </ul>
                            <div class="d-flex flex-wrap gap-2">
                                <?php if (strcasecmp($p['listing_status'], 'Active') !== 0 || (int)$p['stock_quantity'] < 1): ?>
                                    <button class="btn btn-secondary" disabled>Unavailable</button>
                                <?php elseif (current_role() === 'customer'): ?>
                                    <a class="btn btn-primary" href="checkout.php?id=<?= $id ?>"><i class="fa-solid fa-cart-plus me-1"></i>Buy now</a>
                                <?php elseif (current_role() === 'guest'): ?>
                                    <a class="btn btn-primary" href="login.php">Sign in to buy</a>
                                <?php endif; ?>
                                <?php if (current_role() === 'customer'): require_once 'includes/customer_actions.php'; echo saved_form($id, 'save'); else: ?><a href="login.php" class="btn btn-outline-primary">Sign in to save</a><?php endif; ?>
                                <a class="btn btn-outline-danger" href="complaint.php?product=<?= $id ?>"><i class="fa-solid fa-flag me-1"></i>Report</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Evidence summary -->
            <div class="card shadow-soft mt-4">
                <div class="card-header"><i class="fa-solid fa-layer-group text-primary me-2"></i>Evidence used in this assessment</div>
                <div class="card-body p-0">
                    <table class="table mb-0">
                        <thead><tr><th>Evidence type</th><th>Value</th><th>Signal</th></tr></thead>
                        <tbody>
                            <tr>
                                <td><i class="fa-solid fa-tag me-2 text-muted"></i>Price vs. market</td>
                                <td><?= money($p['price']) ?> vs. <?= $price_gap === null ? 'Unknown' : money($p['market_price']) ?></td>
                                <td><?= $price_gap === null ? 'Not available' : ($price_gap >= 50 ? '<span class="text-danger">Very low price</span>' : ($price_gap >= 25 ? '<span class="text-warning">Low price</span>' : '<span class="text-success">Normal</span>')) ?></td>
                            </tr>
                            <tr>
                                <td><i class="fa-regular fa-image me-2 text-muted"></i>Product images</td>
                                <td><?= $p['image_count'] ?> image(s)</td>
                                <td><?= $p['image_count'] >= 2 ? '<span class="text-success">Sufficient</span>' : '<span class="text-warning">Too few</span>' ?></td>
                            </tr>
                            <tr>
                                <td><i class="fa-solid fa-star me-2 text-muted"></i>Reviews &amp; ratings</td>
                                <td><?= number_format($avg, 1) ?> / 5 from <?= count($product_reviews) ?> review(s)</td>
                                <td><?= (count($product_reviews) >= 3 && $avg >= 3) ? '<span class="text-success">Positive</span>' : ($avg > 0 && $avg < 3 ? '<span class="text-danger">Negative</span>' : '<span class="text-warning">Limited</span>') ?></td>
                            </tr>
                            <tr>
                                <td><i class="fa-solid fa-comment-dots me-2 text-muted"></i>Complaints</td>
                                <td><?= $n_complaints ?> complaint(s)</td>
                                <td><?= $n_complaints == 0 ? '<span class="text-success">None</span>' : '<span class="text-danger">Reported</span>' ?></td>
                            </tr>
                            <tr>
                                <td><i class="fa-solid fa-store me-2 text-muted"></i>Seller reliability</td>
                                <td><?= $rel['score'] ?> / 100 (<?= h($seller['verification_status']) ?>)</td>
                                <td><span class="text-<?= trust_class($rel['level']) ?>"><?= h($rel['label']) ?></span></td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- Reviews -->
            <div class="card shadow-soft mt-4">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <span><i class="fa-solid fa-star text-primary me-2"></i>Customer reviews (<?= count($product_reviews) ?>)</span>
                    <?= stars($avg) ?>
                </div>
                <div class="card-body">
                    <?php if (!$product_reviews): ?>
                        <p class="text-muted mb-0">No reviews yet.</p>
                    <?php endif; ?>
                    <?php foreach ($product_reviews as $r): ?>
                        <div class="border-bottom pb-3 mb-3">
                            <div class="d-flex justify-content-between">
                                <strong class="small"><?= h(user_full_name($r['user_id'])) ?> <span class="badge bg-soft-success fw-normal ms-1">Verified purchase</span></strong>
                                <span class="small text-muted"><?= nice_date($r['review_date']) ?></span>
                            </div>
                            <?= stars($r['rating']) ?>
                            <p class="small mb-0 mt-1"><?= h($r['comment']) ?></p>
                        </div>
                    <?php endforeach; ?>

                    <h6 class="fw-bold mt-2">Write a review</h6>
                    <?php if (current_role() === 'customer'): ?>
                        <?php
                        require_once 'includes/db_connect.php';
                        $reviewUid = (int)($_SESSION['user_id'] ?? 0);
                        $reviewQuery = $conn->prepare("SELECT oi.order_item_id FROM order_item oi JOIN customer_order co ON co.order_id=oi.order_id WHERE co.user_id=? AND oi.product_id=? AND oi.status='shipped' AND NOT EXISTS (SELECT 1 FROM review r WHERE r.order_item_id=oi.order_item_id) ORDER BY co.order_date DESC LIMIT 1");
                        $reviewQuery->bind_param('ii', $reviewUid, $id);
                        $reviewQuery->execute();
                        $eligibleReview = $reviewQuery->get_result()->fetch_assoc();
                        ?>
                        <?php if ($eligibleReview): ?>
                            <a class="btn btn-primary btn-sm" href="review.php?item=<?= (int)$eligibleReview['order_item_id'] ?>">Write a review</a>
                        <?php else: ?>
                            <p class="small text-muted mb-0">You can review your shipped purchases once per order item.</p>
                        <?php endif; ?>
                    <?php elseif (current_role() === 'guest'): ?>
                        <a href="login.php">Sign in to review your purchases</a>
                    <?php endif; ?>
                </div>
            </div>
        </div>

        <!-- Risk panel -->
        <div class="col-lg-4">
            <div class="card shadow-soft border-<?= risk_class($risk['level']) ?>">
                <div class="card-header"><i class="fa-solid fa-shield-halved text-primary me-2"></i>Product risk assessment</div>
                <div class="card-body text-center">
                    <?= score_ring($risk['score'], 'risk score', false) ?>
                    <div class="mt-3 mb-2"><?= risk_badge($risk['level']) ?></div>
                    <p class="small text-muted">Score out of 100. Higher means more warning signs.</p>
                    <div class="text-start">
                        <h6 class="fw-bold small">Why this score?</h6>
                        <?php if (!$risk['factors']): ?>
                            <p class="small text-success mb-0"><i class="fa-solid fa-circle-check me-1"></i>No warning signs found. Fair price, good reviews and a verified, reliable seller.</p>
                        <?php else: ?>
                            <ul class="list-unstyled factor-list small mb-0">
                                <?php foreach ($risk['factors'] as $f): ?>
                                    <li class="d-flex justify-content-between gap-2">
                                        <span><i class="fa-solid fa-circle-exclamation text-<?= risk_class($risk['level']) ?> me-1"></i><?= h($f['text']) ?></span>
                                        <span class="text-muted text-nowrap">+<?= $f['points'] ?></span>
                                    </li>
                                <?php endforeach; ?>
                            </ul>
                        <?php endif; ?>
                    </div>
                </div>
                <div class="card-footer small text-muted bg-white">
                    <i class="fa-solid fa-circle-info me-1"></i>This score shows potential risk only. It is not proof that the product is counterfeit.
                </div>
            </div>

            <div class="card shadow-soft mt-4">
                <div class="card-header"><i class="fa-solid fa-store text-primary me-2"></i>About the seller</div>
                <div class="card-body">
                    <h6 class="fw-bold mb-1"><?= h($seller['store_name']) ?></h6>
                    <div class="mb-2"><?= verify_badge($seller['verification_status']) ?></div>
                    <div class="mb-2"><?= trust_badge($rel) ?></div>
                    <div class="progress mb-3" style="height: 8px;" role="progressbar" aria-label="Seller reliability" aria-valuenow="<?= $rel['score'] ?>" aria-valuemin="0" aria-valuemax="100">
                        <div class="progress-bar bg-<?= trust_class($rel['level']) ?>" style="width: <?= $rel['score'] ?>%"></div>
                    </div>
                    <ul class="list-unstyled small mb-3">
                        <li><i class="fa-solid fa-truck-fast text-muted me-2"></i><?= $rel['fulfilment_rate'] ?>% orders fulfilled</li>
                        <li><i class="fa-solid fa-comment-dots text-muted me-2"></i><?= $rel['complaint_count'] ?> complaint(s)</li>
                        <li><i class="fa-solid fa-calendar text-muted me-2"></i>Joined <?= nice_date($seller['joined_date']) ?></li>
                    </ul>
                    <a href="seller.php?id=<?= $seller['seller_id'] ?>" class="btn btn-outline-primary btn-sm w-100">View seller profile</a>
                </div>
            </div>
        </div>
    </div>

    <?php if ($similar): ?>
        <h4 class="section-title mt-5 mb-3">Similar products in <?= h($cat['category_name']) ?></h4>
        <div class="row g-4">
            <?php foreach (array_slice($similar, 0, 4) as $s): ?>
                <div class="col-sm-6 col-lg-3"><?= product_card($s) ?></div>
            <?php endforeach; ?>
        </div>
    <?php endif; ?>
</div>

<?php require 'includes/footer.php'; ?>
