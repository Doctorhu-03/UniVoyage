-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 04, 2026 at 04:19 PM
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
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `course_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=142;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `courses`
--
ALTER TABLE `courses`
  ADD CONSTRAINT `courses_ibfk_1` FOREIGN KEY (`university_id`) REFERENCES `universities` (`university_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
