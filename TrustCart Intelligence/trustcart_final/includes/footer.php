</main>

<footer class="site-footer mt-5">
    <div class="container py-4">
        <div class="row g-4">
            <div class="col-md-5">
                <h6 class="fw-bold"><i class="fa-solid fa-shield-halved text-primary me-1"></i> <?= SITE_NAME ?></h6>
                <p class="small text-muted mb-0">
                    A Database-Driven Multimodal Framework for Counterfeit Product Risk and E-Commerce Seller Reliability Assessment.
                </p>
            </div>
            <div class="col-6 col-md-3">
                <h6 class="fw-bold">Explore</h6>
                <ul class="list-unstyled small mb-0">
                    <li><a href="products.php">Products</a></li>
                    <li><a href="sellers.php">Sellers</a></li>
                    <li><a href="compare.php">Compare</a></li>
                    <li><a href="about.php">How It Works</a></li>
                </ul>
            </div>
            <div class="col-6 col-md-4">
                <h6 class="fw-bold">Important</h6>
                <p class="small text-muted mb-0">
                    Risk and trust scores show <strong>potential</strong> risk based on the available evidence.
                    They are not proof that a product is counterfeit. Olist transaction sample with synthetic listings, accounts and complaints. Prices in BRL. Representative photographs are not original product evidence. Prototype transactions do not collect real payments.
                </p>
            </div>
        </div>
        <hr>
        <p class="small text-muted text-center mb-0">
            &copy; 2026 <?= SITE_NAME ?> &middot; DBMS Project, Group 8 &middot; Demo data only
        </p>
    </div>
</footer>

<!-- Shared confirmation dialog for admin actions -->
<div class="modal fade" id="confirmModal" tabindex="-1" aria-labelledby="confirmTitle" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="confirmTitle">Confirm action</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <p id="confirmText" class="mb-3">Are you sure?</p>
                <label for="confirmNote" class="form-label small fw-semibold">Note for the record (optional)</label>
                <textarea id="confirmNote" class="form-control form-control-sm" rows="2"></textarea>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-light" data-bs-dismiss="modal">Cancel</button>
                <button type="button" class="btn btn-primary" id="confirmOk">Confirm</button>
            </div>
        </div>
    </div>
</div>

<div class="toast-container position-fixed bottom-0 end-0 p-3">
    <div id="demoToast" class="toast align-items-center text-bg-primary border-0" role="alert" aria-live="assertive" aria-atomic="true">
        <div class="d-flex">
            <div class="toast-body" id="demoToastBody">Done.</div>
            <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
        </div>
    </div>
</div>

<script src="assets/js/bootstrap.bundle.min.js"></script>
<script src="assets/js/main.js"></script>
<script src="assets/js/phase2.js" defer></script>
</body>
</html>
