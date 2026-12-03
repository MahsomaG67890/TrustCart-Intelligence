
<?php
require_once 'includes/config.php';
require_once 'includes/functions.php';
require_once 'includes/db_connect.php';

$error = '';
$email = '';
$selectedRole = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    $selectedRole = trim($_POST['role'] ?? '');
    $email = trim($_POST['email'] ?? '');
    $password = $_POST['password'] ?? '';

    // Validate inputs
    if (!in_array($selectedRole, ['customer', 'seller', 'admin'], true)) {
        $error = 'Please choose how you want to log in.';

    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $error = 'Please enter a valid email address.';

    } elseif ($password === '') {
        $error = 'Please enter your password.';

    } else {

        try {
            // Find the account by email
            $stmt = $conn->prepare("
                SELECT
                    user_id,
                    first_name,
                    last_name,
                    email,
                    password_hash,
                    role,
                    account_status
                FROM users
                WHERE email = ?
                LIMIT 1
            ");

            $stmt->bind_param("s", $email);
            $stmt->execute();

            $user = $stmt->get_result()->fetch_assoc();
            $stmt->close();

            // Verify password and account status
            if (
                !$user ||
                !password_verify($password, $user['password_hash'])
            ) {
                $error = 'Invalid email or password.';

            } elseif (strtolower($user['account_status']) !== 'active') {
                $error = 'This account is not active.';

            } elseif ($selectedRole === 'admin' &&
                      strtolower($user['role']) !== 'admin') {
                $error = 'This account does not have administrator access.';

            } elseif ($selectedRole === 'customer' &&
                      strtolower($user['role']) !== 'customer') {
                $error = 'This account is not registered as a customer.';

            } elseif ($selectedRole === 'seller' &&
                      strtolower($user['role']) !== 'seller') {
                $error = 'This account is not registered as a seller.';

            } else {

                // Confirm the matching customer/seller profile exists
                $profileValid = true;

                if ($selectedRole === 'customer') {
                    $check = $conn->prepare("
                        SELECT user_id
                        FROM customer
                        WHERE user_id = ?
                        LIMIT 1
                    ");
                    $check->bind_param("i", $user['user_id']);
                    $check->execute();
                    $profileValid = (bool) $check->get_result()->fetch_assoc();
                    $check->close();

                } elseif ($selectedRole === 'seller') {
                    $check = $conn->prepare("
                        SELECT user_id
                        FROM seller
                        WHERE user_id = ?
                        LIMIT 1
                    ");
                    $check->bind_param("i", $user['user_id']);
                    $check->execute();
                    $profileValid = (bool) $check->get_result()->fetch_assoc();
                    $check->close();
                }

                if (!$profileValid) {
                    $error = 'The selected account profile is unavailable.';

                } else {

                    // Protect against session fixation
                    session_regenerate_id(true);

                    // Clear any previous login information
                    unset(
                        $_SESSION['role'],
                        $_SESSION['name'],
                        $_SESSION['user_id'],
                        $_SESSION['seller_id']
                    );

                    // Store authenticated user details
                    $_SESSION['user_id'] = (int) $user['user_id'];
                    $_SESSION['role'] = $selectedRole;

                    $_SESSION['name'] = $selectedRole === 'admin' ? 'Admin' : trim(
                        $user['first_name'] . ' ' . $user['last_name']
                    );

                    if ($selectedRole === 'seller') {
                        // Seller primary key is users.user_id
                        $_SESSION['seller_id'] = (int) $user['user_id'];
                    }

                    $_SESSION['flash'] =
                        'Welcome back, ' . $_SESSION['name'] . '!';

                    // Redirect to the correct dashboard
                    if ($selectedRole === 'admin') {
                        header('Location: admin_dashboard.php');

                    } elseif ($selectedRole === 'seller') {
                        header('Location: seller_dashboard.php');

                    } else {
                        header('Location: customer_dashboard.php');
                    }

                    exit;
                }
            }

        } catch (mysqli_sql_exception $e) {
            error_log('TrustCart login error: ' . $e->getMessage());
            $error = 'Unable to log in right now. Please try again.';
        }
    }
}

$pageTitle = 'Log in';
require 'includes/header.php';
?>

<div class="container">
    <div class="auth-card">
        <div class="card shadow-soft">
            <div class="card-body p-4 p-md-5">

                <div class="text-center mb-4">
                    <span class="brand-mark mb-2"
                          style="width:48px;height:48px;font-size:22px;">
                        <i class="fa-solid fa-shield-halved"></i>
                    </span>

                    <h1 class="h4 fw-bold mt-2">
                        Log in to <?= SITE_NAME ?>
                    </h1>

                    <p class="small text-muted mb-0">
                        Customers, sellers and administrators use the same login.
                    </p>
                </div>

                <?php if ($error): ?>
                    <div class="alert alert-danger small py-2">
                        <?= h($error) ?>
                    </div>
                <?php endif; ?>

                <form method="post" class="needs-validation" novalidate>

                    <!-- Role -->
                    <div class="mb-3">
                        <label class="form-label small fw-semibold"
                               for="role">
                            Log in as
                        </label>

                        <select class="form-select"
                                id="role"
                                name="role"
                                required>

                            <option value="">Choose...</option>

                            <option value="customer"
                                <?= $selectedRole === 'customer' ? 'selected' : '' ?>>
                                Customer
                            </option>

                            <option value="seller"
                                <?= $selectedRole === 'seller' ? 'selected' : '' ?>>
                                Seller
                            </option>

                            <option value="admin"
                                <?= $selectedRole === 'admin' ? 'selected' : '' ?>>
                                Administrator
                            </option>
                        </select>

                        <div class="invalid-feedback">
                            Please choose a role.
                        </div>
                    </div>

                    <!-- Email -->
                    <div class="mb-3">
                        <label class="form-label small fw-semibold"
                               for="email">
                            Email
                        </label>

                        <input
                            type="email"
                            class="form-control"
                            id="email"
                            name="email"
                            value="<?= h($email) ?>"
                            required
                            autocomplete="email"
                            placeholder="name@example.com"
                        >

                        <div class="invalid-feedback">
                            Please enter a valid email.
                        </div>
                    </div>

                    <!-- Password -->
                    <div class="mb-3">
                        <label class="form-label small fw-semibold"
                               for="password">
                            Password
                        </label>

                        <input
                            type="password"
                            class="form-control"
                            id="password"
                            name="password"
                            required
                            autocomplete="current-password"
                        >

                        <div class="invalid-feedback">
                            Please enter your password.
                        </div>
                    </div>

                    <div class="d-flex justify-content-between align-items-center mb-3">

                        <div class="form-check">
                            <input class="form-check-input"
                                   type="checkbox"
                                   id="remember"
                                   disabled>

                            <label class="form-check-label small text-muted"
                                   for="remember">
                                Remember me (coming soon)
                            </label>
                        </div>

                        <span class="small text-muted">
                            Password reset coming soon
                        </span>
                    </div>

                    <button class="btn btn-primary w-100" type="submit">
                        Log in
                    </button>

                </form>

                <div class="text-center small mt-3">
                    No account?
                    <a href="register.php">Register here</a>
                </div>

            </div>
        </div>
    </div>
</div>

<?php require 'includes/footer.php'; ?>
