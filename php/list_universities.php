<!--
Page build by Antony Hu (261053771)
-->

<?php
session_start();
require_once __DIR__ . "/db_connect.php";
header("Content-Type: application/json");

if (!isset($_SESSION["user_id"])) {
    http_response_code(401);
    exit(json_encode(["error" => "Not logged in"]));
}

$stmt = $pdo->query(
    "SELECT university_name FROM universities ORDER BY university_name"
);

echo json_encode($stmt->fetchAll(PDO::FETCH_ASSOC));
?>
