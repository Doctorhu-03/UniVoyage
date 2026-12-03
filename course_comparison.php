<?php

$conn = new mysqli("localhost","root","","course_comparison");

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

$uni_query = "SELECT * FROM universities WHERE university_id != 1";
$universities = $conn -> query($uni_query);

$selected_uni = isset($_GET['university'])
    ? (int) $_GET['university']
    : 0;

$selected_level = isset($_GET['level'])
    ? (int) $_GET['level']
    : 0;

?>

<!DOCTYPE html>
<html lang="en">
  <head>
	<meta charset="UTF-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <link rel="stylesheet" href="css/comparison_style.css" />
	<link rel="stylesheet" href="css/header_style.css" />

    <title>UniVoyage Course Comparison Page</title>
  </head>
  <body>
    <nav> 
		<a href="Landing_Page.html" class="logo">
			<h1>
				<span class="uni">Uni</span><span class="voyage">Voyage</span>
			</h1>
		</a>

		<ul id="nav-menu">
			<li class="nav item">
				<a href="course_comparison.php" class="nav-link" id="nav-link" style="color: var(--secondary-color)">
					Compare Courses
				</a>
			</li>
			<li class="nav item">
				<a href="discussion.html" class="nav-link" id="nav-link">
					Discussion
				</a>
			</li>
			<li class="nav item">
				<a href="map.html" class="nav-link" id="nav-link">
					Map
				</a>
			</li>
			<li class="nav item">
				<a href="profile.html" class="nav-link" id="nav-link">
					My Profile
				</a>
			</li>
		</ul>
		
		<div class="hamburger" id="hamburger">
			<span class="row"></span>
			<span class="row"></span>
			<span class="row"></span>
		</div>
	</nav>
	
	<section class="banner" style="background-image: url('media/banner.jpg');">
		<div class="title">
			<h1 style="font-size:60px" > Compare McGill Classes to Schools of Interest </h1>
			<p style="font-size:40px"> Use our search tool to explore how to fufill all your credits while you are abroad. </p>
		</div>
	
		<form method="GET" action="Course_Comparison.php" class="search_box">
		
			<div class="uni_selector">
				<label for="uni-choice">Choose a University to Compare to McGill:</label>
				
				<select name="university" id="university" required>
						<option value="">Select a University</option>
					<?php while ($uni = $universities->fetch_assoc()) { ?>
						<option 
							value="<?php echo $uni['university_id']; ?>"
								
							<?php 
								echo ($selected_uni == $uni['university_id']) 
								? 'selected' 
								: ''; 
							?>
						> <?php echo htmlspecialchars($uni['university_name']); ?>
						
						</option>

					<?php } ?>
				</select>
			</div>
			
		
			<div class="level_selector">
				<label for="level_selector">Course Level:</label>
				<select name="level" id="level">
					<option value="0"> All Levels </option>
					<option value="1"<?php if ($selected_level == 1) echo 'selected' ?>> 100  </option>
					<option value="2" <?php if ($selected_level == 2)echo 'selected' ?>> 200 </option>
					<option value="3" <?php if ($selected_level == 3) echo 'selected' ?>> 300 </option>
					<option value="4" <?php if ($selected_level == 4) echo 'selected' ?>> 400 </option>
					<option value="5" <?php if ($selected_level == 5)echo 'selected' ?>> 500  </option>
				</select>
			</div>
			
			<button  type="submit">Submit</button>
	
		</form>
	</section>
	
	<section class="comparisons">
		<?php 
		if ($selected_uni > 0) {

			$uni_name_query = $conn->prepare(
				"SELECT university_name FROM universities WHERE university_id = ?"
			);
			
			$uni_name_query->bind_param("i", $selected_uni);
			$uni_name_query->execute();
			$uni_name = $uni_name_query->get_result()->fetch_assoc();
			
			echo "<h1>Course Comparisons</h1>";
			echo "<p>McGill University vs. ". htmlspecialchars($uni_name['university_name']). "</p>";
			
			$sql = "
				SELECT
					mc.course_code AS mcgill_code,
					mc.course_name AS mcgill_name,
					tc.course_code AS target_code,
					tc.course_name AS target_name,
					cc.is_available

				FROM courses mc

				INNER JOIN course_comparisons cc
					ON mc.course_id = cc.source_course_id
					AND cc.target_university_id = ?

				INNER JOIN course_equivalents ce
					ON cc.comparison_id = ce.comparison_id

				INNER JOIN courses tc
					ON ce.target_course_id = tc.course_id

				WHERE mc.university_id = 1
			";
				
				if ($selected_level > 0) {
					$sql .="AND mc.level_ =?";
				}
				
				$sql .= " ORDER BY mc.level_, mc.course_code";
				 
				$stmt = $conn->prepare($sql);

				if ($selected_level > 0) {
					$stmt->bind_param("ii", $selected_uni, $selected_level);
				} else {
					$stmt->bind_param("i", $selected_uni);
				}

				$stmt->execute();

				$result = $stmt->get_result();

			?>

        <div class="comparison-table">

            <table>

                <thead>
                    <tr>
                        <th colspan="2">McGill University</th>
                        <th colspan="2">
                            <?php echo htmlspecialchars($uni_name['university_name']); ?>
                        </th>
                        <th>Status</th>
                    </tr>

                    <tr>
                        <th>Course</th>
                        <th>Title</th>
                        <th>Course</th>
                        <th>Title</th>
                        <th>Availability</th>
                    </tr>
                </thead>

                <tbody>

                <?php

                if ($result->num_rows > 0) {

                    while ($row = $result->fetch_assoc()) {

                        ?>

                        <tr>

                            <!-- MCGILL COURSE -->

                            <td>
                                <?php echo htmlspecialchars($row['mcgill_code']); ?>
                            </td>

                            <td>
                                <?php echo htmlspecialchars($row['mcgill_name']); ?>
                            </td>


                            <!-- INTERNATIONAL COURSE -->

                            <td>
                                <?php
                                echo $row['target_code']
                                    ? htmlspecialchars($row['target_code'])
                                    : "—";
                                ?>
                            </td>

                            <td>
                                <?php
                                echo $row['target_name']
                                    ? htmlspecialchars($row['target_name'])
                                    : "—";
                                ?>
                            </td>


                            <!-- AVAILABILITY -->

                            <td>

                                <?php if ($row['is_available'] === null) { ?>

                                    <span class="not-reviewed">
                                        Not Reviewed
                                    </span>

                                <?php } elseif ($row['is_available']) { ?>

                                    <span class="available">
                                        Available
                                    </span>

                                <?php } else { ?>

                                    <span class="unavailable">
                                        Not Available
                                    </span>

                                <?php } ?>

                            </td>

                        </tr>

                        <?php

                    }

                } else {

                    echo "<tr><td colspan='5'>No courses found.</td></tr>";

                }

                ?>

                </tbody>

            </table>

        </div>

        <?php

} else {

    echo "<h2>Select a university to view course comparisons.</h2>";

}

?>

</section>

	
	<footer></footer>
	
	<script>
		const hamburger = document.getElementById('hamburger');
		const navMenu = document.getElementById("nav-menu");

		hamburger.addEventListener('click', () => {
			hamburger.classList.toggle('is-active');
			navMenu.classList.toggle('active');
		});
	</script>
  </body>
</html>