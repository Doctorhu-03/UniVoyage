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

$d = json_decode(file_get_contents("php://input"), true);
if (!$d || trim($d["name"] ?? "") === "") {
    http_response_code(400);
    exit(json_encode(["error" => "Name is required"]));
}

// Look up a premade university by name. Returns its id, or null if it doesn't exist.
function find_university(PDO $pdo, string $name): ?int {
    $stmt = $pdo->prepare("SELECT university_id FROM universities WHERE university_name = ?");
    $stmt->execute([trim($name)]);
    $id = $stmt->fetchColumn();
    return $id ? (int) $id : null;
}

// Resolve every school BEFORE touching the database, so bad input changes nothing
$home_id = find_university($pdo, $d["homeSchool"] ?? "");
if ($home_id === null) {
    http_response_code(400);
    exit(json_encode(["error" => "Unknown home university"]));
}

$want_ids = [];
foreach ($d["wantList"] ?? [] as $w) {
    $id = find_university($pdo, $w["school"] ?? "");
    if ($id === null) {
        http_response_code(400);
        exit(json_encode(["error" => "Unknown school: " . ($w["school"] ?? "")]));
    }
    $want_ids[] = $id;
}

$past_rows = [];
foreach ($d["pastList"] ?? [] as $p) {
    $id = find_university($pdo, $p["school"] ?? "");
    if ($id === null) {
        http_response_code(400);
        exit(json_encode(["error" => "Unknown school: " . ($p["school"] ?? "")]));
    }
    $past_rows[] = [$id, ($p["term"] ?? "") !== "" ? $p["term"] : null];
}

try {
    $pdo->beginTransaction();

    $pdo->prepare("UPDATE users
                   SET name = ?, age = ?, major = ?, year_of_study = ?, bio = ?, current_uni = ?
                   WHERE user_id = ?")
        ->execute([
            trim($d["name"]),
            !empty($d["age"]) ? (int) $d["age"] : null,
            trim($d["major"] ?? ""),
            trim($d["year"] ?? ""),
            trim($d["bio"] ?? ""),
            $home_id,
            $user_id
        ]);

    // Replace both exchange lists with what the page sent
    $pdo->prepare("DELETE FROM stud_uni WHERE user_id = ?")->execute([$user_id]);
    $ins = $pdo->prepare("INSERT IGNORE INTO stud_uni (user_id, wish_uni) VALUES (?, ?)");
    foreach ($want_ids as $id) $ins->execute([$user_id, $id]);

    $pdo->prepare("DELETE FROM past_exchanges WHERE user_id = ?")->execute([$user_id]);
    $ins = $pdo->prepare("INSERT INTO past_exchanges (user_id, university_id, term) VALUES (?, ?, ?)");
    foreach ($past_rows as [$id, $term]) $ins->execute([$user_id, $id, $term]);

    $pdo->commit();
    echo json_encode(["ok" => true]);
} catch (Exception $e) {
    if ($pdo->inTransaction()) $pdo->rollBack();
    http_response_code(500);
    echo json_encode(["error" => "Could not save profile"]);
}
?>
