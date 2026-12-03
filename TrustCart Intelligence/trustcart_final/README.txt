TrustCart - Front End (Phase 1)
DBMS Project - Group 8
"A Database-Driven Multimodal Framework for Counterfeit Product Risk
 and E-Commerce Seller Reliability Assessment"

HOW TO RUN (XAMPP)
1. Copy the "trustcart" folder into C:\xampp\htdocs\
2. Start Apache in the XAMPP Control Panel (MySQL is not needed in Phase 1).
3. Open http://localhost/trustcart/ in your browser.

Everything (Bootstrap, icons, fonts) is included in the assets folder,
so the site works without an internet connection.

DEMO LOGIN
On the Log in page, use the "Quick demo login" buttons, or choose a role
and type any email address and password:
  - Customer: Ahmad Rahimi
  - Seller:   Daniel Brooks (TechHub Store)
  - Admin:    Admin Team

PAGES
Public
  index.php            Home page, risk overview, low-risk and high-risk products
  products.php         Search, filter (category, risk, price, verified) and sort  (P4)
  compare.php          Compare up to 3 products side by side                       (P4)
  product.php?id=      Product details, risk score with reasons, evidence, reviews (P5, P6)
  sellers.php          All sellers with reliability scores                         (P7)
  seller.php?id=       Seller profile, reliability score with reasons              (P7)
  about.php            How it works: scoring rules and business process mapping
  login.php / register.php / logout.php                                             (P1, P2)
Customer
  customer_dashboard.php   Orders, saved items, complaints, profile
  complaint.php            Report a problem                                         (P8)
Seller
  seller_dashboard.php     Own products, reliability score, reviews, complaints     (P3)
  seller_product.php       Add / edit a product (standardized product record)       (P3)
Administrator
  admin_dashboard.php      Statistics, KPIs, risk distribution
  admin_flagged.php        Flagged products and sellers with actions
  admin_complaints.php     Complaint management with status filter                  (P8)
  admin_assessments.php    PRODUCT_RISK_ASSESSMENT and SELLER_RELIABILITY records
  admin_users.php          Users and seller verification                            (P2)

FOLDER STRUCTURE
  assets/css, assets/js, assets/webfonts, assets/img   Styles, scripts, icons
  includes/config.php       Session and helper functions
  includes/data.php         PLACEHOLDER DATA (one array per database table)
  includes/functions.php    Look-ups and the explainable scoring rules
  includes/components.php   Reusable HTML parts (product card, score ring...)
  includes/header.php, footer.php   Shared layout and navigation
  includes/db_connect.php   MySQL connection, prepared for Phase 2 (not used yet)

PHASE 2 (DATABASE CONNECTION)
- Create the "trustcart" database and import the SQL file.
- Include db_connect.php and replace the arrays in data.php with SELECT queries.
- Forms (register, complaint, add product, review, admin actions) currently
  validate input and show a confirmation; they will INSERT/UPDATE in Phase 2.
- Note: the price rule compares each product with a typical market price
  (market_price in data.php). Add this as a column or reference table in the schema.

All names, stores and data are fictional and for demonstration only.
