<?php
/*
 * TrustCart - helper functions and the explainable assessment rules.
 *
 * Product Risk Score (0-100, higher = riskier) and
 * Seller Reliability Score (0-100, higher = more reliable)
 * are calculated with simple, transparent rules so every score
 * comes with the reasons behind it.
 */

require_once __DIR__ . '/db_data.php'; 

/* ---------------- General helpers ---------------- */

function money($amount)
{
    return 'R$ ' . number_format((float) $amount, 2);
}

function nice_date($date)
{
    return $date ? date('d M Y', strtotime($date)) : '-';
}


function days_since($date)
{
    if (empty($date)) {
        return 0;
    }

    return max(0, (int) floor(
        (time() - strtotime($date)) / 86400
    ));
}


function user_full_name($user_id)
{
    global $users;
    return isset($users[$user_id]) ? $users[$user_id]['first_name'] . ' ' . $users[$user_id]['last_name'] : 'Unknown';
}

function category_of($product)
{
    global $categories;
    return $categories[$product['category_id']];
}

function seller_of($product)
{
    global $sellers;
    return $sellers[$product['seller_id']];
}

/* Product image path.
 * Uses a real photo if one exists in assets/img/products/ named
 * product-<id>.jpg / .png / .webp (e.g. product-3.jpg); otherwise the
 * category illustration (cat-<category_id>.svg). In Phase 2 this comes
 * from the PRODUCT_IMAGE table (image_url where is_primary = 1). */
function product_image_url($product)
{
    $url = $product['primary_image_url'] ?? '';
    if (preg_match('~^https://images\.unsplash\.com/photo-[a-zA-Z0-9-]+(?:\?[^\s]*)?$~D', $url)) {
        return $url;
    }
    if (preg_match('~^assets/(?:img/products|uploads/products)/[a-zA-Z0-9_.-]+$~D', $url) && is_file(__DIR__ . '/../' . $url)) {
        return $url;
    }
    foreach (['jpg', 'jpeg', 'png', 'webp'] as $ext) {
        $file = 'assets/img/products/product-' . $product['product_id'] . '.' . $ext;
        if (is_file(__DIR__ . '/../' . $file)) {
            return $file;
        }
    }
    // Display-only representative photographs for synthetic analytics listings.
    if ((int)$product['product_id'] >= 20000 && (int)$product['product_id'] <= 20017) {
        $photos = [
            1 => 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?auto=format&fit=crop&w=800&q=85',
            2 => 'https://images.unsplash.com/photo-1498049794561-7780e7231661?auto=format&fit=crop&w=800&q=85',
            3 => 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?auto=format&fit=crop&w=800&q=85',
            4 => 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=800&q=85',
            5 => 'https://images.unsplash.com/photo-1544244015-0df4b3ffc6b0?auto=format&fit=crop&w=800&q=85',
            6 => 'https://images.unsplash.com/photo-1606144042614-b2417e99c4e3?auto=format&fit=crop&w=800&q=85',
        ];
        if (isset($photos[(int)$product['category_id']])) {
            return $photos[(int)$product['category_id']];
        }
    }
    return 'assets/img/products/cat-' . $product['category_id'] . '.svg';
}

function product_icon($product, $size = '')
{
    $is_photo = strpos(product_image_url($product), '.svg') === false;
    return '<div class="product-thumb ' . h($size) . ($is_photo ? ' is-photo' : '') . '">'
        . '<img src="' . h(product_image_url($product)) . '" alt="' . h($product['product_name']) . '" loading="lazy" onerror="this.onerror=null;this.src=\'assets/img/editorial/category-' . (int)$product['category_id'] . '.svg\'"></div>';
}

function stars($rating)
{
    $html = '<span class="stars" title="' . number_format($rating, 1) . ' / 5">';
    for ($i = 1; $i <= 5; $i++) {
        if ($rating >= $i) {
            $html .= '<i class="fa-solid fa-star"></i>';
        } elseif ($rating >= $i - 0.5) {
            $html .= '<i class="fa-solid fa-star-half-stroke"></i>';
        } else {
            $html .= '<i class="fa-regular fa-star"></i>';
        }
    }
    return $html . '</span>';
}

/* ---------------- Look-ups (become SQL queries in Phase 2) ---------------- */

function product_reviews($product_id)
{
    global $reviews;
    $list = array_filter($reviews, fn($r) => $r['product_id'] == $product_id);
    usort($list, fn($a, $b) => strcmp($b['review_date'], $a['review_date']));
    return $list;
}

function avg_rating($product_id)
{
    $list = product_reviews($product_id);
    if (!$list) {
        return 0;
    }
    return array_sum(array_column($list, 'rating')) / count($list);
}

function product_complaints($product_id)
{
    global $complaints;
    return array_filter($complaints, fn($c) => $c['product_id'] == $product_id);
}

function seller_products($seller_id)
{
    global $products;
    return array_filter($products, fn($p) => $p['seller_id'] == $seller_id);
}

function seller_complaints($seller_id)
{
    global $complaints;
    return array_filter($complaints, fn($c) => $c['seller_id'] == $seller_id);
}

function seller_avg_rating($seller_id)
{
    global $reviews, $products;
    $ratings = [];
    foreach ($reviews as $r) {
        if ($products[$r['product_id']]['seller_id'] == $seller_id) {
            $ratings[] = $r['rating'];
        }
    }
    return $ratings ? array_sum($ratings) / count($ratings) : 0;
}

function seller_review_count($seller_id)
{
    global $reviews, $products;
    $n = 0;
    foreach ($reviews as $r) {
        if ($products[$r['product_id']]['seller_id'] == $seller_id) {
            $n++;
        }
    }
    return $n;
}

function user_orders($user_id)
{
    global $orders;
    return array_filter($orders, fn($o) => $o['user_id'] == $user_id);
}

function order_total($order)
{
    $total = 0;
    foreach ($order['items'] as $item) {
        if (($item[3] ?? '') !== 'canceled') $total += $item[1] * $item[2];
    }
    return $total;
}

/* ---------------- Seller Reliability Assessment ----------------
 * Score out of 100 (higher is better):
 *   Fulfilment rate      up to 40 points
 *   Average rating       up to 30 points
 *   Verification status  up to 15 points
 *   Account age          up to 15 points
 *   Complaints           minus 4 points each (max minus 20)
 */
function seller_reliability($seller_id)
{
    global $sellers;
    static $cache = [];
    if (isset($cache[$seller_id])) {
        return $cache[$seller_id];
    }

    $s = $sellers[$seller_id];
    $factors = [];

    $rate = $s['orders_total'] ? $s['orders_fulfilled'] / $s['orders_total'] : 0;
    $fulfil_pts = 40 * $rate;
    $factors[] = ['text' => round($rate * 100) . '% of order items shipped (' . $s['orders_fulfilled'] . ' of ' . $s['orders_total'] . ')', 'good' => $rate >= 0.9];

    $avg = seller_avg_rating($seller_id);
    $avg_for_score = $avg ?: 3;
    $rating_pts = 30 * ($avg_for_score / 5);
    $factors[] = ['text' => 'Average rating ' . number_format($avg, 1) . ' / 5 from ' . seller_review_count($seller_id) . ' reviews', 'good' => $avg >= 4];

    $verify_pts = ['Verified' => 15, 'Pending' => 5, 'Unverified' => 0][$s['verification_status']] ?? 0;
    $factors[] = ['text' => 'Verification status: ' . $s['verification_status'], 'good' => $s['verification_status'] === 'Verified'];

    $age = days_since($s['joined_date']);
    $age_pts = $age >= 365 ? 15 : ($age >= 180 ? 10 : ($age >= 90 ? 5 : 0));
    $factors[] = ['text' => 'Seller account is ' . ($age >= 365 ? floor($age / 365) . ' year(s)' : $age . ' days') . ' old', 'good' => $age >= 180];

    $n_complaints = count(seller_complaints($seller_id));
    $complaint_pts = min(20, 4 * $n_complaints);
    $factors[] = ['text' => $n_complaints . ' customer complaint(s) recorded', 'good' => $n_complaints == 0];

    $score = (int) round(max(0, min(100, $fulfil_pts + $rating_pts + $verify_pts + $age_pts - $complaint_pts)));

    if ($score >= 75) {
        $level = 'High';
        $label = 'Trusted seller';
    } elseif ($score >= 50) {
        $level = 'Moderate';
        $label = 'Moderate reliability';
    } else {
        $level = 'Low';
        $label = 'Low reliability';
    }

    return $cache[$seller_id] = [
        'score' => $score,
        'level' => $level,
        'label' => $label,
        'fulfilment_rate' => round($rate * 100),
        'complaint_count' => $n_complaints,
        'factors' => $factors,
    ];
}

/* ---------------- Product Risk Assessment ----------------
 * Score out of 100 (higher is riskier). Each rule adds points:
 *   Price at least 50% below market price   +35  (25-49% below: +15)
 *   Seller not verified                      +20  (pending: +15)
 *   Average rating below 3                   +15
 *   Fewer than 3 reviews                     +10
 *   2+ complaints on this product            +20  (1 complaint: +10)
 *   Fewer than 2 product images              +10
 *   Seller reliability score below 50        +10
 * Level: Low < 30, Medium 30-59, High 60+
 */
function product_risk($product_id)
{
    global $products;
    static $cache = [];
    if (isset($cache[$product_id])) {
        return $cache[$product_id];
    }

    $p = $products[$product_id];
    $s = seller_of($p);
    $score = 0;
    $factors = [];

   // Compare prices only when a valid market price is available.
$marketPrice = (float) ($p['market_price'] ?? 0);
$price = (float) $p['price'];

if ($marketPrice > 0) {
    $ratio = $price / $marketPrice;
    $below = round((1 - $ratio) * 100);

    if ($ratio <= 0.5) {
        $score += 35;
        $factors[] = [
            'text' => "Price is {$below}% below the typical market price (" .
                      money($marketPrice) . ')',
            'points' => 35
        ];
    } elseif ($ratio <= 0.75) {
        $score += 15;
        $factors[] = [
            'text' => "Price is {$below}% below the typical market price",
            'points' => 15
        ];
    }
}
    if ($s['verification_status'] === 'Unverified') {
        $score += 20;
        $factors[] = ['text' => 'Seller is not verified', 'points' => 20];
    } elseif ($s['verification_status'] === 'Pending') {
        $score += 15;
        $factors[] = ['text' => 'Seller verification is still pending', 'points' => 15];
    }

    $count = count(product_reviews($product_id));
    $avg = avg_rating($product_id);
    if ($count > 0 && $avg < 3) {
        $score += 15;
        $factors[] = ['text' => 'Low average rating (' . number_format($avg, 1) . ' / 5)', 'points' => 15];
    }
    if ($count < 3) {
        $score += 10;
        $factors[] = ['text' => 'Only ' . $count . ' review(s), so there is little evidence', 'points' => 10];
    }

    $n_complaints = count(product_complaints($product_id));
    if ($n_complaints >= 2) {
        $score += 20;
        $factors[] = ['text' => $n_complaints . ' complaints reported for this product', 'points' => 20];
    } elseif ($n_complaints == 1) {
        $score += 10;
        $factors[] = ['text' => '1 complaint reported for this product', 'points' => 10];
    }

    if ($p['image_count'] < 2) {
        $score += 10;
        $factors[] = ['text' => 'Fewer than 2 product images (' . $p['image_count'] . ')', 'points' => 10];
    }

    $rel = seller_reliability($p['seller_id']);
    if ($rel['score'] < 50) {
        $score += 10;
        $factors[] = ['text' => 'Seller reliability score is low (' . $rel['score'] . ' / 100)', 'points' => 10];
    }

    $score = min(100, $score);
    $level = $score >= 60 ? 'High' : ($score >= 30 ? 'Medium' : 'Low');

    return $cache[$product_id] = ['score' => $score, 'level' => $level, 'factors' => $factors];
}

/* ---------------- Badges ---------------- */

function risk_class($level)
{
    return ['Low' => 'success', 'Medium' => 'warning', 'High' => 'danger'][$level] ?? 'secondary';
}

function risk_badge($level)
{
    $icon = ['Low' => 'fa-shield-halved', 'Medium' => 'fa-triangle-exclamation', 'High' => 'fa-circle-exclamation'][$level];
    return '<span class="badge risk-badge bg-' . risk_class($level) . '"><i class="fa-solid ' . $icon . ' me-1"></i>' . h($level) . ' risk</span>';
}

function trust_class($level)
{
    return ['High' => 'success', 'Moderate' => 'warning', 'Low' => 'danger'][$level] ?? 'secondary';
}

function trust_badge($rel)
{
    return '<span class="badge bg-' . trust_class($rel['level']) . '">' . h($rel['label']) . ' &middot; ' . $rel['score'] . '/100</span>';
}

function verify_badge($status)
{
    $map = ['Verified' => ['success', 'fa-circle-check'], 'Pending' => ['warning', 'fa-clock'], 'Unverified' => ['danger', 'fa-circle-xmark']];
    [$cls, $icon] = $map[$status];
    return '<span class="badge text-bg-' . $cls . ' bg-opacity-75"><i class="fa-solid ' . $icon . ' me-1"></i>' . h($status) . '</span>';
}

function status_badge($status)
{
    $map = [
        'Open' => 'danger', 'Investigating' => 'warning', 'Resolved' => 'success',
        'Delivered' => 'success', 'Shipped' => 'info', 'Processing' => 'primary', 'Cancelled' => 'secondary',
        'Active' => 'success', 'Flagged' => 'danger', 'Under review' => 'warning', 'Warned' => 'warning', 'Suspended' => 'dark',
    ];
    return '<span class="badge bg-' . ($map[$status] ?? 'secondary') . '">' . h($status) . '</span>';
}

/* ---------------- KPIs from the report (Table 2) ---------------- */

function kpi_product_completeness()
{
    global $products;
    $required = ['product_name', 'brand', 'description', 'price', 'stock_quantity', 'category_id'];
    $done = 0;
    $total = 0;
    foreach ($products as $p) {
        foreach ($required as $f) {
            $total++;
            if (!empty($p[$f])) {
                $done++;
            }
        }
        $total++;
        if ($p['image_count'] >= 2) {
            $done++;
        }
        $total++;
        if (strlen($p['description']) >= 40) {
            $done++;
        }
    }
    return round($done / $total * 100);
}

function kpi_seller_completeness()
{
    global $sellers;
    $done = 0;
    $total = 0;
    foreach ($sellers as $s) {
        foreach (['store_name', 'store_description', 'joined_date'] as $f) {
            $total++;
            if (!empty($s[$f])) {
                $done++;
            }
        }
        $total += 2;
        if ($s['city'] !== 'Unknown') {
            $done++;
        }
        if ($s['verification_status'] === 'Verified') {
            $done++;
        }
    }
    return round($done / $total * 100);
}
