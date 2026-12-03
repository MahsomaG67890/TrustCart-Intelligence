<?php
$pageTitle = 'Products';
$activePage = 'products';
require 'includes/header.php';

/* Read filters from the URL (P4: product search and comparison) */
$q         = trim($_GET['q'] ?? '');
$category  = (int) ($_GET['category'] ?? 0);
$risk      = $_GET['risk'] ?? '';
$max_price = $_GET['max_price'] ?? '';
$verified  = isset($_GET['verified']);
$sort      = $_GET['sort'] ?? 'risk';

$results = array_filter($products, function ($p) use ($q, $category, $risk, $max_price, $verified) {
    if (strcasecmp($p['listing_status'],'Active')!==0) return false;
    if ($q !== '' && stripos($p['product_name'] . ' ' . $p['brand'] . ' ' . category_of($p)['category_name'], $q) === false) {
        return false;
    }
    if ($category && $p['category_id'] != $category) {
        return false;
    }
    if ($risk && product_risk($p['product_id'])['level'] !== $risk) {
        return false;
    }
    if ($max_price !== '' && $p['price'] > (float) $max_price) {
        return false;
    }
    if ($verified && seller_of($p)['verification_status'] !== 'Verified') {
        return false;
    }
    return true;
});

usort($results, function ($a, $b) use ($sort) {
    switch ($sort) {
        case 'price_asc':
            return $a['price'] <=> $b['price'];
        case 'price_desc':
            return $b['price'] <=> $a['price'];
        case 'rating':
            return avg_rating($b['product_id']) <=> avg_rating($a['product_id']);
        case 'newest':
            return strcmp($b['listing_date'], $a['listing_date']);
        default:
            return product_risk($a['product_id'])['score'] <=> product_risk($b['product_id'])['score'];
    }
});
?>

<div class="container py-4">
    <div class="d-flex flex-wrap justify-content-between align-items-center mb-3 gap-2">
        <div>
            <h2 class="section-title mb-0">Products</h2>
            <div class="small text-muted"><?= count($results) ?> result<?= count($results) == 1 ? '' : 's' ?><?= $q !== '' ? ' for "' . h($q) . '"' : '' ?></div>
        </div>
        <form id="compareForm" action="compare.php" method="get" class="d-flex align-items-center gap-2">
            <span class="small text-muted">Selected: <strong id="compareCount">0</strong>/3</span>
            <button id="compareBtn" class="btn btn-primary btn-sm" type="submit" disabled><i class="fa-solid fa-code-compare me-1"></i>Compare</button>
        </form>
    </div>

    <div class="row g-4">
        <aside class="col-lg-3">
            <form class="card shadow-soft" method="get" action="products.php">
                <div class="card-header"><i class="fa-solid fa-filter me-2 text-primary"></i>Filters</div>
                <div class="card-body">
                    <div class="mb-3">
                        <label class="form-label small fw-semibold" for="q">Keyword</label>
                        <input class="form-control form-control-sm" id="q" name="q" value="<?= h($q) ?>" placeholder="e.g. Samsung">
                    </div>
                    <div class="mb-3">
                        <label class="form-label small fw-semibold" for="category">Category</label>
                        <select class="form-select form-select-sm" id="category" name="category">
                            <option value="0">All categories</option>
                            <?php foreach ($categories as $c): ?>
                                <option value="<?= $c['category_id'] ?>" <?= $category == $c['category_id'] ? 'selected' : '' ?>><?= h($c['category_name']) ?></option>
                            <?php endforeach; ?>
                        </select>
                    </div>
                    <div class="mb-3">
                        <span class="form-label small fw-semibold d-block">Risk level</span>
                        <?php foreach (['' => 'Any', 'Low' => 'Low', 'Medium' => 'Medium', 'High' => 'High'] as $val => $label): ?>
                            <div class="form-check">
                                <input class="form-check-input" type="radio" name="risk" id="risk<?= $label ?>" value="<?= $val ?>" <?= $risk === $val ? 'checked' : '' ?>>
                                <label class="form-check-label small" for="risk<?= $label ?>"><?= $label ?></label>
                            </div>
                        <?php endforeach; ?>
                    </div>
                    <div class="mb-3">
                        <label class="form-label small fw-semibold" for="max_price">Max price ($)</label>
                        <input class="form-control form-control-sm" type="number" min="0" step="1" id="max_price" name="max_price" value="<?= h($max_price) ?>" placeholder="No limit">
                    </div>
                    <div class="form-check form-switch mb-3">
                        <input class="form-check-input" type="checkbox" id="verified" name="verified" <?= $verified ? 'checked' : '' ?>>
                        <label class="form-check-label small" for="verified">Verified sellers only</label>
                    </div>
                    <div class="mb-3">
                        <label class="form-label small fw-semibold" for="sort">Sort by</label>
                        <select class="form-select form-select-sm" id="sort" name="sort">
                            <?php foreach (['risk' => 'Lowest risk first', 'rating' => 'Highest rating', 'price_asc' => 'Price: low to high', 'price_desc' => 'Price: high to low', 'newest' => 'Newest listing'] as $val => $label): ?>
                                <option value="<?= $val ?>" <?= $sort === $val ? 'selected' : '' ?>><?= $label ?></option>
                            <?php endforeach; ?>
                        </select>
                    </div>
                    <div class="d-grid gap-2">
                        <button class="btn btn-primary btn-sm" type="submit">Apply filters</button>
                        <a class="btn btn-light btn-sm" href="products.php">Reset</a>
                    </div>
                </div>
            </form>
        </aside>

        <div class="col-lg-9">
            <?php if (!$results): ?>
                <div class="card shadow-soft"><div class="card-body text-center py-5">
                    <i class="fa-solid fa-magnifying-glass fa-2x text-muted mb-3"></i>
                    <h5>No products match your filters</h5>
                    <a href="products.php" class="btn btn-outline-primary btn-sm mt-2">Clear filters</a>
                </div></div>
            <?php else: ?>
                <div class="row g-4">
                    <?php foreach ($results as $p): ?>
                        <div class="col-sm-6 col-xl-4"><?= product_card($p, true) ?></div>
                    <?php endforeach; ?>
                </div>
            <?php endif; ?>
        </div>
    </div>
</div>

<?php require 'includes/footer.php'; ?>
