
<?php
/*
Page build by Antony Hu (261053771)
*/

session_start();
require_once __DIR__ . "/db_connect.php";
header("Content-Type: application/json");

if (!isset($_SESSION["user_id"])) {
    http_response_code(401);
    exit(json_encode(["error" => "Not logged in"]));
}

$user_id = (int) $_SESSION["user_id"];

// Load the signed-in user's basic profile and resolve their university name.
$stmt = $pdo->prepare(
    "SELECT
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
    JOIN universities un ON u.current_uni = un.university_id
    WHERE u.user_id = ?"
);
$stmt->execute([$user_id]);
$user = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$user) {
    http_response_code(404);
    exit(json_encode(["error" => "Profile not found"]));
}

// Friend rows can store either person as user1 or user2, so match both sides.
$stmt = $pdo->prepare(
    "SELECT u.user_id AS id, u.name, un.university_name AS school, u.major
    FROM friendships f
    JOIN users u ON u.user_id = IF(f.user1_id = ?, f.user2_id, f.user1_id)
    JOIN universities un ON un.university_id = u.current_uni
    WHERE (f.user1_id = ? OR f.user2_id = ?) AND f.status = 'accepted'"
);
$stmt->execute([$user_id, $user_id, $user_id]);
$user["friends"] = $stmt->fetchAll(PDO::FETCH_ASSOC);

$stmt = $pdo->prepare(
    "SELECT u.user_id AS id, u.name, un.university_name AS school, u.major
    FROM friendships f
    JOIN users u ON u.user_id = f.user1_id
    JOIN universities un ON un.university_id = u.current_uni
    WHERE f.user2_id = ? AND f.status = 'pending'"
);
$stmt->execute([$user_id]);
$user["requests"] = $stmt->fetchAll(PDO::FETCH_ASSOC);

// Convert university IDs in the relationship tables to names for the page.
$stmt = $pdo->prepare(
    "SELECT un.university_name AS school
    FROM stud_uni su
    JOIN universities un ON un.university_id = su.wish_uni
    WHERE su.user_id = ?
    ORDER BY su.wishlist_id"
);
$stmt->execute([$user_id]);
$user["wantList"] = $stmt->fetchAll(PDO::FETCH_ASSOC);

$stmt = $pdo->prepare(
    "SELECT un.university_name AS school, pe.term
    FROM past_exchanges pe
    JOIN universities un ON un.university_id = pe.university_id
    WHERE pe.user_id = ?
    ORDER BY pe.exchange_id"
);
$stmt->execute([$user_id]);
$user["pastList"] = $stmt->fetchAll(PDO::FETCH_ASSOC);

$stmt = $pdo->prepare(
    "SELECT p.post_message AS title,
            DATE_FORMAT(p.upload_time, '%b %e, %Y') AS date,
            (SELECT COUNT(*) FROM board_replies r WHERE r.post_id = p.post_id) AS replies
     FROM board_posts p
     WHERE p.user_id = ?
     ORDER BY p.upload_time DESC, p.post_id DESC"
);
$stmt->execute([$user_id]);
$user["activity"] = array_map(
    static function (array $post): array {
        return [
            "type" => "posted",
            "title" => $post["title"],
            "date" => $post["date"],
            "replies" => (int) $post["replies"]
        ];
    },
    $stmt->fetchAll(PDO::FETCH_ASSOC)
);

echo json_encode($user);
?>
