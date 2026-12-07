<?php
require_once __DIR__ . "/db_connect.php";
header("Content-Type: application/json");

$universities = $pdo->query(
    "SELECT university_id, university_name, city, country, latitude, longitude, description
     FROM universities
     ORDER BY university_name"
)->fetchAll(PDO::FETCH_ASSOC);

$attractions = $pdo->query(
    "SELECT university_id, attraction_name, latitude, longitude
     FROM university_attractions
     ORDER BY attraction_id"
)->fetchAll(PDO::FETCH_ASSOC);

$attractionsByUniversity = [];
foreach ($attractions as $attraction) {
    $universityId = (int) $attraction["university_id"];
    if (!isset($attractionsByUniversity[$universityId])) {
        $attractionsByUniversity[$universityId] = [];
    }

    $attractionsByUniversity[$universityId][] = [
        "name" => $attraction["attraction_name"],
        "coordinates" => [
            (float) $attraction["latitude"],
            (float) $attraction["longitude"]
        ]
    ];
}

$result = [];
foreach ($universities as $university) {
    $universityId = (int) $university["university_id"];
    $result[] = [
        "id" => $universityId,
        "name" => $university["university_name"],
        "city" => $university["city"],
        "country" => $university["country"],
        "coordinates" => [
            (float) $university["latitude"],
            (float) $university["longitude"]
        ],
        "description" => $university["description"],
        "attractions" => $attractionsByUniversity[$universityId] ?? []
    ];
}

echo json_encode($result);
?>
