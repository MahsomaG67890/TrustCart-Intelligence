
<?php
require_once 'includes/config.php';
require_role('admin');

$pageTitle = 'Data Analytics';
$activePage = 'admin';

require 'includes/header.php';

// Year filter
$year = filter_input(INPUT_GET, 'year', FILTER_VALIDATE_INT) ?: 0;

$matches = fn($d) =>
    !$year || (int)substr((string)$d, 0, 4) === $year;

// Initialize chart data
$months = [];
$listings = [];
$sales = [];

$statuses = [
    'placed' => 0,
    'shipped' => 0,
    'canceled' => 0
];

$units = $statuses;
$growth = [];

$risks = [
    'Low' => 0,
    'Medium' => 0,
    'High' => 0
];

$reliability = [];

// Initialize categories
foreach ($categories as $c) {
    $listings[$c['category_name']] = 0;
    $sales[$c['category_name']] = 0;
}

// 1. Monthly complaints
foreach ($complaints as $c) {
    if ($matches($c['submitted_date'])) {
        $m = substr($c['submitted_date'], 0, 7);
        $months[$m] = ($months[$m] ?? 0) + 1;
    }
}

// 2. Product categories and risk levels
foreach ($products as $p) {
    if ($matches($p['listing_date'])) {
        $category = category_of($p)['category_name'];
        $listings[$category]++;
    }

    $k = product_risk($p['product_id'])['level'];
    $risks[$k] = ($risks[$k] ?? 0) + 1;
}

// 3. Order item statuses and ordered units
foreach ($orders as $o) {
    if (!$matches($o['order_date'])) {
        continue;
    }

    foreach ($o['items'] as $i) {
        $status = $i[3];
        $quantity = (int)$i[1];

        $statuses[$status] = ($statuses[$status] ?? 0) + 1;
        $units[$status] = ($units[$status] ?? 0) + $quantity;

        if ($status !== 'canceled' && isset($products[$i[0]])) {
            $category = category_of(
                $products[$i[0]]
            )['category_name'];

            $sales[$category] += $quantity;
        }
    }
}

// 4. Customer and seller growth
foreach ($users as $u) {
    if (
        in_array($u['role'], ['customer', 'seller'], true)
        && $matches($u['registered_date'])
    ) {
        $m = substr($u['registered_date'], 0, 7);
        $role = $u['role'];

        $growth[$m][$role] =
            ($growth[$m][$role] ?? 0) + 1;
    }
}

// Include all months when a year is selected
if ($year) {
    for ($i = 1; $i <= 12; $i++) {
        $m = sprintf('%04d-%02d', $year, $i);

        $months[$m] = $months[$m] ?? 0;
        $growth[$m] = $growth[$m] ?? [];
    }
}

ksort($months);
ksort($growth);

$customers = [];
$vendors = [];

$a = 0;
$b = 0;

foreach ($growth as $m => $g) {
    $a += $g['customer'] ?? 0;
    $b += $g['seller'] ?? 0;

    $customers[$m] = $a;
    $vendors[$m] = $b;
}

// 5. Seller reliability
foreach ($sellers as $s) {
    $name = $s['store_name'] . ' #' . $s['seller_id'];

    $reliability[$name] =
        seller_reliability($s['seller_id'])['score'];
}

arsort($reliability);

// Chart rendering function
function chart($title, $series, $note, $type = 'bar', $fixed = 0)
{
    // Muted, chart-specific colors; data calculations remain unchanged.
    $colors = match ($title) {
        'Monthly complaints' => ['#6366f1'],
        'Products by category' => ['#2563eb', '#0d9488'],
        'Order item status' => ['#d97706', '#0d9488', '#dc2626'],
        'Account growth' => ['#2563eb', '#8b5cf6'],
        'Seller reliability' => ['#1e3a5f'],
        default => ['#2563eb', '#059669', '#b45309']
    };
    $riskColors = ['Low' => '#059669', 'Medium' => '#d97706', 'High' => '#dc2626'];
    $isRisk = $title === 'Product risk';

    $firstSeries = reset($series);
    $labels = array_keys($firstSeries);

    // PHP 8 compatibility fix:
    // Remove associative keys before unpacking arrays.
    $values = array_merge(
        ...array_values(array_map('array_values', $series))
    );

    $max = max(1, $fixed, ...$values);
    $n = count($labels);
    $total = array_sum($firstSeries);
?>

<section class="card p-4 h-100 tc-chart-card">

    <h3><?= h($title) ?></h3>

    <p class="text-muted">
        <?= h($note) ?>
    </p>

    <?php if (!$n || (!$total && $type === 'donut')): ?>

        <p class="py-5 text-center text-muted">
            No records in this period.
        </p>

    <?php elseif ($type === 'donut'): ?>

        <!-- Donut chart -->
        <svg class="tc-chart"
             viewBox="0 0 320 180"
             role="img"
             aria-label="Order item status distribution">

            <circle cx="160"
                    cy="86"
                    r="60"
                    fill="none"
                    stroke="#e5e7eb"
                    stroke-width="24"/>

            <?php
            $offset = 0;
            $j = 0;

            foreach ($firstSeries as $v):
                $len = 377 * $v / $total;
            ?>

                <circle cx="160"
                        cy="86"
                        r="60"
                        fill="none"
                        stroke="<?= $colors[$j++ % count($colors)] ?>"
                        stroke-width="24"
                        stroke-dasharray="<?= $len ?> <?= 377 - $len ?>"
                        stroke-dashoffset="<?= -$offset ?>"
                        transform="rotate(-90 160 86)"/>

                <?php $offset += $len; ?>

            <?php endforeach; ?>

            <text x="160"
                  y="84"
                  text-anchor="middle"
                  style="font-size:25px;font-weight:700">
                <?= $total ?>
            </text>

            <text x="160" y="101" text-anchor="middle">
                item rows
            </text>

        </svg>

        <div class="tc-chart-legend">

            <?php
            $j = 0;
            foreach ($firstSeries as $k => $v):
            ?>

                <span>
                    <i class="tc-dot"
                       style="background:<?= $colors[$j++ % count($colors)] ?>">
                    </i>

                    <?= h($k) ?>: <?= h($v) ?>
                </span>

            <?php endforeach; ?>

        </div>

    <?php elseif ($type === 'horizontal'): ?>

        <!-- Horizontal bar chart -->
        <div class="tc-chart-scroll">

            <?php foreach ($firstSeries as $k => $v): ?>

                <div class="small mb-2">

                    <div class="d-flex justify-content-between gap-2">
                        <span><?= h($k) ?></span>
                        <strong><?= h($v) ?></strong>
                    </div>

                    <div class="progress" style="height:8px">

                        <div class="progress-bar"
                             style="width:<?= 100 * $v / $max ?>%; background-color:<?= $colors[0] ?> !important;">
                        </div>

                    </div>

                </div>

            <?php endforeach; ?>

        </div>

    <?php else: ?>

        <!-- Vertical bar and line charts -->

        <?php $step = 320 / max(1, $n); ?>

        <svg class="tc-chart"
             viewBox="0 0 370 230"
             role="img"
             aria-label="<?= h($title) ?>">

            <?php
            for ($j = 0; $j <= 4; $j++):
                $y = 175 - 150 * $j / 4;
            ?>

                <line class="gridline"
                      x1="38"
                      x2="358"
                      y1="<?= $y ?>"
                      y2="<?= $y ?>"/>

                <text x="33"
                      y="<?= $y + 4 ?>"
                      text-anchor="end">

                    <?= round($max * $j / 4, 1) ?>

                </text>

            <?php endfor; ?>

            <?php
            $j = 0;

            foreach ($series as $name => $data):

                $points = [];

                foreach ($labels as $i => $k):

                    $x = 38 + ($i + 0.5) * $step;
                    $v = $data[$k] ?? 0;
                    $y = 175 - 150 * $v / $max;

                    $points[] = "$x,$y";

                    if ($type === 'bar'):

                        $w = min(
                            28,
                            $step * 0.75 / count($series)
                        );
            ?>

                        <rect
                            x="<?= $x - $w * count($series) / 2 + $j * $w ?>"
                            y="<?= $y ?>"
                            width="<?= max(0.5, $w - 1) ?>"
                            height="<?= 175 - $y ?>"
                            rx="2"
                            fill="<?= $isRisk ? ($riskColors[$k] ?? $colors[0]) : $colors[$j % count($colors)] ?>">

                            <title><?= h($k . ': ' . $v) ?></title>

                        </rect>

                    <?php else: ?>

                        <circle cx="<?= $x ?>"
                                cy="<?= $y ?>"
                                r="2.5"
                                fill="<?= $colors[$j % count($colors)] ?>">

                            <title><?= h($k . ': ' . $v) ?></title>

                        </circle>

                    <?php endif; ?>

                <?php endforeach; ?>

                <?php if ($type === 'line'): ?>

                    <polyline
                        points="<?= h(implode(' ', $points)) ?>"
                        fill="none"
                        stroke="<?= $colors[$j % count($colors)] ?>"
                        stroke-width="2.5"/>

                <?php endif; ?>

                <?php $j++; ?>

            <?php endforeach; ?>

            <?php
            foreach ($labels as $i => $k):

                if ($i % max(1, (int)ceil($n / 6)) === 0):

                    $x = 38 + ($i + 0.5) * $step;
            ?>

                    <text
                        transform="translate(<?= $x ?> 185) rotate(40)"
                        text-anchor="start">

                        <?= h(strlen($k) > 12
                            ? substr($k, 0, 11) . '…'
                            : $k) ?>

                    </text>

                <?php endif; ?>

            <?php endforeach; ?>

        </svg>

        <div class="tc-chart-legend">

            <?php
            $j = 0;

            $legend = $isRisk ? $firstSeries : $series;
            foreach ($legend as $name => $data):
            ?>

                <span>
                    <i class="tc-dot"
                       style="background:<?= $isRisk ? ($riskColors[$name] ?? $colors[0]) : $colors[$j++ % count($colors)] ?>">
                    </i>

                    <?= h($name) ?>
                </span>

            <?php endforeach; ?>

        </div>

    <?php endif; ?>

    <!-- Exact chart values -->
    <details class="mt-3">

        <summary>View exact values</summary>

        <div class="tc-chart-data">

            <table class="table">

                <thead>
                    <tr>
                        <th>Group</th>

                        <?php foreach ($series as $name => $data): ?>

                            <th><?= h($name) ?></th>

                        <?php endforeach; ?>

                    </tr>
                </thead>

                <tbody>

                    <?php foreach ($labels as $k): ?>

                        <tr>

                            <td><?= h($k) ?></td>

                            <?php foreach ($series as $data): ?>

                                <td><?= h($data[$k] ?? 0) ?></td>

                            <?php endforeach; ?>

                        </tr>

                    <?php endforeach; ?>

                </tbody>

            </table>

        </div>

    </details>

</section>

<?php
}
?>

<!-- Analytics page layout -->

<div class="container py-5">

    <div class="row g-4">

        <aside class="col-lg-3">
            <?= admin_menu('analytics') ?>
        </aside>

        <div class="col-lg-9">

            <div class="tc-kicker">
                Research workspace / Analytics
            </div>

            <h1 class="display-5 fw-bold">
                Data analytics.
            </h1>

            <p class="text-muted">
                Database-driven evidence. Historical Olist records
                and synthetic demonstration attributes.
            </p>

            <!-- Year filter -->

            <form class="tc-filter d-flex flex-wrap align-items-center gap-2 mb-4"
                  method="get">

                <label for="year">Year (0 = all)</label>

                <input class="form-control w-auto"
                       type="number"
                       id="year"
                       name="year"
                       min="0"
                       max="2100"
                       value="<?= h($year) ?>">

                <button class="btn btn-primary">
                    Apply
                </button>

                <a class="btn btn-outline-primary"
                   href="admin_analytics.php">
                    Reset
                </a>

            </form>

            <!-- Summary cards -->

            <div class="row g-3 mb-4">

                <?php
                $summary = [
                    'Complaints' => array_sum($months),
                    'Order item rows' => array_sum($statuses),
                    'Canceled units' => $units['canceled']
                ];

                foreach ($summary as $k => $v):
                ?>

                    <div class="col-sm-4">

                        <div class="card p-3">

                            <span class="small text-muted">
                                <?= h($k) ?>
                            </span>

                            <div class="tc-kpi">
                                <?= h($v) ?>
                            </div>

                        </div>

                    </div>

                <?php endforeach; ?>

            </div>

            <!-- Six dynamic charts -->

            <div class="row g-3">

                <?php

                $charts = [

                    [
                        'Monthly complaints',
                        ['Complaints' => $months],
                        'Submitted month; includes synthetic cases.',
                        'bar',
                        0
                    ],

                    [
                        'Products by category',
                        [
                            'Listings' => $listings,
                            'Non-canceled units' => $sales
                        ],
                        'Listings by listing year (proxy for imports); units by order year.',
                        'bar',
                        0
                    ],

                    [
                        'Order item status',
                        ['Items' => $statuses],
                        'Item rows by order year, not delivery events.',
                        'donut',
                        0
                    ],

                    [
                        'Account growth',
                        [
                            'Customers' => $customers,
                            'Sellers' => $vendors
                        ],
                        'Cumulative within selected period; imported registration dates are proxies.',
                        'line',
                        0
                    ],

                    [
                        'Product risk',
                        ['Products' => $risks],
                        'Current rule-based scores, all years. Not confirmed counterfeits.',
                        'bar',
                        0
                    ],

                    [
                        'Seller reliability',
                        ['Score' => $reliability],
                        'Current rule-based scores, all years; all sellers shown.',
                        'horizontal',
                        100
                    ]

                ];

                foreach ($charts as [$t, $d, $n, $type, $max]):
                ?>

                    <div class="col-xl-6">

                        <?php chart($t, $d, $n, $type, $max); ?>

                    </div>

                <?php endforeach; ?>

            </div>

        </div>

    </div>

</div>

<?php require 'includes/footer.php'; ?>
