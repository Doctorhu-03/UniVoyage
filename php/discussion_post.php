<?php

/* Page built by Lince Ketchate (261183147)
AI USAGE:
Lines 21-31 were generated using Claude AI. Prompt: "I want to make this page only accessible when a user is connected. 
What would the PHP and JS look like for such a constraint?" 

Lines 242-283 were generated using Claude AI. Prompt: "I have read that routing is necessary to distinguish the actions
I want to be possible through this page. How do I implement it here?"*/
session_start();
require_once __DIR__ . "/db_connect.php";

if (!isset($_SESSION["user_id"])) {
    http_response_code(401);
    exit(json_encode(["error" => "Not logged in"]));
}
$user_id = (int) $_SESSION["user_id"];
session_write_close(); 


function respond(array $data, int $status = 200): void
{
    http_response_code($status);
    echo json_encode($data, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES | JSON_INVALID_UTF8_SUBSTITUTE);
    exit;
}

function fail(string $message, int $status = 400): void
{
    respond(["error" => $message], $status);
}

function validate_text($value): string
{
    if (!is_string($value)) {
        fail("Message is required.");
    }
    $text = trim($value);
    if ($text === "") {
        fail("Write something before posting.");
    }
    if (mb_strlen($text, "UTF-8") > 500) {
        fail("Messages can be at most 500 characters.");
    }
    return $text;
}


// DATETIME values are stored in UTC (see UTC_TIMESTAMP() in the inserts); return epoch milliseconds
function to_ms(string $utcDatetime): int
{
    return (new DateTimeImmutable($utcDatetime, new DateTimeZone("UTC")))->getTimestamp() * 1000;
}

function placeholders(int $count): string
{
    return implode(",", array_fill(0, $count, "?"));
}

function post_exists(PDO $pdo, int $postId): bool
{
    $stmt = $pdo->prepare("SELECT 1 FROM board_posts WHERE post_id = ?");
    $stmt->execute([$postId]);
    return (bool) $stmt->fetchColumn();
}


// Actions
function list_posts(PDO $pdo, int $uid): void
{
    $universities = $pdo->query("SELECT university_name FROM universities ORDER BY university_name")->fetchAll(PDO::FETCH_COLUMN);

    $stmt = $pdo->prepare(
        "SELECT p.post_id, p.user_id, p.post_message, p.upload_time, u.name AS author,
                (SELECT COUNT(*) FROM board_post_likes l WHERE l.post_id = p.post_id) AS likes,
                EXISTS (SELECT 1 FROM board_post_likes l
                        WHERE l.post_id = p.post_id AND l.user_id = :uid) AS liked
         FROM board_posts p
         JOIN users u ON u.user_id = p.user_id
         ORDER BY p.upload_time DESC, p.post_id DESC
         LIMIT 200"
    );
    $stmt->execute([":uid" => $uid]);

    $posts = [];
    foreach ($stmt->fetchAll(PDO::FETCH_ASSOC) as $r) {
        $id = (int) $r["post_id"];
        $posts[$id] = [
            "id"        => $id,
            "author"    => $r["author"],
            "text"      => $r["post_message"],
            "createdAt" => to_ms($r["upload_time"]),
            "likes"     => (int) $r["likes"],
            "liked"     => (bool) (int) $r["liked"],
            "mine"      => (int) $r["user_id"] === $uid,
            "tags"      => [],
            "replies"   => [],
        ];
    }

    if ($posts) {
        $ids = array_keys($posts);
        $in = placeholders(count($ids));

        $stmt = $pdo->prepare(
            "SELECT t.post_id, un.university_name AS name
             FROM board_post_tags t
             JOIN universities un ON un.university_id = t.university_id
             WHERE t.post_id IN ($in)
             ORDER BY un.university_name"
        );
        $stmt->execute($ids);
        foreach ($stmt->fetchAll(PDO::FETCH_ASSOC) as $t) {
            $posts[(int) $t["post_id"]]["tags"][] = $t["name"];
        }

        $stmt = $pdo->prepare(
            "SELECT r.reply_id, r.post_id, r.user_id, r.reply_message, r.upload_time, u.name AS author
             FROM board_replies r
             JOIN users u ON u.user_id = r.user_id
             WHERE r.post_id IN ($in)
             ORDER BY r.upload_time, r.reply_id"
        );
        $stmt->execute($ids);
        foreach ($stmt->fetchAll(PDO::FETCH_ASSOC) as $r) {
            $posts[(int) $r["post_id"]]["replies"][] = [
                "id"        => (int) $r["reply_id"],
                "author"    => $r["author"],
                "text"      => $r["reply_message"],
                "createdAt" => to_ms($r["upload_time"]),
                "mine"      => (int) $r["user_id"] === $uid,
            ];
        }
    }

    $stmt = $pdo->prepare("SELECT name FROM users WHERE user_id = ?");
    $stmt->execute([$uid]);
    $me = (string) $stmt->fetchColumn();
    respond(["universities" => $universities, "posts" => array_values($posts), "me" => $me]);
}

function create_post(PDO $pdo, int $uid, array $input): void
{
    $text = validate_text($input["text"] ?? null);

    $tags = $input["tags"] ?? [];
    if (!is_array($tags)) {
        fail("Invalid tags.");
    }
    $tags = array_values(array_unique(array_filter($tags, "is_string")));
    if (count($tags) > 20) {
        fail("Too many tags.");
    }

    $pdo->beginTransaction();
    try {
        $stmt = $pdo->prepare(
            "INSERT INTO board_posts (user_id, post_message, upload_time) VALUES (?, ?, UTC_TIMESTAMP())"
        );
        $stmt->execute([$uid, $text]);
        $postId = (int) $pdo->lastInsertId();

        if ($tags) {
            // Unknown university names simply match nothing and are ignored
            $stmt = $pdo->prepare(
                "INSERT IGNORE INTO board_post_tags (post_id, university_id)
                 SELECT DISTINCT ?, university_id FROM universities WHERE university_name IN (" . placeholders(count($tags)) . ")"
            );
            $stmt->execute(array_merge([$postId], $tags));
        }
        $pdo->commit();
    } catch (Throwable $e) {
        if ($pdo->inTransaction()) {
            $pdo->rollBack();
        }
        throw $e;
    }

    respond(["id" => $postId], 201);
}

function toggle_like(PDO $pdo, int $uid, array $input): void
{
    $postId = $input["post_id"] ?? null;
    if (!post_exists($pdo, $postId)) {
        fail("Post not found.", 404);
    }

    $stmt = $pdo->prepare("DELETE FROM board_post_likes WHERE post_id = ? AND user_id = ?");
    $stmt->execute([$postId, $uid]);
    $liked = false;

    if ($stmt->rowCount() === 0) { // wasn't liked yet, so like it
        $pdo->prepare("INSERT IGNORE INTO board_post_likes (post_id, user_id) VALUES (?, ?)")
            ->execute([$postId, $uid]);
        $liked = true;
    }

    $stmt = $pdo->prepare("SELECT COUNT(*) FROM board_post_likes WHERE post_id = ?");
    $stmt->execute([$postId]);
    respond(["liked" => $liked, "likes" => (int) $stmt->fetchColumn()]);
}

function create_reply(PDO $pdo, int $uid, array $input): void
{
    $postId = $input["post_id"] ?? null;
    $text = validate_text($input["text"] ?? null);
    if (!post_exists($pdo, $postId)) {
        fail("Post not found.", 404);
    }

    $stmt = $pdo->prepare(
        "INSERT INTO board_replies (post_id, user_id, reply_message, upload_time) VALUES (?, ?, ?, UTC_TIMESTAMP())"
    );
    $stmt->execute([$postId, $uid, $text]);
    respond(["id" => (int) $pdo->lastInsertId()], 201);
}

// Only the author's own rows can be deleted. ON DELETE CASCADE removes a post's replies, likes and tags.
function delete_post(PDO $pdo, int $uid, array $input): void
{
    $postId = $input["post_id"] ?? null;
    $stmt = $pdo->prepare("DELETE FROM board_posts WHERE post_id = ? AND user_id = ?");
    $stmt->execute([$postId, $uid]);
    if ($stmt->rowCount() === 0) {
        fail("Post not found.", 404);
    }
    respond(["deleted" => true]);
}

function delete_reply(PDO $pdo, int $uid, array $input): void
{
    $replyId = $input["reply_id"] ?? null;
    $stmt = $pdo->prepare("DELETE FROM board_replies WHERE reply_id = ? AND user_id = ?");
    $stmt->execute([$replyId, $uid]);
    if ($stmt->rowCount() === 0) {
        fail("Reply not found.", 404);
    }
    respond(["deleted" => true]);
}

/* ---------- routing ---------- */

$action = $_GET["action"] ?? "";
$method = $_SERVER["REQUEST_METHOD"];
$allowed = ["list", "create_post", "toggle_like", "create_reply", "delete_post", "delete_reply"];

if (!in_array($action, $allowed, true)) {
    fail("Unknown action.", 404);
}

$isRead = ($action === "list");
if (($isRead && $method !== "GET") || (!$isRead && $method !== "POST")) {
    fail("Method not allowed.", 405);
}

$input = [];
if (!$isRead) {

    if (($_SERVER["HTTP_X_REQUESTED_WITH"] ?? "") !== "fetch") {
        fail("Bad request.", 400);
    }
    $input = json_decode(file_get_contents("php://input"), true);
    if (!is_array($input)) {
        fail("Invalid request body.");
    }
}

try {
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

    switch ($action) {
        case "list":         list_posts($pdo, $user_id); break;
        case "create_post":  create_post($pdo, $user_id, $input); break;
        case "toggle_like":  toggle_like($pdo, $user_id, $input); break;
        case "create_reply": create_reply($pdo, $user_id, $input); break;
        case "delete_post":  delete_post($pdo, $user_id, $input); break;
        case "delete_reply": delete_reply($pdo, $user_id, $input); break;
    }
} catch (Throwable $e) {
    error_log("discussion_api: " . $e->getMessage());
    respond(["error" => "Server error. Please try again."], 500);
}