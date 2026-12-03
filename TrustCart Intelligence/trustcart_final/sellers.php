<?php
$pageTitle = 'Sellers';
$activePage = 'sellers';
require 'includes/header.php';

$list = $sellers;
usort($list, fn($a, $b) => seller_reliability($b['seller_id'])['score'] <=> seller_reliability($a['seller_id'])['score']);
?>

<div class="container py-4">
    <h2 class="section-title mb-1">Sellers</h2>
    <p class="section-sub">Every seller has a reliability score based on fulfilment, ratings, verification, account age and complaints.</p>

    <div class="row g-4">
        <?php foreach ($list as $s):
            $rel = seller_reliability($s['seller_id']); ?>
            <div class="col-md-6 col-lg-4">
                <div class="card shadow-soft hover-lift h-100">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-start mb-2">
                            <div>
                                <h5 class="fw-bold text-navy mb-1"><?= h($s['store_name']) ?></h5>
                                <?= verify_badge($s['verification_status']) ?>
                            </div>
                            <div class="text-end">
                                <div class="stat-value text-<?= trust_class($rel['level']) ?>"><?= $rel['score'] ?></div>
                                <div class="small text-muted">/ 100</div>
                            </div>
                        </div>
                        <p class="small text-muted"><?= h($s['store_description']) ?></p>
                        <div class="progress mb-3" style="height: 8px;" role="progressbar" aria-label="Reliability" aria-valuenow="<?= $rel['score'] ?>" aria-valuemin="0" aria-valuemax="100">
                            <div class="progress-bar bg-<?= trust_class($rel['level']) ?>" style="width: <?= $rel['score'] ?>%"></div>
                        </div>
                        <div class="row small text-center g-2 mb-3">
                            <div class="col-4"><strong><?= $rel['fulfilment_rate'] ?>%</strong><div class="text-muted">fulfilled</div></div>
                            <div class="col-4"><strong><?= number_format(seller_avg_rating($s['seller_id']), 1) ?></strong><div class="text-muted">rating</div></div>
                            <div class="col-4"><strong><?= $rel['complaint_count'] ?></strong><div class="text-muted">complaints</div></div>
                        </div>
                        <a href="seller.php?id=<?= $s['seller_id'] ?>" class="btn btn-outline-primary btn-sm w-100">View profile</a>
                    </div>
                </div>
            </div>
        <?php endforeach; ?>
    </div>
</div>

<?php require 'includes/footer.php'; ?>
