<!--
Page build by Antony Hu (261053771)
-->
<?php
session_start();

if ($_SERVER["REQUEST_METHOD"] !== "POST") {
    header("Location: ../Signin.html");
    exit;
}

require_once __DIR__ . "/db_connect.php";

$email = trim($_POST["email"] ?? "");
$password = $_POST["password"] ?? "";

if (!filter_var($email, FILTER_VALIDATE_EMAIL) || $password === "") {
    showSignInError();
}

$stmt = $pdo->prepare("SELECT user_id, password FROM users WHERE email = ?");
$stmt->execute([$email]);
$user = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$user || !password_verify($password, $user["password"])) {
    showSignInError();
}

session_regenerate_id(true);
$_SESSION["user_id"] = (int) $user["user_id"];

header("Location: ../Landing_Page.html");
exit;

function showSignInError(): void
{
    http_response_code(401);
    echo '<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign-in error</title>
    <link rel="stylesheet" href="../css/registration_style.css">
    <link rel="stylesheet" href="../css/header_style.css">
</head>
<body>
    <main class="registration_box">
        <div class="main">
            <h1>Sign in failed</h1>
            <p>Email or password is incorrect.</p>
            <p><a href="../Signin.html">Try again</a></p>
        </div>
    </main>
</body>
</html>';
    exit;
}
?>
