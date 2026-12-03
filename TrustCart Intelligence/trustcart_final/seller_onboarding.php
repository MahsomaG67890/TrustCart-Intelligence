<?php
require_once 'includes/config.php'; require_role('seller');
$pageTitle='Seller Profile Checklist';$activePage='seller';require 'includes/header.php';
$s=$sellers[$_SESSION['seller_id']]??null;
?>
<div class="container py-5" style="max-width:900px">
 <span class="tc-pill">Seller quality guide</span><h1 class="fw-bold mt-3">Build a transparent seller profile</h1>
 <p class="text-muted">Help customers understand your store and its listings. Verification is an administrative review status, not a guarantee of authenticity.</p>
 <div class="row g-3">
  <div class="col-md-7"><div class="card shadow-soft"><div class="card-body p-4">
   <h5 class="fw-bold mb-3">Your listing readiness checklist</h5>
   <?php foreach(['Use your real store and contact information','Describe model, condition and warranty accurately','Provide clear product and packaging photos','Keep stock and prices up to date','Respond to complaints with supporting evidence','Avoid incentivized or misleading reviews'] as $item): ?>
    <div class="form-check mb-3"><input class="form-check-input" type="checkbox" id="ck<?= md5($item) ?>"><label class="form-check-label" for="ck<?= md5($item) ?>"><?= h($item) ?></label></div>
   <?php endforeach; ?>
   <p class="small text-muted">This checklist is a local planning aid; checking boxes does not update the database or seller score.</p>
  </div></div></div>
  <div class="col-md-5"><div class="card shadow-soft"><div class="card-body p-4">
   <h5 class="fw-bold">Your current profile</h5>
   <p class="mb-1"><strong>Store:</strong> <?= h($s['store_name']??'Not available') ?></p>
   <p><strong>Verification:</strong> <?= h($s['verification_status']??'Unknown') ?></p>
   <a href="seller_product.php" class="btn btn-primary w-100 mb-2">Add a product</a>
   <a href="seller_dashboard.php" class="btn btn-outline-primary w-100">Seller dashboard</a>
  </div></div></div>
 </div>
</div>
<?php require 'includes/footer.php'; ?>
