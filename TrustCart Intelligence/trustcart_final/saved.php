<?php
require 'includes/customer_actions.php'; require 'includes/db_connect.php';
if ($_SERVER['REQUEST_METHOD']!=='POST') {http_response_code(405);exit;}
customer_post(); $uid=(int)$_SESSION['user_id']; $pid=(int)($_POST['product']??0); $action=$_POST['action']??'';
if ($action==='save') $q=$conn->prepare('INSERT INTO saved_item(user_id,product_id) SELECT ?,product_id FROM product WHERE product_id=? ON DUPLICATE KEY UPDATE saved_date=saved_date');
elseif ($action==='remove') $q=$conn->prepare('DELETE FROM saved_item WHERE user_id=? AND product_id=?'); else {http_response_code(400);exit;}
$q->bind_param('ii',$uid,$pid);$q->execute();header('Location: customer_dashboard.php');exit;
