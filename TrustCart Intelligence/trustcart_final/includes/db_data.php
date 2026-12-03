
<?php
// TrustCart - Load marketplace data from MySQL

require_once __DIR__ . '/db_connect.php';

// 1. Load products with image counts
$productRows = $conn->query("
    SELECT
        p.*,
        COUNT(pi.image_id) AS image_count,
        (SELECT im.image_url FROM product_image im WHERE im.product_id = p.product_id ORDER BY im.is_primary DESC, im.image_id ASC LIMIT 1) AS primary_image_url
    FROM product p
    LEFT JOIN product_image pi
        ON p.product_id = pi.product_id
    GROUP BY p.product_id
    ORDER BY p.product_id
")->fetch_all(MYSQLI_ASSOC);

// Index products by product_id
$products = [];

foreach ($productRows as $product) {
    $products[$product['product_id']] = $product;
}

// 2. Load categories, indexed by category_id
$categoryRows = $conn->query("
    SELECT *
    FROM category
    ORDER BY category_id
")->fetch_all(MYSQLI_ASSOC);

$categories = [];

foreach ($categoryRows as $category) {
    $categories[$category['category_id']] = $category;
}

// 3. Load reviews
$reviews = $conn->query("
    SELECT *
    FROM review
    ORDER BY review_id
")->fetch_all(MYSQLI_ASSOC);

// 4. Load complaints
$complaints = $conn->query("
    SELECT *
    FROM complaint
    ORDER BY complaint_id
")->fetch_all(MYSQLI_ASSOC);

// 5. Load sellers and their order statistics
$sellerRows = $conn->query("
    SELECT
        s.*,
        s.user_id AS seller_id,
        s.business_city AS city,
        COALESCE(st.orders_total, 0) AS orders_total,
        COALESCE(st.orders_fulfilled, 0) AS orders_fulfilled
    FROM seller s
    LEFT JOIN (SELECT p.seller_id, COUNT(*) AS orders_total, SUM(oi.status = 'shipped') AS orders_fulfilled FROM order_item oi JOIN product p ON p.product_id = oi.product_id GROUP BY p.seller_id) st
        ON s.user_id = st.seller_id
    ORDER BY s.user_id
")->fetch_all(MYSQLI_ASSOC);

// Index sellers by seller_id
$sellers = [];

foreach ($sellerRows as $seller) {
    $sellers[$seller['seller_id']] = $seller;
}

// 6. Load users, indexed by user_id
$userRows = $conn->query("
    SELECT u.*, COALESCE(c.shipping_city, s.business_city, '') AS city
    FROM users u LEFT JOIN customer c ON c.user_id=u.user_id LEFT JOIN seller s ON s.user_id=u.user_id
    ORDER BY u.user_id
")->fetch_all(MYSQLI_ASSOC);

$users = [];

foreach ($userRows as $user) {
    $users[$user['user_id']] = $user;
}

// 7. Load orders and their items
$orderRows = $conn->query("
    SELECT *
    FROM customer_order
    ORDER BY order_id
")->fetch_all(MYSQLI_ASSOC);

$orders = [];

foreach ($orderRows as $order) {
    $order['items'] = [];
    $orders[$order['order_id']] = $order;
}

$orderItemRows = $conn->query("
    SELECT *
    FROM order_item
    ORDER BY order_item_id
")->fetch_all(MYSQLI_ASSOC);

foreach ($orderItemRows as $item) {
    $orderId = $item['order_id'];

    if (isset($orders[$orderId])) {
        $orders[$orderId]['items'][] = [
            $item['product_id'],
            $item['quantity'],
            $item['unit_price'],
            $item['status'],
            $item['order_item_id']
        ];
    }
}

// Temporary empty saved-items array
// Until we connect the saved-items feature to MySQL.
$saved_items = $conn->query('SELECT * FROM saved_item')->fetch_all(MYSQLI_ASSOC);

