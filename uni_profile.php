<?php
require_once __DIR__ . "/php/db_connect.php";

<<<<<<< HEAD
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
=======
$university = $_GET['university'] ?? 'mcgill-university';

$universities = [

    'mcgill-university' => [
        'name' => 'McGill University',
        'id' => 1,
        'location' => 'Montreal, Canada',
        'logo' => 'media/Uni Logos/McGill logo.png',
        'description' => 'McGill University, founded in 1821, is one of Canada\'s best-known institutions of higher learning and one of the leading universities in the world. With over 300 different programs offered, McGill attracts bright minds from across Canada, and around the world.'
    ],

    'university-of-toronto' => [
        'name' => 'University of Toronto',
        'id' => 10,
        'location' => 'Toronto, Canada',
        'logo' => 'media/Uni Logos/UofT logo.png',
        'description' => 'The University of Toronto, founded in 1827, is consistently ranked as Canada\'s top university.'
    ],

    'nanyang-technological-university' => [
        'name' => 'Nanyang Technological University',
        'id' => 13,
        'location' => 'Singapore, Singapore',
        'logo' => 'media/Uni Logos/NTU logo.png',
        'description' => 'Nanyang Technological University, Singapore (NTU Singapore) is a premier technological university that develops leaders and creates societal impact through education, research, and service.'
    ],

    'tsinghua-university' => [
        'name' => 'Tsinghua University',
        'id' => 6,
        'location' => 'Beijing, China',
        'logo' => 'media/Uni Logos/Tsinghua logo.png',
        'description' => 'With the motto of “Self-discipline and Social Commitment” and the spirit of “Actions Speak Louder Than Words”, Tsinghua University is dedicated to the well-being of Chinese society and to world development. As one of China\’s most prestigious and influential universities, Tsinghua is committed to cultivating global citizens who will thrive in today’s world and become tomorrow’s leaders.'
    ],
	
    'univsersity-of-copenhagen' => [
        'name' => 'Univsersity of Copenhagen',
        'id' => 9,
        'location' => 'Copenhagen, Denmark',
        'logo' => 'media/Uni Logos/Copenhagen logo.png',
        'description' => 'Established in 1479, the University of Copenhagen is Denmark’s oldest university and one of Northern Europe’s leading research institutions. Driven by a commitment to academic freedom, scientific discovery, and societal progress, the university seeks to address complex global issues through education and research.'
    ],
	
    'waseda-university' => [
        'name' => 'Waseda University',
        'id' => 15,
        'location' => 'Tokyo, Japan',
        'logo' => 'media/Uni Logos/Waseda logo.png',
        'description' => 'Waseda University is one of the top Private not for Profit universities in Tokyo. It was founded on three principles: academic independence, practical innovation and enlightened citizenship. Waseda’s mission is to build leaders, and it does, producing seven prime ministers and countless other leaders in government, business, journalism, science, literature and the arts. Waseda is Japan’s most global campus, with over 5000 international students from 100 countries, and partnerships with over 600 prominent institutions in 84 countries.'
    ],

    'university-of-melbourne' => [
        'name' => 'University of Melbourne',
        'id' => 4,
        'location' => 'Melbourne, Australia',
        'logo' => 'media/Uni Logos/Melbourne logo.png',
        'description' => ' Established in 1853, the University of Melbourne is one of Australia\’s oldest universities and the first in Victoria. Today, the University’s vibrant community comprises over 50,000 students, including 40 per cent international students from more than 150 countries.'
    ],

    'university-of-strasbourg' => [
        'name' => 'University of Strasbourg',
        'id' => 14,
        'location' => 'Strasbourg, France',
        'logo' => 'media/Uni Logos/Strasbourg logo.png',
        'description' => 'The University of Strasbourg is made of three universities located in Strasbourg - Louis Pasteur, March Bloch and Robert Schuman - that merged in 2009 to form what is now the biggest university in France.'
    ],

    'university-of-munich' => [
        'name' => 'University of Munich',
        'id' => 2,
        'location' => 'Munich, Germany',
		'logo' => 'media/Uni Logos/LMU logo.png',
        'description' => 'Explore courses and exchange opportunities in Munich, Germany.'
    ],

    'university-of-leeds' => [
        'name' => 'University of Leeds',
        'id' => 3,
        'location' => 'Leeds, United Kingdom',
        'logo' => 'media/Uni Logos/Leeds logo.png',
        'description' => 'Established in 1904, the University of Leeds is one of the largest universities in the UK. It was one of the first colleges in the UK for students of all faiths and backgrounds, set up to challenge the exclusivity of Oxford and Cambridge.'
    ],

    'university-of-hong-kong' => [
        'name' => 'University of Hong Kong',
        'id' => 5,
        'location' => 'Hong Kong, China',
        'logo' => 'media/Uni Logos/Hong Kong logo.png',
        'description' => 'Founded in 1911, the University of Hong Kong is Hong Kong’s oldest and one of Asia’s most prestigious universities. With a strong commitment to academic excellence, innovation, and global engagement, HKU is dedicated to cultivating future leaders. Its diverse international community brings together students and scholars from around the world.'
    ],

    'university-of-korea' => [
        'name' => 'Korea University',
        'id' => 7,
        'location' => 'Seoul, South Korea',
        'logo' => 'media/Uni Logos/Korea logo.png',
        'description' => 'Founded in 1905, Korea University is one of South Korea’s oldest and most prestigious private universities. Guided by its founding principles of education for the nation and service to society, the university is committed to academic excellence, innovation, and global leadership. With a diverse international community and a strong emphasis on research and interdisciplinary learning, Korea University strives to cultivate talented individuals who will contribute to society and shape the future.'
    ],
	
    'carlos-III-university-of-madrid' => [
        'name' => 'Carlos III University of Madrid',
        'id' => 8,
        'location' => 'Madrid, Spain',
        'logo' => 'media/Uni Logos/Madrid logo.png',
        'description' => 'Founded in 1989, Carlos III University of Madrid is one of Spain’s leading public universities, recognized for its commitment to academic excellence, innovation, and international collaboration. Guided by the principles of merit, capacity, and equal opportunity, the university strives to develop well-rounded graduates with strong critical thinking and professional skills.'
    ],

    'university-of-edinburgh' => [
        'name' => 'University of Edinburgh',
        'id' => 11,
        'location' => 'Edinburgh, United Kingdom',
        'logo' => 'media/Uni Logos/Edinburgh logo.png',
        'description' => 'Established in 1583, the University of Edinburgh is one of the United Kingdom’s oldest and most distinguished universities. Renowned for its contributions to research, innovation, and intellectual development, the university is committed to fostering academic excellence and addressing global challenges. With a rich history and a diverse international student community, Edinburgh provides an inspiring environment for learning, discovery, and the development of future leaders.'
    ],

    'university-of-auckland' => [
        'name' => 'University of Auckland',
        'id' => 16,
        'location' => 'Auckland, New Zealand',
        'logo' => 'media/Uni Logos/Auckland logo.png',
        'description' => 'Founded in 1883, the University of Auckland is New Zealand’s largest and highest-ranked university, recognized for its commitment to academic excellence, research, and innovation. With a strong focus on sustainability, global engagement, and community impact, the university strives to create positive change through education and discovery.'
    ],

    'university-of-bologna' => [
        'name' => 'University of Bologna',
        'id' => 12,
        'location' => 'Bologna, Italy',
        'logo' => 'media/Uni Logos/Bologna logo.png',
        'description' => 'Founded in 1088, the University of Bologna is widely recognized as the oldest university in the Western world and one of Europe’s most historic academic institutions. Built on a tradition of independent thought, intellectual curiosity, and scholarly excellence, the university is dedicated to advancing knowledge through innovative teaching and research.'
    ],
>>>>>>> main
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
