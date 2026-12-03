<?php

session_start();

require_once "db_connect.php";

if (!isset($_SESSION["user_id"])) {
    http_response_code(401);
    exit(json_encode(["error" => "Not logged in"]));
}

$user_id = $_SESSION["user_id"];

$sql = "SELECT
            u.user_id,
            u.name,
            u.email,
            u.profile_url,
            u.age,
            u.major,
            u.year_of_study AS year,
            u.bio,
            un.university_name AS homeSchool
        FROM users u
        JOIN universities un
            ON u.current_uni = un.university_id
        WHERE u.user_id = ?";
        

$stmt = $pdo->prepare($sql);
$stmt->execute([$user_id]);

$user = $stmt->fetch(PDO::FETCH_ASSOC);

header("Content-Type: application/json");

echo json_encode($user);
?>