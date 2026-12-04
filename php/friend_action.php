<?php
session_start();
require_once __DIR__ . "/db_connect.php";
header("Content-Type: application/json");

if (!isset($_SESSION["user_id"])) {
    http_response_code(401);
    exit(json_encode(["error" => "Not logged in"]));
}
$me = (int) $_SESSION["user_id"];

$d      = json_decode(file_get_contents("php://input"), true);
$other  = (int) ($d["id"] ?? 0);
$action = $d["action"] ?? "";

if ($other <= 0 || $other === $me) {
    http_response_code(400);
    exit(json_encode(["error" => "Invalid user"]));
}

if ($action === "accept") {
    // Only the receiver (user2) can accept a request sent by $other (user1)
    $stmt = $pdo->prepare("UPDATE friendships SET status = 'accepted'
                           WHERE user1_id = ? AND user2_id = ? AND status = 'pending'");
    $stmt->execute([$other, $me]);

} elseif ($action === "decline" || $action === "remove") {
    // Delete the row whichever direction it was created in
    $stmt = $pdo->prepare("DELETE FROM friendships
                           WHERE (user1_id = ? AND user2_id = ?) OR (user1_id = ? AND user2_id = ?)");
    $stmt->execute([$me, $other, $other, $me]);

} else {
    http_response_code(400);
    exit(json_encode(["error" => "Unknown action"]));
}

echo json_encode(["ok" => true]);
?>