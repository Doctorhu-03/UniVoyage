<?php
require_once __DIR__ . "/db_connect.php";
header("Content-Type: application/json");

$stmt = $pdo->query(
    "SELECT university_name FROM universities ORDER BY university_name"
);

echo json_encode($stmt->fetchAll(PDO::FETCH_ASSOC));
?>
