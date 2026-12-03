<?php
require_once 'includes/config.php';

$_SESSION = [];
session_destroy();

session_start();
$_SESSION['flash'] = 'You have been logged out.';
header('Location: index.php');
exit;
