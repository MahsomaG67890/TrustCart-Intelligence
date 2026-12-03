
<?php
require_once 'includes/config.php';
require_once 'includes/functions.php';
require_once 'includes/db_connect.php';

require_role('seller');

$sid = (int) ($_SESSION['seller_id'] ?? $_SESSION['user_id'] ?? 0);
$id = (int) ($_GET['id'] ?? 0);
$editing = false;

$errors = [];
$saved = false;

$p = [
    'product_name' => '',
    'brand' => '',
    'category_id' => '',
    'price' => '',
    'market_price' => '',
    'stock_quantity' => '',
    'description' => '',
    'tags' => '',
    'image_count' => 0
];

// Verify that an edited product belongs to this seller.
if ($id > 0) {
    $stmt = $conn->prepare(
        "SELECT p.*,
                (SELECT COUNT(*)
                 FROM product_image pi
                 WHERE pi.product_id = p.product_id) AS image_count
         FROM product p
         WHERE p.product_id = ? AND p.seller_id = ?"
    );

    $stmt->bind_param('ii', $id, $sid);
    $stmt->execute();
    $existing = $stmt->get_result()->fetch_assoc();
    $stmt->close();

    if (!$existing) {
        http_response_code(404);
        exit('Product not found or access denied.');
    }

    $editing = true;
    $p = $existing;
}

// CSRF token
if (empty($_SESSION['product_csrf_token'])) {
    $_SESSION['product_csrf_token'] = bin2hex(random_bytes(32));
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    foreach ([
        'product_name', 'brand', 'category_id',
        'price', 'market_price', 'stock_quantity', 'description', 'tags'
    ] as $field) {
        $p[$field] = trim((string) ($_POST[$field] ?? ''));
    }

    $token = $_POST['csrf_token'] ?? '';

    if (!hash_equals($_SESSION['product_csrf_token'], $token)) {
        $errors[] = 'Security check failed. Please refresh the page.';
    }

    if ($sid <= 0) {
        $errors[] = 'Seller session is invalid.';
    }

    if (strlen($p['product_name']) < 5) {
        $errors[] = 'Product name must be at least 5 characters.';
    }

    if ($p['brand'] === '') {
        $errors[] = 'Brand is required.';
    }

    $categoryId = filter_var(
        $p['category_id'],
        FILTER_VALIDATE_INT
    );

    if ($categoryId === false || $categoryId <= 0) {
        $errors[] = 'Please choose a valid category.';
    } else {
        $stmt = $conn->prepare(
            "SELECT category_id FROM category WHERE category_id = ?"
        );
        $stmt->bind_param('i', $categoryId);
        $stmt->execute();

        if (!$stmt->get_result()->fetch_assoc()) {
            $errors[] = 'Selected category does not exist.';
        }

        $stmt->close();
    }

    if (!is_numeric($p['price']) ||
        (float) $p['price'] <= 0 ||
        (float) $p['price'] > 99999999.99) {
        $errors[] = 'Enter a valid positive price.';
    }

    if ($p['market_price'] !== '' &&
        (!is_numeric($p['market_price']) ||
         (float) $p['market_price'] < 0.01 ||
         (float) $p['market_price'] > 99999999.99)) {
        $errors[] = 'Enter a valid positive market reference price or leave it blank.';
    }

    if (!ctype_digit((string) $p['stock_quantity'])) {
        $errors[] = 'Stock quantity must be a whole number.';
    }

    if (strlen($p['description']) < 40) {
        $errors[] = 'Description must contain at least 40 characters.';
    }

    if (strlen($p['tags']) > 5000) {
        $errors[] = 'Tags are too long.';
    }

    // Validate images before writing anything to the database.
    $uploads = [];
    $allowedTypes = [
        'image/jpeg' => 'jpg',
        'image/png' => 'png',
        'image/webp' => 'webp'
    ];

    if (!empty($_FILES['images']['name'][0])) {

        $files = $_FILES['images'];
        $count = count($files['name']);

        if ($count > 5) {
            $errors[] = 'Upload a maximum of 5 images at once.';
        }

        $finfo = new finfo(FILEINFO_MIME_TYPE);

        for ($i = 0; $i < $count && $i < 5; $i++) {

            if ($files['error'][$i] !== UPLOAD_ERR_OK) {
                $errors[] = 'One of the images could not be uploaded.';
                continue;
            }

            $tmp = $files['tmp_name'][$i];
            $size = $files['size'][$i];

            if ($size <= 0 || $size > 5 * 1024 * 1024) {
                $errors[] = 'Each image must be smaller than 5 MB.';
                continue;
            }

            $mime = $finfo->file($tmp);

            if (!isset($allowedTypes[$mime]) ||
                @getimagesize($tmp) === false) {
                $errors[] = 'Only valid JPG, PNG and WebP images are allowed.';
                continue;
            }

            $uploads[] = [
                'tmp' => $tmp,
                'extension' => $allowedTypes[$mime]
            ];
        }
    }

    if (!$errors) {

        $movedFiles = [];

        try {
            $conn->begin_transaction();

            $name = $p['product_name'];
            $brand = $p['brand'];
            $description = $p['description'];
            $price = (float) $p['price'];
            $marketPrice = $p['market_price'] === '' ? null : (float) $p['market_price'];
            $stock = (int) $p['stock_quantity'];
            $tags = $p['tags'];

            if ($editing) {

                $stmt = $conn->prepare(
                    "UPDATE product
                     SET category_id = ?,
                         product_name = ?,
                         description = ?,
                         brand = ?,
                         price = ?,
                         market_price = ?,
                         stock_quantity = ?,
                         tags = ?
                     WHERE product_id = ? AND seller_id = ?"
                );

                $stmt->bind_param(
                    'isssddisii',
                    $categoryId,
                    $name,
                    $description,
                    $brand,
                    $price,
                    $marketPrice,
                    $stock,
                    $tags,
                    $id,
                    $sid
                );

            } else {

                $stmt = $conn->prepare(
                    "INSERT INTO product
                     (seller_id, category_id, product_name,
                      description, brand, price, market_price,
                      stock_quantity, tags, listing_date, listing_status)
                     VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?,
                             NOW(), 'Active')"
                );

                $stmt->bind_param(
                    'iisssddis',
                    $sid,
                    $categoryId,
                    $name,
                    $description,
                    $brand,
                    $price,
                    $marketPrice,
                    $stock,
                    $tags
                );
            }

            $stmt->execute();

            if (!$editing) {
                $id = $conn->insert_id;
            }

            $stmt->close();

            // Store uploaded images on disk and their paths in MySQL.
            if ($uploads) {

                $uploadDir = __DIR__ . '/assets/uploads/products/';

                if (!is_dir($uploadDir) &&
                    !mkdir($uploadDir, 0755, true) &&
                    !is_dir($uploadDir)) {
                    throw new RuntimeException(
                        'Could not create the product upload directory.'
                    );
                }

                $stmt = $conn->prepare(
                    "SELECT COUNT(*) AS total
                     FROM product_image
                     WHERE product_id = ?"
                );
                $stmt->bind_param('i', $id);
                $stmt->execute();
                $imageCount = (int) $stmt->get_result()->fetch_assoc()['total'];
                $stmt->close();

                $stmt = $conn->prepare(
                    "INSERT INTO product_image
                     (product_id, image_url, is_primary, uploaded_date)
                     VALUES (?, ?, ?, NOW())"
                );

                foreach ($uploads as $upload) {

                    $filename = bin2hex(random_bytes(16))
                        . '.' . $upload['extension'];

                    $destination = $uploadDir . $filename;

                    if (!move_uploaded_file(
                        $upload['tmp'],
                        $destination
                    )) {
                        throw new RuntimeException(
                            'Could not save an uploaded image.'
                        );
                    }

                    $movedFiles[] = $destination;

                    $imageUrl = 'assets/uploads/products/' . $filename;
                    $isPrimary = ($imageCount === 0) ? 1 : 0;

                    $stmt->bind_param(
                        'isi',
                        $id,
                        $imageUrl,
                        $isPrimary
                    );
                    $stmt->execute();

                    $imageCount++;
                }

                $stmt->close();
            }

            $conn->commit();

            $_SESSION['flash'] = $editing
                ? 'Product updated successfully!'
                : 'Product published successfully!';

            header('Location: seller_dashboard.php');
            exit;

        } catch (Throwable $e) {

            $conn->rollback();

            foreach ($movedFiles as $file) {
                if (is_file($file)) {
                    unlink($file);
                }
            }

            error_log('TrustCart product save: ' . $e->getMessage());

            $errors[] = 'Could not save the product. Check the PHP error log.';
        }
    }
}

$pageTitle = $editing ? 'Edit Product' : 'Add Product';
$activePage = 'seller';

require 'includes/header.php';
?>

<div class="container py-4" style="max-width: 900px;">

    <nav aria-label="breadcrumb">
        <ol class="breadcrumb small">
            <li class="breadcrumb-item">
                <a href="seller_dashboard.php">Seller Panel</a>
            </li>
            <li class="breadcrumb-item active">
                <?= $editing ? 'Edit product' : 'Add product' ?>
            </li>
        </ol>
    </nav>

    <h2 class="section-title mb-1">
        <?= $editing ? 'Edit product' : 'Add a new product' ?>
    </h2>

    <p class="section-sub">
        Complete listings with clear photos and fair prices
        receive lower risk scores.
    </p>

    <?php if ($errors): ?>
        <div class="alert alert-danger small">
            <ul class="mb-0">
                <?php foreach ($errors as $error): ?>
                    <li><?= h($error) ?></li>
                <?php endforeach; ?>
            </ul>
        </div>
    <?php endif; ?>

    <div class="row g-4">

        <div class="col-lg-8">

            <div class="card shadow-soft">
                <div class="card-body p-4">

                    <form method="post"
                          class="needs-validation"
                          novalidate
                          enctype="multipart/form-data">

                        <input type="hidden"
                               name="csrf_token"
                               value="<?= h($_SESSION['product_csrf_token']) ?>">

                        <div class="mb-3">
                            <label class="form-label small fw-semibold"
                                   for="product_name">
                                Product name
                            </label>

                            <input class="form-control"
                                   id="product_name"
                                   name="product_name"
                                   value="<?= h($p['product_name']) ?>"
                                   required minlength="5"
                                   placeholder="e.g. Samsung 990 EVO 1TB NVMe SSD">

                            <div class="invalid-feedback">
                                At least 5 characters.
                            </div>
                        </div>

                        <div class="row g-3 mb-3">

                            <div class="col-md-6">
                                <label class="form-label small fw-semibold"
                                       for="brand">
                                    Brand
                                </label>

                                <input class="form-control"
                                       id="brand"
                                       name="brand"
                                       value="<?= h($p['brand']) ?>"
                                       required>

                                <div class="invalid-feedback">
                                    Brand is required.
                                </div>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label small fw-semibold"
                                       for="category_id">
                                    Category
                                </label>

                                <select class="form-select"
                                        id="category_id"
                                        name="category_id"
                                        required>

                                    <option value="">Choose...</option>

                                    <?php foreach ($categories as $c): ?>
                                        <option
                                            value="<?= (int) $c['category_id'] ?>"
                                            <?= (int) $p['category_id'] ===
                                                (int) $c['category_id']
                                                ? 'selected' : '' ?>>
                                            <?= h($c['category_name']) ?>
                                        </option>
                                    <?php endforeach; ?>

                                </select>

                                <div class="invalid-feedback">
                                    Please choose a category.
                                </div>
                            </div>

                        </div>

                        <div class="row g-3 mb-3">

                            <div class="col-md-6">
                                <label class="form-label small fw-semibold"
                                       for="price">
                                    Selling price (BRL)
                                </label>

                                <div class="input-group">
                                    <span class="input-group-text">R$</span>

                                    <input type="number"
                                           step="0.01"
                                           min="0.01"
                                           class="form-control"
                                           id="price"
                                           name="price"
                                           value="<?= h($p['price']) ?>"
                                           required>
                                </div>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label small fw-semibold"
                                       for="stock_quantity">
                                    Stock quantity
                                </label>

                                <input type="number"
                                       min="0"
                                       step="1"
                                       class="form-control"
                                       id="stock_quantity"
                                       name="stock_quantity"
                                       value="<?= h($p['stock_quantity']) ?>"
                                       required>
                            </div>

                        </div>

                        <div class="mb-3">
                            <label class="form-label small fw-semibold" for="market_price">
                                Market reference price (BRL) <span class="text-muted fw-normal">(optional)</span>
                            </label>
                            <div class="input-group">
                                <span class="input-group-text">R$</span>
                                <input type="number" step="0.01" min="0.01" max="99999999.99"
                                       class="form-control" id="market_price" name="market_price"
                                       value="<?= h($p['market_price'] ?? '') ?>">
                            </div>
                            <div class="form-text">Seller-provided estimate for comparison, not independently verified. Leave blank if unknown.</div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label small fw-semibold"
                                   for="description">
                                Description
                            </label>

                            <textarea class="form-control"
                                      id="description"
                                      name="description"
                                      rows="4"
                                      minlength="40"
                                      required
                                      placeholder="Model, specifications, condition and warranty"><?= h($p['description']) ?></textarea>

                            <div class="invalid-feedback">
                                At least 40 characters.
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label small fw-semibold"
                                   for="tags">
                                Tags
                                <span class="text-muted fw-normal">
                                    (comma separated)
                                </span>
                            </label>

                            <input class="form-control"
                                   id="tags"
                                   name="tags"
                                   value="<?= h($p['tags'] ?? '') ?>"
                                   placeholder="ssd, nvme, pcie 4.0">
                        </div>

                        <div class="mb-4">
                            <label class="form-label small fw-semibold"
                                   for="images">
                                Product images
                            </label>

                            <input class="form-control"
                                   type="file"
                                   id="images"
                                   name="images[]"
                                   accept=".jpg,.jpeg,.png,.webp"
                                   multiple>

                            <div class="form-text">
                                <?php if ($editing): ?>
                                    Currently
                                    <?= (int) $p['image_count'] ?>
                                    image(s).
                                <?php endif; ?>

                                Upload up to 5 JPG, PNG or WebP images
                                (maximum 5 MB each).
                                At least 2 clear photos are recommended.
                            </div>
                        </div>

                        <button class="btn btn-primary" type="submit">
                            <i class="fa-solid fa-floppy-disk me-1"></i>
                            <?= $editing ? 'Save changes' : 'Publish listing' ?>
                        </button>

                        <a href="seller_dashboard.php"
                           class="btn btn-light ms-2">
                            Cancel
                        </a>

                    </form>

                </div>
            </div>

        </div>

        <div class="col-lg-4">

            <div class="card shadow-soft">

                <div class="card-header">
                    <i class="fa-solid fa-lightbulb text-primary me-2"></i>
                    Listing checklist
                </div>

                <div class="card-body small">

                    <p class="text-muted">
                        These checks are part of the product risk assessment:
                    </p>

                    <ul class="list-unstyled factor-list mb-0">

                        <li>
                            <i class="fa-solid fa-check text-success me-2"></i>
                            Price close to the typical market price
                        </li>

                        <li>
                            <i class="fa-solid fa-check text-success me-2"></i>
                            At least 2 clear product images
                        </li>

                        <li>
                            <i class="fa-solid fa-check text-success me-2"></i>
                            Complete brand, model and specifications
                        </li>

                        <li>
                            <i class="fa-solid fa-check text-success me-2"></i>
                            Warranty and condition stated clearly
                        </li>

                        <li>
                            <i class="fa-solid fa-check text-success me-2"></i>
                            Verified seller account
                        </li>

                    </ul>

                </div>
            </div>

            <?php if ($editing): ?>
                <?php $r = product_risk($id); ?>

                <div class="card shadow-soft mt-4">

                    <div class="card-header">
                        Current assessment
                    </div>

                    <div class="card-body text-center">
                        <?= risk_badge($r['level']) ?>

                        <div class="small text-muted mt-2">
                            Risk score <?= (int) $r['score'] ?>/100
                        </div>
                    </div>

                </div>
            <?php endif; ?>

        </div>

    </div>
</div>

<?php require 'includes/footer.php'; ?>
