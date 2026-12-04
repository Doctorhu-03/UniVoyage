-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 04, 2026 at 05:01 PM
-- Server version: 10.11.16-MariaDB
-- PHP Version: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `course_comparison`
--

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

CREATE TABLE `courses` (
  `course_id` int(11) NOT NULL,
  `university_id` int(11) NOT NULL,
  `level_` int(11) DEFAULT NULL,
  `course_code` varchar(30) NOT NULL,
  `course_name` varchar(300) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `courses`
--

INSERT INTO `courses` (`course_id`, `university_id`, `level_`, `course_code`, `course_name`) VALUES
(1, 1, 0, 'COMPXXX', 'Computer Science (Sci) XXX'),
(2, 1, 1, 'COMP1XX', 'Computer Science (Sci) 1XX'),
(3, 1, 2, 'COMP2XX', 'Computer Science (Sci) 2XX'),
(4, 1, 3, 'COMP3XX', 'Computer Science (Sci) 3XX'),
(5, 1, 4, 'COMP4XX', 'Computer Science (Sci) 4XX'),
(6, 1, 5, 'COMP5XX', 'Computer Science (Sci) 5XX'),
(7, 1, 2, 'COMP202', 'Foundations of Programming'),
(8, 1, 2, 'COMP204', 'Computer Programming for Life Sciences'),
(9, 1, 2, 'COMP206', 'Introduction to Software Systems'),
(10, 1, 2, 'COMP250', 'Introduction to Computer Science'),
(11, 1, 2, 'COMP251', 'Algorithms and Data Structures'),
(12, 1, 2, 'COMP252', 'Honours Algorithms and Data Structures'),
(13, 1, 2, 'COMP273', 'Introduction to Computer Systems'),
(14, 1, 3, 'COMP302', 'Programming Languages and Paradigms'),
(15, 1, 3, 'COMP303', 'Software Design'),
(16, 1, 3, 'COMP307', 'Principles of Web Development'),
(17, 1, 3, 'COMP308', 'Computer Systems Lab'),
(18, 1, 3, 'COMP310', 'Operating Systems'),
(19, 1, 3, 'COMP322', 'Introduction to C++'),
(20, 1, 3, 'COMP330', 'Theory of Computation'),
(21, 1, 3, 'COMP350', 'Numerical Computing'),
(22, 1, 3, 'COMP360', 'Algorithm Design'),
(23, 1, 3, 'COMP370', 'Introduction to Data Science'),
(24, 1, 4, 'COMP401', 'Project in Biology and Computer Science'),
(25, 1, 4, 'COMP409', 'Concurrent Programming'),
(26, 1, 4, 'COMP417', 'Introduction to Robotics and Intelligent Systems'),
(27, 1, 4, 'COMP421', 'Database Systems'),
(28, 1, 4, 'COMP424', 'Artificial Intelligence'),
(29, 1, 4, 'COMP462', 'Computational Biology Methods'),
(30, 1, 4, 'COMP499', 'Undergraduate Bioinformatics Seminar'),
(31, 1, 5, 'COMP520', 'Compiler Design'),
(32, 1, 5, 'COMP521', 'Modern Computer Games'),
(33, 1, 5, 'COMP525', 'Formal Verification'),
(34, 1, 5, 'COMP526', 'Probabilistic Reasoning and AI'),
(35, 1, 5, 'COMP529', 'Software Architecture'),
(36, 1, 5, 'COMP533', 'Model-Driven Software Development'),
(37, 1, 5, 'COMP535', 'Computer Networks 1'),
(38, 1, 5, 'COMP540', 'Matrix Computations'),
(39, 1, 5, 'COMP547', 'Cryptography and Data Security'),
(40, 1, 5, 'COMP550', 'Natural Language Processing'),
(41, 1, 5, 'COMP551', 'Applied Machine Learning'),
(42, 1, 5, 'COMP552', 'Combinatorial Optimization'),
(43, 1, 5, 'COMP557', 'Fundamentals of Computer Graphics'),
(44, 1, 5, 'COMP558', 'Fundamentals of Computer Vision'),
(45, 1, 5, 'COMP561', 'Computational Biology Methods and Research'),
(46, 1, 5, 'COMP564', 'Computational Gene Regulation'),
(47, 1, 5, 'COMP566', 'Discrete Optimization 1'),
(48, 1, 5, 'COMP567', 'Discrete Optimization 2'),
(49, 2, NULL, 'IN2003', 'Efficient Algorithms and Data Structures'),
(50, 2, NULL, 'IN0006', 'Introduction to Software Engineering'),
(51, 2, NULL, 'IN2004', 'Efficient Algorithms and Data Structures II'),
(52, 2, NULL, 'IN0012', 'Bachelor Practical Course'),
(53, 2, NULL, 'IN2147', 'Parallel Programming'),
(54, 2, NULL, 'CIT3330000', 'Introduction to Mobile Robotics'),
(55, 2, NULL, 'CIT433028', 'Foundations of Modern Robotics'),
(56, 2, NULL, '19301510', 'Database Systems'),
(57, 2, NULL, 'IN0008', 'Fundamentals of Databases'),
(58, 2, NULL, 'IN2062', 'Techniques in Artificial Intelligence'),
(59, 2, NULL, 'IN2406', 'Fundamentals of Artificial Intelligence'),
(60, 2, NULL, 'EI78074', 'Intelligent Machine Programming Lab'),
(61, 2, NULL, 'IN2018', 'Augmented Reality'),
(62, 2, NULL, 'IN2106', 'Intelligent Machine Programming Lab'),
(63, 2, NULL, 'IN2111', '3D User Interfaces'),
(64, 2, NULL, 'IN2305', 'Cyber-Physical Systems'),
(65, 2, NULL, 'IN2064', 'Machine Learning'),
(66, 2, NULL, '0000000744', 'Autonomous Drone Racing Project Course'),
(67, 2, NULL, '0000004107', 'Foundations and Applications of Graph Neural Networks'),
(68, 2, NULL, 'CIT4310008', 'Brain-inspired Computing for AI'),
(69, 2, NULL, 'IN2183', 'Modern Trends in High Performance Computing'),
(70, 2, NULL, 'IN2356', 'Autonomous Driving'),
(71, 2, NULL, 'EI70270', 'Neuroprosthetics'),
(72, 2, NULL, 'EI78053', 'Project Laboratory Brain-Computer'),
(73, 2, NULL, 'IN40025', 'Praktikum: Developing Reliable Decoders for a Brain-Computer-Interface'),
(74, 3, NULL, 'COMP3943', 'Algorithms & Complexity'),
(75, 3, NULL, 'COMP3011', 'Web Services and Web Data'),
(76, 3, NULL, 'COMP3221', 'Parallel Computation'),
(77, 3, NULL, 'COMP3270', 'High-performance Computing'),
(78, 3, NULL, 'COMP3631', 'Intelligent Systems and Robotics'),
(79, 3, NULL, 'COMP3611', 'Machine Learning'),
(80, 3, NULL, 'COMP3771', 'User Adaptive Intelligent Systems'),
(81, 3, NULL, 'COMP3911', 'Secure Computing'),
(82, 3, NULL, 'COMP3940', 'Graph Algorithms and Complexity Theory'),
(83, 3, NULL, 'COMP3211', 'Distributed Systems'),
(84, 3, NULL, 'COMP3212', 'Resilient Distributed Systems'),
(85, 3, NULL, 'COMP3223', 'Cryptography & Secure systems'),
(86, 3, NULL, 'COMP3620', 'Neural Networks & Deep Learning'),
(87, 3, NULL, 'COMP3260', 'Neural Networks & Deep Learning'),
(88, 3, NULL, 'COMP3910', 'Combinatorial Optimism'),
(89, 3, NULL, 'COMP3811', 'Computer Graphics'),
(90, 3, NULL, 'COMP3812', 'Computer Graphics'),
(91, 4, NULL, 'COMP10003', 'Media Computation'),
(92, 4, NULL, 'COMP10001', 'Foundations of Computing'),
(93, 4, NULL, 'COMP90050', 'Introduction to Programming'),
(94, 4, NULL, 'COMP10002', 'Foundations of Algorithms'),
(95, 4, NULL, 'SWEN30006', 'Software Modelling and Design'),
(96, 4, NULL, 'MAST30028', 'Numerical Methods & Scientific Computing'),
(97, 4, NULL, 'COMP90071', 'The Art of Scientific Computing'),
(98, 4, NULL, 'COMP90083', 'Computational Modelling and Simulation'),
(99, 4, NULL, 'INFO20003', 'Database Systems'),
(100, 4, NULL, 'COMP30024', 'Artificial Intelligence'),
(101, 4, NULL, 'COMP90051', 'Statistical Machine Learning'),
(102, 4, NULL, 'COMP30013', 'Advanced Studies in Computing'),
(103, 4, NULL, 'COMP10003', 'Computational Genomics'),
(104, 4, NULL, 'COMP30027', 'Machine Learning'),
(105, 4, NULL, 'COMP90049', 'Introduction to Machine Learning'),
(106, 4, NULL, 'MAST30027', 'Modern Applied Statistics'),
(107, 5, NULL, 'CCAI9006', 'AI and the Bio-Revolution'),
(108, 5, NULL, 'CCST9077', 'The Quantum Revolution: From Secret Codes to Black Holes'),
(109, 5, NULL, 'COMP3316', 'Quantum Information and Computation'),
(110, 5, NULL, 'COMP3231', 'Computer Architecture'),
(111, 5, NULL, 'COMP3258', 'Functional Programming'),
(112, 5, NULL, 'COMP3259', 'Principles of Programming Languages'),
(113, 5, NULL, 'COMP3297', 'Software Engineering'),
(114, 5, NULL, 'COMP3322', 'Modern Technologies on World Wide Web'),
(115, 5, NULL, 'COMP3407', 'Scientific Computing'),
(116, 5, NULL, 'COMP3251', 'Algorithm Design'),
(117, 5, NULL, 'COMP2501', 'Introduction to Data Science'),
(118, 5, NULL, 'COMP3312', 'Law and ethics in data science'),
(119, 5, NULL, 'COMP3330', 'Interactive Mobile Application Design and Programming'),
(120, 5, NULL, 'COMP3355', 'Cybersecurity'),
(121, 5, NULL, 'COMP3516', 'Data analytics for IoT'),
(122, 5, NULL, 'ELEC3644', 'Advanced mobile apps development'),
(123, 5, NULL, 'COMP3356', 'Robotics'),
(124, 5, NULL, 'COMP3270', 'Introduction to Artificial Intelligence'),
(125, 5, NULL, 'COMP3353', 'Bioinformatics'),
(126, 5, NULL, 'COMP3520', 'Special topics in data science'),
(127, 5, NULL, 'ELEC3543', 'Advanced Systems Programming'),
(128, 5, NULL, 'ELEC4542', 'Introduction to deep Learning for computer vision'),
(129, 5, NULL, 'ELEC4547', 'Emerging Technology for VR/AR'),
(130, 5, NULL, 'FITE3010', 'Big Data and Data Mining'),
(131, 5, NULL, 'COMP3329', 'Computer game design and programming'),
(132, 5, NULL, 'ELEC3443', 'Computer Networks'),
(133, 5, NULL, 'COMP3357', 'Cryptography'),
(134, 5, NULL, 'COMP3314', 'Introduction to Machine Learning'),
(135, 5, NULL, 'COMP3271', 'Computer Graphics'),
(136, 5, NULL, 'COMP3317', 'Computer vision'),
(137, 5, NULL, 'DASE3156', 'Computer vision and applications'),
(138, 5, NULL, 'COMP3323', 'Advanced database systems'),
(139, 5, NULL, 'COMP3366', 'Quantum Algorithms and Computer Architecture'),
(140, 5, NULL, 'FITE3012', 'E-payment and Crypto-currency'),
(141, 5, NULL, 'FITE1010', 'Introduction to financial technologies');

-- --------------------------------------------------------

--
-- Table structure for table `course_comparisons`
--

CREATE TABLE `course_comparisons` (
  `comparison_id` int(11) NOT NULL,
  `source_course_id` int(11) NOT NULL,
  `target_university_id` int(11) NOT NULL,
  `is_available` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `course_comparisons`
--

INSERT INTO `course_comparisons` (`comparison_id`, `source_course_id`, `target_university_id`, `is_available`) VALUES
(1, 11, 2, 1),
(2, 15, 2, 1),
(3, 22, 2, 1),
(4, 4, 2, 1),
(5, 25, 2, 1),
(6, 26, 2, 1),
(7, 27, 2, 1),
(8, 28, 2, 1),
(9, 5, 2, 1),
(10, 41, 2, 1),
(11, 6, 2, 1),
(12, 1, 2, 0),
(13, 22, 3, 1),
(14, 4, 3, 1),
(15, 25, 3, 1),
(16, 26, 3, 1),
(17, 5, 3, 1),
(18, 39, 3, 1),
(19, 41, 3, 1),
(20, 42, 3, 1),
(21, 43, 3, 1),
(22, 2, 4, 1),
(23, 7, 4, 1),
(24, 10, 4, 1),
(25, 15, 4, 1),
(26, 21, 4, 1),
(27, 4, 4, 1),
(28, 26, 4, 1),
(29, 28, 4, 1),
(30, 5, 4, 1),
(31, 41, 4, 1),
(33, 2, 5, 1),
(34, 13, 5, 1),
(35, 14, 5, 1),
(36, 15, 5, 1),
(37, 16, 5, 1),
(38, 21, 5, 1),
(39, 22, 5, 1),
(40, 23, 5, 1),
(41, 4, 5, 1),
(42, 26, 5, 1),
(43, 28, 5, 1),
(44, 29, 5, 1),
(45, 5, 5, 1),
(46, 32, 5, 1),
(47, 37, 5, 1),
(48, 39, 5, 1),
(49, 41, 5, 1),
(50, 43, 5, 1),
(51, 44, 5, 1),
(52, 6, 5, 1),
(53, 1, 5, 0);

-- --------------------------------------------------------

--
-- Table structure for table `course_equivalents`
--

CREATE TABLE `course_equivalents` (
  `equivalent_id` int(11) NOT NULL,
  `comparison_id` int(11) NOT NULL,
  `target_course_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `course_equivalents`
--

INSERT INTO `course_equivalents` (`equivalent_id`, `comparison_id`, `target_course_id`) VALUES
(1, 1, 49),
(2, 2, 50),
(3, 3, 51),
(4, 4, 52),
(5, 5, 53),
(6, 6, 54),
(7, 6, 55),
(8, 7, 56),
(9, 7, 57),
(10, 8, 58),
(11, 8, 59),
(12, 9, 60),
(13, 9, 61),
(14, 9, 62),
(15, 9, 63),
(16, 9, 64),
(17, 10, 65),
(18, 11, 66),
(19, 11, 67),
(20, 11, 68),
(21, 11, 69),
(22, 11, 70),
(23, 12, 71),
(24, 12, 72),
(25, 12, 73),
(56, 13, 74),
(57, 14, 75),
(58, 15, 76),
(59, 15, 77),
(60, 16, 78),
(61, 17, 79),
(62, 18, 80),
(63, 18, 81),
(64, 18, 82),
(65, 19, 85),
(66, 19, 86),
(67, 20, 87),
(68, 20, 88),
(69, 21, 89),
(70, 21, 90),
(85, 22, 91),
(86, 23, 92),
(87, 23, 93),
(88, 24, 94),
(89, 25, 95),
(90, 26, 96),
(91, 27, 97),
(92, 27, 98),
(93, 28, 99),
(94, 29, 100),
(95, 30, 102),
(96, 30, 103),
(97, 31, 104),
(98, 31, 105),
(162, 33, 107),
(163, 33, 108),
(164, 33, 109),
(165, 34, 110),
(166, 35, 111),
(167, 35, 112),
(168, 36, 113),
(169, 37, 114),
(170, 38, 115),
(171, 39, 116),
(172, 40, 117),
(173, 41, 118),
(174, 41, 119),
(175, 41, 120),
(176, 41, 121),
(177, 41, 122),
(178, 42, 123),
(179, 43, 124),
(180, 44, 125),
(181, 45, 126),
(182, 45, 127),
(183, 45, 128),
(184, 45, 129),
(185, 45, 130),
(186, 46, 131),
(187, 47, 132),
(188, 48, 133),
(189, 49, 134),
(190, 50, 135),
(191, 51, 136),
(192, 51, 137),
(193, 52, 138),
(194, 52, 139),
(195, 52, 140);

-- --------------------------------------------------------

--
-- Table structure for table `universities`
--

CREATE TABLE `universities` (
  `university_id` int(11) NOT NULL,
  `university_name` varchar(225) NOT NULL,
  `city` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `universities`
--

INSERT INTO `universities` (`university_id`, `university_name`, `city`) VALUES
(1, 'McGill University', 'Montreal'),
(2, 'University of Munich', 'Munich'),
(3, 'University of Leeds', 'Leeds'),
(4, 'University of Melbourne', 'Melbourne'),
(5, 'University of Hong Kong', 'Hong Kong'),
(6, 'TsingHua University', 'Beijing'),
(7, 'Korea University', 'Seoul'),
(8, 'Carlos III University of Madrid', 'Madrid'),
(9, 'Univsersity of Copenhagen', 'Copenhagen'),
(10, 'University of Toronto', 'Toronto'),
(11, 'University of Edinburgh', 'Edinburgh'),
(12, 'University of Bolonia', 'Bolonia'),
(13, 'Nanyang Technological University', 'Singapore'),
(14, 'University of Strasbourg', 'Strasbourg'),
(15, 'Waseda University', 'Tokyo'),
(16, 'University of Auckland', 'Auckland');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `courses`
--
ALTER TABLE `courses`
  ADD PRIMARY KEY (`course_id`),
  ADD KEY `university_id` (`university_id`);

--
-- Indexes for table `course_comparisons`
--
ALTER TABLE `course_comparisons`
  ADD PRIMARY KEY (`comparison_id`),
  ADD UNIQUE KEY `source_course_id` (`source_course_id`,`target_university_id`),
  ADD KEY `target_university_id` (`target_university_id`);

--
-- Indexes for table `course_equivalents`
--
ALTER TABLE `course_equivalents`
  ADD PRIMARY KEY (`equivalent_id`),
  ADD UNIQUE KEY `comparison_id` (`comparison_id`,`target_course_id`),
  ADD KEY `target_course_id` (`target_course_id`);

--
-- Indexes for table `universities`
--
ALTER TABLE `universities`
  ADD PRIMARY KEY (`university_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `course_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=142;

--
-- AUTO_INCREMENT for table `course_comparisons`
--
ALTER TABLE `course_comparisons`
  MODIFY `comparison_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=85;

--
-- AUTO_INCREMENT for table `course_equivalents`
--
ALTER TABLE `course_equivalents`
  MODIFY `equivalent_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=196;

--
-- AUTO_INCREMENT for table `universities`
--
ALTER TABLE `universities`
  MODIFY `university_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `courses`
--
ALTER TABLE `courses`
  ADD CONSTRAINT `courses_ibfk_1` FOREIGN KEY (`university_id`) REFERENCES `universities` (`university_id`);

--
-- Constraints for table `course_comparisons`
--
ALTER TABLE `course_comparisons`
  ADD CONSTRAINT `course_comparisons_ibfk_1` FOREIGN KEY (`source_course_id`) REFERENCES `courses` (`course_id`),
  ADD CONSTRAINT `course_comparisons_ibfk_2` FOREIGN KEY (`target_university_id`) REFERENCES `universities` (`university_id`);

--
-- Constraints for table `course_equivalents`
--
ALTER TABLE `course_equivalents`
  ADD CONSTRAINT `course_equivalents_ibfk_1` FOREIGN KEY (`comparison_id`) REFERENCES `course_comparisons` (`comparison_id`),
  ADD CONSTRAINT `course_equivalents_ibfk_2` FOREIGN KEY (`target_course_id`) REFERENCES `courses` (`course_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
