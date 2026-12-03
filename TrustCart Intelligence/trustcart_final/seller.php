<?php
require_once 'includes/config.php';
require_once 'includes/functions.php';

$id = (int) ($_GET['id'] ?? 0);
$s = $sellers[$id] ?? null;

$pageTitle = $s ? $s['store_name'] : 'Seller not found';
$activePage = 'sellers';
require 'includes/header.php';

if (!$s): ?>
    <div class="container py-5 text-center">
        <h3>Seller not found</h3>
        <a href="sellers.php" class="btn btn-primary mt-3">Back to sellers</a>
    </div>
<?php require 'includes/footer.php'; exit; endif;

$rel = seller_reliability($id);
$list = array_filter(seller_products($id),fn($p)=>strcasecmp($p['listing_status'],'Active')===0);
$avg = seller_avg_rating($id);
$owner = $users[$s['user_id']];
?>

<div class="container py-4">
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb small">
            <li class="breadcrumb-item"><a href="index.php">Home</a></li>
            <li class="breadcrumb-item"><a href="sellers.php">Sellers</a></li>
            <li class="breadcrumb-item active" aria-current="page"><?= h($s['store_name']) ?></li>
        </ol>
    </nav>

    <div class="card shadow-soft mb-4">
        <div class="card-body p-4">
            <div class="row align-items-center g-4">
                <div class="col-md-8">
                    <div class="d-flex align-items-center gap-3 mb-2">
                        <div class="step-icon"><i class="fa-solid fa-store"></i></div>
                        <div>
                            <h1 class="h3 fw-bold text-navy mb-1"><?= h($s['store_name']) ?></h1>
                            <?= verify_badge($s['verification_status']) ?> <?= trust_badge($rel) ?>
                        </div>
                    </div>
                    <p class="text-muted mb-3"><?= h($s['store_description']) ?></p>
                    <div class="row small g-2">
                        <div class="col-sm-6"><i class="fa-solid fa-location-dot text-primary me-2"></i><?= h($s['city']) ?></div>
                        <div class="col-sm-6"><i class="fa-solid fa-calendar text-primary me-2"></i>Joined <?= nice_date($s['joined_date']) ?></div>
                        <div class="col-sm-6"><i class="fa-solid fa-user text-primary me-2"></i>Owner: <?= h($owner['first_name'] . ' ' . $owner['last_name']) ?></div>
                        <div class="col-sm-6"><i class="fa-solid fa-box text-primary me-2"></i><?= count($list) ?> active listing(s)</div>
                    </div>
                </div>
                <div class="col-md-4 text-center">
                    <?= score_ring($rel['score'], 'reliability', true) ?>
                    <div class="small text-muted mt-2">Seller reliability score (0-100)</div>
                </div>
            </div>
        </div>
    </div>

    <div class="row g-4 mb-4">
        <div class="col-sm-6 col-lg-3"><?= stat_card('fa-truck-fast', $rel['fulfilment_rate'] . '%', 'Orders fulfilled', 'primary') ?></div>
        <div class="col-sm-6 col-lg-3"><?= stat_card('fa-star', number_format($avg, 1), 'Average rating', 'warning', seller_review_count($id) . ' reviews') ?></div>
        <div class="col-sm-6 col-lg-3"><?= stat_card('fa-comment-dots', $rel['complaint_count'], 'Complaints', $rel['complaint_count'] ? 'danger' : 'success') ?></div>
        <div class="col-sm-6 col-lg-3"><?= stat_card('fa-receipt', $s['orders_total'], 'Total orders', 'primary') ?></div>
    </div>

    <div class="row g-4">
        <div class="col-lg-4">
            <div class="card shadow-soft h-100">
                <div class="card-header"><i class="fa-solid fa-list-check text-primary me-2"></i>Why this reliability score?</div>
                <div class="card-body">
                    <ul class="list-unstyled factor-list small mb-3">
                        <?php foreach ($rel['factors'] as $f): ?>
                            <li><i class="fa-solid <?= $f['good'] ? 'fa-circle-check text-success' : 'fa-circle-xmark text-danger' ?> me-2"></i><?= h($f['text']) ?></li>
                        <?php endforeach; ?>
                    </ul>
                    <p class="small text-muted mb-0">
                        Calculated from fulfilment rate (40%), ratings (30%), verification (15%) and account age (15%),
                        minus points for complaints.
                    </p>
                </div>
            </div>
        </div>
        <div class="col-lg-8">
            <div class="card shadow-soft h-100">
                <div class="card-header"><i class="fa-solid fa-box text-primary me-2"></i>Products from this seller</div>
                <div class="table-responsive">
                    <table class="table table-hover mb-0">
                        <thead><tr><th>Product</th><th>Price</th><th>Rating</th><th>Risk</th></tr></thead>
                        <tbody>
                            <?php foreach ($list as $p): ?>
                                <tr>
                                    <td>
                                        <div class="d-flex align-items-center gap-2">
                                            <?= product_icon($p, 'sm') ?>
                                            <a href="product.php?id=<?= $p['product_id'] ?>" class="small fw-semibold text-navy"><?= h($p['product_name']) ?></a>
                                        </div>
                                    </td>
                                    <td class="small"><?= money($p['price']) ?></td>
                                    <td><?= stars(avg_rating($p['product_id'])) ?></td>
                                    <td><?= risk_badge(product_risk($p['product_id'])['level']) ?></td>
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
