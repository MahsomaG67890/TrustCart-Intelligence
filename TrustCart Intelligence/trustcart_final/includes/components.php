<?php
/* Reusable HTML pieces shared by several pages */

function product_card($p, $with_compare = false)
{
    $risk = product_risk($p['product_id']);
    $seller = seller_of($p);
    $cat = category_of($p);
    $avg = avg_rating($p['product_id']);
    $count = count(product_reviews($p['product_id']));
    ob_start(); ?>
    <div class="card h-100 product-card shadow-soft hover-lift">
        <div class="p-3 pb-0 position-relative">
            <?= product_icon($p) ?>
            <div class="position-absolute top-0 end-0 m-4"><?= risk_badge($risk['level']) ?></div>
        </div>
        <div class="card-body d-flex flex-column">
            <div class="small-label mb-1"><?= h($cat['category_name']) ?> &middot; <?= h($p['brand']) ?></div>
            <h6 class="card-title"><a class="text-navy" href="product.php?id=<?= $p['product_id'] ?>"><?= h($p['product_name']) ?></a></h6>
            <div class="mb-2"><?= stars($avg) ?> <span class="small text-muted">(<?= $count ?>)</span></div>
            <div class="d-flex justify-content-between align-items-end mt-auto">
                <div>
                    <div class="price"><?= money($p['price']) ?></div>
                    <a class="small" href="seller.php?id=<?= $seller['seller_id'] ?>"><i class="fa-solid fa-store me-1"></i><?= h($seller['store_name']) ?></a>
                </div>
                <a href="product.php?id=<?= $p['product_id'] ?>" class="btn btn-sm btn-outline-primary">View</a>
            </div>
            <?php if ($with_compare): ?>
                <div class="form-check mt-2 pt-2 border-top">
                    <input class="form-check-input compare-check" type="checkbox" name="ids[]" value="<?= $p['product_id'] ?>" id="cmp<?= $p['product_id'] ?>" form="compareForm">
                    <label class="form-check-label small" for="cmp<?= $p['product_id'] ?>">Add to compare</label>
                </div>
            <?php endif; ?>
        </div>
    </div>
    <?php
    return ob_get_clean();
}

/* Circular score indicator. $good_high = true when a higher score is better */
function score_ring($score, $caption, $good_high = true)
{
    if ($good_high) {
        $color = $score >= 75 ? '#2e7d32' : ($score >= 50 ? '#e0a100' : '#c00000');
    } else {
        $color = $score >= 60 ? '#c00000' : ($score >= 30 ? '#e0a100' : '#2e7d32');
    }
    return '<div class="score-ring" style="--value:' . (int) $score . ';--color:' . $color . '"><div><span>' . (int) $score . '</span><small>' . h($caption) . '</small></div></div>';
}

function stat_card($icon, $value, $label, $tone = 'primary', $sub = '')
{
    return '<div class="card stat-card shadow-soft h-100"><div class="card-body d-flex align-items-center gap-3">'
        . '<div class="stat-icon bg-soft-' . $tone . '"><i class="fa-solid ' . $icon . '"></i></div>'
        . '<div><div class="stat-value">' . $value . '</div><div class="small text-muted">' . h($label) . '</div>'
        . ($sub ? '<div class="small text-muted">' . $sub . '</div>' : '') . '</div></div></div>';
}

function admin_menu($active)
{
    $items = [
        'analytics' => ['admin_analytics.php', 'fa-chart-column', 'Data Analytics'],
        'dashboard'   => ['admin_dashboard.php', 'fa-gauge', 'Dashboard'],
        'flagged'     => ['admin_flagged.php', 'fa-flag', 'Flagged Items'],
        'complaints'  => ['admin_complaints.php', 'fa-comment-dots', 'Complaints'],
        'assessments' => ['admin_assessments.php', 'fa-chart-simple', 'Assessments'],
        'users'       => ['admin_users.php', 'fa-users', 'Users & Sellers'],
    ];
    $html = '<div class="card shadow-soft"><div class="card-body p-2"><div class="small-label px-2 pt-1 pb-2">Admin Panel</div><div class="list-group side-menu">';
    foreach ($items as $key => [$url, $icon, $label]) {
        $html .= '<a href="' . $url . '" class="list-group-item list-group-item-action' . ($key === $active ? ' active' : '') . '"><i class="fa-solid ' . $icon . ' me-2"></i>' . $label . '</a>';
    }
    return $html . '</div></div></div>';
}
