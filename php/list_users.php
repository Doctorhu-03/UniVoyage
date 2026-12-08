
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

$user_id = (int) $_SESSION["user_id"];

$stmt = $pdo->prepare(
    "SELECT
        u.user_id AS id,
        u.name,
        un.university_name AS school,
        u.major,
        CASE
            WHEN f.status = 'accepted' THEN 'friend'
            WHEN f.status = 'pending' AND f.user1_id = ? THEN 'sent'
            WHEN f.status = 'pending' THEN 'received'
            ELSE 'available'
        END AS relationship_status
    FROM users u
    JOIN universities un ON un.university_id = u.current_uni
    LEFT JOIN friendships f
        ON (f.user1_id = ? AND f.user2_id = u.user_id)
        OR (f.user1_id = u.user_id AND f.user2_id = ?)
    WHERE u.user_id <> ?
    ORDER BY u.name"
);
$stmt->execute([$user_id, $user_id, $user_id, $user_id]);

echo json_encode($stmt->fetchAll(PDO::FETCH_ASSOC));
?>
