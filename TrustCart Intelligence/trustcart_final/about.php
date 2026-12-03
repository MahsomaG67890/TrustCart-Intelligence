<?php
$pageTitle = 'How It Works';
$activePage = 'about';
require 'includes/header.php';

$process_map = [
    ['P1', 'Customer registration and login', 'register.php, login.php', 'Input validation and secure registration'],
    ['P2', 'Seller registration and verification', 'register.php (seller), admin_users.php', 'Structured seller profiles with verification status'],
    ['P3', 'Product listing and management', 'seller_dashboard.php, seller_product.php', 'Standardized product records'],
    ['P4', 'Product search and comparison', 'products.php, compare.php', 'Product and seller risk indicators'],
    ['P5', 'Review and rating management', 'product.php', 'Review monitoring and feedback indicators'],
    ['P6', 'Product authenticity evaluation', 'product.php, admin_assessments.php', 'Explainable product risk scoring'],
    ['P7', 'Seller reliability evaluation', 'seller.php, sellers.php', 'Relationship-based reliability assessment'],
    ['P8', 'Complaint reporting and monitoring', 'complaint.php, admin_complaints.php', 'Centralized complaint management'],
];

$product_rules = [
    ['Price at least 50% below the typical market price', '+35', '25-49% below: +15'],
    ['Seller is not verified', '+20', 'Verification pending: +15'],
    ['Average rating below 3 out of 5', '+15', ''],
    ['Fewer than 3 reviews', '+10', 'Little evidence available'],
    ['2 or more complaints for the product', '+20', '1 complaint: +10'],
    ['Fewer than 2 product images', '+10', ''],
    ['Seller reliability score below 50', '+10', ''],
];

$seller_rules = [
    ['Order fulfilment rate', '40 points', 'fulfilled orders / total orders'],
    ['Average product rating', '30 points', 'average rating / 5'],
    ['Verification status', '15 points', 'Verified 15, Pending 5, Unverified 0'],
    ['Account age', '15 points', '1 year+ 15, 6 months+ 10, 3 months+ 5'],
    ['Complaints', 'minus 4 each', 'maximum minus 20'],
];
?>

<section class="hero py-5">
    <div class="container">
        <div class="small-label mb-2">DBMS Project &middot; Group 8</div>
        <h1 class="fw-bold mb-3" style="max-width: 900px;">A Database-Driven Multimodal Framework for Counterfeit Product Risk and E-Commerce Seller Reliability Assessment</h1>
        <p class="lead text-muted mb-0" style="max-width: 820px;">
            <?= SITE_NAME ?> brings scattered marketplace information together in one relational database and uses
            simple, explainable rules to help customers, sellers and administrators make better decisions.
        </p>
    </div>
</section>

<div class="container py-5">
    <div class="row g-4 mb-5">
        <div class="col-md-4">
            <div class="card h-100 shadow-soft"><div class="card-body">
                <div class="stat-icon bg-soft-danger mb-3"><i class="fa-solid fa-box-open"></i></div>
                <h5 class="fw-bold">Counterfeit-product risk</h5>
                <p class="small text-muted mb-0">Customers cannot inspect products before buying, so it is hard to know whether an item is genuine.</p>
            </div></div>
        </div>
        <div class="col-md-4">
            <div class="card h-100 shadow-soft"><div class="card-body">
                <div class="stat-icon bg-soft-warning mb-3"><i class="fa-solid fa-user-xmark"></i></div>
                <h5 class="fw-bold">Unreliable sellers</h5>
                <p class="small text-muted mb-0">Seller profiles and ratings often lack the details needed to judge trustworthiness.</p>
            </div></div>
        </div>
        <div class="col-md-4">
            <div class="card h-100 shadow-soft"><div class="card-body">
                <div class="stat-icon bg-soft-primary mb-3"><i class="fa-solid fa-puzzle-piece"></i></div>
                <h5 class="fw-bold">Fragmented information</h5>
                <p class="small text-muted mb-0">Product, review, order and complaint data are kept in different places, making decisions harder.</p>
            </div></div>
        </div>
    </div>

    <h3 class="section-title mb-3">Multimodal evidence</h3>
    <div class="row g-3 mb-5 text-center">
        <?php foreach ([['fa-tag', 'Product details & price'], ['fa-image', 'Product images'], ['fa-star', 'Reviews & ratings'], ['fa-truck', 'Orders & fulfilment'], ['fa-comment-dots', 'Complaints'], ['fa-store', 'Seller history']] as [$icon, $label]): ?>
            <div class="col-6 col-md-2">
                <div class="card shadow-soft h-100"><div class="card-body">
                    <div class="step-icon mb-2"><i class="fa-solid <?= $icon ?>"></i></div>
                    <div class="small fw-semibold"><?= $label ?></div>
                </div></div>
            </div>
        <?php endforeach; ?>
    </div>

    <div class="row g-4 mb-5">
        <div class="col-lg-6">
            <div class="card shadow-soft h-100">
                <div class="card-header"><i class="fa-solid fa-shield-halved text-primary me-2"></i>Product risk score (0-100, higher = riskier)</div>
                <div class="card-body p-0">
                    <table class="table mb-0">
                        <thead><tr><th>Rule</th><th>Points</th><th>Note</th></tr></thead>
                        <tbody>
                            <?php foreach ($product_rules as [$rule, $pts, $note]): ?>
                                <tr><td class="small"><?= h($rule) ?></td><td class="small fw-semibold text-danger"><?= $pts ?></td><td class="small text-muted"><?= h($note) ?></td></tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
                <div class="card-footer bg-white small">
                    <?= risk_badge('Low') ?> under 30 &nbsp; <?= risk_badge('Medium') ?> 30-59 &nbsp; <?= risk_badge('High') ?> 60 or more
                </div>
            </div>
        </div>
        <div class="col-lg-6">
            <div class="card shadow-soft h-100">
                <div class="card-header"><i class="fa-solid fa-store text-primary me-2"></i>Seller reliability score (0-100, higher = better)</div>
                <div class="card-body p-0">
                    <table class="table mb-0">
                        <thead><tr><th>Factor</th><th>Weight</th><th>How it is measured</th></tr></thead>
                        <tbody>
                            <?php foreach ($seller_rules as [$f, $w, $how]): ?>
                                <tr><td class="small"><?= h($f) ?></td><td class="small fw-semibold"><?= h($w) ?></td><td class="small text-muted"><?= h($how) ?></td></tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
                <div class="card-footer bg-white small">
                    <span class="badge bg-success">Trusted</span> 75+ &nbsp; <span class="badge bg-warning">Moderate</span> 50-74 &nbsp; <span class="badge bg-danger">Low</span> under 50
                </div>
            </div>
        </div>
    </div>

    <h3 class="section-title mb-3">Business processes covered</h3>
    <div class="card shadow-soft mb-5">
        <div class="table-responsive">
            <table class="table mb-0">
                <thead><tr><th>#</th><th>Business process</th><th>Proposed solution</th><th>Where to see it</th></tr></thead>
                <tbody>
                    <?php foreach ($process_map as [$code, $name, $pages, $solution]): ?>
                        <tr><td class="fw-semibold"><?= $code ?></td><td class="small"><?= h($name) ?></td><td class="small"><?= h($solution) ?></td><td class="small text-muted"><?= h($pages) ?></td></tr>
                    <?php endforeach; ?>
                </tbody>
            </table>
        </div>
    </div>

    <div class="row g-4">
        <div class="col-md-6">
            <div class="card shadow-soft h-100"><div class="card-body">
                <h5 class="fw-bold"><i class="fa-solid fa-code text-primary me-2"></i>Technology</h5>
                <p class="small text-muted mb-2">PHP, MySQL, HTML, CSS (Bootstrap 5) and JavaScript, developed locally with XAMPP.</p>
                <p class="small text-muted mb-0">This version uses placeholder data that follows the relational schema. The next phase connects every page to the MySQL database.</p>
            </div></div>
        </div>
        <div class="col-md-6">
            <div class="card shadow-soft h-100 border-warning"><div class="card-body">
                <h5 class="fw-bold"><i class="fa-solid fa-circle-info text-warning me-2"></i>Limitations</h5>
                <p class="small text-muted mb-0">
                    Scores identify <strong>potential</strong> risk only. They do not prove that a product is counterfeit or that a seller is dishonest.
                    Machine learning and automatic image authenticity checks are planned as future work.
                </p>
            </div></div>
        </div>
    </div>
</div>

<?php require 'includes/footer.php'; ?>
