<?php
$pageTitle = 'Home';
$activePage = 'home';
require 'includes/header.php';

/* Numbers for the hero panel */
$levels = ['Low' => 0, 'Medium' => 0, 'High' => 0];
foreach ($products as $p) {
    $levels[product_risk($p['product_id'])['level']]++;
}
$trusted = array_filter($sellers, fn($s) => seller_reliability($s['seller_id'])['level'] === 'High');

/* Featured: lowest-risk products with the best ratings */
$featured = array_filter($products,fn($p)=>strcasecmp($p['listing_status'],'Active')===0);
usort($featured, fn($a, $b) => [product_risk($a['product_id'])['score'], -avg_rating($a['product_id'])] <=> [product_risk($b['product_id'])['score'], -avg_rating($b['product_id'])]);
$featured = array_slice($featured, 0, 4);

/* Recently flagged: highest-risk products */
$flagged = array_filter($products,fn($p)=>strcasecmp($p['listing_status'],'Active')===0);
usort($flagged, fn($a, $b) => product_risk($b['product_id'])['score'] <=> product_risk($a['product_id'])['score']);
$flagged = array_slice($flagged, 0, 4);
?>

<section class="hero tc-home-hero">
    <div class="container">
        <div class="tc-hero-grid">
            <div class="tc-hero-copy">
                <span class="tc-kicker text-primary">Electronics. Evidence. Confidence.</span>
                <h1>Technology<br>you can <span class="accent">trust.</span></h1>
                <p class="lead">Discover electronics with transparent product risk estimates and seller reliability scores, backed by database evidence.</p>
                <div class="d-flex flex-wrap gap-2 mb-4">
                    <a href="products.php" class="btn btn-primary">Explore products <i class="fa-solid fa-arrow-right ms-2"></i></a>
                    <a href="about.php" class="btn btn-outline-primary">How it works</a>
                </div>
                <form action="products.php" method="get" class="tc-hero-search">
                    <input type="search" name="q" class="form-control" placeholder="Search electronics and accessories" aria-label="Search products">
                    <button class="btn btn-primary" type="submit" aria-label="Search"><i class="fa-solid fa-magnifying-glass"></i></button>
                </form>
                <p class="small text-muted mt-3 mb-0">Rule-based estimates, not authenticity guarantees.</p>
            </div>
            <div class="tc-hero-art">
                
                <img src="https://images.unsplash.com/photo-1498049794561-7780e7231661?auto=format&amp;fit=crop&amp;w=1400&amp;q=85" alt="Illustrative electronics workspace photograph" onerror="this.onerror=null;this.src='assets/img/editorial/hero.svg'">
                <div class="tc-art-footer"><span>Illustrative photography</span><a href="trust_explorer.php">Explore evidence <i class="fa-solid fa-arrow-right ms-1"></i></a></div>
            </div>
        </div>
    </div>
</section>

<!-- Marketplace risk overview with animated counters -->
<section class="container stats-strip">
    <div class="card shadow-soft">
        <div class="card-body py-4">
            <div class="row g-4 text-center">
                <div class="col-6 col-lg-3">
                    <div class="counter" data-count="<?= count($products) ?>">0</div>
                    <div class="small text-muted mt-1">Products assessed</div>
                    <div class="small"><span class="text-success"><?= $levels['Low'] ?> low</span> &middot; <span class="text-warning"><?= $levels['Medium'] ?> medium</span> &middot; <span class="text-danger"><?= $levels['High'] ?> high</span></div>
                </div>
                <div class="col-6 col-lg-3">
                    <div class="counter" data-count="<?= count($trusted) ?>" data-suffix=" / <?= count($sellers) ?>">0</div>
                    <div class="small text-muted mt-1">High-reliability sellers</div>
                </div>
                <div class="col-6 col-lg-3">
                    <div class="counter" data-count="<?= count($reviews) ?>">0</div>
                    <div class="small text-muted mt-1">Reviews analysed</div>
                </div>
                <div class="col-6 col-lg-3">
                    <div class="counter" data-count="<?= count($complaints) ?>">0</div>
                    <div class="small text-muted mt-1">Complaints tracked</div>
                </div>
            </div>
        </div>
    </div>
</section>

<section class="container tc-category-section">
<div class="tc-section-head"><div><span class="tc-kicker">THE COLLECTION</span><h2>Find your next upgrade.</h2></div><a href="products.php">Explore all products →</a></div>
<div class="tc-category-grid">
<?php
$categoryPhotos = [
    'photo-1496181133206-80ce9b88a853',
    'photo-1498049794561-7780e7231661',
    'photo-1511707171634-5f897ff02aa9',
    'photo-1505740420928-5e560c06d30e',
    'photo-1544244015-0df4b3ffc6b0',
    'photo-1606144042614-b2417e99c4e3'
];
foreach ($categories as $c):
    $photo = $categoryPhotos[((int)$c['category_id'] - 1) % count($categoryPhotos)];
?>
<a class="tc-category-tile" href="products.php?category=<?= (int)$c['category_id'] ?>">
<span><?= h($c['category_name']) ?></span><img src="https://images.unsplash.com/<?= h($photo) ?>?auto=format&amp;fit=crop&amp;w=600&amp;q=80" alt="" loading="lazy" onerror="this.onerror=null;this.src='assets/img/editorial/category-<?= (int)$c['category_id'] ?>.svg'"><span class="tc-tile-arrow">↗</span></a>
<?php endforeach; ?>
</div><p class="small text-muted mt-2">Illustrative category photography; not photographs of the original Olist products.</p>
</section>
<section class="container pb-5 reveal">
    <div class="d-flex justify-content-between align-items-end mb-3">
        <div>
            <h3 class="section-title mb-1">Lower estimated risk</h3>
            <p class="section-sub mb-0">Ranked by the current rule-based risk estimate.</p>
        </div>
        <a href="products.php?risk=Low" class="btn btn-sm btn-outline-primary">See all low-risk</a>
    </div>
    <div class="row g-4">
        <?php foreach ($featured as $p): ?>
            <div class="col-sm-6 col-lg-3"><?= product_card($p) ?></div>
        <?php endforeach; ?>
    </div>
</section>

<section class="container pb-5 reveal">
    <div class="d-flex justify-content-between align-items-end mb-3">
        <div>
            <h3 class="section-title mb-1"><i class="fa-solid fa-triangle-exclamation text-danger me-2"></i>Higher estimated risk</h3>
            <p class="section-sub mb-0">Listings with the strongest warning signs. Open one to see why.</p>
        </div>
        <a href="products.php?risk=High" class="btn btn-sm btn-outline-danger">See all high-risk</a>
    </div>
    <div class="row g-4">
        <?php foreach ($flagged as $p): ?>
            <div class="col-sm-6 col-lg-3"><?= product_card($p) ?></div>
        <?php endforeach; ?>
    </div>
</section>

<section class="container py-5 reveal">
    <div class="text-center mb-4">
        <h2 class="section-title">How <?= SITE_NAME ?> works</h2>
        <p class="section-sub">Three simple steps turn scattered information into a clear, explainable assessment.</p>
    </div>
    <div class="row g-4 text-center">
        <div class="col-md-4">
            <div class="card h-100 shadow-soft"><div class="card-body p-4">
                <div class="step-icon mb-3"><i class="fa-solid fa-database"></i></div>
                <h5 class="fw-bold">1. Collect evidence</h5>
                <p class="text-muted small mb-0">Product details, prices, images, reviews, orders, complaints and seller history are stored together in one relational database.</p>
            </div></div>
        </div>
        <div class="col-md-4">
            <div class="card h-100 shadow-soft"><div class="card-body p-4">
                <div class="step-icon mb-3"><i class="fa-solid fa-scale-balanced"></i></div>
                <h5 class="fw-bold">2. Assess with clear rules</h5>
                <p class="text-muted small mb-0">Simple, transparent rules calculate a product risk score and a seller reliability score from that evidence.</p>
            </div></div>
        </div>
        <div class="col-md-4">
            <div class="card h-100 shadow-soft"><div class="card-body p-4">
                <div class="step-icon mb-3"><i class="fa-solid fa-lightbulb"></i></div>
                <h5 class="fw-bold">3. Explain the result</h5>
                <p class="text-muted small mb-0">Every score comes with the reasons behind it, so customers, sellers and administrators can understand and act on it.</p>
            </div></div>
        </div>
    </div>
</section>

<section class="container pt-4 reveal">
    <div class="cta-band p-4 p-md-5">
        <div class="row align-items-center g-4">
            <div class="col-md-8">
                <h3 class="fw-bold mb-2">Selling genuine tech? Show it.</h3>
                <p class="mb-0 opacity-75">Create a structured seller profile, list products with clear photos and fair prices, and earn a high reliability score that customers can see.</p>
            </div>
            <div class="col-md-4 text-md-end">
                <a href="register.php" class="btn btn-light btn-lg fw-semibold"><i class="fa-solid fa-store me-1"></i>Become a seller</a>
            </div>
        </div>
    </div>
</section>

<?php require 'includes/footer.php'; ?>
