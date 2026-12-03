<?php

if (!defined('REFERENCE_DATE')) {
    define('REFERENCE_DATE', date('Y-m-d'));
}

if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

define('SITE_NAME', 'TrustCart');
define('SITE_TAGLINE', 'Counterfeit risk & seller reliability assessment');

/* Escape output for HTML */
function h($value)
{
    return htmlspecialchars((string) $value, ENT_QUOTES, 'UTF-8');
}

/* Currently logged-in role: guest, customer, seller or admin */
function current_role()
{
    return $_SESSION['role'] ?? 'guest';
}

function current_user_name()
{
    return current_role() === 'admin' ? 'Admin' : ($_SESSION['name'] ?? 'Guest');
}

/* Redirect to login if the visitor does not have the required role */
function require_role($role)
{
    if (current_role() !== $role) {
        $_SESSION['flash'] = 'Please log in as ' . $role . ' to view that page.';
        header('Location: login.php');
        exit;
    }
}

/* One-time message shown after a redirect */
function take_flash()
{
    $msg = $_SESSION['flash'] ?? null;
    unset($_SESSION['flash']);
    return $msg;
}

function dashboard_link()
{
    switch (current_role()) {
        case 'admin':
            return 'admin_dashboard.php';
        case 'seller':
            return 'seller_dashboard.php';
        case 'customer':
            return 'customer_dashboard.php';
        default:
            return 'login.php';
    }
}
