<?php

$host = getenv("UNIVOYAGE_DB_HOST") ?: "localhost";
$port = getenv("UNIVOYAGE_DB_PORT") ?: "3306";
$dbname = getenv("UNIVOYAGE_DB_NAME") ?: "univoyage_merged";
$username = getenv("UNIVOYAGE_DB_USER") ?: "root";
$password = getenv("UNIVOYAGE_DB_PASSWORD");
if ($password === false) {
    $password = "";
}

try {
    $pdo = new PDO(
        "mysql:host=$host;port=$port;dbname=$dbname;charset=utf8mb4",
        $username,
        $password
    );

    $pdo->setAttribute(
        PDO::ATTR_ERRMODE,
        PDO::ERRMODE_EXCEPTION
    );

} catch (PDOException $e) {
    error_log("UniVoyage database connection failed: " . $e->getMessage());
    http_response_code(500);
    exit("Database connection failed. Check the local database settings and server log.");
}
?>