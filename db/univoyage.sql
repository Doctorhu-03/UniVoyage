CREATE DATABASE IF NOT EXISTS univoyage CHARACTER SET utf8mb4;
USE univoyage;

-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 08, 2026 at 12:25 AM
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
-- Database: `univoyage`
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
(141, 5, NULL, 'FITE1010', 'Introduction to financial technologies'),
(142, 6, NULL, '20470084', 'Computer Architecture'),
(143, 6, NULL, '30240593', 'Introduction to Computer Systems'),
(144, 6, NULL, '40251472', 'Intelligent Robot: Exploration and Practice'),
(145, 6, NULL, '40470243', 'Artificial Intelligence: Principles and Techniques'),
(146, 6, NULL, '60240052', 'Artificial Intelligence'),
(147, 6, NULL, '30470104', 'Machine Learning'),
(148, 6, NULL, '40160983', 'Human-Computer Interaction Design & Evaluation'),
(149, 6, NULL, '40241062', 'Fundamentals of Search and Recommendation'),
(150, 6, NULL, '40512563', 'Human-AI Interaction Design'),
(151, 6, NULL, '80240693', 'Introduction to Big Data Systems'),
(152, 6, NULL, '40470024', 'Fundamentals of Cryptography'),
(153, 6, NULL, '40470423', 'Natural Language Processing'),
(154, 6, NULL, '80245013', 'Machine Learning'),
(155, 6, NULL, '80250993', 'Machine Learning'),
(156, 6, NULL, '40511103', 'Game Theory'),
(157, 6, NULL, '40470353', 'Computer Vision'),
(158, 6, NULL, '00240411', 'Towards Artificial General Intelligence'),
(159, 6, NULL, '40470363', 'Deep Learning'),
(160, 6, NULL, '44000423', 'Neurological modeling and data analysis'),
(161, 6, NULL, '70240063', 'Distributed Database Systems'),
(162, 7, NULL, 'COSE213', 'Data Structures'),
(163, 7, NULL, 'SMRT301', 'AI SECURITY I(English)'),
(164, 7, NULL, 'MECH483', 'Robotics'),
(165, 7, NULL, 'COSE371', 'Databases'),
(166, 7, NULL, 'ISC421', 'Introduction to Artificial Intelligence'),
(167, 7, NULL, 'ISC426', 'Introducton to Machine Learning'),
(168, 7, NULL, 'COSE419', 'SOFTWARE VERIFICATION(English)'),
(169, 7, NULL, 'DATA202', 'INTRODUCTION TO COMPUTATIONAL COMPLEXITY'),
(170, 7, NULL, 'COSE441', 'INTERNET PROTOCOLS(English)'),
(171, 7, NULL, 'COSE331', 'Computer Graphics'),
(172, 7, NULL, 'DATA403', 'REINFORCEMENT LEARNING(English)'),
(173, 8, NULL, '15970', 'Logic'),
(174, 8, NULL, '16484', 'Data Structures and Algorithms'),
(175, 8, NULL, '18267', 'Data structures and algorithms'),
(176, 8, NULL, '20606', 'Algorithms Design'),
(177, 8, NULL, '18261', 'Programming Techniques'),
(178, 8, NULL, '13878', 'Operating Systems'),
(179, 8, NULL, '18270', 'Operating Systems'),
(180, 8, NULL, '13843', 'Microprocessor based digital systems'),
(181, 8, NULL, '16495', 'Data protection & cybersecurity'),
(182, 8, NULL, '16503', 'Machine learning applications'),
(183, 8, NULL, '16504', 'Mobile Applications'),
(184, 8, NULL, '18279', 'Language Processors'),
(185, 8, NULL, '18287', 'Data Integration and Visualization'),
(186, 8, NULL, '20537', 'Mobile Applications'),
(187, 8, NULL, '20538', 'Machine learning applications'),
(188, 8, NULL, '20539', 'Massive Data processsing'),
(189, 8, NULL, '20564', 'Information Theory'),
(190, 8, NULL, '17311', 'Robotics'),
(191, 8, NULL, '18278', 'Files and Databases'),
(192, 8, NULL, '18268', 'Artificial Intelligence'),
(193, 8, NULL, '15980', 'Switching'),
(194, 8, NULL, '17497', 'Advanced Internet Networking Technologies'),
(195, 8, NULL, '18280', 'Software verification techniques'),
(196, 8, NULL, '20543', 'Software Engineering of Artificial Intelligence Products'),
(197, 8, NULL, '20555', 'Recommendation Systems'),
(198, 8, NULL, '20566', 'Biologically Inspired Methods'),
(199, 8, NULL, '20607', 'Software Engineering of Artificial Intelligence Products'),
(200, 8, NULL, '16486', 'Computer Networks'),
(201, 8, NULL, '18263', 'Cryptography'),
(202, 8, NULL, '16492', 'Machine Learning I'),
(203, 8, NULL, '18286', 'Machine Learning'),
(204, 8, NULL, '15969', 'Principles of Computer Engineering'),
(205, 8, NULL, '20565', 'Financial Mathematics'),
(206, 9, NULL, 'NDAB16008U', 'Programming Language Design'),
(207, 9, NULL, 'NDAB22009U', 'Numerical Methods (NuMe)'),
(208, 9, NULL, 'NDAA09023U', 'Advanced Algorithms and Data Structures (AADS)'),
(209, 9, NULL, 'NDAK16003U', 'Introduction to Data Science (IDS)'),
(210, 9, NULL, 'NDAK15006U', 'Advanced Computer Systems (ACS)'),
(211, 9, NULL, 'NDAB21010U', 'Databases and Information Systems (DIS)'),
(212, 9, NULL, 'NDAK18000U', 'Natural Language Processing (NLP)'),
(213, 9, NULL, 'NDAK22000U', 'Machine Learning A (MLA)'),
(214, 9, NULL, 'NDAK24002U', 'Deep Learning'),
(215, 10, NULL, 'CSCA48', 'Introduction to Computer Science II'),
(216, 10, NULL, 'CSC263H1', 'Data Structures and Analysis'),
(217, 10, NULL, 'CSC324H1', 'Principles of Programming Languages'),
(218, 10, NULL, 'CSCB07H3', 'Software Design'),
(219, 10, NULL, 'CSC207H1', 'Software Design'),
(220, 10, NULL, 'CSCB20H3', 'Introduction to Databases and Web Applications'),
(221, 10, NULL, 'CSC343H1', 'Introduction to Databases'),
(222, 10, NULL, 'CSC384H1', 'Introduction to Artificial Intelligence'),
(223, 10, NULL, 'STA314H', 'Statistical Methods for Machine Learning 1'),
(224, 10, NULL, 'CSCC11H3', 'Introduction to Machine Learning and Data Mining'),
(225, 11, NULL, 'INFR11114', 'Types and Semantics for Programming Languages'),
(226, 11, NULL, 'INFR10059', 'Introduction to Theoretical Computer Science'),
(227, 11, NULL, 'MATH08065', 'Computing and Numerics'),
(228, 11, NULL, 'PHYS10090', 'Numerical Recipes'),
(229, 11, NULL, 'PHYS08026', 'Computer Simulation'),
(230, 11, NULL, 'INFR10090', 'Introduction to Mobile Robotics'),
(231, 11, NULL, 'INFR10080', 'Introduction to Databases'),
(232, 11, NULL, 'INFR08010', 'Informatics 2D - Reasoning and Agents'),
(233, 11, NULL, 'INFR10074', 'Computer Communications and Networks'),
(234, 11, NULL, 'INFR11221', 'Introduction to Modern Cryptography'),
(235, 11, NULL, 'INFR10078', 'Foundations of Natural Language Processing'),
(236, 11, NULL, 'INFR10086', 'Machine Learning'),
(237, 12, NULL, '85301', 'Algorithms and Data Structures in Biology'),
(238, 12, NULL, 'B1578', 'Python Lab'),
(239, 12, NULL, '41731', 'Web-related Technologies'),
(240, 12, NULL, '37261', 'Numerical Analysis'),
(241, 12, NULL, '91257', 'Ethics in Artificial Intelligence'),
(242, 12, NULL, '81979', 'Interactive and Multimedia Technologies'),
(243, 13, NULL, 'DM5001', 'Web Design'),
(244, 13, NULL, 'MS1008', 'Introduction to Computational Thinking'),
(245, 13, NULL, 'BS1009', 'Introduction to Computational Thinking'),
(246, 13, NULL, 'MH1403', 'Algorithms and Computing'),
(247, 13, NULL, 'SC1008', 'C & C++ Programming'),
(248, 13, NULL, 'IE4001', 'Software Engineering'),
(249, 13, NULL, 'SC2006', 'Software Engineering'),
(250, 13, NULL, 'IE4727', 'Web Application Design'),
(251, 13, NULL, 'SC2005', 'Operating Systems'),
(252, 13, NULL, 'MH4302', 'Theory of Computing'),
(253, 13, NULL, 'MH3700', 'Numerical Analysis I'),
(254, 13, NULL, 'SC4040', 'Advanced Topics in Algoithms'),
(255, 13, NULL, 'CZ1016', 'Introduction to Data Science'),
(256, 13, NULL, 'MS0003', 'Introduction to Data Science and Artificial Intelligence'),
(257, 13, NULL, 'SC3021', 'Data Science Fundamentals'),
(258, 13, NULL, 'BC2412', 'Designing and Developing Databases'),
(259, 13, NULL, 'DT2020', 'Game Design'),
(260, 13, NULL, 'SC4016', 'Cyber Threat Intelligence'),
(261, 13, NULL, 'IE4791', 'Database Systems'),
(262, 13, NULL, 'SC2207', 'Introduction to Databases'),
(263, 13, NULL, 'SC3020', 'Database System Principles'),
(264, 13, NULL, 'IE4483', 'Artificial Intelligence & Data Mining'),
(265, 13, NULL, 'SC3000', 'Artificial Intelligence'),
(266, 13, NULL, 'SC5002', 'Artifcial Intelligence Fundamentals and Applications'),
(267, 13, NULL, 'IE3017', 'Computer Communications'),
(268, 13, NULL, 'MH4311', 'Cryptography'),
(269, 13, NULL, 'CZ4045', 'NATURAL LANGUAGE PROCESSING'),
(270, 13, NULL, 'SC4002', 'Natural Language Processing'),
(271, 13, NULL, 'IE4497', 'Pattern Recognition and Deep Learning'),
(272, 13, NULL, 'SC4000', 'Machine Learning'),
(273, 13, NULL, 'SC3060', 'Computer Graphics & Visualisation'),
(274, 13, NULL, 'IE4476', 'Image Processing and Computer Vision'),
(275, 13, NULL, 'DT2018', 'ANIMATION FOR GAMES'),
(276, 13, NULL, 'IE4422', 'Multimodal Large Language Models — Theory and Applications'),
(277, 13, NULL, 'IE4758', 'Information Security'),
(278, 13, NULL, 'SC4052', 'Cloud Computing'),
(279, 13, NULL, 'BS3008', 'Computer Aided Drug Discovery'),
(280, 13, NULL, 'MH3511', 'Data Analysis With Computer'),
(305, 14, NULL, 'MI1QEUAE', 'Projet Intégrateur'),
(306, 14, NULL, 'MI1HHMBB', 'Programmation avancée'),
(307, 14, NULL, 'MI1QFMB1', 'Projet intégrateur'),
(308, 14, NULL, 'MI1QEMD1', 'Bases de données 2'),
(309, 14, NULL, 'MI1QFM03', 'Programmation mobile'),
(310, 14, NULL, 'MI1QFMC2', 'Intelligence artificielle'),
(311, 14, NULL, 'MI1LHMBE', 'Systeme et programmation temps-réel'),
(312, 14, NULL, 'MI1HHMBA', 'Algorithmes distribués'),
(313, 14, NULL, 'MI1HHMBC', 'Architecture des logiciels'),
(314, 14, NULL, 'MI1JHMBH', 'Seminaires industriels'),
(315, 14, NULL, 'MI1LHMBF', 'Optimisation et transformations de code'),
(316, 15, NULL, '1600004AE4', 'Computational Approaches to Complex Systems and Networks with Python 1'),
(317, 15, NULL, '26MC033014', 'Multimedia Systems A'),
(318, 15, NULL, 'INFY20ZL', 'Intermediate Data Science 01'),
(319, 15, NULL, '2603033010', 'Multimedia Systems B'),
(320, 15, NULL, '2603034021', 'Digital System Design'),
(321, 15, NULL, '26MC024012', 'Information Retrieval'),
(322, 15, NULL, '26MC032002', 'Introduction to Computers and Networks'),
(323, 15, NULL, '26MC032003', 'Signal Processing'),
(324, 15, NULL, '26MC033015', 'Multimedia Systems B'),
(325, 15, NULL, 'INFI611L', 'Image Processing'),
(326, 15, NULL, '26MC032008', 'Artificial Intelligence'),
(327, 15, NULL, '2603034016', 'Reliable Software'),
(328, 15, NULL, '2603034019', 'Information Retrieval'),
(329, 15, NULL, '2603034029', 'Foundations for Information Access Evaluation'),
(330, 15, NULL, '26MA032001', 'Information Theory'),
(331, 15, NULL, '26MC033012', 'Teletraffic Theory'),
(332, 15, NULL, 'ELCX31ZL', 'Teletraffic Theory'),
(333, 15, NULL, 'INFH41ZL', 'Data mining'),
(334, 15, NULL, 'INFI41ZL', 'Advanced Intelligent Software'),
(335, 15, NULL, 'INFP41ZL', 'SOFTWARE QUALITY ASSURANCE'),
(336, 15, NULL, '26MC033004', 'Computer Language Processors'),
(337, 15, NULL, '26MC013004', 'Information Network Systems A'),
(338, 15, NULL, 'INFJ31ZL', 'Information Network Systems A'),
(339, 15, NULL, '26MC024008', 'Computer Vision and Pattern Analysis'),
(340, 15, NULL, '2603034015', 'Advanced Image Information'),
(341, 15, NULL, '2603034018', 'Advanced Computer Architecture'),
(342, 15, NULL, '2603034031', 'Advanced Wireless Access'),
(343, 15, NULL, '26MC024001', 'Distributed Embedded and Real-Time Processing'),
(344, 15, NULL, '26MC024005', 'Advanced Processor Architecture Technology'),
(345, 15, NULL, '26MC024014', 'Advanced Intelligent Software'),
(346, 15, NULL, '26MC024010', 'Advanced Wireless Access'),
(347, 15, NULL, '26MC033005', 'Digital Signal Processing'),
(348, 16, NULL, 'COMPSCI101', 'Principles of Programming'),
(349, 16, NULL, 'COMPSCI220', 'Algorithms And Data Structures'),
(350, 16, NULL, 'COMPSCI210', 'Computer Organisation'),
(351, 16, NULL, 'COMPSCI350', 'Mathematical Foundations of Computer Science'),
(352, 16, NULL, 'COMPSCI345', 'Human-computer Interaction'),
(353, 16, NULL, 'SOFTENG351', 'Fundamentals of Database Systems'),
(354, 16, NULL, 'COMPSCI367', 'Artificial Intelligence'),
(355, 16, NULL, 'COMPSCI215', 'Data Communications and Security');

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
(53, 1, 5, 0),
(54, 13, 6, 1),
(55, 26, 6, 1),
(56, 28, 6, 1),
(57, 5, 6, 1),
(58, 39, 6, 1),
(59, 40, 6, 1),
(60, 41, 6, 1),
(61, 44, 6, 1),
(62, 6, 6, 1),
(63, 10, 7, 1),
(64, 4, 7, 1),
(65, 26, 7, 1),
(66, 27, 7, 1),
(67, 28, 7, 1),
(68, 5, 7, 1),
(69, 37, 7, 1),
(70, 43, 7, 1),
(71, 6, 7, 1),
(72, 10, 8, 1),
(73, 11, 8, 1),
(74, 3, 8, 1),
(75, 18, 8, 1),
(76, 4, 8, 1),
(77, 26, 8, 1),
(78, 27, 8, 1),
(79, 28, 8, 1),
(80, 5, 8, 1),
(81, 37, 8, 1),
(82, 39, 8, 1),
(83, 41, 8, 1),
(84, 1, 8, 0),
(85, 15, 9, 1),
(86, 21, 9, 1),
(87, 22, 9, 1),
(88, 23, 9, 1),
(89, 4, 9, 1),
(90, 27, 9, 1),
(91, 40, 9, 1),
(92, 41, 9, 1),
(93, 10, 10, 1),
(94, 11, 10, 1),
(95, 14, 10, 1),
(96, 15, 10, 1),
(97, 4, 10, 1),
(98, 27, 10, 1),
(99, 28, 10, 1),
(100, 5, 10, 1),
(101, 41, 10, 1),
(102, 14, 11, 1),
(103, 20, 11, 1),
(104, 21, 11, 1),
(105, 4, 11, 1),
(106, 26, 11, 1),
(107, 27, 11, 1),
(108, 28, 11, 1),
(109, 37, 11, 1),
(110, 39, 11, 1),
(111, 40, 11, 1),
(112, 41, 11, 1),
(113, 11, 12, 1),
(114, 3, 12, 1),
(115, 16, 12, 1),
(116, 21, 12, 0),
(117, 4, 12, 1),
(118, 5, 12, 1),
(119, 2, 13, 1),
(120, 7, 13, 0),
(121, 8, 13, 1),
(122, 10, 13, 1),
(123, 3, 13, 1),
(124, 15, 13, 1),
(125, 16, 13, 1),
(126, 18, 13, 1),
(127, 20, 13, 1),
(128, 21, 13, 1),
(129, 22, 13, 1),
(130, 23, 13, 1),
(131, 4, 13, 1),
(132, 27, 13, 1),
(133, 28, 13, 1),
(134, 37, 13, 1),
(135, 39, 13, 1),
(136, 40, 13, 1),
(137, 41, 13, 1),
(138, 43, 13, 1),
(139, 44, 13, 1),
(140, 6, 13, 1),
(141, 1, 13, 0),
(160, 4, 14, 1),
(161, 27, 14, 1),
(162, 28, 14, 1),
(163, 5, 14, 1),
(164, 35, 14, 1),
(165, 6, 14, 1),
(166, 3, 15, 1),
(167, 23, 15, 1),
(168, 4, 15, 1),
(169, 28, 15, 1),
(170, 5, 15, 1),
(171, 31, 15, 1),
(172, 37, 15, 1),
(173, 44, 15, 1),
(174, 6, 15, 1),
(175, 1, 15, 0),
(176, 7, 16, 1),
(177, 11, 16, 1),
(178, 13, 16, 1),
(179, 20, 16, 1),
(180, 4, 16, 1),
(181, 27, 16, 1),
(182, 28, 16, 1),
(183, 5, 16, 1);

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
(26, 13, 74),
(27, 14, 75),
(28, 15, 76),
(29, 15, 77),
(30, 16, 78),
(31, 17, 79),
(32, 18, 80),
(33, 18, 81),
(34, 18, 82),
(35, 19, 85),
(36, 19, 86),
(37, 20, 87),
(38, 20, 88),
(39, 21, 89),
(40, 21, 90),
(41, 22, 91),
(42, 23, 92),
(43, 23, 93),
(44, 24, 94),
(45, 25, 95),
(46, 26, 96),
(47, 27, 97),
(48, 27, 98),
(49, 28, 99),
(50, 29, 100),
(51, 30, 102),
(52, 30, 103),
(53, 31, 104),
(54, 31, 105),
(55, 33, 107),
(56, 33, 108),
(57, 33, 109),
(58, 34, 110),
(59, 35, 111),
(60, 35, 112),
(61, 36, 113),
(62, 37, 114),
(63, 38, 115),
(64, 39, 116),
(65, 40, 117),
(66, 41, 118),
(67, 41, 119),
(68, 41, 120),
(69, 41, 121),
(70, 41, 122),
(71, 42, 123),
(72, 43, 124),
(73, 44, 125),
(74, 45, 126),
(75, 45, 127),
(76, 45, 128),
(77, 45, 129),
(78, 45, 130),
(79, 46, 131),
(80, 47, 132),
(81, 48, 133),
(82, 49, 134),
(83, 50, 135),
(84, 51, 136),
(85, 51, 137),
(86, 52, 138),
(87, 52, 139),
(88, 52, 140),
(89, 54, 141),
(90, 54, 142),
(91, 55, 143),
(92, 56, 144),
(93, 56, 145),
(94, 57, 146),
(95, 57, 147),
(96, 57, 148),
(97, 57, 149),
(98, 58, 150),
(99, 59, 151),
(100, 60, 152),
(101, 60, 155),
(102, 61, 157),
(103, 62, 158),
(104, 62, 159),
(105, 62, 160),
(106, 62, 161),
(107, 63, 162),
(108, 64, 163),
(109, 65, 164),
(110, 66, 165),
(111, 67, 166),
(112, 68, 168),
(113, 68, 169),
(114, 69, 170),
(115, 70, 171),
(116, 71, 172),
(117, 72, 174),
(118, 72, 175),
(119, 73, 176),
(120, 74, 177),
(121, 75, 178),
(122, 75, 179),
(123, 76, 180),
(124, 76, 181),
(125, 76, 182),
(126, 76, 183),
(127, 76, 184),
(128, 76, 185),
(129, 76, 186),
(130, 76, 187),
(131, 76, 188),
(132, 76, 189),
(133, 77, 190),
(134, 78, 191),
(135, 79, 192),
(136, 80, 193),
(137, 80, 194),
(138, 80, 195),
(139, 80, 196),
(140, 80, 197),
(141, 80, 198),
(142, 80, 199),
(143, 81, 200),
(144, 82, 201),
(145, 83, 202),
(146, 83, 203),
(147, 85, 206),
(148, 86, 207),
(149, 87, 208),
(150, 88, 209),
(151, 89, 210),
(152, 90, 211),
(153, 91, 212),
(154, 92, 213),
(155, 92, 214),
(156, 93, 215),
(157, 94, 216),
(158, 95, 217),
(159, 96, 218),
(160, 96, 219),
(161, 97, 220),
(162, 98, 221),
(163, 99, 222),
(164, 100, 223),
(165, 101, 224),
(166, 102, 225),
(167, 103, 226),
(168, 104, 227),
(169, 104, 228),
(170, 105, 229),
(171, 106, 230),
(172, 107, 231),
(173, 108, 232),
(174, 109, 233),
(175, 110, 234),
(176, 111, 235),
(177, 112, 236),
(178, 113, 237),
(179, 114, 238),
(180, 115, 239),
(181, 117, 241),
(182, 118, 242),
(183, 119, 243),
(184, 121, 245),
(185, 122, 246),
(186, 123, 247),
(187, 124, 248),
(188, 124, 249),
(189, 125, 250),
(190, 126, 251),
(191, 127, 252),
(192, 128, 253),
(193, 129, 254),
(194, 130, 255),
(195, 130, 256),
(196, 130, 257),
(197, 131, 258),
(198, 131, 259),
(199, 131, 260),
(200, 132, 261),
(201, 132, 262),
(202, 132, 263),
(203, 133, 264),
(204, 133, 265),
(205, 133, 266),
(206, 134, 267),
(207, 135, 268),
(208, 136, 269),
(209, 136, 270),
(210, 137, 271),
(211, 137, 272),
(212, 138, 273),
(213, 139, 274),
(214, 140, 275),
(215, 140, 276),
(216, 140, 277),
(217, 140, 278),
(240, 160, 306),
(241, 160, 307),
(242, 161, 308),
(243, 161, 309),
(244, 162, 310),
(245, 163, 311),
(246, 164, 313),
(247, 165, 314),
(248, 165, 315),
(249, 166, 316),
(250, 166, 317),
(251, 167, 318),
(252, 168, 319),
(253, 168, 320),
(254, 168, 321),
(255, 168, 322),
(256, 168, 323),
(257, 168, 324),
(258, 168, 325),
(259, 169, 326),
(260, 170, 327),
(261, 170, 328),
(262, 170, 329),
(263, 170, 330),
(264, 170, 331),
(265, 170, 332),
(266, 170, 333),
(267, 170, 334),
(268, 170, 335),
(269, 171, 336),
(270, 172, 337),
(271, 172, 338),
(272, 173, 339),
(273, 174, 340),
(274, 174, 341),
(275, 174, 342),
(276, 174, 343),
(277, 174, 344),
(278, 174, 345),
(279, 176, 348),
(280, 177, 349),
(281, 178, 350),
(282, 179, 351),
(283, 180, 352),
(284, 181, 353),
(285, 182, 354),
(286, 183, 355);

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
(12, 'University of Bologna', 'Bologna'),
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
  MODIFY `course_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=356;

--
-- AUTO_INCREMENT for table `course_comparisons`
--
ALTER TABLE `course_comparisons`
  MODIFY `comparison_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=184;

--
-- AUTO_INCREMENT for table `course_equivalents`
--
ALTER TABLE `course_equivalents`
  MODIFY `equivalent_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=287;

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

-- Student and community tables

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(128) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    profile_url VARCHAR(255),

    age INT NULL,
    major VARCHAR(100) NULL,
    year_of_study VARCHAR(20) NULL,
    bio TEXT NULL,


    current_uni INT NOT NULL,
    previous_uni INT NULL,

    FOREIGN KEY (current_uni)
    REFERENCES universities(university_id),

    FOREIGN KEY (previous_uni)
    REFERENCES universities(university_id)
);


CREATE TABLE friendships (
    pair_id INT AUTO_INCREMENT PRIMARY KEY,
    user1_id INT NOT NULL,
    user2_id INT NOT NULL,
    status ENUM('pending','accepted') NOT NULL DEFAULT 'pending',

    CONSTRAINT unique_friendship
	UNIQUE (user1_id, user2_id),

	FOREIGN KEY (user1_id)
	REFERENCES users(user_id),

    FOREIGN KEY (user2_id)
	REFERENCES users(user_id)
);

CREATE TABLE stud_uni (
    wishlist_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    wish_uni INT NOT NULL,

    CONSTRAINT unique_wishlist
    UNIQUE (user_id, wish_uni),

    FOREIGN KEY (user_id)
    REFERENCES users(user_id),

    FOREIGN KEY (wish_uni)
    REFERENCES universities(university_id)
);

CREATE TABLE past_exchanges (
    exchange_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    university_id INT NOT NULL,
    term VARCHAR(50) NULL,

    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (university_id) REFERENCES universities(university_id)
);

CREATE TABLE board_posts (
    post_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    post_message VARCHAR(500) NOT NULL,
    upload_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    INDEX post_upload_time (upload_time),

    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE TABLE board_replies (
    reply_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    post_id INT NOT NULL,
    reply_message VARCHAR(500) NOT NULL,
    upload_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    INDEX reply_upload_time (upload_time),

    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (post_id) REFERENCES board_posts(post_id) ON DELETE CASCADE
);

CREATE TABLE board_post_tags (
    post_id INT NOT NULL,
    university_id INT NOT NULL,

    PRIMARY KEY (post_id, university_id),
    FOREIGN KEY (post_id) REFERENCES board_posts(post_id) ON DELETE CASCADE,
    FOREIGN KEY (university_id) REFERENCES universities(university_id) ON DELETE CASCADE
);

CREATE TABLE board_post_likes (
    post_id INT NOT NULL,
    user_id INT NOT NULL,

    PRIMARY KEY (post_id, user_id),
    FOREIGN KEY (post_id) REFERENCES board_posts(post_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- 2. Users (password 'x' is a placeholder, not a real hash)
INSERT INTO users (name, email, password, age, major, year_of_study, bio, current_uni) VALUES
    ('John Smith',   'john@mail.mcgill.ca',  'x', 21, 'Computer Science', 'U3',
     'Hoping to spend a semester abroad in Asia. Ask me about COMP 307 and course transfers!', 1),  -- 1
    ('Mina Park',    'mina@mail.mcgill.ca',  'x', 20, 'Computer Science', 'U2',
     'Into web dev and databases. Looking at Europe for a winter term.', 1),                         -- 2
    ('Chin Chong',   'chin@mail.mcgill.ca',  'x', 22, 'Computer Science', 'U3',
     'Interested in machine learning and computational linguistics.', 1),                            -- 3
    ('Kevin Nguyen', 'kevin@leeds.ac.uk',    'x', 23, 'Computer Science', 'U4',
     'Did an exchange at McGill. Happy to answer questions about COMP 202.', 3),                     -- 4
    ('Sam Okafor',   'sam@tum.de',          'x', 21, 'Computer Science', 'U3',
     'Systems and security. Curious about Montreal.', 2);                                            -- 5

-- 3. Friendships (user1 = sender, user2 = receiver)
INSERT INTO friendships (user1_id, user2_id, status) VALUES
    (1, 2, 'accepted'),
    (3, 1, 'accepted'),
    (1, 4, 'accepted'),
    (5, 1, 'pending');      -- shows in John's Requests tab

-- 4. "Wants to go on exchange"
INSERT INTO stud_uni (user_id, wish_uni) VALUES
    (1, 6), (1, 13),       -- John: Tsinghua, Nanyang Technological University
    (2, 14), (2, 2),        -- Mina: Strasbourg, University of Munich
    (3, 13);                -- Chin: Nanyang Technological University

-- 5. "Has been on exchange"
INSERT INTO past_exchanges (user_id, university_id, term) VALUES
    (1, 14, 'Winter 2026'),  -- John: University of Strasbourg
    (4, 1, 'Fall 2025');    -- Kevin: McGill

  -- Map details and nearby attractions

  CREATE TABLE university_map_data (
      university_id INT NOT NULL PRIMARY KEY,
      country VARCHAR(100) NOT NULL,
      latitude DECIMAL(10, 6) NOT NULL,
      longitude DECIMAL(10, 6) NOT NULL,
      description TEXT NOT NULL,
      FOREIGN KEY (university_id) REFERENCES universities(university_id) ON DELETE CASCADE
  ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

  INSERT INTO university_map_data (university_id, country, latitude, longitude, description) VALUES
  (1, 'Canada', 45.504800, -73.577200, 'Explore student life and exchange opportunities in Montreal.'),
  (2, 'Germany', 48.150800, 11.580200, 'Explore student life and exchange opportunities in Munich, Germany.'),
  (3, 'United Kingdom', 53.806700, -1.555000, 'Explore student life and exchange opportunities in Leeds.'),
  (4, 'Australia', -37.796300, 144.961400, 'Discover exchange opportunities in Melbourne, Australia.'),
  (5, 'China', 22.283000, 114.138000, 'Discover exchange opportunities in HKU in Hong Kong.'),
  (6, 'China', 40.000000, 116.326000, 'Discover studying and living in Beijing, China.'),
  (7, 'South Korea', 37.589200, 127.032500, 'Discover exchange opportunities in Seoul''s main campus in Seongbuk-gu.'),
  (8, 'Spain', 40.318066, -3.728040, 'Discover exchange opportunities in the Getafe neighbourhood in Spain.'),
  (9, 'Denmark', 55.680180, 12.572320, 'Discover exchange opportunities at UoC in Denmark.'),
  (10, 'Canada', 43.662900, -79.395700, 'Explore exchange opportunities in Toronto, Canada.'),
  (11, 'United Kingdom', 55.947388, -3.187194, 'Discover exchange opportunities in Edinburgh, the culture capital of Scotland.'),
  (12, 'Italy', 44.494000, 11.339000, 'Explore student life and exchange opportunities in Bologna, Italy.'),
  (13, 'Singapore', 1.348300, 103.683100, 'Explore campus life and exchange opportunities at NTU.'),
  (14, 'France', 48.579400, 7.768000, 'Discover exchange opportunities in Strasbourg, France.'),
  (15, 'Japan', 35.709000, 139.719000, 'Explore exchange opportunities and student life in Tokyo.'),
  (16, 'New Zealand', -36.850331, 174.767331, 'Explore student life and exchange opportunities in Auckland CBD, New Zealand.');

  CREATE TABLE university_attractions (
      attraction_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
      university_id INT NOT NULL,
      attraction_name VARCHAR(225) NOT NULL,
      latitude DECIMAL(10, 6) NOT NULL,
      longitude DECIMAL(10, 6) NOT NULL,
      KEY university_id (university_id),
      FOREIGN KEY (university_id) REFERENCES universities(university_id) ON DELETE CASCADE
  ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

  INSERT INTO university_attractions (university_id, attraction_name, latitude, longitude) VALUES
  (1, 'Mount Royal', 45.504800, -73.587800),
  (1, 'Old Montreal', 45.507500, -73.554000),
  (1, 'Notre-Dame Basilica', 45.504800, -73.556000),
  (2, 'Marienplatz', 48.137400, 11.575500),
  (2, 'English Garden', 48.164200, 11.605500),
  (2, 'Deutsches Museum', 48.129900, 11.583300),
  (3, 'Leeds Art Gallery', 53.799700, -1.548000),
  (3, 'Royal Armouries Museum', 53.789000, -1.532000),
  (3, 'Roundhay Park', 53.839000, -1.497000),
  (4, 'Queen Victoria Market', -37.807600, 144.956800),
  (4, 'Royal Botanic Gardens', -37.830400, 144.979600),
  (4, 'Federation Square', -37.817900, 144.969000),
  (5, 'Victoria Peak', 22.275900, 114.145500),
  (5, 'Hong Kong Park', 22.277400, 114.161500),
  (5, 'Hong Kong Observation Wheel', 22.285300, 114.161700),
  (6, 'Summer Palace', 39.999000, 116.275500),
  (6, 'Old Summer Palace', 40.008500, 116.303000),
  (6, 'Wudaokou', 39.992000, 116.337000),
  (7, 'Dongdaemun Design Plaza', 37.566500, 127.009100),
  (7, 'Changdeokgung', 37.582400, 126.991700),
  (7, 'Bukchon Hanok Village', 37.582400, 126.985900),
  (8, 'Cathedral of St. María Magdalena', 40.304058, -3.728976),
  (8, 'Alhóndiga Park', 40.308165, -3.744065),
  (8, 'Cerro de los Ángeles', 40.308600, -3.686700),
  (9, 'Canal Tour at Nyhavn', 55.679900, 12.590800),
  (9, 'Tivoli Gardens', 55.673700, 12.567400),
  (9, 'Rundetårn', 55.681400, 12.575600),
  (10, 'CN Tower', 43.642600, -79.387100),
  (10, 'Royal Ontario Museum', 43.667700, -79.394800),
  (10, 'Kensington Market', 43.654700, -79.400000),
  (11, 'National Museum of Scotland', 55.946945, -3.190000),
  (11, 'Greyfriars Kirkyard', 55.946831, -3.192792),
  (11, 'Edinburgh Castle', 55.948612, -3.200833),
  (12, 'Piazza Maggiore', 44.494200, 11.346500),
  (12, 'Neptune''s Fountain', 44.493800, 11.342700),
  (12, 'Palazzo dell''Archiginnasio', 44.492000, 11.343400),
  (13, 'Jurong Lake Gardens', 1.341000, 103.729000),
  (13, 'Chinese Garden', 1.342700, 103.730000),
  (13, 'Jewel Changi Airport', 1.360200, 103.989000),
  (14, 'Strasbourg Cathedral', 48.581800, 7.750800),
  (14, 'Petite France', 48.580000, 7.741000),
  (14, 'Parc de l''Orangerie', 48.596000, 7.777000),
  (15, 'Shinjuku Gyoen', 35.685200, 139.710000),
  (15, 'Meiji Shrine', 35.676400, 139.699300),
  (15, 'Tokyo Tower', 35.658600, 139.745400),
  (16, 'Albert Park', -36.850109, 174.767700),
  (16, 'Auckland Art Gallery Toi o Tāmaki', -36.851400, 174.766300),
  (16, 'Sky Tower', -36.848450, 174.762192);
