# TrustCart — Integrated Phase 2 UI prototype

This ZIP contains the complete original TrustCart project plus integrated frontend enhancements.

## Run locally
1. Extract `trustcart` into `C:\xampp\htdocs\`.
2. Start Apache in XAMPP.
3. Visit `http://localhost/trustcart/`.
4. Try `trust_explorer.php` and seller `seller_onboarding.php`.

## Included improvements
- Trust Evidence Explorer with product risk and seller reliability evidence.
- Seller onboarding checklist, accessible from the seller dashboard.
- Updated global styling, focus indicators, and responsive controls.
- Homepage and navigation links to Trust Explorer.
- Prominent prototype disclaimer to distinguish sample scoring from real verification.
- Original existing registration, login, product listing, reviews, complaints, customer, seller, and admin interfaces retained.

## Important limitations
This is an integrated, runnable PHP **demo frontend**, not a completed MySQL application. Original `includes/data.php` arrays still provide sample records. Registration, login, review, complaint, product editing and admin actions do not persist in a real database. Demo authentication is not secure. Do not deploy publicly.

## Phase 2 next steps
After your teammate finalizes the ERD/schema, create the MySQL tables; replace arrays with PDO prepared queries; add password hashing/verification, CSRF tokens, authorization, upload validation and persistent CRUD. Recalculate/store assessments on relevant changes.

## Chapter 5.6 inputs to screenshot
Registration (`register.php`), Login (`login.php`), Product listing (`seller_product.php`), Review (`product.php`), Complaint (`complaint.php`), Product filter (`products.php`), Compare (`compare.php`), and Admin complaint controls (`admin_complaints.php`). For each, write Purpose, Functionality, Challenges.
