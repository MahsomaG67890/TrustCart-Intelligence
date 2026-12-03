<?php
$pageTitle='Trust Evidence Explorer'; $activePage='explorer'; require 'includes/header.php';
$sort=$_GET['sort']??'risk'; $items=array_values($products);
usort($items, function($a,$b) use($sort){
 if($sort==='trust')return seller_reliability($b['seller_id'])['score'] <=> seller_reliability($a['seller_id'])['score'];
 return product_risk($b['product_id'])['score'] <=> product_risk($a['product_id'])['score'];
});
$items=array_slice($items,0,12);
?>
<div class="container py-5">
 <span class="tc-pill">TrustCart research feature</span>
 <h1 class="fw-bold mt-3">Trust Evidence Explorer</h1>
 <p class="text-muted">Explore the reasons behind each product risk estimate alongside seller reliability. Risk is an indicator, not proof of counterfeiting.</p>
 <form method="get" class="d-flex gap-2 align-items-end mb-4">
  <div><label class="form-label" for="sort">Explore by</label><select id="sort" name="sort" class="form-select"><option value="risk" <?= $sort==='risk'?'selected':'' ?>>Highest product risk</option><option value="trust" <?= $sort==='trust'?'selected':'' ?>>Highest seller reliability</option></select></div>
  <button class="btn btn-primary">Apply</button>
 </form>
 <div class="row g-3">
 <?php foreach($items as $p): $r=product_risk($p['product_id']);$s=seller_of($p);$t=seller_reliability($s['seller_id']); ?>
 <div class="col-md-6 col-xl-4"><article class="tc-feature h-100">
  <div class="small text-muted mb-2"><?= h($s['store_name']) ?></div>
  <h5 class="fw-bold"><a href="product.php?id=<?= (int)$p['product_id'] ?>"><?= h($p['product_name']) ?></a></h5>
  <div class="d-flex gap-2 flex-wrap mb-3"><?= risk_badge($r['level']) ?> <?= trust_badge($t) ?></div>
  <div class="small mb-2"><strong>Product risk:</strong> <?= (int)$r['score'] ?>/100 &middot; <strong>Seller reliability:</strong> <?= (int)$t['score'] ?>/100</div>
  <div class="small fw-semibold mb-1">Evidence behind the score</div>
  <ul class="small text-muted ps-3 mb-3"><?php if($r['factors']):foreach(array_slice($r['factors'],0,3) as $f): ?><li><?= h($f['text']) ?></li><?php endforeach;else: ?><li>No rule-based warning signs in available records</li><?php endif; ?></ul>
  <a class="btn btn-outline-primary btn-sm" href="product.php?id=<?= (int)$p['product_id'] ?>">View full evidence</a>
 </article></div>
 <?php endforeach; ?>
 </div>
</div>
<?php require 'includes/footer.php'; ?>
