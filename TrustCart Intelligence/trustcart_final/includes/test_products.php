<?php
require_once __DIR__ . '/db_connect.php';

$result = $conn->query("
    SELECT product_id, product_name, price
    FROM product
    ORDER BY product_id
");

echo "<h2>TrustCart Products from MySQL</h2>";

while ($product = $result->fetch_assoc()) {
    echo htmlspecialchars($product['product_name'])
       . " - $" . number_format($product['price'], 2)
       . "<br>";
}
?>