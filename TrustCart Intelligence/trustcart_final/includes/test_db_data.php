
<?php
require_once __DIR__ . '/db_data.php';

echo "<h2>TrustCart MySQL Data Test</h2>";

echo "Products: " . count($products) . "<br>";
echo "Categories: " . count($categories) . "<br>";
echo "Sellers: " . count($sellers) . "<br>";
echo "Reviews: " . count($reviews) . "<br>";
echo "Complaints: " . count($complaints) . "<br>";
?>
