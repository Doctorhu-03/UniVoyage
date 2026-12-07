<?php
require_once __DIR__ . "/php/db_connect.php";

$requestedUniversity = trim((string) ($_GET['university'] ?? 'mcgill-university'));
$universities = $pdo->query(
    "SELECT university_id, university_name, city, country, description
     FROM universities
     ORDER BY university_name"
)->fetchAll(PDO::FETCH_ASSOC);

$logos = [
    'mcgill-university' => 'media/Uni Logos/McGill logo.png',
    'university-of-toronto' => 'media/Uni Logos/UofT logo.png',
    'national-university-of-singapore' => 'media/Uni Logos/NUS logo.png',
    'nanyang-technological-university' => 'media/Uni Logos/NTU logo.png',
    'tsinghua-university' => 'media/Uni Logos/Tsinghua logo.png',
    'waseda-university' => 'media/Uni Logos/Waseda logo.png',
    'university-of-melbourne' => 'media/Uni Logos/Melbourne logo.png',
    'university-of-strasbourg' => 'media/Uni Logos/Strasbourg logo.png',
    'university-of-munich' => 'media/Uni Logos/LMU logo.png',
    'university-of-leeds' => 'media/Uni Logos/Leeds logo.jpg'
];

$currentUniversity = null;
foreach ($universities as $universityRow) {
    $slug = strtolower(str_replace(' ', '-', trim($universityRow['university_name'])));
    $matchesId = ctype_digit($requestedUniversity)
        && (int) $requestedUniversity === (int) $universityRow['university_id'];

    if ($matchesId || $requestedUniversity === $slug) {
        $currentUniversity = [
            'id' => (int) $universityRow['university_id'],
            'name' => $universityRow['university_name'],
            'location' => $universityRow['city'] . ', ' . $universityRow['country'],
            'logo' => $logos[$slug] ?? '',
            'description' => $universityRow['description'] ?? ''
        ];
        break;
    }
}

if ($currentUniversity === null) {
    foreach ($universities as $universityRow) {
        if ((int) $universityRow['university_id'] === 1) {
            $currentUniversity = [
                'id' => 1,
                'name' => $universityRow['university_name'],
                'location' => $universityRow['city'] . ', ' . $universityRow['country'],
                'logo' => $logos['mcgill-university'],
                'description' => $universityRow['description'] ?? ''
            ];
            break;
        }
    }
}
?>

<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <link rel="stylesheet" href="css/uni_profile_style.css" />

    <title>University Profile</title>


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
				<a href="Course_Comparison.html" class="nav-link" id="nav-link">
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
				<a href="my_profile.html" class="nav-link" id="nav-link">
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
    
    <div class="container">
    
        <div class="uni-header view">
            <?php if (!empty($currentUniversity['logo'])): ?>
                <img class="uni-logo" src="<?php echo htmlspecialchars($currentUniversity['logo']); ?>" alt="University Logo">
            <?php endif; ?>

            <div class="uni-info">

                <h1>
                    <br>
                    <span class="uni-name">
                        <?php echo htmlspecialchars($currentUniversity['name']); ?>
                    </span>
                </h1>
        
                <div class="uni-location">
                    <?php echo htmlspecialchars($currentUniversity['location']); ?>
                    <br><br>
                </div>
        
                <p class="description">
                    <?php echo htmlspecialchars($currentUniversity['description']); ?>
                </p>
        
            </div>
        </div>

        <!-- Navigation Menu -->
    
        <div class="tabs">
    
            <button class="tab active" onclick="openTab('courses', this)">
                <b>Courses</b>
            </button>
    
            <button class="tab" onclick="openTab('people', this)">
                <b>People</b>
            </button>
    
        </div>
    
        <!--Courses offered-->
        <div id="courses" class="tab-content active">
    
            <h2>Available Courses</h2>
    
            <table class="course-list">
                <thead>
                    <tr class="course-names">
                        <th>Course</th>
                        <th>Title</th>    
                    </tr>
                </thead> 
                <tbody id="courseRows">

                </tbody>
            </table>
    
        </div>    
    
        <!--People (Friends and others)-->
        <div id="people" class="people-tab tab-content">
    
            <h2>People</h2>
            <p>See other users also interested in this university</p><br>
            
            <div class="search-bar">
                <span class="search-icon">&#9906;</span>
                <input type="text" placeholder="Find a user" id="userSearch">
            </div>

            <hr class="divider">
    
            <div id="friends-content">
              <h3>Friends</h3>
              <ul class="friends-list" id="friendsList">
                <li class="user-list-item">
                    <img src="media/post.jpg" class="profile-picture">
                    <p class="user-name">Friend's Name</p>
                    <button class="following-button">Following</button>
                </li>
              </ul>
            </div>

            <hr class="divider">

            <div id="other-users">
              <h3>Other Users</h3>
              <ul class="users-list" id="usersList">
                <li class="user-list-item">
                    <img src="media/post.jpg" class="profile-picture">
                    <p class="user-name">User's Name</p>
                    <button class="follow-button">Add Friend</button>
                </li>
              </ul>
            </div>
    
        </div>
    
    </div>
    
    
    <!-- JAVASCRIPT -->
    
    <script>
    
        function openTab(tabName, button) {
    
            // Hide all tab contents
            let contents = document.getElementsByClassName("tab-content");
    
            for (let i = 0; i < contents.length; i++) {
    
                contents[i].classList.remove("active");
    
            }
    
            // Remove active styling from all buttons
            let buttons = document.getElementsByClassName("tab");
    
            for (let i = 0; i < buttons.length; i++) {
    
                buttons[i].classList.remove("active");
    
            }
    
    
            // Display the selected tab
            document.getElementById(tabName).classList.add("active");
    
    
            // Highlight the selected button
            button.classList.add("active");
    
        }
    
    </script>
    
	<script>
		const hamburger = document.getElementById('hamburger');
		const navMenu = document.getElementById("nav-menu");

		hamburger.addEventListener('click', () => {
			hamburger.classList.toggle('is-active');
			navMenu.classList.toggle('active');
		});
	</script>

<script src="js/courses.js"></script>
<script>
    // ID comes from PHP, so the URL only needs ?university=slug
    const universityID = <?php echo (int) $currentUniversity['id']; ?>;

    function loadCourses() {
        const courseRows = document.getElementById("courseRows");

        const universityCourses = courses.filter(course =>
            course.uni_id === universityID
        );

        courseRows.innerHTML = "";

        if (universityCourses.length === 0) {
            courseRows.innerHTML =
                "<tr><td colspan='2'>No courses available.</td></tr>";
            return;
        }

        universityCourses.forEach(course => {
            const row = document.createElement("tr");
            row.className = "course";

            const code = document.createElement("td");
            code.textContent = course.course_code;

            const name = document.createElement("td");
            name.textContent = course.course_name;

            row.appendChild(code);
            row.appendChild(name);
            courseRows.appendChild(row);
        });
    }

    loadCourses();
</script>
  </body>
</html>
