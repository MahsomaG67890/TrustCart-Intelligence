<?php
/* Shared page header and navigation bar.
 * Set $pageTitle and $activePage before including this file. */
require_once __DIR__ . '/config.php';
require_once __DIR__ . '/functions.php';
require_once __DIR__ . '/components.php';

$pageTitle  = $pageTitle ?? 'Home';
$activePage = $activePage ?? '';
$role = current_role();

function nav_active($key)
{
    global $activePage;
    return $activePage === $key ? ' active" aria-current="page' : '';
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><?= h($pageTitle) ?> | <?= SITE_NAME ?></title>
    <link rel="icon" type="image/svg+xml" href="assets/img/favicon.svg">
    <link rel="stylesheet" href="assets/css/bootstrap.min.css">
    <link rel="stylesheet" href="assets/css/fontawesome.min.css">
    <link rel="stylesheet" href="assets/css/solid.min.css">
    <link rel="stylesheet" href="assets/css/style.css">
    <link rel="stylesheet" href="assets/css/phase2.css">
    <link rel="stylesheet" href="assets/css/premium.css">
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-light bg-white border-bottom sticky-top shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold" href="index.php">
            <span class="brand-mark"><i class="fa-solid fa-shield-halved"></i></span> <?= SITE_NAME ?>
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mainNav" aria-controls="mainNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="mainNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item"><a class="nav-link<?= nav_active('home') ?>" href="index.php">Home</a></li>
                <li class="nav-item"><a class="nav-link<?= nav_active('products') ?>" href="products.php">Products</a></li>
                <li class="nav-item"><a class="nav-link<?= nav_active('sellers') ?>" href="sellers.php">Sellers</a></li>
                <li class="nav-item"><a class="nav-link<?= nav_active('compare') ?>" href="compare.php">Compare</a></li>
                <li class="nav-item"><a class="nav-link<?= nav_active('explorer') ?>" href="trust_explorer.php">Trust Explorer</a></li>
                <li class="nav-item"><a class="nav-link<?= nav_active('about') ?>" href="about.php">How It Works</a></li>
                <?php if ($role === 'customer'): ?>
                    <li class="nav-item"><a class="nav-link<?= nav_active('customer') ?>" href="customer_dashboard.php">My Account</a></li>
                <?php elseif ($role === 'seller'): ?>
                    <li class="nav-item"><a class="nav-link<?= nav_active('seller') ?>" href="seller_dashboard.php">Seller Panel</a></li>
                <?php elseif ($role === 'admin'): ?>
                    <li class="nav-item"><a class="nav-link<?= nav_active('admin') ?>" href="admin_dashboard.php">Admin Panel</a></li>
                <?php endif; ?>
            </ul>

            <form class="d-flex d-lg-none d-xl-flex me-xl-3 my-2 my-lg-0 nav-search" action="products.php" method="get" role="search">
                <input class="form-control form-control-sm" type="search" name="q" placeholder="Search products..." aria-label="Search">
            </form>

            <?php if ($role === 'guest'): ?>
                <a href="login.php" class="btn btn-outline-primary btn-sm me-2">Log in</a>
                <a href="register.php" class="btn btn-primary btn-sm">Register</a>
            <?php else: ?>
                <div class="dropdown">
                    <button class="btn btn-light btn-sm dropdown-toggle" type="button" data-bs-toggle="dropdown" aria-expanded="false">
                        <i class="fa-solid fa-circle-user me-1 text-primary"></i><?= h(current_user_name()) ?>
                        <span class="badge bg-primary ms-1 text-capitalize"><?= h($role) ?></span>
                    </button>
                    <ul class="dropdown-menu dropdown-menu-end">
                        <li><a class="dropdown-item" href="<?= dashboard_link() ?>"><i class="fa-solid fa-gauge me-2"></i>Dashboard</a></li>
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item" href="logout.php"><i class="fa-solid fa-right-from-bracket me-2"></i>Log out</a></li>
                    </ul>
                </div>
            <?php endif; ?>
        </div>
    </div>
</nav>

<main>
<?php if ($flash = take_flash()): ?>
    <div class="container mt-3">
        <div class="alert alert-info alert-dismissible fade show" role="alert">
            <?= h($flash) ?>
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    </div>
<?php endif; ?>
