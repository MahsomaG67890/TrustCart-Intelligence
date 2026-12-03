<?php
require_once 'includes/config.php';
require_role('admin');

$pageTitle = 'Admin Dashboard';
$activePage = 'admin';
require 'includes/header.php';

$levels = ['Low' => 0, 'Medium' => 0, 'High' => 0];
foreach ($products as $p) {
    $levels[product_risk($p['product_id'])['level']]++;
}
$open = array_filter($complaints, fn($c) => $c['status'] !== 'Resolved');
$low_sellers = array_filter($sellers, fn($s) => seller_reliability($s['seller_id'])['level'] !== 'High');
$customers = array_filter($users, fn($u) => $u['role'] === 'customer');
$recent = $complaints;
usort($recent, fn($a, $b) => strcmp($b['submitted_date'], $a['submitted_date']));

/* Risk by category */
$by_cat = [];
foreach ($categories as $c) {
    $ids = array_keys(array_filter($products, fn($p) => $p['category_id'] == $c['category_id']));
    $high = count(array_filter($ids, fn($i) => product_risk($i)['level'] !== 'Low'));
    $by_cat[] = ['name' => $c['category_name'], 'total' => count($ids), 'risky' => $high];
}
?>

<div class="container-fluid container-xxl py-4 tc-admin-dashboard">
    <div class="row g-4">
        <div class="col-lg-3 col-xl-2"><?= admin_menu('dashboard') ?></div>
        <div class="col-lg-9 col-xl-10">
            <div class="d-flex flex-wrap justify-content-between align-items-center mb-4 gap-2">
                <div>
                    <h2 class="section-title mb-0">Admin dashboard</h2>
                    <div class="small text-muted">Overview on <?= date('d M Y') ?></div>
                </div>
                <a class="btn btn-primary btn-sm" href="admin_assessments.php"><i class="fa-solid fa-rotate me-1"></i>Re-run assessments</a>
            </div>

            <div class="tc-admin-intro mb-4"><div><span class="tc-kicker">Marketplace intelligence</span><h2>Turn evidence into decisions.</h2><p>Explore product risk, seller reliability and marketplace trends.</p></div><a class="btn btn-primary" href="admin_analytics.php"><i class="fa-solid fa-chart-column me-2"></i>View data analytics</a></div>
            <div class="row g-4 mb-4">
                <div class="col-sm-6 col-xl-3"><?= stat_card('fa-users', count($customers), 'Customers', 'primary') ?></div>
                <div class="col-sm-6 col-xl-3"><?= stat_card('fa-store', count($sellers), 'Sellers', 'success', count($low_sellers) . ' need attention') ?></div>
                <div class="col-sm-6 col-xl-3"><?= stat_card('fa-box', count($products), 'Products', 'warning', $levels['High'] . ' high risk') ?></div>
                <div class="col-sm-6 col-xl-3"><?= stat_card('fa-comment-dots', count($open), 'Open complaints', 'danger', count($complaints) . ' in total') ?></div>
            </div>

            <!-- KPIs from the report (Table 2) -->
            <div class="card shadow-soft mb-4">
                <div class="card-header"><i class="fa-solid fa-bullseye text-primary me-2"></i>Key performance indicators</div>
                <div class="card-body">
                    <div class="row g-4">
                        <?php
                        $kpis = [
                            ['Product information completeness', kpi_product_completeness(), 'Completed required fields / total required fields'],
                            ['Seller information completeness', kpi_seller_completeness(), 'Completed required fields / total required fields'],
                            ['Assessment coverage', 100, 'Assessed records / eligible records (' . count($products) . ' products, ' . count($sellers) . ' sellers)'],
                        ];
                        foreach ($kpis as [$label, $val, $how]): ?>
                            <div class="col-md-4">
                                <div class="d-flex justify-content-between small fw-semibold mb-1"><span><?= h($label) ?></span><span><?= $val ?>%</span></div>
                                <div class="progress mb-1" style="height: 8px;" role="progressbar" aria-label="<?= h($label) ?>" aria-valuenow="<?= $val ?>" aria-valuemin="0" aria-valuemax="100">
                                    <div class="progress-bar" style="width: <?= $val ?>%"></div>
                                </div>
                                <div class="small text-muted"><?= h($how) ?></div>
                            </div>
                        <?php endforeach; ?>
                        <div class="col-md-6">
                            <div class="d-flex align-items-center gap-3">
                                <div class="stat-icon bg-soft-primary"><i class="fa-solid fa-stopwatch"></i></div>
                                <div><div class="fw-semibold">Assessment response time</div><div class="small text-muted">Average time to generate a risk assessment. Not measured in this prototype.</div></div>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="d-flex align-items-center gap-3">
                                <div class="stat-icon bg-soft-success"><i class="fa-solid fa-list-check"></i></div>
                                <div><div class="fw-semibold">User task completion rate</div><div class="small text-muted">Successful tasks / attempted tasks. Collected during user testing.</div></div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="row g-4 mb-4">
                <div class="col-lg-5">
                    <div class="card shadow-soft h-100">
                        <div class="card-header"><i class="fa-solid fa-chart-pie text-primary me-2"></i>Product risk distribution</div>
                        <div class="card-body">
                            <?php foreach (['Low' => 'success', 'Medium' => 'warning', 'High' => 'danger'] as $lvl => $cls): $pct = round($levels[$lvl] / max(1, count($products)) * 100); ?>
                                <div class="d-flex justify-content-between small mb-1"><span><?= risk_badge($lvl) ?></span><span><?= $levels[$lvl] ?> products (<?= $pct ?>%)</span></div>
                                <div class="progress mb-3" style="height: 10px;" role="progressbar" aria-label="<?= $lvl ?> risk" aria-valuenow="<?= $pct ?>" aria-valuemin="0" aria-valuemax="100"><div class="progress-bar bg-<?= $cls ?>" style="width: <?= $pct ?>%"></div></div>
                            <?php endforeach; ?>
                        </div>
                    </div>
                </div>
                <div class="col-lg-7">
                    <div class="card shadow-soft h-100">
                        <div class="card-header"><i class="fa-solid fa-layer-group text-primary me-2"></i>Medium or high risk products by category</div>
                        <div class="card-body">
                            <?php foreach ($by_cat as $c): $pct = $c['total'] ? round($c['risky'] / $c['total'] * 100) : 0; ?>
                                <div class="row align-items-center small mb-2">
                                    <div class="col-4"><?= h($c['name']) ?></div>
                                    <div class="col-6"><div class="progress" style="height: 8px;" role="progressbar" aria-label="<?= h($c['name']) ?>" aria-valuenow="<?= $pct ?>" aria-valuemin="0" aria-valuemax="100"><div class="progress-bar bg-danger" style="width: <?= $pct ?>%"></div></div></div>
                                    <div class="col-2 text-end text-muted"><?= $c['risky'] ?>/<?= $c['total'] ?></div>
                                </div>
                            <?php endforeach; ?>
                        </div>
                    </div>
                </div>
            </div>

            <div class="row g-4">
                <div class="col-xl-8">
                    <div class="card shadow-soft h-100">
                        <div class="card-header d-flex justify-content-between align-items-center">
                            <span><i class="fa-solid fa-comment-dots text-primary me-2"></i>Recent complaints</span>
                            <a href="admin_complaints.php" class="small">View all</a>
                        </div>
                        <div class="table-responsive">
                            <table class="table table-hover mb-0">
                                <thead><tr><th>ID</th><th>Product</th><th>Type</th><th>Date</th><th>Status</th></tr></thead>
                                <tbody>
                                    <?php foreach (array_slice($recent, 0, 5) as $c): ?>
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
                    </div>
                </div>
                <div class="col-xl-4">
                    <div class="card shadow-soft h-100">
                        <div class="card-header"><i class="fa-solid fa-user-xmark text-primary me-2"></i>Sellers needing attention</div>
                        <div class="card-body">
                            <?php foreach ($low_sellers as $s): $rel = seller_reliability($s['seller_id']); ?>
                                <div class="d-flex justify-content-between align-items-center border-bottom pb-2 mb-2">
                                    <div>
                                        <a href="seller.php?id=<?= $s['seller_id'] ?>" class="fw-semibold small text-navy"><?= h($s['store_name']) ?></a>
                                        <div><?= verify_badge($s['verification_status']) ?></div>
                                    </div>
                                    <div class="stat-value text-<?= trust_class($rel['level']) ?>" style="font-size: 1.2rem;"><?= $rel['score'] ?></div>
                                </div>
                            <?php endforeach; ?>
                            <a href="admin_flagged.php" class="btn btn-outline-danger btn-sm w-100 mt-1">Review flagged items</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<?php require 'includes/footer.php'; ?>
