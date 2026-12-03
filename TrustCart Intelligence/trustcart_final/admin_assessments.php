<?php
require_once 'includes/config.php';
require_role('admin');
require 'includes/assessment_storage.php';

$pageTitle = 'Assessments';
$activePage = 'admin';
require 'includes/header.php';
?>

<div class="container-fluid container-xxl py-4">
    <div class="row g-4">
        <div class="col-lg-3 col-xl-2"><?= admin_menu('assessments') ?></div>
        <div class="col-lg-9 col-xl-10">
            <div class="d-flex flex-wrap justify-content-between align-items-center mb-3 gap-2">
                <div>
                    <h2 class="section-title mb-1">Assessment records</h2>
                    <p class="section-sub mb-0">Latest saved snapshots. Recalculate all to save current evidence; analytics use live scores.</p>
                </div>
                <form method="post"><input type="hidden" name="csrf" value="<?= h($_SESSION['assessment_csrf']) ?>"><button class="btn btn-primary btn-sm"><i class="fa-solid fa-rotate me-1"></i>Recalculate all</button></form>
            </div>

            <?php if (!$storedProducts && !$storedSellers): ?><p class="alert alert-info">No saved assessments yet. Click Recalculate all.</p><?php endif; ?>
            <div class="card shadow-soft">
                <div class="card-header pb-0">
                    <ul class="nav nav-tabs card-header-tabs" role="tablist">
                        <li class="nav-item" role="presentation"><button class="nav-link active" data-bs-toggle="tab" data-bs-target="#productRisk" type="button" role="tab">Product risk assessments</button></li>
                        <li class="nav-item" role="presentation"><button class="nav-link" data-bs-toggle="tab" data-bs-target="#sellerRel" type="button" role="tab">Seller reliability</button></li>
                    </ul>
                </div>
                <div class="card-body tab-content">
                    <!-- PRODUCT_RISK_ASSESSMENT + RISK_FACTOR -->
                    <div class="tab-pane fade show active" id="productRisk" role="tabpanel">
                        <div class="d-flex justify-content-end mb-2">
                            <input type="search" class="form-control form-control-sm w-auto" placeholder="Search..." data-table-filter="#riskTable" aria-label="Search product assessments">
                        </div>
                        <div class="table-responsive">
                            <table class="table table-sm table-hover" id="riskTable">
                                <thead><tr><th>Assessment ID</th><th>Product</th><th>Risk score</th><th>Risk level</th><th>Risk factors</th><th>Assessment date</th></tr></thead>
                                <tbody>
                                    <?php foreach ($products as $p): $a = $storedProducts[$p['product_id']] ?? null; if (!$a) continue; $r=['score'=>$a['risk_score'],'level'=>$a['risk_level'],'factors'=>json_decode($a['explanation']??'[]',true)?:[]]; ?>
                                        <tr>
                                            <td class="small">PRA-<?= (int)$a['assessment_id'] ?></td>
                                            <td class="small"><a href="product.php?id=<?= $p['product_id'] ?>"><?= h($p['product_name']) ?></a></td>
                                            <td class="small fw-semibold"><?= $r['score'] ?></td>
                                            <td><?= risk_badge($r['level']) ?></td>
                                            <td class="small text-muted"><?= $r['factors'] ? h(implode('; ', array_column($r['factors'], 'text'))) : 'No warning signs' ?></td>
                                            <td class="small text-nowrap"><?= h($a['assessment_date']) ?></td>
                                        </tr>
                                    <?php endforeach; ?>
                                </tbody>
                            </table>
                        </div>
                    </div>

                    <!-- SELLER_RELIABILITY + SELLER_REMARK -->
                    <div class="tab-pane fade" id="sellerRel" role="tabpanel">
                        <div class="table-responsive">
                            <table class="table table-sm table-hover">
                                <thead><tr><th>Reliability ID</th><th>Seller</th><th>Score</th><th>Complaints</th><th>Fulfilment rate</th><th>Level</th><th>Remarks</th><th>Assessment date</th></tr></thead>
                                <tbody>
                                    <?php foreach ($sellers as $s): $a=$storedSellers[$s['seller_id']]??null; if (!$a) continue; $rel=json_decode($a['explanation']??'{}',true); if (!is_array($rel)||!isset($rel['factors'])) continue; ?>
                                        <tr>
                                            <td class="small">SR-<?= (int)$a['reliability_id'] ?></td>
                                            <td class="small"><a href="seller.php?id=<?= $s['seller_id'] ?>"><?= h($s['store_name']) ?></a></td>
                                            <td class="small fw-semibold"><?= $rel['score'] ?></td>
                                            <td class="small"><?= $rel['complaint_count'] ?></td>
                                            <td class="small"><?= $rel['fulfilment_rate'] ?>%</td>
                                            <td><span class="badge bg-<?= trust_class($rel['level']) ?>"><?= h($rel['level']) ?></span></td>
                                            <td class="small text-muted"><?= h(implode('; ', array_column(array_filter($rel['factors'], fn($f) => !$f['good']), 'text')) ?: 'Meets all reliability criteria') ?></td>
                                            <td class="small text-nowrap"><?= h($a['assessment_date']) ?></td>
                                        </tr>
                                    <?php endforeach; ?>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<?php require 'includes/footer.php'; ?>
