<!--
Page build by Antony Hu (261053771)

AI Usage:
Line 16-29 and 80-85 Generated using DeepSeek on Nov 30th, 2026.
Prompt/Purpose: "my friend action endpoint is giving a json error, 
how can i check if the request body is valid json and make sure php 
always sends back a json error instead of breaking?"
-->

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

if ($action === "request") {
    $userExists = $pdo->prepare("SELECT user_id FROM users WHERE user_id = ?");
    $userExists->execute([$other]);
    if (!$userExists->fetchColumn()) {
        http_response_code(404);
        exit(json_encode(["error" => "User not found"]));
    }

    $existingFriendship = $pdo->prepare(
        "SELECT status, user1_id FROM friendships
         WHERE (user1_id = ? AND user2_id = ?) OR (user1_id = ? AND user2_id = ?)"
    );
    $existingFriendship->execute([$me, $other, $other, $me]);
    $existing = $existingFriendship->fetch(PDO::FETCH_ASSOC);

    if ($existing) {
        http_response_code(409);
        if ($existing["status"] === "accepted") {
            exit(json_encode(["error" => "You are already friends"]));
        }
        if ((int) $existing["user1_id"] === $other) {
            exit(json_encode(["error" => "This user has already sent you a request"]));
        }
        exit(json_encode(["error" => "You have already sent this user a request"]));
    }

    $stmt = $pdo->prepare(
        "INSERT INTO friendships (user1_id, user2_id, status) VALUES (?, ?, 'pending')"
    );
    $stmt->execute([$me, $other]);

} elseif ($action === "accept") {
    // Only the receiver (user2) can accept a request sent by $other (user1)
    $stmt = $pdo->prepare("UPDATE friendships SET status = 'accepted'
                           WHERE user1_id = ? AND user2_id = ? AND status = 'pending'");
    $stmt->execute([$other, $me]);

} elseif ($action === "cancel") {
    // Only the sender can cancel their own pending request.
    $stmt = $pdo->prepare("DELETE FROM friendships
                           WHERE user1_id = ? AND user2_id = ? AND status = 'pending'");
    $stmt->execute([$me, $other]);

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