
<?php
require_once 'includes/config.php';
require_once 'includes/db_connect.php';

$errors = [];
$success = false;

$old = [
    'role' => 'customer',
    'first_name' => '',
    'last_name' => '',
    'email' => '',
    'phone' => '',
    'city' => '',
    'store_name' => '',
    'store_description' => ''
];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    foreach ($old as $key => $value) {
        $old[$key] = trim((string) ($_POST[$key] ?? ''));
    }

    $password = $_POST['password'] ?? '';
    $confirm = $_POST['confirm_password'] ?? '';

    // Validate account type
    if (!in_array($old['role'], ['customer', 'seller'], true)) {
        $errors[] = 'Please choose an account type.';
    }

    // Validate first and last name
    if (
        !preg_match("/^[A-Za-z' -]{2,40}$/", $old['first_name']) ||
        !preg_match("/^[A-Za-z' -]{2,40}$/", $old['last_name'])
    ) {
        $errors[] = 'First and last name must be 2-40 letters.';
    }

    // Validate email
    if (!filter_var($old['email'], FILTER_VALIDATE_EMAIL)) {
        $errors[] = 'Please enter a valid email address.';
    }

    // Validate phone number
    if (
        $old['phone'] !== '' &&
        !preg_match('/^\+?[0-9 ]{7,15}$/', $old['phone'])
    ) {
        $errors[] = 'Phone number should contain 7-15 digits.';
    }

    // Validate city
    if (strlen($old['city']) < 2 || strlen($old['city']) > 100) {
        $errors[] = 'Please enter a valid city.';
    }

    // Validate password
    if (
        strlen($password) < 8 ||
        !preg_match('/[0-9]/', $password) ||
        !preg_match('/[A-Za-z]/', $password)
    ) {
        $errors[] = 'Password must be at least 8 characters and contain letters and numbers.';
    }

    // Confirm password
    if ($password !== $confirm) {
        $errors[] = 'Passwords do not match.';
    }

    // Validate seller information
    if ($old['role'] === 'seller') {
        if (
            strlen($old['store_name']) < 3 ||
            strlen($old['store_description']) < 20
        ) {
            $errors[] = 'Sellers need a store name (3+ characters) and a store description (20+ characters).';
        }
    }

    // Validate terms
    if (!isset($_POST['terms'])) {
        $errors[] = 'Please accept the marketplace terms.';
    }

    // Insert account into MySQL
    if (!$errors) {
        try {
            $conn->begin_transaction();

            // Hash the password securely
            $hash = password_hash($password, PASSWORD_DEFAULT);

            // Create user account
            $stmt = $conn->prepare("
                INSERT INTO users
                    (
                        first_name,
                        last_name,
                        email,
                        password_hash,
                        phone_no,
                        role,
                        registered_date,
                        account_status
                    )
                VALUES (?, ?, ?, ?, ?, ?, NOW(), 'Active')
            ");

            $stmt->bind_param(
                "ssssss",
                $old['first_name'],
                $old['last_name'],
                $old['email'],
                $hash,
                $old['phone'],
                $old['role']
            );

            $stmt->execute();

            $userId = $conn->insert_id;

            $stmt->close();

            // Create customer profile
            if ($old['role'] === 'customer') {

                $stmt = $conn->prepare("
                    INSERT INTO customer
                        (user_id, shipping_city)
                    VALUES (?, ?)
                ");

                $stmt->bind_param(
                    "is",
                    $userId,
                    $old['city']
                );

            } else {

                // Create seller profile
                $stmt = $conn->prepare("
                    INSERT INTO seller
                        (
                            user_id,
                            store_name,
                            store_description,
                            business_city,
                            verification_status,
                            joined_date
                        )
                    VALUES (?, ?, ?, ?, 'Pending', NOW())
                ");

                $stmt->bind_param(
                    "isss",
                    $userId,
                    $old['store_name'],
                    $old['store_description'],
                    $old['city']
                );
            }

            $stmt->execute();
            $stmt->close();

            // Commit both inserts
            $conn->commit();

            $success = true;

            // Clear fields after successful registration
            foreach ($old as $key => $value) {
                $old[$key] = '';
            }

            $old['role'] = 'customer';

        } catch (mysqli_sql_exception $e) {

            $conn->rollback();

            error_log('TrustCart registration error: ' . $e->getMessage());

            if ((int) $e->getCode() === 1062) {
                $errors[] = 'This email address is already registered.';
            } else {
                $errors[] = 'Registration failed. Please try again.';
            }
        }
    }
}

$pageTitle = 'Register';
require 'includes/header.php';
?>

<div class="container">
    <div class="auth-card" style="max-width: 620px;">
        <div class="card shadow-soft">
            <div class="card-body p-4 p-md-5">

                <div class="text-center mb-4">
                    <h1 class="h4 fw-bold">
                        Create your <?= SITE_NAME ?> account
                    </h1>

                    <p class="small text-muted mb-0">
                        Register as a customer to shop, or as a seller to list products.
                    </p>
                </div>

                <?php if ($success): ?>
                    <div class="alert alert-success">
                        <h6 class="fw-bold">
                            <i class="fa-solid fa-circle-check me-1"></i>
                            Account created successfully!
                        </h6>

                        <p class="small mb-2">
                            Your account has been saved to the TrustCart database.
                            You can now proceed to login.
                        </p>

                        <a href="login.php" class="btn btn-success btn-sm">
                            Go to login
                        </a>
                    </div>
                <?php endif; ?>

                <?php if ($errors): ?>
                    <div class="alert alert-danger small">
                        <strong>Please fix the following:</strong>
                        <ul class="mb-0">
                            <?php foreach ($errors as $e): ?>
                                <li><?= h($e) ?></li>
                            <?php endforeach; ?>
                        </ul>
                    </div>
                <?php endif; ?>

                <form method="post" class="needs-validation" novalidate>

                    <!-- Account type -->
                    <div class="mb-3">
                        <label class="form-label small fw-semibold" for="role">
                            Account type
                        </label>

                        <select class="form-select" id="role" name="role" required>
                            <option value="customer"
                                <?= $old['role'] === 'customer' ? 'selected' : '' ?>>
                                Customer
                            </option>

                            <option value="seller"
                                <?= $old['role'] === 'seller' ? 'selected' : '' ?>>
                                Seller
                            </option>
                        </select>
                    </div>

                    <!-- Name -->
                    <div class="row g-3 mb-3">

                        <div class="col-md-6">
                            <label class="form-label small fw-semibold" for="first_name">
                                First name
                            </label>

                            <input
                                class="form-control"
                                id="first_name"
                                name="first_name"
                                value="<?= h($old['first_name']) ?>"
                                required
                                pattern="[A-Za-z' \-]{2,40}"
                            >

                            <div class="invalid-feedback">
                                2-40 letters.
                            </div>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label small fw-semibold" for="last_name">
                                Last name
                            </label>

                            <input
                                class="form-control"
                                id="last_name"
                                name="last_name"
                                value="<?= h($old['last_name']) ?>"
                                required
                                pattern="[A-Za-z' \-]{2,40}"
                            >

                            <div class="invalid-feedback">
                                2-40 letters.
                            </div>
                        </div>

                    </div>

                    <!-- Email and phone -->
                    <div class="row g-3 mb-3">

                        <div class="col-md-6">
                            <label class="form-label small fw-semibold" for="email">
                                Email
                            </label>

                            <input
                                type="email"
                                class="form-control"
                                id="email"
                                name="email"
                                value="<?= h($old['email']) ?>"
                                required
                            >

                            <div class="invalid-feedback">
                                Enter a valid email.
                            </div>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label small fw-semibold" for="phone">
                                Phone
                                <span class="text-muted fw-normal">(optional)</span>
                            </label>

                            <input
                                class="form-control"
                                id="phone"
                                name="phone"
                                value="<?= h($old['phone']) ?>"
                                pattern="\+?[0-9 ]{7,15}"
                                placeholder="+880 1XXX XXXXXX"
                            >

                            <div class="invalid-feedback">
                                7-15 digits.
                            </div>
                        </div>

                    </div>

                    <!-- City -->
                    <div class="mb-3">
                        <label class="form-label small fw-semibold" for="city">
                            City
                        </label>

                        <input
                            class="form-control"
                            id="city"
                            name="city"
                            value="<?= h($old['city']) ?>"
                            required
                        >

                        <div class="invalid-feedback">
                            Please enter your city.
                        </div>
                    </div>

                    <!-- Seller fields -->
                    <div id="sellerFields" class="border rounded p-3 mb-3 bg-light">

                        <div class="small-label mb-2">
                            <i class="fa-solid fa-store me-1"></i>
                            Store details (structured seller profile)
                        </div>

                        <div class="mb-3">
                            <label class="form-label small fw-semibold" for="store_name">
                                Store name
                            </label>

                            <input
                                class="form-control"
                                id="store_name"
                                name="store_name"
                                value="<?= h($old['store_name']) ?>"
                                minlength="3"
                            >

                            <div class="invalid-feedback">
                                At least 3 characters.
                            </div>
                        </div>

                        <div class="mb-2">
                            <label class="form-label small fw-semibold" for="store_description">
                                Store description
                            </label>

                            <textarea
                                class="form-control"
                                id="store_description"
                                name="store_description"
                                rows="2"
                                minlength="20"
                            ><?= h($old['store_description']) ?></textarea>

                            <div class="invalid-feedback">
                                At least 20 characters.
                            </div>
                        </div>

                        <div class="small text-muted">
                            New sellers start as
                            <strong>Pending verification</strong>
                            until an administrator reviews their business documents.
                        </div>

                    </div>

                    <!-- Password -->
                    <div class="row g-3 mb-3">

                        <div class="col-md-6">
                            <label class="form-label small fw-semibold" for="password">
                                Password
                            </label>

                            <input
                                type="password"
                                class="form-control"
                                id="password"
                                name="password"
                                required
                                minlength="8"
                                pattern="(?=.*[0-9])(?=.*[A-Za-z]).{8,}"
                            >

                            <div class="form-text">
                                8+ characters with letters and numbers.
                            </div>

                            <div class="invalid-feedback">
                                Use 8+ characters with letters and numbers.
                            </div>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label small fw-semibold" for="confirm_password">
                                Confirm password
                            </label>

                            <input
                                type="password"
                                class="form-control"
                                id="confirm_password"
                                name="confirm_password"
                                required
                            >

                            <div class="invalid-feedback">
                                Passwords must match.
                            </div>
                        </div>

                    </div>

                    <!-- Terms -->
                    <div class="form-check mb-3">

                        <input
                            class="form-check-input"
                            type="checkbox"
                            id="terms"
                            name="terms"
                            required
                        >

                        <label class="form-check-label small" for="terms">
                            I agree to the marketplace terms and confirm my information is accurate.
                        </label>

                        <div class="invalid-feedback">
                            You must agree before registering.
                        </div>
                    </div>

                    <!-- Submit -->
                    <button class="btn btn-primary w-100" type="submit">
                        Create account
                    </button>

                </form>

                <div class="text-center small mt-3">
                    Already registered?
                    <a href="login.php">Log in</a>
                </div>

            </div>
        </div>
    </div>
</div>

<?php require 'includes/footer.php'; ?>
