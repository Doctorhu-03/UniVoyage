
<?php

/*
Page build by Antony Hu (261053771)
*/

$host = getenv("UNIVOYAGE_DB_HOST") ?: "127.0.0.1";
$port = getenv("UNIVOYAGE_DB_PORT") ?: "3306";
$dbname = getenv("UNIVOYAGE_DB_NAME") ?: "comp-307-db";
$username = getenv("UNIVOYAGE_DB_USER") ?: "cs307-user";
$password = getenv("UNIVOYAGE_DB_PASSWORD") ?: "eosFbBsS0h3IHkJrm6EU";

try {
    $pdo = new PDO(
        "mysql:host=$host;port=$port;dbname=$dbname;charset=utf8mb4",
        $username,
        $password,
        [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]
    );
} catch (PDOException $e) {
    error_log("UniVoyage database connection failed: " . $e->getMessage());
    http_response_code(500);
    exit("Database connection failed. Check the local database settings and server log.");
}
?>
