<?php
define('REFERENCE_DATE', '2026-11-08');

/* ---------- USER ---------- */
$users = [
    1  => ['user_id' => 1,  'first_name' => 'Ahmad',  'last_name' => 'Rahimi',   'email' => 'ahmad.rahimi@example.com',  'role' => 'customer', 'city' => 'Kabul',     'registered_date' => '2025-02-14', 'account_status' => 'Active'],
    2  => ['user_id' => 2,  'first_name' => 'Sara',   'last_name' => 'Karimi',   'email' => 'sara.karimi@example.com',   'role' => 'customer', 'city' => 'Herat',     'registered_date' => '2025-05-03', 'account_status' => 'Active'],
    3  => ['user_id' => 3,  'first_name' => 'John',   'last_name' => 'Miller',   'email' => 'john.miller@example.com',   'role' => 'customer', 'city' => 'Dhaka',     'registered_date' => '2024-11-21', 'account_status' => 'Active'],
    4  => ['user_id' => 4,  'first_name' => 'Ayesha', 'last_name' => 'Khan',     'email' => 'ayesha.khan@example.com',   'role' => 'customer', 'city' => 'Lahore',    'registered_date' => '2026-01-09', 'account_status' => 'Active'],
    5  => ['user_id' => 5,  'first_name' => 'Omid',   'last_name' => 'Hosseini', 'email' => 'omid.hosseini@example.com', 'role' => 'customer', 'city' => 'Mazar',     'registered_date' => '2026-03-30', 'account_status' => 'Active'],
    6  => ['user_id' => 6,  'first_name' => 'Emily',  'last_name' => 'Chen',     'email' => 'emily.chen@example.com',    'role' => 'customer', 'city' => 'Dhaka',     'registered_date' => '2025-08-17', 'account_status' => 'Active'],
    7  => ['user_id' => 7,  'first_name' => 'Daniel', 'last_name' => 'Brooks',   'email' => 'daniel@techhub.example',    'role' => 'seller',   'city' => 'Dhaka',     'registered_date' => '2024-03-10', 'account_status' => 'Active'],
    8  => ['user_id' => 8,  'first_name' => 'Nadia',  'last_name' => 'Rahman',   'email' => 'nadia@byteworld.example',   'role' => 'seller',   'city' => 'Chittagong','registered_date' => '2023-07-28', 'account_status' => 'Active'],
    9  => ['user_id' => 9,  'first_name' => 'Hamid',  'last_name' => 'Azizi',    'email' => 'hamid@campusgear.example',  'role' => 'seller',   'city' => 'Kabul',     'registered_date' => '2025-01-18', 'account_status' => 'Active'],
    10 => ['user_id' => 10, 'first_name' => 'Priya',  'last_name' => 'Das',      'email' => 'priya@datadrive.example',   'role' => 'seller',   'city' => 'Dhaka',     'registered_date' => '2025-06-08', 'account_status' => 'Active'],
    11 => ['user_id' => 11, 'first_name' => 'Kevin',  'last_name' => 'Lee',      'email' => 'sales@quickdeals.example',  'role' => 'seller',   'city' => 'Unknown',   'registered_date' => '2026-09-27', 'account_status' => 'Under review'],
    12 => ['user_id' => 12, 'first_name' => 'Rafi',   'last_name' => 'Ahmed',    'email' => 'info@megasaver.example',    'role' => 'seller',   'city' => 'Unknown',   'registered_date' => '2026-07-14', 'account_status' => 'Warned'],
    13 => ['user_id' => 13, 'first_name' => 'Admin',  'last_name' => 'Team',     'email' => 'admin@trustcart.example',   'role' => 'admin',    'city' => 'Dhaka',     'registered_date' => '2023-01-01', 'account_status' => 'Active'],
];

/* ---------- SELLER ----------
 * orders_total / orders_fulfilled are summarised from CUSTOMER_ORDER
 * (placeholder totals here) and are used for the fulfilment rate. */
$sellers = [
    1 => ['seller_id' => 1, 'user_id' => 7,  'store_name' => 'TechHub Store',         'store_description' => 'Authorised reseller of laptops, storage and accessories.',            'city' => 'Dhaka',      'verification_status' => 'Verified',   'joined_date' => '2024-03-12', 'orders_total' => 420, 'orders_fulfilled' => 412],
    2 => ['seller_id' => 2, 'user_id' => 8,  'store_name' => 'ByteWorld Electronics', 'store_description' => 'PC components, memory and networking gear with official warranty.',  'city' => 'Chittagong', 'verification_status' => 'Verified',   'joined_date' => '2023-08-01', 'orders_total' => 310, 'orders_fulfilled' => 301],
    3 => ['seller_id' => 3, 'user_id' => 9,  'store_name' => 'CampusGear',            'store_description' => 'Student-friendly keyboards, memory and development boards.',          'city' => 'Kabul',      'verification_status' => 'Verified',   'joined_date' => '2025-01-20', 'orders_total' => 150, 'orders_fulfilled' => 141],
    4 => ['seller_id' => 4, 'user_id' => 10, 'store_name' => 'DataDrive Outlet',      'store_description' => 'External drives, SSDs and maker boards at outlet prices.',            'city' => 'Dhaka',      'verification_status' => 'Verified',   'joined_date' => '2025-06-10', 'orders_total' => 90,  'orders_fulfilled' => 80],
    5 => ['seller_id' => 5, 'user_id' => 11, 'store_name' => 'QuickDeals Online',     'store_description' => 'Huge discounts on premium electronics. Limited stock!',                'city' => 'Unknown',    'verification_status' => 'Pending',    'joined_date' => '2026-09-28', 'orders_total' => 38,  'orders_fulfilled' => 27],
    6 => ['seller_id' => 6, 'user_id' => 12, 'store_name' => 'MegaSaver Tech',        'store_description' => 'Cheapest prices on branded accessories.',                               'city' => 'Unknown',    'verification_status' => 'Unverified', 'joined_date' => '2026-07-15', 'orders_total' => 64,  'orders_fulfilled' => 41],
];

/* ---------- CATEGORY ---------- */
$categories = [
    1 => ['category_id' => 1, 'category_name' => 'Laptops',          'icon' => 'fa-laptop',     'description' => 'Notebooks and ultrabooks'],
    2 => ['category_id' => 2, 'category_name' => 'Storage',          'icon' => 'fa-hard-drive', 'description' => 'SSDs, hard drives and flash drives'],
    3 => ['category_id' => 3, 'category_name' => 'Memory',           'icon' => 'fa-memory',     'description' => 'Desktop and laptop RAM'],
    4 => ['category_id' => 4, 'category_name' => 'Peripherals',      'icon' => 'fa-keyboard',   'description' => 'Keyboards, mice and accessories'],
    5 => ['category_id' => 5, 'category_name' => 'Networking',       'icon' => 'fa-wifi',       'description' => 'Routers and network adapters'],
    6 => ['category_id' => 6, 'category_name' => 'Components',       'icon' => 'fa-microchip',  'description' => 'Graphics cards and processors'],
    7 => ['category_id' => 7, 'category_name' => 'Chargers & Power', 'icon' => 'fa-plug',       'description' => 'Adapters, chargers and power banks'],
    8 => ['category_id' => 8, 'category_name' => 'Dev Boards',       'icon' => 'fa-robot',      'description' => 'Raspberry Pi, Arduino and kits'],
];

/* ---------- PRODUCT ----------
 * market_price = typical price of the genuine item (reference value used by
 * the price rule). image_count = number of rows in PRODUCT_IMAGE. */
$products = [
    1  => ['product_id' => 1,  'seller_id' => 1, 'category_id' => 1, 'product_name' => 'Dell XPS 13 (2025) Core i7, 16GB, 512GB SSD',   'brand' => 'Dell',            'price' => 1149.00, 'market_price' => 1199.00, 'stock_quantity' => 8,   'listing_date' => '2026-08-02', 'listing_status' => 'Active',   'image_count' => 4, 'description' => '13.4-inch FHD+ display, Intel Core i7, 16GB LPDDR5X RAM and 512GB NVMe SSD. Official 1-year warranty.'],
    2  => ['product_id' => 2,  'seller_id' => 2, 'category_id' => 1, 'product_name' => 'Lenovo ThinkPad E14 Gen 6 Ryzen 7',             'brand' => 'Lenovo',          'price' => 879.00,  'market_price' => 899.00,  'stock_quantity' => 12,  'listing_date' => '2026-07-19', 'listing_status' => 'Active',   'image_count' => 3, 'description' => 'Business laptop with AMD Ryzen 7, 16GB RAM, 512GB SSD and spill-resistant keyboard.'],
    3  => ['product_id' => 3,  'seller_id' => 1, 'category_id' => 2, 'product_name' => 'Samsung 990 EVO 1TB NVMe SSD',                  'brand' => 'Samsung',         'price' => 89.00,   'market_price' => 92.00,   'stock_quantity' => 40,  'listing_date' => '2026-06-11', 'listing_status' => 'Active',   'image_count' => 3, 'description' => 'PCIe 4.0 x2 / 5.0 x2 NVMe SSD with read speeds up to 5,000 MB/s. 5-year warranty.'],
    4  => ['product_id' => 4,  'seller_id' => 5, 'category_id' => 2, 'product_name' => 'Samsung 990 PRO 2TB NVMe SSD',                  'brand' => 'Samsung',         'price' => 49.00,   'market_price' => 169.00,  'stock_quantity' => 200, 'listing_date' => '2026-10-03', 'listing_status' => 'Flagged',  'image_count' => 1, 'description' => 'Super fast SSD 2TB, best price, ships fast.'],
    5  => ['product_id' => 5,  'seller_id' => 6, 'category_id' => 2, 'product_name' => 'SanDisk Ultra 1TB USB 3.0 Flash Drive',         'brand' => 'SanDisk',         'price' => 9.99,    'market_price' => 89.00,   'stock_quantity' => 500, 'listing_date' => '2026-08-20', 'listing_status' => 'Flagged',  'image_count' => 1, 'description' => '1TB pen drive high speed. Original quality.'],
    6  => ['product_id' => 6,  'seller_id' => 4, 'category_id' => 2, 'product_name' => 'WD My Passport 2TB External Hard Drive',        'brand' => 'Western Digital', 'price' => 79.00,   'market_price' => 84.00,   'stock_quantity' => 25,  'listing_date' => '2026-05-14', 'listing_status' => 'Active',   'image_count' => 3, 'description' => 'Portable USB 3.2 hard drive with password protection and 3-year warranty.'],
    7  => ['product_id' => 7,  'seller_id' => 2, 'category_id' => 3, 'product_name' => 'Kingston FURY Beast 16GB DDR5 5600MHz',         'brand' => 'Kingston',        'price' => 54.00,   'market_price' => 56.00,   'stock_quantity' => 60,  'listing_date' => '2026-04-22', 'listing_status' => 'Active',   'image_count' => 2, 'description' => 'Single 16GB DDR5 desktop module with Intel XMP 3.0 support. Lifetime warranty.'],
    8  => ['product_id' => 8,  'seller_id' => 3, 'category_id' => 3, 'product_name' => 'Corsair Vengeance 32GB (2x16GB) DDR5 6000MHz',  'brand' => 'Corsair',         'price' => 109.00,  'market_price' => 114.00,  'stock_quantity' => 30,  'listing_date' => '2026-06-30', 'listing_status' => 'Active',   'image_count' => 3, 'description' => 'Dual-channel DDR5 kit with aluminium heat spreader, tested for compatibility.'],
    9  => ['product_id' => 9,  'seller_id' => 1, 'category_id' => 4, 'product_name' => 'Logitech MX Master 3S Wireless Mouse',          'brand' => 'Logitech',        'price' => 99.00,   'market_price' => 99.00,   'stock_quantity' => 35,  'listing_date' => '2026-03-08', 'listing_status' => 'Active',   'image_count' => 4, 'description' => '8K DPI sensor, quiet clicks, USB-C charging and Logi Options+ support.'],
    10 => ['product_id' => 10, 'seller_id' => 6, 'category_id' => 4, 'product_name' => 'Logitech MX Master 3S Mouse (Bulk Pack)',       'brand' => 'Logitech',        'price' => 24.00,   'market_price' => 99.00,   'stock_quantity' => 300, 'listing_date' => '2026-09-02', 'listing_status' => 'Flagged',  'image_count' => 0, 'description' => 'Same as original. No box.'],
    11 => ['product_id' => 11, 'seller_id' => 3, 'category_id' => 4, 'product_name' => 'Keychron K2 Wireless Mechanical Keyboard',      'brand' => 'Keychron',        'price' => 89.00,   'market_price' => 94.00,   'stock_quantity' => 20,  'listing_date' => '2026-02-15', 'listing_status' => 'Active',   'image_count' => 3, 'description' => '75% layout, hot-swappable switches, Bluetooth 5.1 and USB-C wired mode.'],
    12 => ['product_id' => 12, 'seller_id' => 2, 'category_id' => 5, 'product_name' => 'TP-Link Archer AX55 Wi-Fi 6 Router',            'brand' => 'TP-Link',         'price' => 79.00,   'market_price' => 84.00,   'stock_quantity' => 18,  'listing_date' => '2026-05-02', 'listing_status' => 'Active',   'image_count' => 2, 'description' => 'Dual-band AX3000 router with OFDMA, WPA3 security and four gigabit ports.'],
    13 => ['product_id' => 13, 'seller_id' => 2, 'category_id' => 6, 'product_name' => 'MSI GeForce RTX 4060 Ventus 2X 8GB',            'brand' => 'MSI',             'price' => 299.00,  'market_price' => 305.00,  'stock_quantity' => 10,  'listing_date' => '2026-07-07', 'listing_status' => 'Active',   'image_count' => 3, 'description' => 'NVIDIA Ada Lovelace graphics card with DLSS 3 and dual-fan cooling.'],
    14 => ['product_id' => 14, 'seller_id' => 5, 'category_id' => 6, 'product_name' => 'Gigabyte GeForce RTX 4090 24GB',                'brand' => 'Gigabyte',        'price' => 499.00,  'market_price' => 1799.00, 'stock_quantity' => 50,  'listing_date' => '2026-10-10', 'listing_status' => 'Flagged',  'image_count' => 1, 'description' => 'RTX 4090 brand new sealed. Pay fast before stock ends.'],
    15 => ['product_id' => 15, 'seller_id' => 1, 'category_id' => 7, 'product_name' => 'Anker 735 65W USB-C GaN Charger',               'brand' => 'Anker',           'price' => 45.00,   'market_price' => 49.00,   'stock_quantity' => 70,  'listing_date' => '2026-04-01', 'listing_status' => 'Active',   'image_count' => 3, 'description' => 'Three-port GaN charger that powers a laptop, phone and tablet together.'],
    16 => ['product_id' => 16, 'seller_id' => 6, 'category_id' => 7, 'product_name' => 'Apple 20W USB-C Power Adapter',                 'brand' => 'Apple',           'price' => 5.50,    'market_price' => 19.00,   'stock_quantity' => 400, 'listing_date' => '2026-08-25', 'listing_status' => 'Flagged',  'image_count' => 1, 'description' => 'Fast charger for iPhone. 100% original.'],
    17 => ['product_id' => 17, 'seller_id' => 3, 'category_id' => 8, 'product_name' => 'Raspberry Pi 5 (8GB)',                          'brand' => 'Raspberry Pi',    'price' => 80.00,   'market_price' => 80.00,   'stock_quantity' => 15,  'listing_date' => '2026-03-19', 'listing_status' => 'Active',   'image_count' => 2, 'description' => 'Quad-core Arm Cortex-A76 board with 8GB RAM, dual 4K output and PCIe support.'],
    18 => ['product_id' => 18, 'seller_id' => 4, 'category_id' => 8, 'product_name' => 'Arduino Uno R3 Board',                          'brand' => 'Arduino',         'price' => 17.00,   'market_price' => 27.00,   'stock_quantity' => 40,  'listing_date' => '2026-06-18', 'listing_status' => 'Active',   'image_count' => 2, 'description' => 'ATmega328P microcontroller board with USB cable.'],
    19 => ['product_id' => 19, 'seller_id' => 4, 'category_id' => 2, 'product_name' => 'Crucial MX500 1TB SATA SSD',                    'brand' => 'Crucial',         'price' => 62.00,   'market_price' => 65.00,   'stock_quantity' => 22,  'listing_date' => '2026-05-27', 'listing_status' => 'Active',   'image_count' => 2, 'description' => '2.5-inch SATA SSD with up to 560 MB/s reads and 5-year warranty.'],
    21 => ['product_id' => 21, 'seller_id' => 3, 'category_id' => 2, 'product_name' => 'Samsung T7 Shield 1TB Portable SSD',            'brand' => 'Samsung',         'price' => 69.00,   'market_price' => 99.00,   'stock_quantity' => 14,  'listing_date' => '2026-10-26', 'listing_status' => 'Active',   'image_count' => 1, 'description' => 'Rugged USB 3.2 Gen 2 portable SSD, IP65 rated, up to 1,050 MB/s. Open-box clearance.'],
    20 => ['product_id' => 20, 'seller_id' => 5, 'category_id' => 1, 'product_name' => 'Apple MacBook Air 13-inch M3',                  'brand' => 'Apple',           'price' => 499.00,  'market_price' => 1099.00, 'stock_quantity' => 25,  'listing_date' => '2026-10-15', 'listing_status' => 'Flagged',  'image_count' => 1, 'description' => 'MacBook Air M3 new. Global version. Very cheap.'],
];

/* ---------- REVIEW ---------- [review_id, product_id, user_id, rating, comment, review_date] */
$reviews_raw = [
    [1, 1, 1, 5, 'Excellent build quality and battery life. Genuine Dell warranty registered without problems.', '2026-10-12'],
    [2, 1, 3, 5, 'Fast delivery and well packed. Screen is beautiful.', '2026-09-28'],
    [3, 1, 6, 4, 'Great laptop, gets a little warm under heavy load.', '2026-10-30'],
    [4, 2, 2, 5, 'Perfect for programming classes. Keyboard is very comfortable.', '2026-09-09'],
    [5, 2, 4, 4, 'Good value. Serial number matched Lenovo support site.', '2026-10-01'],
    [6, 3, 1, 5, 'Speeds match the official benchmark. Samsung Magician recognises it.', '2026-10-08'],
    [7, 3, 3, 5, 'Genuine drive, firmware updated fine.', '2026-08-30'],
    [8, 3, 5, 4, 'Works well in my laptop.', '2026-09-17'],
    [9, 4, 4, 1, 'Not a real 990 PRO. Samsung Magician does not detect it and speed is very slow.', '2026-10-28'],
    [10, 4, 6, 2, 'Arrived without the original packaging seal.', '2026-10-21'],
    [11, 5, 1, 1, 'Shows 1TB but files became corrupted after about 32GB. Fake capacity.', '2026-10-24'],
    [12, 5, 3, 1, 'Capacity test failed. Real size is much smaller.', '2026-09-25'],
    [13, 5, 2, 3, 'Cheap, works for small files.', '2026-09-02'],
    [14, 6, 3, 4, 'Good drive, arrived one day late.', '2026-09-22'],
    [15, 6, 6, 5, 'Original WD product with warranty sticker.', '2026-07-30'],
    [16, 6, 4, 5, 'Quiet and fast for backups.', '2026-08-15'],
    [17, 7, 5, 5, 'Runs at rated speed with XMP enabled.', '2026-07-12'],
    [18, 7, 2, 4, 'Good RAM, fair price.', '2026-08-05'],
    [19, 8, 4, 5, 'Excellent kit, no stability issues.', '2026-11-07'],
    [20, 8, 1, 5, 'Fast shipping from CampusGear.', '2026-09-03'],
    [21, 9, 1, 5, 'Original Logitech, works with Options+.', '2026-10-15'],
    [22, 9, 6, 5, 'Best mouse I have used.', '2026-06-20'],
    [23, 9, 3, 4, 'Great, but a bit expensive.', '2026-07-02'],
    [24, 10, 2, 1, 'Feels cheap, Logi Options+ software does not recognise it. Probably fake.', '2026-10-17'],
    [25, 11, 5, 5, 'Great keyboard for coding.', '2026-05-11'],
    [26, 11, 2, 4, 'Nice switches, Bluetooth works well.', '2026-06-01'],
    [27, 11, 1, 5, 'Solid build.', '2026-04-14'],
    [28, 12, 3, 4, 'Good coverage in my apartment.', '2026-07-21'],
    [29, 12, 6, 5, 'Easy setup with the Tether app.', '2026-08-11'],
    [30, 13, 5, 5, 'Genuine card, good temperatures.', '2026-09-30'],
    [31, 13, 4, 4, 'Runs games and CUDA workloads well.', '2026-10-05'],
    [32, 14, 5, 1, 'Order never arrived and seller stopped responding.', '2026-10-27'],
    [33, 15, 6, 5, 'Charges my laptop and phone at the same time.', '2026-06-25'],
    [34, 15, 2, 5, 'Small and powerful.', '2026-05-19'],
    [35, 16, 6, 1, 'Gets very hot after a few minutes. Not safe.', '2026-11-02'],
    [36, 17, 2, 5, 'Official Raspberry Pi board.', '2026-11-06'],
    [37, 17, 3, 5, 'Perfect for my IoT project.', '2026-08-28'],
    [38, 18, 2, 2, 'It is a clone board, not an official Arduino.', '2026-09-12'],
    [42, 18, 5, 4, 'Works fine for my class projects, but packaging was plain.', '2026-10-02'],
    [43, 21, 4, 4, 'Box was already opened but the drive works well.', '2026-11-04'],
    [39, 19, 4, 5, 'Reliable SSD for an old laptop upgrade.', '2026-07-08'],
    [40, 19, 1, 4, 'Good value.', '2026-08-19'],
    [41, 20, 1, 2, 'Seller sent a refurbished unit with a different keyboard layout.', '2026-10-30'],
];

$reviews = [];
foreach ($reviews_raw as $r) {
    $reviews[$r[0]] = ['review_id' => $r[0], 'product_id' => $r[1], 'user_id' => $r[2], 'rating' => $r[3], 'comment' => $r[4], 'review_date' => $r[5]];
}

/* ---------- CUSTOMER_ORDER + ORDER_ITEM ---------- */
$orders = [
    1001 => ['order_id' => 1001, 'user_id' => 1, 'order_date' => '2026-10-02', 'order_status' => 'Delivered',  'payment_method' => 'Card', 'items' => [[3, 1, 89.00], [9, 1, 99.00]]],
    1002 => ['order_id' => 1002, 'user_id' => 1, 'order_date' => '2026-10-20', 'order_status' => 'Delivered',  'payment_method' => 'Cash on delivery', 'items' => [[5, 2, 9.99]]],
    1003 => ['order_id' => 1003, 'user_id' => 2, 'order_date' => '2026-10-11', 'order_status' => 'Delivered',  'payment_method' => 'Card', 'items' => [[10, 1, 24.00]]],
    1004 => ['order_id' => 1004, 'user_id' => 2, 'order_date' => '2026-11-01', 'order_status' => 'Shipped',    'payment_method' => 'Card', 'items' => [[17, 1, 80.00]]],
    1005 => ['order_id' => 1005, 'user_id' => 3, 'order_date' => '2026-09-15', 'order_status' => 'Delivered',  'payment_method' => 'Card', 'items' => [[6, 1, 79.00], [5, 1, 9.99]]],
    1006 => ['order_id' => 1006, 'user_id' => 4, 'order_date' => '2026-10-25', 'order_status' => 'Delivered',  'payment_method' => 'Card', 'items' => [[4, 1, 49.00]]],
    1007 => ['order_id' => 1007, 'user_id' => 5, 'order_date' => '2026-10-18', 'order_status' => 'Cancelled',  'payment_method' => 'Card', 'items' => [[14, 1, 499.00]]],
    1008 => ['order_id' => 1008, 'user_id' => 6, 'order_date' => '2026-10-29', 'order_status' => 'Delivered',  'payment_method' => 'Cash on delivery', 'items' => [[16, 2, 5.50]]],
    1009 => ['order_id' => 1009, 'user_id' => 1, 'order_date' => '2026-11-05', 'order_status' => 'Processing', 'payment_method' => 'Card', 'items' => [[1, 1, 1149.00]]],
    1010 => ['order_id' => 1010, 'user_id' => 4, 'order_date' => '2026-11-06', 'order_status' => 'Processing', 'payment_method' => 'Card', 'items' => [[8, 1, 109.00]]],
];

/* ---------- COMPLAINT ---------- */
$complaints = [
    1 => ['complaint_id' => 1, 'user_id' => 1, 'product_id' => 5,  'seller_id' => 6, 'complaint_type' => 'Counterfeit product', 'description' => 'Drive reports 1TB but data is corrupted after about 32GB. Capacity appears to be faked.', 'status' => 'Open',          'submitted_date' => '2026-10-24', 'resolved_date' => null],
    2 => ['complaint_id' => 2, 'user_id' => 3, 'product_id' => 5,  'seller_id' => 6, 'complaint_type' => 'Counterfeit product', 'description' => 'H2testw capacity test failed. Packaging has spelling mistakes.',                         'status' => 'Investigating', 'submitted_date' => '2026-09-26', 'resolved_date' => null],
    3 => ['complaint_id' => 3, 'user_id' => 2, 'product_id' => 10, 'seller_id' => 6, 'complaint_type' => 'Counterfeit product', 'description' => 'Mouse is not detected by Logitech software and the build quality is poor.',              'status' => 'Open',          'submitted_date' => '2026-10-18', 'resolved_date' => null],
    4 => ['complaint_id' => 4, 'user_id' => 4, 'product_id' => 4,  'seller_id' => 5, 'complaint_type' => 'Counterfeit product', 'description' => 'SSD performance is far below the official specification. Possibly a relabelled drive.',  'status' => 'Investigating', 'submitted_date' => '2026-10-28', 'resolved_date' => null],
    5 => ['complaint_id' => 5, 'user_id' => 5, 'product_id' => 14, 'seller_id' => 5, 'complaint_type' => 'Item not delivered',  'description' => 'Paid for the order but the seller cancelled after two weeks and refund is pending.',      'status' => 'Open',          'submitted_date' => '2026-10-27', 'resolved_date' => null],
    6 => ['complaint_id' => 6, 'user_id' => 6, 'product_id' => 16, 'seller_id' => 6, 'complaint_type' => 'Safety issue',        'description' => 'Charger overheats after a few minutes of use.',                                          'status' => 'Open',          'submitted_date' => '2026-11-02', 'resolved_date' => null],
    7 => ['complaint_id' => 7, 'user_id' => 1, 'product_id' => 20, 'seller_id' => 5, 'complaint_type' => 'Misleading listing',  'description' => 'Listing says new, but the laptop received was refurbished.',                             'status' => 'Resolved',      'submitted_date' => '2026-10-30', 'resolved_date' => '2026-11-04'],
    8 => ['complaint_id' => 8, 'user_id' => 2, 'product_id' => 18, 'seller_id' => 4, 'complaint_type' => 'Misleading listing',  'description' => 'Board is a compatible clone, not an official Arduino as the title suggests.',            'status' => 'Resolved',      'submitted_date' => '2026-09-12', 'resolved_date' => '2026-09-20'],
    9 => ['complaint_id' => 9, 'user_id' => 3, 'product_id' => 6,  'seller_id' => 4, 'complaint_type' => 'Late delivery',       'description' => 'Delivery was three days later than promised.',                                            'status' => 'Resolved',      'submitted_date' => '2026-09-21', 'resolved_date' => '2026-09-23'],
];

/* ---------- SAVED_ITEM ---------- */
$saved_items = [
    ['saved_id' => 1, 'user_id' => 1, 'product_id' => 13, 'saved_date' => '2026-10-21'],
    ['saved_id' => 2, 'user_id' => 1, 'product_id' => 17, 'saved_date' => '2026-10-29'],
    ['saved_id' => 3, 'user_id' => 1, 'product_id' => 11, 'saved_date' => '2026-11-03'],
    ['saved_id' => 4, 'user_id' => 2, 'product_id' => 2,  'saved_date' => '2026-11-04'],
];

/* Demo accounts used by the login page (one per role) */
$demo_accounts = [
    'customer' => ['user_id' => 1,  'name' => 'Ahmad Rahimi',  'email' => 'ahmad.rahimi@example.com'],
    'seller'   => ['user_id' => 7,  'name' => 'Daniel Brooks', 'email' => 'daniel@techhub.example', 'seller_id' => 1],
    'admin'    => ['user_id' => 13, 'name' => 'Admin Team',    'email' => 'admin@trustcart.example'],
];
