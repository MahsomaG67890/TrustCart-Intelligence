<?php
$pageTitle = 'Compare Products';
$activePage = 'compare';
require 'includes/header.php';

/* Selected products come from the products page (ids[]) or the pickers below */
$ids = array_values(array_unique(array_filter(array_map('intval', (array) ($_GET['ids'] ?? [])), fn($i) => isset($products[$i]) && strcasecmp($products[$i]['listing_status'],'Active')===0)));
$ids = array_slice($ids, 0, 3);
$chosen = array_map(fn($i) => $products[$i], $ids);

$best = null;
if (count($chosen) >= 2) {
    $best = $chosen[0];
    foreach ($chosen as $c) {
        if (product_risk($c['product_id'])['score'] < product_risk($best['product_id'])['score']) {
            $best = $c;
        }
    }
}
?>

<div class="container py-4">
    <h2 class="section-title mb-1">Compare products</h2>
    <p class="section-sub">Compare up to three products side by side, including their risk and seller reliability.</p>

    <form method="get" action="compare.php" class="card shadow-soft mb-4">
        <div class="card-body">
            <div class="row g-2 align-items-end">
                <?php for ($i = 0; $i < 3; $i++): ?>
                    <div class="col-md-3">
                        <label class="form-label small fw-semibold" for="pick<?= $i ?>">Product <?= $i + 1 ?></label>
                        <select class="form-select form-select-sm" name="ids[]" id="pick<?= $i ?>">
                            <option value="">-- Choose --</option>
                            <?php foreach ($categories as $c): ?>
                                <optgroup label="<?= h($c['category_name']) ?>">
                                    <?php foreach ($products as $p): if (strcasecmp($p['listing_status'],'Active')!==0 || $p['category_id'] != $c['category_id']) continue; ?>
                                        <option value="<?= $p['product_id'] ?>" <?= ($ids[$i] ?? 0) == $p['product_id'] ? 'selected' : '' ?>><?= h($p['product_name']) ?> (<?= money($p['price']) ?>)</option>
                                    <?php endforeach; ?>
                                </optgroup>
                            <?php endforeach; ?>
                        </select>
                    </div>
                <?php endfor; ?>
                <div class="col-md-3 d-grid">
                    <button class="btn btn-primary btn-sm" type="submit"><i class="fa-solid fa-code-compare me-1"></i>Compare</button>
                </div>
            </div>
            <div class="small text-muted mt-2">Tip: try the two Samsung SSDs or the two Logitech MX Master 3S listings.
                <a href="compare.php?ids[]=3&ids[]=4">Example 1</a> &middot; <a href="compare.php?ids[]=9&ids[]=10">Example 2</a>
            </div>
        </div>
    </form>

    <?php if (count($chosen) < 2): ?>
        <div class="card shadow-soft"><div class="card-body text-center py-5 text-muted">
            <i class="fa-solid fa-code-compare fa-2x mb-3"></i>
            <p class="mb-0">Choose at least two products to compare.</p>
        </div></div>
    <?php else: ?>
        <div class="card shadow-soft">
            <div class="table-responsive">
                <table class="table mb-0 align-middle">
                    <thead>
                        <tr>
                            <th style="width: 22%">Feature</th>
                            <?php foreach ($chosen as $c): ?>
                                <th class="text-center">
                                    <?php if ($best && $best['product_id'] == $c['product_id']): ?>
                                        <span class="badge bg-success mb-1"><i class="fa-solid fa-thumbs-up me-1"></i>Lowest risk</span><br>
                                    <?php endif; ?>
                                    Option <?= array_search($c, $chosen) + 1 ?>
                                </th>
                            <?php endforeach; ?>
                        </tr>
                    </thead>
                    <tbody>
                        <tr><td class="fw-semibold">Product</td>
                            <?php foreach ($chosen as $c): ?>
                                <td class="text-center"><?= product_icon($c, 'sm') ?><a class="d-block mt-2 small fw-semibold text-navy" href="product.php?id=<?= $c['product_id'] ?>"><?= h($c['product_name']) ?></a></td>
                            <?php endforeach; ?></tr>
                        <tr><td class="fw-semibold">Price</td>
                            <?php foreach ($chosen as $c): ?><td class="text-center fw-bold"><?= money($c['price']) ?></td><?php endforeach; ?></tr>
                        <tr><td class="fw-semibold">Typical market price</td>
                            <?php foreach ($chosen as $c): ?><td class="text-center small"><?= (float)$c['market_price'] > 0 ? money($c['market_price']) : 'Unknown' ?></td><?php endforeach; ?></tr>
                        <tr><td class="fw-semibold">Brand / Category</td>
                            <?php foreach ($chosen as $c): ?><td class="text-center small"><?= h($c['brand']) ?> / <?= h(category_of($c)['category_name']) ?></td><?php endforeach; ?></tr>
                        <tr><td class="fw-semibold">Rating</td>
                            <?php foreach ($chosen as $c): ?><td class="text-center"><?= stars(avg_rating($c['product_id'])) ?><div class="small text-muted"><?= count(product_reviews($c['product_id'])) ?> reviews</div></td><?php endforeach; ?></tr>
                        <tr><td class="fw-semibold">Complaints</td>
                            <?php foreach ($chosen as $c): $n = count(product_complaints($c['product_id'])); ?><td class="text-center <?= $n ? 'text-danger' : 'text-success' ?>"><?= $n ?></td><?php endforeach; ?></tr>
                        <tr><td class="fw-semibold">Product images</td>
                            <?php foreach ($chosen as $c): ?><td class="text-center"><?= $c['image_count'] ?></td><?php endforeach; ?></tr>
                        <tr><td class="fw-semibold">Seller</td>
                            <?php foreach ($chosen as $c): $s = seller_of($c); ?><td class="text-center small"><a href="seller.php?id=<?= $s['seller_id'] ?>"><?= h($s['store_name']) ?></a><br><?= verify_badge($s['verification_status']) ?></td><?php endforeach; ?></tr>
                        <tr><td class="fw-semibold">Seller reliability</td>
                            <?php foreach ($chosen as $c): ?><td class="text-center"><?= trust_badge(seller_reliability($c['seller_id'])) ?></td><?php endforeach; ?></tr>
                        <tr class="table-light"><td class="fw-semibold">Product risk</td>
                            <?php foreach ($chosen as $c): $r = product_risk($c['product_id']); ?><td class="text-center"><?= risk_badge($r['level']) ?><div class="small text-muted mt-1">Score <?= $r['score'] ?>/100</div></td><?php endforeach; ?></tr>
                        <tr><td class="fw-semibold">Main reasons</td>
                            <?php foreach ($chosen as $c): $r = product_risk($c['product_id']); ?>
                                <td class="small">
                                    <?php if (!$r['factors']): ?><span class="text-success">No warning signs</span><?php endif; ?>
                                    <ul class="mb-0 ps-3"><?php foreach (array_slice($r['factors'], 0, 3) as $f): ?><li><?= h($f['text']) ?></li><?php endforeach; ?></ul>
                                </td>
                            <?php endforeach; ?></tr>
                    </tbody>
                </table>
            </div>
        </div>
    <?php endif; ?>
</div>

<?php require 'includes/footer.php'; ?>
