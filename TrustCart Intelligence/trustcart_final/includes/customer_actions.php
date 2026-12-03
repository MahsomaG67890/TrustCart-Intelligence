<?php
require_once __DIR__.'/config.php';
function customer_token(){return $_SESSION['customer_csrf'] ??= bin2hex(random_bytes(32));}
function customer_post(){require_role('customer'); if (!is_string($_POST['csrf']??null)||!hash_equals(customer_token(),$_POST['csrf'])) {http_response_code(403);exit('Invalid request');}}
function saved_form($id,$action){return '<form method="post" action="saved.php"><input type="hidden" name="csrf" value="'.h(customer_token()).'"><input type="hidden" name="product" value="'.(int)$id.'"><button class="btn btn-outline-primary" name="action" value="'.h($action).'">'.($action==='save'?'Save product':'Remove saved product').'</button></form>';}
