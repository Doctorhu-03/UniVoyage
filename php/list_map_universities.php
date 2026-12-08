<!--
Page build by Antony Hu (261053771)

AI Usage:
 Lines 51-57 Generated using DeepSeek on Nov 30th, 2026
 Prompt/Purpose: "Why no work? Is it bad http request or is my json bad?
 where do i add/show an error message if the map data cannot be loaded."
--> 
<?php

header("Content-Type: application/json; charset=utf-8");
require_once __DIR__ . "/db_connect.php";

try {
    $universities = $pdo->query(
        "SELECT u.university_id, u.university_name, u.city, m.country,
                m.latitude, m.longitude, m.description
         FROM universities u
         JOIN university_map_data m ON m.university_id = u.university_id
         ORDER BY u.university_id"
    )->fetchAll(PDO::FETCH_ASSOC);

    $attractions = $pdo->query(
        "SELECT university_id, attraction_name, latitude, longitude
         FROM university_attractions
         ORDER BY university_id, attraction_id"
    )->fetchAll(PDO::FETCH_ASSOC);

    $data = [];
    foreach ($universities as $university) {
        $id = (int) $university["university_id"];
        $data[$id] = [
            "name" => $university["university_name"],
            "city" => $university["city"],
            "country" => $university["country"],
            "coordinates" => [(float) $university["latitude"], (float) $university["longitude"]],
            "description" => $university["description"],
            "attractions" => []
        ];
    }

    foreach ($attractions as $attraction) {
        $id = (int) $attraction["university_id"];
        if (isset($data[$id])) {
            $data[$id]["attractions"][] = [
                "name" => $attraction["attraction_name"],
                "coordinates" => [(float) $attraction["latitude"], (float) $attraction["longitude"]]
            ];
        }
    }

    echo json_encode(array_values($data), JSON_THROW_ON_ERROR);
} catch (PDOException | JsonException $error) {
    error_log("Unable to load map universities: " . $error->getMessage());
    http_response_code(500);
    echo json_encode(["error" => "Unable to load map data."]);
}
