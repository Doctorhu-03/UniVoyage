<!--
Page build by Antony Hu (261053771)
-->
<?php
session_start();

if ($_SERVER["REQUEST_METHOD"] !== "POST") {
    header("Location: ../Registration.html");
    exit;
}

require_once __DIR__ . "/db_connect.php";

function showRegistrationError(string $message, int $status = 400): void
{
    http_response_code($status);
    $safeMessage = htmlspecialchars($message, ENT_QUOTES, "UTF-8");
    echo "<!DOCTYPE html>
<html lang=\"en\">
<head>
    <meta charset=\"UTF-8\">
    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">
    <title>Registration error</title>
    <link rel=\"stylesheet\" href=\"../css/registration_style.css\">
</head>
<body>
    <div class=\"registration_box\">
        <div class=\"main\">
            <h1>Registration error</h1>
            <p>{$safeMessage}</p>
            <p><a href=\"../Registration.html\">Return to registration</a></p>
        </div>
    </div>
</body>
</html>";
    exit;
}

$name = trim($_POST["name"] ?? "");
$email = trim($_POST["email"] ?? "");
$password = $_POST["psw"] ?? "";
$passwordRepeat = $_POST["psw-repeat"] ?? "";
$universityName = trim($_POST["unis"] ?? "");

if ($name === "" || strlen($name) > 128) {
    showRegistrationError("Enter a name that is no longer than 128 characters.");
}

if (!filter_var($email, FILTER_VALIDATE_EMAIL) || strlen($email) > 255) {
    showRegistrationError("Enter a valid email address.");
}

if (strlen($password) < 8) {
    showRegistrationError("Your password must be at least 8 characters long.");
}

if ($password !== $passwordRepeat) {
    showRegistrationError("The passwords do not match.");
}

if ($universityName === "") {
    showRegistrationError("Choose your current university.");
}

$universityQuery = $pdo->prepare(
    "SELECT university_id FROM universities WHERE university_name = ?"
);
$universityQuery->execute([$universityName]);
$universityId = $universityQuery->fetchColumn();

if (!$universityId) {
    showRegistrationError("The selected university was not found.");
}

$existingUserQuery = $pdo->prepare("SELECT user_id FROM users WHERE email = ?");
$existingUserQuery->execute([$email]);

if ($existingUserQuery->fetchColumn()) {
    showRegistrationError("An account with that email already exists.");
}

$passwordHash = password_hash($password, PASSWORD_DEFAULT);
$createUser = $pdo->prepare(
    "INSERT INTO users (name, email, password, current_uni)
     VALUES (?, ?, ?, ?)"
);

try {
    $createUser->execute([$name, $email, $passwordHash, $universityId]);
} catch (PDOException $error) {
    if ($error->getCode() === "23000") {
        showRegistrationError("An account with that email already exists.");
    }

    error_log("Could not create UniVoyage account: " . $error->getMessage());
    showRegistrationError("We could not create your account. Please try again later.", 500);
}

session_regenerate_id(true);
$_SESSION["user_id"] = (int) $pdo->lastInsertId();

header("Location: ../Landing_Page.html");
exit;
?>
