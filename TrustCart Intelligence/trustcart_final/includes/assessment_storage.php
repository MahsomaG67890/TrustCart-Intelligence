<?php
require_once __DIR__.'/config.php';
require_role('admin');
require_once __DIR__.'/functions.php';
$_SESSION['assessment_csrf'] ??= bin2hex(random_bytes(32));
if ($_SERVER['REQUEST_METHOD']==='POST') {
    $token=$_POST['csrf']??'';
    if (!is_string($token)||!hash_equals($_SESSION['assessment_csrf'],$token)) {http_response_code(403);exit('Invalid request');}
    $conn->begin_transaction();
    try {
        $q=$conn->prepare('INSERT INTO product_risk_assessment(product_id,risk_score,risk_level,explanation) VALUES (?,?,?,?)');
        foreach ($products as $id=>$p) {
            $r=product_risk($id); $score=$r['score']; $level=$r['level']; $why=json_encode($r['factors'],JSON_UNESCAPED_UNICODE|JSON_THROW_ON_ERROR);
            $q->bind_param('idss',$id,$score,$level,$why); $q->execute();
        }
        $q=$conn->prepare('INSERT INTO seller_reliability(seller_id,reliability_score,reliability_level,explanation) VALUES (?,?,?,?)');
        foreach ($sellers as $id=>$s) {
            $r=seller_reliability($id); $score=$r['score']; $level=$r['level']; $why=json_encode($r,JSON_UNESCAPED_UNICODE|JSON_THROW_ON_ERROR);
            $q->bind_param('idss',$id,$score,$level,$why); $q->execute();
        }
        $conn->commit(); $_SESSION['flash']='Saved '.count($products).' product and '.count($sellers).' seller assessment snapshots.';
    } catch(Throwable $e) { $conn->rollback(); error_log($e->getMessage()); $_SESSION['flash']='Assessment storage failed; no partial batch saved.'; }
    header('Location: admin_assessments.php');exit;
}
$storedProducts=array_column($conn->query('SELECT a.* FROM product_risk_assessment a JOIN (SELECT product_id,MAX(assessment_id) AS id FROM product_risk_assessment GROUP BY product_id) b ON a.assessment_id=b.id')->fetch_all(MYSQLI_ASSOC),null,'product_id');
$storedSellers=array_column($conn->query('SELECT a.* FROM seller_reliability a JOIN (SELECT seller_id,MAX(reliability_id) AS id FROM seller_reliability GROUP BY seller_id) b ON a.reliability_id=b.id')->fetch_all(MYSQLI_ASSOC),null,'seller_id');
