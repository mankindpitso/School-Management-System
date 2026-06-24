-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 08, 2025 at 04:47 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `maluti_pp_school`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `contact` varchar(15) DEFAULT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `name`, `email`, `contact`, `username`, `password`) VALUES
(1, 'Sechaba', 'sechaba1s@malutiprivateprimaryschool.ad', '1234567890', 'sechaba1s', '$2y$10$eImiTXuWVxfM37uY4JANjOqF9J9XyZ9b3Q3Q3Q3Q3Q3Q3Q3Q3Q3'),
(2, 'Wizzy', 'wizzy1s@malutiprivateprimaryschool.ad', '1234567891', 'wizzy1s', '$2y$10$eImiTXuWVxfM37uY4JANjOqF9J9XyZ9b3Q3Q3Q3Q3Q3Q3Q3Q3Q3'),
(3, 'John', 'john1s@malutiprivateprimaryschool.ad', '1234567892', 'john1s', '$2y$10$eImiTXuWVxfM37uY4JANjOqF9J9XyZ9b3Q3Q3Q3Q3Q3Q3Q3Q3Q3'),
(4, 'Stanza', 'stanza1s@malutiprivateprimaryschool.ad', '1234567893', 'stanza1s', '$2y$10$eImiTXuWVxfM37uY4JANjOqF9J9XyZ9b3Q3Q3Q3Q3Q3Q3Q3Q3Q3'),
(5, 'Kelvin', 'kelvin1s@malutiprivateprimaryschool.ad', '1234567894', 'kelvin1s', '$2y$10$eImiTXuWVxfM37uY4JANjOqF9J9XyZ9b3Q3Q3Q3Q3Q3Q3Q3Q3Q3'),
(30, 'Makoena', 'mokwao@malutiprivateprimaryschool.ad', '54132908', 'mokwao', '$2y$10$vduMD5aN4JBfil2n6xj3FOvGNwp8Icv/JO40Np.NSwswUhyx9Su1.'),
(47, 'stivovo', 'poli@malutiprivateprimaryschool.ad', '58976543', 'poli', '$2y$10$gcfhG4NrNqAVeMdPNX/u7uAlmoA/lC5t05B0HKq0RJzzbrmbRhHnG');

-- --------------------------------------------------------

--
-- Table structure for table `assigned_classes`
--

CREATE TABLE `assigned_classes` (
  `id` int(11) NOT NULL,
  `week` int(11) NOT NULL,
  `teacher_id` int(11) NOT NULL,
  `class_name` varchar(50) NOT NULL,
  `subject` varchar(50) NOT NULL,
  `time` time NOT NULL,
  `day_of_week` enum('Monday','Tuesday','Wednesday','Thursday','Friday') NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `assigned_classes`
--

INSERT INTO `assigned_classes` (`id`, `week`, `teacher_id`, `class_name`, `subject`, `time`, `day_of_week`, `start_time`, `end_time`) VALUES
(1, 1, 31, 'Class 5', 'English', '00:00:00', 'Monday', '09:00:00', '11:00:00'),
(2, 1, 31, 'Class 5', 'English', '00:00:00', 'Tuesday', '09:00:00', '11:00:00'),
(3, 1, 31, 'Class 5', 'English', '00:00:00', 'Wednesday', '09:00:00', '11:00:00'),
(4, 1, 31, 'Class 5', 'English', '00:00:00', 'Thursday', '09:00:00', '11:00:00'),
(5, 1, 31, 'Class 5', 'Sesotho', '00:00:00', 'Monday', '11:15:00', '13:00:00'),
(6, 1, 31, 'Class 5', 'Sesotho', '00:00:00', 'Tuesday', '11:15:00', '13:00:00'),
(7, 1, 31, 'Class 5', 'Sesotho', '00:00:00', 'Wednesday', '11:15:00', '13:00:00'),
(8, 1, 31, 'Class 5', 'Sesotho', '00:00:00', 'Thursday', '11:15:00', '13:00:00'),
(9, 1, 31, 'Class 5', 'Mathematics', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(10, 1, 31, 'Class 5', 'Mathematics', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(11, 1, 31, 'Class 5', 'Mathematics', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(12, 1, 31, 'Class 5', 'Mathematics', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(13, 1, 31, 'Class 5', 'Mathematics', '00:00:00', 'Friday', '10:00:00', '13:00:00'),
(14, 1, 31, 'Class 5', 'Science', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(15, 1, 31, 'Class 5', 'Science', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(16, 1, 31, 'Class 5', 'Science', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(17, 1, 31, 'Class 5', 'Science', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(18, 1, 31, 'Class 6', 'English', '00:00:00', 'Monday', '09:00:00', '11:00:00'),
(19, 1, 31, 'Class 6', 'English', '00:00:00', 'Tuesday', '09:00:00', '11:00:00'),
(20, 1, 31, 'Class 6', 'English', '00:00:00', 'Wednesday', '09:00:00', '11:00:00'),
(21, 1, 31, 'Class 6', 'English', '00:00:00', 'Thursday', '09:00:00', '11:00:00'),
(22, 1, 31, 'Class 6', 'Sesotho', '00:00:00', 'Monday', '11:15:00', '13:00:00'),
(23, 1, 31, 'Class 6', 'Sesotho', '00:00:00', 'Tuesday', '11:15:00', '13:00:00'),
(24, 1, 31, 'Class 6', 'Sesotho', '00:00:00', 'Wednesday', '11:15:00', '13:00:00'),
(25, 1, 31, 'Class 6', 'Sesotho', '00:00:00', 'Thursday', '11:15:00', '13:00:00'),
(26, 1, 31, 'Class 6', 'Mathematics', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(27, 1, 31, 'Class 6', 'Mathematics', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(28, 1, 31, 'Class 6', 'Mathematics', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(29, 1, 31, 'Class 6', 'Mathematics', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(30, 1, 31, 'Class 6', 'Mathematics', '00:00:00', 'Friday', '10:00:00', '13:00:00'),
(31, 1, 31, 'Class 6', 'Science', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(32, 1, 31, 'Class 6', 'Science', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(33, 1, 31, 'Class 6', 'Science', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(34, 1, 31, 'Class 6', 'Science', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(35, 1, 31, 'Class 7', 'English', '00:00:00', 'Monday', '09:00:00', '11:00:00'),
(36, 1, 31, 'Class 7', 'English', '00:00:00', 'Tuesday', '09:00:00', '11:00:00'),
(37, 1, 31, 'Class 7', 'English', '00:00:00', 'Wednesday', '09:00:00', '11:00:00'),
(38, 1, 31, 'Class 7', 'English', '00:00:00', 'Thursday', '09:00:00', '11:00:00'),
(39, 1, 31, 'Class 7', 'Sesotho', '00:00:00', 'Monday', '11:15:00', '13:00:00'),
(40, 1, 31, 'Class 7', 'Sesotho', '00:00:00', 'Tuesday', '11:15:00', '13:00:00'),
(41, 1, 31, 'Class 7', 'Sesotho', '00:00:00', 'Wednesday', '11:15:00', '13:00:00'),
(42, 1, 31, 'Class 7', 'Sesotho', '00:00:00', 'Thursday', '11:15:00', '13:00:00'),
(43, 1, 31, 'Class 7', 'Mathematics', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(44, 1, 31, 'Class 7', 'Mathematics', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(45, 1, 31, 'Class 7', 'Mathematics', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(46, 1, 31, 'Class 7', 'Mathematics', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(47, 1, 31, 'Class 7', 'Mathematics', '00:00:00', 'Friday', '10:00:00', '13:00:00'),
(48, 1, 31, 'Class 7', 'Science', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(49, 1, 31, 'Class 7', 'Science', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(50, 1, 31, 'Class 7', 'Science', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(51, 1, 31, 'Class 7', 'Science', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(52, 1, 35, 'Class 5', 'English', '00:00:00', 'Monday', '09:00:00', '11:00:00'),
(53, 1, 35, 'Class 5', 'English', '00:00:00', 'Tuesday', '09:00:00', '11:00:00'),
(54, 1, 35, 'Class 5', 'English', '00:00:00', 'Wednesday', '09:00:00', '11:00:00'),
(55, 1, 35, 'Class 5', 'English', '00:00:00', 'Thursday', '09:00:00', '11:00:00'),
(56, 1, 35, 'Class 5', 'Sesotho', '00:00:00', 'Monday', '11:15:00', '13:00:00'),
(57, 1, 35, 'Class 5', 'Sesotho', '00:00:00', 'Tuesday', '11:15:00', '13:00:00'),
(58, 1, 35, 'Class 5', 'Sesotho', '00:00:00', 'Wednesday', '11:15:00', '13:00:00'),
(59, 1, 35, 'Class 5', 'Sesotho', '00:00:00', 'Thursday', '11:15:00', '13:00:00'),
(60, 1, 35, 'Class 5', 'Mathematics', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(61, 1, 35, 'Class 5', 'Mathematics', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(62, 1, 35, 'Class 5', 'Mathematics', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(63, 1, 35, 'Class 5', 'Mathematics', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(64, 1, 35, 'Class 5', 'Mathematics', '00:00:00', 'Friday', '10:00:00', '13:00:00'),
(65, 1, 35, 'Class 5', 'Science', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(66, 1, 35, 'Class 5', 'Science', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(67, 1, 35, 'Class 5', 'Science', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(68, 1, 35, 'Class 5', 'Science', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(69, 1, 35, 'Class 6', 'English', '00:00:00', 'Monday', '09:00:00', '11:00:00'),
(70, 1, 35, 'Class 6', 'English', '00:00:00', 'Tuesday', '09:00:00', '11:00:00'),
(71, 1, 35, 'Class 6', 'English', '00:00:00', 'Wednesday', '09:00:00', '11:00:00'),
(72, 1, 35, 'Class 6', 'English', '00:00:00', 'Thursday', '09:00:00', '11:00:00'),
(73, 1, 35, 'Class 6', 'Sesotho', '00:00:00', 'Monday', '11:15:00', '13:00:00'),
(74, 1, 35, 'Class 6', 'Sesotho', '00:00:00', 'Tuesday', '11:15:00', '13:00:00'),
(75, 1, 35, 'Class 6', 'Sesotho', '00:00:00', 'Wednesday', '11:15:00', '13:00:00'),
(76, 1, 35, 'Class 6', 'Sesotho', '00:00:00', 'Thursday', '11:15:00', '13:00:00'),
(77, 1, 35, 'Class 6', 'Mathematics', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(78, 1, 35, 'Class 6', 'Mathematics', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(79, 1, 35, 'Class 6', 'Mathematics', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(80, 1, 35, 'Class 6', 'Mathematics', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(81, 1, 35, 'Class 6', 'Mathematics', '00:00:00', 'Friday', '10:00:00', '13:00:00'),
(82, 1, 35, 'Class 6', 'Science', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(83, 1, 35, 'Class 6', 'Science', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(84, 1, 35, 'Class 6', 'Science', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(85, 1, 35, 'Class 6', 'Science', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(86, 1, 35, 'Class 7', 'English', '00:00:00', 'Monday', '09:00:00', '11:00:00'),
(87, 1, 35, 'Class 7', 'English', '00:00:00', 'Tuesday', '09:00:00', '11:00:00'),
(88, 1, 35, 'Class 7', 'English', '00:00:00', 'Wednesday', '09:00:00', '11:00:00'),
(89, 1, 35, 'Class 7', 'English', '00:00:00', 'Thursday', '09:00:00', '11:00:00'),
(90, 1, 35, 'Class 7', 'Sesotho', '00:00:00', 'Monday', '11:15:00', '13:00:00'),
(91, 1, 35, 'Class 7', 'Sesotho', '00:00:00', 'Tuesday', '11:15:00', '13:00:00'),
(92, 1, 35, 'Class 7', 'Sesotho', '00:00:00', 'Wednesday', '11:15:00', '13:00:00'),
(93, 1, 35, 'Class 7', 'Sesotho', '00:00:00', 'Thursday', '11:15:00', '13:00:00'),
(94, 1, 35, 'Class 7', 'Mathematics', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(95, 1, 35, 'Class 7', 'Mathematics', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(96, 1, 35, 'Class 7', 'Mathematics', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(97, 1, 35, 'Class 7', 'Mathematics', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(98, 1, 35, 'Class 7', 'Mathematics', '00:00:00', 'Friday', '10:00:00', '13:00:00'),
(99, 1, 35, 'Class 7', 'Science', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(100, 1, 35, 'Class 7', 'Science', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(101, 1, 35, 'Class 7', 'Science', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(102, 1, 35, 'Class 7', 'Science', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(103, 1, 36, 'Class 5', 'English', '00:00:00', 'Monday', '09:00:00', '11:00:00'),
(104, 1, 36, 'Class 5', 'English', '00:00:00', 'Tuesday', '09:00:00', '11:00:00'),
(105, 1, 36, 'Class 5', 'English', '00:00:00', 'Wednesday', '09:00:00', '11:00:00'),
(106, 1, 36, 'Class 5', 'English', '00:00:00', 'Thursday', '09:00:00', '11:00:00'),
(107, 1, 36, 'Class 5', 'Sesotho', '00:00:00', 'Monday', '11:15:00', '13:00:00'),
(108, 1, 36, 'Class 5', 'Sesotho', '00:00:00', 'Tuesday', '11:15:00', '13:00:00'),
(109, 1, 36, 'Class 5', 'Sesotho', '00:00:00', 'Wednesday', '11:15:00', '13:00:00'),
(110, 1, 36, 'Class 5', 'Sesotho', '00:00:00', 'Thursday', '11:15:00', '13:00:00'),
(111, 1, 36, 'Class 5', 'Mathematics', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(112, 1, 36, 'Class 5', 'Mathematics', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(113, 1, 36, 'Class 5', 'Mathematics', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(114, 1, 36, 'Class 5', 'Mathematics', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(115, 1, 36, 'Class 5', 'Mathematics', '00:00:00', 'Friday', '10:00:00', '13:00:00'),
(116, 1, 36, 'Class 5', 'Science', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(117, 1, 36, 'Class 5', 'Science', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(118, 1, 36, 'Class 5', 'Science', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(119, 1, 36, 'Class 5', 'Science', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(120, 1, 36, 'Class 6', 'English', '00:00:00', 'Monday', '09:00:00', '11:00:00'),
(121, 1, 36, 'Class 6', 'English', '00:00:00', 'Tuesday', '09:00:00', '11:00:00'),
(122, 1, 36, 'Class 6', 'English', '00:00:00', 'Wednesday', '09:00:00', '11:00:00'),
(123, 1, 36, 'Class 6', 'English', '00:00:00', 'Thursday', '09:00:00', '11:00:00'),
(124, 1, 36, 'Class 6', 'Sesotho', '00:00:00', 'Monday', '11:15:00', '13:00:00'),
(125, 1, 36, 'Class 6', 'Sesotho', '00:00:00', 'Tuesday', '11:15:00', '13:00:00'),
(126, 1, 36, 'Class 6', 'Sesotho', '00:00:00', 'Wednesday', '11:15:00', '13:00:00'),
(127, 1, 36, 'Class 6', 'Sesotho', '00:00:00', 'Thursday', '11:15:00', '13:00:00'),
(128, 1, 36, 'Class 6', 'Mathematics', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(129, 1, 36, 'Class 6', 'Mathematics', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(130, 1, 36, 'Class 6', 'Mathematics', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(131, 1, 36, 'Class 6', 'Mathematics', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(132, 1, 36, 'Class 6', 'Mathematics', '00:00:00', 'Friday', '10:00:00', '13:00:00'),
(133, 1, 36, 'Class 6', 'Science', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(134, 1, 36, 'Class 6', 'Science', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(135, 1, 36, 'Class 6', 'Science', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(136, 1, 36, 'Class 6', 'Science', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(137, 1, 36, 'Class 7', 'English', '00:00:00', 'Monday', '09:00:00', '11:00:00'),
(138, 1, 36, 'Class 7', 'English', '00:00:00', 'Tuesday', '09:00:00', '11:00:00'),
(139, 1, 36, 'Class 7', 'English', '00:00:00', 'Wednesday', '09:00:00', '11:00:00'),
(140, 1, 36, 'Class 7', 'English', '00:00:00', 'Thursday', '09:00:00', '11:00:00'),
(141, 1, 36, 'Class 7', 'Sesotho', '00:00:00', 'Monday', '11:15:00', '13:00:00'),
(142, 1, 36, 'Class 7', 'Sesotho', '00:00:00', 'Tuesday', '11:15:00', '13:00:00'),
(143, 1, 36, 'Class 7', 'Sesotho', '00:00:00', 'Wednesday', '11:15:00', '13:00:00'),
(144, 1, 36, 'Class 7', 'Sesotho', '00:00:00', 'Thursday', '11:15:00', '13:00:00'),
(145, 1, 36, 'Class 7', 'Mathematics', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(146, 1, 36, 'Class 7', 'Mathematics', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(147, 1, 36, 'Class 7', 'Mathematics', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(148, 1, 36, 'Class 7', 'Mathematics', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(149, 1, 36, 'Class 7', 'Mathematics', '00:00:00', 'Friday', '10:00:00', '13:00:00'),
(150, 1, 36, 'Class 7', 'Science', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(151, 1, 36, 'Class 7', 'Science', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(152, 1, 36, 'Class 7', 'Science', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(153, 1, 36, 'Class 7', 'Science', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(154, 1, 37, 'Class 5', 'English', '00:00:00', 'Monday', '09:00:00', '11:00:00'),
(155, 1, 37, 'Class 5', 'English', '00:00:00', 'Tuesday', '09:00:00', '11:00:00'),
(156, 1, 37, 'Class 5', 'English', '00:00:00', 'Wednesday', '09:00:00', '11:00:00'),
(157, 1, 37, 'Class 5', 'English', '00:00:00', 'Thursday', '09:00:00', '11:00:00'),
(158, 1, 37, 'Class 5', 'Sesotho', '00:00:00', 'Monday', '11:15:00', '13:00:00'),
(159, 1, 37, 'Class 5', 'Sesotho', '00:00:00', 'Tuesday', '11:15:00', '13:00:00'),
(160, 1, 37, 'Class 5', 'Sesotho', '00:00:00', 'Wednesday', '11:15:00', '13:00:00'),
(161, 1, 37, 'Class 5', 'Sesotho', '00:00:00', 'Thursday', '11:15:00', '13:00:00'),
(162, 1, 37, 'Class 5', 'Mathematics', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(163, 1, 37, 'Class 5', 'Mathematics', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(164, 1, 37, 'Class 5', 'Mathematics', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(165, 1, 37, 'Class 5', 'Mathematics', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(166, 1, 37, 'Class 5', 'Mathematics', '00:00:00', 'Friday', '10:00:00', '13:00:00'),
(167, 1, 37, 'Class 5', 'Science', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(168, 1, 37, 'Class 5', 'Science', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(169, 1, 37, 'Class 5', 'Science', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(170, 1, 37, 'Class 5', 'Science', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(171, 1, 37, 'Class 6', 'English', '00:00:00', 'Monday', '09:00:00', '11:00:00'),
(172, 1, 37, 'Class 6', 'English', '00:00:00', 'Tuesday', '09:00:00', '11:00:00'),
(173, 1, 37, 'Class 6', 'English', '00:00:00', 'Wednesday', '09:00:00', '11:00:00'),
(174, 1, 37, 'Class 6', 'English', '00:00:00', 'Thursday', '09:00:00', '11:00:00'),
(175, 1, 37, 'Class 6', 'Sesotho', '00:00:00', 'Monday', '11:15:00', '13:00:00'),
(176, 1, 37, 'Class 6', 'Sesotho', '00:00:00', 'Tuesday', '11:15:00', '13:00:00'),
(177, 1, 37, 'Class 6', 'Sesotho', '00:00:00', 'Wednesday', '11:15:00', '13:00:00'),
(178, 1, 37, 'Class 6', 'Sesotho', '00:00:00', 'Thursday', '11:15:00', '13:00:00'),
(179, 1, 37, 'Class 6', 'Mathematics', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(180, 1, 37, 'Class 6', 'Mathematics', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(181, 1, 37, 'Class 6', 'Mathematics', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(182, 1, 37, 'Class 6', 'Mathematics', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(183, 1, 37, 'Class 6', 'Mathematics', '00:00:00', 'Friday', '10:00:00', '13:00:00'),
(184, 1, 37, 'Class 6', 'Science', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(185, 1, 37, 'Class 6', 'Science', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(186, 1, 37, 'Class 6', 'Science', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(187, 1, 37, 'Class 6', 'Science', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(188, 1, 37, 'Class 7', 'English', '00:00:00', 'Monday', '09:00:00', '11:00:00'),
(189, 1, 37, 'Class 7', 'English', '00:00:00', 'Tuesday', '09:00:00', '11:00:00'),
(190, 1, 37, 'Class 7', 'English', '00:00:00', 'Wednesday', '09:00:00', '11:00:00'),
(191, 1, 37, 'Class 7', 'English', '00:00:00', 'Thursday', '09:00:00', '11:00:00'),
(192, 1, 37, 'Class 7', 'Sesotho', '00:00:00', 'Monday', '11:15:00', '13:00:00'),
(193, 1, 37, 'Class 7', 'Sesotho', '00:00:00', 'Tuesday', '11:15:00', '13:00:00'),
(194, 1, 37, 'Class 7', 'Sesotho', '00:00:00', 'Wednesday', '11:15:00', '13:00:00'),
(195, 1, 37, 'Class 7', 'Sesotho', '00:00:00', 'Thursday', '11:15:00', '13:00:00'),
(196, 1, 37, 'Class 7', 'Mathematics', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(197, 1, 37, 'Class 7', 'Mathematics', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(198, 1, 37, 'Class 7', 'Mathematics', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(199, 1, 37, 'Class 7', 'Mathematics', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(200, 1, 37, 'Class 7', 'Mathematics', '00:00:00', 'Friday', '10:00:00', '13:00:00'),
(201, 1, 37, 'Class 7', 'Science', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(202, 1, 37, 'Class 7', 'Science', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(203, 1, 37, 'Class 7', 'Science', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(204, 1, 37, 'Class 7', 'Science', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(205, 1, 31, 'Class 5', 'English', '00:00:00', 'Monday', '09:00:00', '11:00:00'),
(206, 1, 31, 'Class 5', 'English', '00:00:00', 'Tuesday', '09:00:00', '11:00:00'),
(207, 1, 31, 'Class 5', 'English', '00:00:00', 'Wednesday', '09:00:00', '11:00:00'),
(208, 1, 31, 'Class 5', 'English', '00:00:00', 'Thursday', '09:00:00', '11:00:00'),
(209, 1, 31, 'Class 5', 'Sesotho', '00:00:00', 'Monday', '11:15:00', '13:00:00'),
(210, 1, 31, 'Class 5', 'Sesotho', '00:00:00', 'Tuesday', '11:15:00', '13:00:00'),
(211, 1, 31, 'Class 5', 'Sesotho', '00:00:00', 'Wednesday', '11:15:00', '13:00:00'),
(212, 1, 31, 'Class 5', 'Sesotho', '00:00:00', 'Thursday', '11:15:00', '13:00:00'),
(213, 1, 31, 'Class 5', 'Mathematics', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(214, 1, 31, 'Class 5', 'Mathematics', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(215, 1, 31, 'Class 5', 'Mathematics', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(216, 1, 31, 'Class 5', 'Mathematics', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(217, 1, 31, 'Class 5', 'Mathematics', '00:00:00', 'Friday', '10:00:00', '13:00:00'),
(218, 1, 31, 'Class 5', 'Science', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(219, 1, 31, 'Class 5', 'Science', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(220, 1, 31, 'Class 5', 'Science', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(221, 1, 31, 'Class 5', 'Science', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(222, 1, 31, 'Class 6', 'English', '00:00:00', 'Monday', '09:00:00', '11:00:00'),
(223, 1, 31, 'Class 6', 'English', '00:00:00', 'Tuesday', '09:00:00', '11:00:00'),
(224, 1, 31, 'Class 6', 'English', '00:00:00', 'Wednesday', '09:00:00', '11:00:00'),
(225, 1, 31, 'Class 6', 'English', '00:00:00', 'Thursday', '09:00:00', '11:00:00'),
(226, 1, 31, 'Class 6', 'Sesotho', '00:00:00', 'Monday', '11:15:00', '13:00:00'),
(227, 1, 31, 'Class 6', 'Sesotho', '00:00:00', 'Tuesday', '11:15:00', '13:00:00'),
(228, 1, 31, 'Class 6', 'Sesotho', '00:00:00', 'Wednesday', '11:15:00', '13:00:00'),
(229, 1, 31, 'Class 6', 'Sesotho', '00:00:00', 'Thursday', '11:15:00', '13:00:00'),
(230, 1, 31, 'Class 6', 'Mathematics', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(231, 1, 31, 'Class 6', 'Mathematics', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(232, 1, 31, 'Class 6', 'Mathematics', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(233, 1, 31, 'Class 6', 'Mathematics', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(234, 1, 31, 'Class 6', 'Mathematics', '00:00:00', 'Friday', '10:00:00', '13:00:00'),
(235, 1, 31, 'Class 6', 'Science', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(236, 1, 31, 'Class 6', 'Science', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(237, 1, 31, 'Class 6', 'Science', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(238, 1, 31, 'Class 6', 'Science', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(239, 1, 31, 'Class 7', 'English', '00:00:00', 'Monday', '09:00:00', '11:00:00'),
(240, 1, 31, 'Class 7', 'English', '00:00:00', 'Tuesday', '09:00:00', '11:00:00'),
(241, 1, 31, 'Class 7', 'English', '00:00:00', 'Wednesday', '09:00:00', '11:00:00'),
(242, 1, 31, 'Class 7', 'English', '00:00:00', 'Thursday', '09:00:00', '11:00:00'),
(243, 1, 31, 'Class 7', 'Sesotho', '00:00:00', 'Monday', '11:15:00', '13:00:00'),
(244, 1, 31, 'Class 7', 'Sesotho', '00:00:00', 'Tuesday', '11:15:00', '13:00:00'),
(245, 1, 31, 'Class 7', 'Sesotho', '00:00:00', 'Wednesday', '11:15:00', '13:00:00'),
(246, 1, 31, 'Class 7', 'Sesotho', '00:00:00', 'Thursday', '11:15:00', '13:00:00'),
(247, 1, 31, 'Class 7', 'Mathematics', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(248, 1, 31, 'Class 7', 'Mathematics', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(249, 1, 31, 'Class 7', 'Mathematics', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(250, 1, 31, 'Class 7', 'Mathematics', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(251, 1, 31, 'Class 7', 'Mathematics', '00:00:00', 'Friday', '10:00:00', '13:00:00'),
(252, 1, 31, 'Class 7', 'Science', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(253, 1, 31, 'Class 7', 'Science', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(254, 1, 31, 'Class 7', 'Science', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(255, 1, 31, 'Class 7', 'Science', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(256, 1, 35, 'Class 5', 'English', '00:00:00', 'Monday', '09:00:00', '11:00:00'),
(257, 1, 35, 'Class 5', 'English', '00:00:00', 'Tuesday', '09:00:00', '11:00:00'),
(258, 1, 35, 'Class 5', 'English', '00:00:00', 'Wednesday', '09:00:00', '11:00:00'),
(259, 1, 35, 'Class 5', 'English', '00:00:00', 'Thursday', '09:00:00', '11:00:00'),
(260, 1, 35, 'Class 5', 'Sesotho', '00:00:00', 'Monday', '11:15:00', '13:00:00'),
(261, 1, 35, 'Class 5', 'Sesotho', '00:00:00', 'Tuesday', '11:15:00', '13:00:00'),
(262, 1, 35, 'Class 5', 'Sesotho', '00:00:00', 'Wednesday', '11:15:00', '13:00:00'),
(263, 1, 35, 'Class 5', 'Sesotho', '00:00:00', 'Thursday', '11:15:00', '13:00:00'),
(264, 1, 35, 'Class 5', 'Mathematics', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(265, 1, 35, 'Class 5', 'Mathematics', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(266, 1, 35, 'Class 5', 'Mathematics', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(267, 1, 35, 'Class 5', 'Mathematics', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(268, 1, 35, 'Class 5', 'Mathematics', '00:00:00', 'Friday', '10:00:00', '13:00:00'),
(269, 1, 35, 'Class 5', 'Science', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(270, 1, 35, 'Class 5', 'Science', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(271, 1, 35, 'Class 5', 'Science', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(272, 1, 35, 'Class 5', 'Science', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(273, 1, 35, 'Class 6', 'English', '00:00:00', 'Monday', '09:00:00', '11:00:00'),
(274, 1, 35, 'Class 6', 'English', '00:00:00', 'Tuesday', '09:00:00', '11:00:00'),
(275, 1, 35, 'Class 6', 'English', '00:00:00', 'Wednesday', '09:00:00', '11:00:00'),
(276, 1, 35, 'Class 6', 'English', '00:00:00', 'Thursday', '09:00:00', '11:00:00'),
(277, 1, 35, 'Class 6', 'Sesotho', '00:00:00', 'Monday', '11:15:00', '13:00:00'),
(278, 1, 35, 'Class 6', 'Sesotho', '00:00:00', 'Tuesday', '11:15:00', '13:00:00'),
(279, 1, 35, 'Class 6', 'Sesotho', '00:00:00', 'Wednesday', '11:15:00', '13:00:00'),
(280, 1, 35, 'Class 6', 'Sesotho', '00:00:00', 'Thursday', '11:15:00', '13:00:00'),
(281, 1, 35, 'Class 6', 'Mathematics', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(282, 1, 35, 'Class 6', 'Mathematics', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(283, 1, 35, 'Class 6', 'Mathematics', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(284, 1, 35, 'Class 6', 'Mathematics', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(285, 1, 35, 'Class 6', 'Mathematics', '00:00:00', 'Friday', '10:00:00', '13:00:00'),
(286, 1, 35, 'Class 6', 'Science', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(287, 1, 35, 'Class 6', 'Science', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(288, 1, 35, 'Class 6', 'Science', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(289, 1, 35, 'Class 6', 'Science', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(290, 1, 35, 'Class 7', 'English', '00:00:00', 'Monday', '09:00:00', '11:00:00'),
(291, 1, 35, 'Class 7', 'English', '00:00:00', 'Tuesday', '09:00:00', '11:00:00'),
(292, 1, 35, 'Class 7', 'English', '00:00:00', 'Wednesday', '09:00:00', '11:00:00'),
(293, 1, 35, 'Class 7', 'English', '00:00:00', 'Thursday', '09:00:00', '11:00:00'),
(294, 1, 35, 'Class 7', 'Sesotho', '00:00:00', 'Monday', '11:15:00', '13:00:00'),
(295, 1, 35, 'Class 7', 'Sesotho', '00:00:00', 'Tuesday', '11:15:00', '13:00:00'),
(296, 1, 35, 'Class 7', 'Sesotho', '00:00:00', 'Wednesday', '11:15:00', '13:00:00'),
(297, 1, 35, 'Class 7', 'Sesotho', '00:00:00', 'Thursday', '11:15:00', '13:00:00'),
(298, 1, 35, 'Class 7', 'Mathematics', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(299, 1, 35, 'Class 7', 'Mathematics', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(300, 1, 35, 'Class 7', 'Mathematics', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(301, 1, 35, 'Class 7', 'Mathematics', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(302, 1, 35, 'Class 7', 'Mathematics', '00:00:00', 'Friday', '10:00:00', '13:00:00'),
(303, 1, 35, 'Class 7', 'Science', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(304, 1, 35, 'Class 7', 'Science', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(305, 1, 35, 'Class 7', 'Science', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(306, 1, 35, 'Class 7', 'Science', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(307, 1, 36, 'Class 5', 'English', '00:00:00', 'Monday', '09:00:00', '11:00:00'),
(308, 1, 36, 'Class 5', 'English', '00:00:00', 'Tuesday', '09:00:00', '11:00:00'),
(309, 1, 36, 'Class 5', 'English', '00:00:00', 'Wednesday', '09:00:00', '11:00:00'),
(310, 1, 36, 'Class 5', 'English', '00:00:00', 'Thursday', '09:00:00', '11:00:00'),
(311, 1, 36, 'Class 5', 'Sesotho', '00:00:00', 'Monday', '11:15:00', '13:00:00'),
(312, 1, 36, 'Class 5', 'Sesotho', '00:00:00', 'Tuesday', '11:15:00', '13:00:00'),
(313, 1, 36, 'Class 5', 'Sesotho', '00:00:00', 'Wednesday', '11:15:00', '13:00:00'),
(314, 1, 36, 'Class 5', 'Sesotho', '00:00:00', 'Thursday', '11:15:00', '13:00:00'),
(315, 1, 36, 'Class 5', 'Mathematics', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(316, 1, 36, 'Class 5', 'Mathematics', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(317, 1, 36, 'Class 5', 'Mathematics', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(318, 1, 36, 'Class 5', 'Mathematics', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(319, 1, 36, 'Class 5', 'Mathematics', '00:00:00', 'Friday', '10:00:00', '13:00:00'),
(320, 1, 36, 'Class 5', 'Science', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(321, 1, 36, 'Class 5', 'Science', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(322, 1, 36, 'Class 5', 'Science', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(323, 1, 36, 'Class 5', 'Science', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(324, 1, 36, 'Class 6', 'English', '00:00:00', 'Monday', '09:00:00', '11:00:00'),
(325, 1, 36, 'Class 6', 'English', '00:00:00', 'Tuesday', '09:00:00', '11:00:00'),
(326, 1, 36, 'Class 6', 'English', '00:00:00', 'Wednesday', '09:00:00', '11:00:00'),
(327, 1, 36, 'Class 6', 'English', '00:00:00', 'Thursday', '09:00:00', '11:00:00'),
(328, 1, 36, 'Class 6', 'Sesotho', '00:00:00', 'Monday', '11:15:00', '13:00:00'),
(329, 1, 36, 'Class 6', 'Sesotho', '00:00:00', 'Tuesday', '11:15:00', '13:00:00'),
(330, 1, 36, 'Class 6', 'Sesotho', '00:00:00', 'Wednesday', '11:15:00', '13:00:00'),
(331, 1, 36, 'Class 6', 'Sesotho', '00:00:00', 'Thursday', '11:15:00', '13:00:00'),
(332, 1, 36, 'Class 6', 'Mathematics', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(333, 1, 36, 'Class 6', 'Mathematics', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(334, 1, 36, 'Class 6', 'Mathematics', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(335, 1, 36, 'Class 6', 'Mathematics', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(336, 1, 36, 'Class 6', 'Mathematics', '00:00:00', 'Friday', '10:00:00', '13:00:00'),
(337, 1, 36, 'Class 6', 'Science', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(338, 1, 36, 'Class 6', 'Science', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(339, 1, 36, 'Class 6', 'Science', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(340, 1, 36, 'Class 6', 'Science', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(341, 1, 36, 'Class 7', 'English', '00:00:00', 'Monday', '09:00:00', '11:00:00'),
(342, 1, 36, 'Class 7', 'English', '00:00:00', 'Tuesday', '09:00:00', '11:00:00'),
(343, 1, 36, 'Class 7', 'English', '00:00:00', 'Wednesday', '09:00:00', '11:00:00'),
(344, 1, 36, 'Class 7', 'English', '00:00:00', 'Thursday', '09:00:00', '11:00:00'),
(345, 1, 36, 'Class 7', 'Sesotho', '00:00:00', 'Monday', '11:15:00', '13:00:00'),
(346, 1, 36, 'Class 7', 'Sesotho', '00:00:00', 'Tuesday', '11:15:00', '13:00:00'),
(347, 1, 36, 'Class 7', 'Sesotho', '00:00:00', 'Wednesday', '11:15:00', '13:00:00'),
(348, 1, 36, 'Class 7', 'Sesotho', '00:00:00', 'Thursday', '11:15:00', '13:00:00'),
(349, 1, 36, 'Class 7', 'Mathematics', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(350, 1, 36, 'Class 7', 'Mathematics', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(351, 1, 36, 'Class 7', 'Mathematics', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(352, 1, 36, 'Class 7', 'Mathematics', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(353, 1, 36, 'Class 7', 'Mathematics', '00:00:00', 'Friday', '10:00:00', '13:00:00'),
(354, 1, 36, 'Class 7', 'Science', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(355, 1, 36, 'Class 7', 'Science', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(356, 1, 36, 'Class 7', 'Science', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(357, 1, 36, 'Class 7', 'Science', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(358, 1, 37, 'Class 5', 'English', '00:00:00', 'Monday', '09:00:00', '11:00:00'),
(359, 1, 37, 'Class 5', 'English', '00:00:00', 'Tuesday', '09:00:00', '11:00:00'),
(360, 1, 37, 'Class 5', 'English', '00:00:00', 'Wednesday', '09:00:00', '11:00:00'),
(361, 1, 37, 'Class 5', 'English', '00:00:00', 'Thursday', '09:00:00', '11:00:00'),
(362, 1, 37, 'Class 5', 'Sesotho', '00:00:00', 'Monday', '11:15:00', '13:00:00'),
(363, 1, 37, 'Class 5', 'Sesotho', '00:00:00', 'Tuesday', '11:15:00', '13:00:00'),
(364, 1, 37, 'Class 5', 'Sesotho', '00:00:00', 'Wednesday', '11:15:00', '13:00:00'),
(365, 1, 37, 'Class 5', 'Sesotho', '00:00:00', 'Thursday', '11:15:00', '13:00:00'),
(366, 1, 37, 'Class 5', 'Mathematics', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(367, 1, 37, 'Class 5', 'Mathematics', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(368, 1, 37, 'Class 5', 'Mathematics', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(369, 1, 37, 'Class 5', 'Mathematics', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(370, 1, 37, 'Class 5', 'Mathematics', '00:00:00', 'Friday', '10:00:00', '13:00:00'),
(371, 1, 37, 'Class 5', 'Science', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(372, 1, 37, 'Class 5', 'Science', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(373, 1, 37, 'Class 5', 'Science', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(374, 1, 37, 'Class 5', 'Science', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(375, 1, 37, 'Class 6', 'English', '00:00:00', 'Monday', '09:00:00', '11:00:00'),
(376, 1, 37, 'Class 6', 'English', '00:00:00', 'Tuesday', '09:00:00', '11:00:00'),
(377, 1, 37, 'Class 6', 'English', '00:00:00', 'Wednesday', '09:00:00', '11:00:00'),
(378, 1, 37, 'Class 6', 'English', '00:00:00', 'Thursday', '09:00:00', '11:00:00'),
(379, 1, 37, 'Class 6', 'Sesotho', '00:00:00', 'Monday', '11:15:00', '13:00:00'),
(380, 1, 37, 'Class 6', 'Sesotho', '00:00:00', 'Tuesday', '11:15:00', '13:00:00'),
(381, 1, 37, 'Class 6', 'Sesotho', '00:00:00', 'Wednesday', '11:15:00', '13:00:00'),
(382, 1, 37, 'Class 6', 'Sesotho', '00:00:00', 'Thursday', '11:15:00', '13:00:00'),
(383, 1, 37, 'Class 6', 'Mathematics', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(384, 1, 37, 'Class 6', 'Mathematics', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(385, 1, 37, 'Class 6', 'Mathematics', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(386, 1, 37, 'Class 6', 'Mathematics', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(387, 1, 37, 'Class 6', 'Mathematics', '00:00:00', 'Friday', '10:00:00', '13:00:00'),
(388, 1, 37, 'Class 6', 'Science', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(389, 1, 37, 'Class 6', 'Science', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(390, 1, 37, 'Class 6', 'Science', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(391, 1, 37, 'Class 6', 'Science', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(392, 1, 37, 'Class 7', 'English', '00:00:00', 'Monday', '09:00:00', '11:00:00'),
(393, 1, 37, 'Class 7', 'English', '00:00:00', 'Tuesday', '09:00:00', '11:00:00'),
(394, 1, 37, 'Class 7', 'English', '00:00:00', 'Wednesday', '09:00:00', '11:00:00'),
(395, 1, 37, 'Class 7', 'English', '00:00:00', 'Thursday', '09:00:00', '11:00:00'),
(396, 1, 37, 'Class 7', 'Sesotho', '00:00:00', 'Monday', '11:15:00', '13:00:00'),
(397, 1, 37, 'Class 7', 'Sesotho', '00:00:00', 'Tuesday', '11:15:00', '13:00:00'),
(398, 1, 37, 'Class 7', 'Sesotho', '00:00:00', 'Wednesday', '11:15:00', '13:00:00'),
(399, 1, 37, 'Class 7', 'Sesotho', '00:00:00', 'Thursday', '11:15:00', '13:00:00'),
(400, 1, 37, 'Class 7', 'Mathematics', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(401, 1, 37, 'Class 7', 'Mathematics', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(402, 1, 37, 'Class 7', 'Mathematics', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(403, 1, 37, 'Class 7', 'Mathematics', '00:00:00', 'Thursday', '14:00:00', '16:00:00'),
(404, 1, 37, 'Class 7', 'Mathematics', '00:00:00', 'Friday', '10:00:00', '13:00:00'),
(405, 1, 37, 'Class 7', 'Science', '00:00:00', 'Monday', '14:00:00', '16:00:00'),
(406, 1, 37, 'Class 7', 'Science', '00:00:00', 'Tuesday', '14:00:00', '16:00:00'),
(407, 1, 37, 'Class 7', 'Science', '00:00:00', 'Wednesday', '14:00:00', '16:00:00'),
(408, 1, 37, 'Class 7', 'Science', '00:00:00', 'Thursday', '14:00:00', '16:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

CREATE TABLE `attendance` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `date` date NOT NULL,
  `status` enum('present','absent') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attendance`
--

INSERT INTO `attendance` (`id`, `student_id`, `date`, `status`) VALUES
(1, 10, '2025-04-18', 'absent'),
(2, 12, '2025-04-18', 'absent'),
(4, 21, '0000-00-00', 'present'),
(5, 22, '0000-00-00', 'present'),
(6, 23, '0000-00-00', 'present'),
(7, 29, '0000-00-00', 'present'),
(8, 10, '2025-01-20', 'present'),
(9, 12, '2025-01-20', 'present'),
(10, 22, '2025-01-20', 'absent'),
(11, 23, '2025-01-20', 'present'),
(12, 29, '2025-01-20', 'present'),
(13, 23, '2025-01-20', 'present'),
(14, 23, '2025-01-20', 'present'),
(15, 23, '2025-01-20', 'present'),
(16, 10, '2025-01-20', 'present'),
(17, 10, '2025-01-20', 'present'),
(18, 10, '2025-01-21', 'present'),
(19, 12, '2025-01-21', 'present'),
(20, 21, '2025-01-21', 'absent'),
(21, 22, '2025-01-21', 'absent'),
(22, 23, '2025-01-21', 'present'),
(23, 29, '2025-01-21', 'present'),
(24, 38, '0000-00-00', 'present'),
(25, 39, '0000-00-00', 'present'),
(26, 40, '0000-00-00', 'present'),
(27, 41, '0000-00-00', 'present'),
(28, 42, '0000-00-00', 'present'),
(29, 10, '0000-00-00', 'present'),
(30, 10, '0000-00-00', 'present'),
(31, 10, '0000-00-00', 'absent'),
(32, 10, '0000-00-00', 'present'),
(33, 10, '0000-00-00', 'present'),
(34, 12, '0000-00-00', 'present'),
(35, 12, '0000-00-00', 'present'),
(36, 12, '0000-00-00', 'present'),
(37, 12, '0000-00-00', 'present'),
(38, 12, '0000-00-00', 'present'),
(39, 21, '0000-00-00', 'absent'),
(40, 21, '0000-00-00', 'present'),
(41, 21, '0000-00-00', 'present'),
(42, 21, '0000-00-00', 'present'),
(43, 21, '0000-00-00', 'present'),
(44, 22, '0000-00-00', 'present'),
(45, 22, '0000-00-00', 'present'),
(46, 22, '0000-00-00', 'present'),
(47, 22, '0000-00-00', 'present'),
(48, 22, '0000-00-00', 'present'),
(49, 23, '0000-00-00', 'absent'),
(50, 23, '0000-00-00', 'present'),
(51, 23, '0000-00-00', 'present'),
(52, 23, '0000-00-00', 'absent'),
(53, 23, '0000-00-00', 'absent'),
(54, 29, '0000-00-00', 'absent'),
(55, 29, '0000-00-00', 'present'),
(56, 29, '0000-00-00', 'present'),
(57, 29, '0000-00-00', 'present'),
(58, 29, '0000-00-00', 'present'),
(59, 38, '0000-00-00', 'present'),
(60, 38, '0000-00-00', 'present'),
(61, 38, '0000-00-00', 'absent'),
(62, 38, '0000-00-00', 'absent'),
(63, 38, '0000-00-00', 'absent'),
(64, 39, '0000-00-00', 'present'),
(65, 39, '0000-00-00', 'present'),
(66, 39, '0000-00-00', 'present'),
(67, 39, '0000-00-00', 'present'),
(68, 39, '0000-00-00', 'present'),
(69, 40, '0000-00-00', 'present'),
(70, 40, '0000-00-00', 'present'),
(71, 40, '0000-00-00', 'present'),
(72, 40, '0000-00-00', 'present'),
(73, 40, '0000-00-00', 'present'),
(74, 41, '0000-00-00', 'present'),
(75, 41, '0000-00-00', 'absent'),
(76, 41, '0000-00-00', 'present'),
(77, 41, '0000-00-00', 'absent'),
(78, 41, '0000-00-00', 'present'),
(79, 42, '0000-00-00', 'present'),
(80, 42, '0000-00-00', 'absent'),
(81, 42, '0000-00-00', 'absent'),
(82, 42, '0000-00-00', 'present'),
(83, 42, '0000-00-00', 'absent');

-- --------------------------------------------------------

--
-- Table structure for table `exams`
--

CREATE TABLE `exams` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `subject` varchar(50) NOT NULL,
  `grade` varchar(10) DEFAULT NULL,
  `overall_grade` decimal(5,2) DEFAULT NULL,
  `symbol` char(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `exams`
--

INSERT INTO `exams` (`id`, `student_id`, `subject`, `grade`, `overall_grade`, `symbol`) VALUES
(2, 21, '', NULL, NULL, NULL),
(3, 22, '', NULL, NULL, NULL),
(4, 23, '', NULL, NULL, NULL),
(5, 29, '', NULL, 84.25, 'B'),
(6, 38, '', NULL, 83.00, 'B'),
(7, 39, '', NULL, 63.25, 'D'),
(8, 40, '', NULL, NULL, NULL),
(9, 41, '', NULL, NULL, NULL),
(10, 42, '', NULL, 75.25, 'C'),
(11, 29, 'English', '10', 84.25, 'B'),
(12, 29, 'Sesotho', '10', 84.25, 'B'),
(13, 29, 'Mathematics', '6', 84.25, 'B'),
(14, 29, 'Science', '5', 84.25, 'B'),
(15, 38, 'English', '9', 83.00, 'B'),
(16, 38, 'Sesotho', '5', 83.00, 'B'),
(17, 38, 'Mathematics', '10', 83.00, 'B'),
(18, 38, 'Science', '19', 83.00, 'B'),
(19, 39, 'English', '7', 63.25, 'D'),
(20, 39, 'Sesotho', '10', 63.25, 'D'),
(21, 39, 'Mathematics', '2', 63.25, 'D'),
(22, 39, 'Science', '5', 63.25, 'D'),
(23, 42, 'English', '10', 75.25, 'C'),
(24, 42, 'Sesotho', '9', 75.25, 'C'),
(25, 42, 'Mathematics', '1', 75.25, 'C'),
(26, 42, 'Science', '2', 75.25, 'C'),
(27, 29, 'English', '10', 84.25, 'B'),
(28, 29, 'Sesotho', '8', 84.25, 'B'),
(29, 29, 'Mathematics', '9', 84.25, 'B'),
(30, 29, 'Science', '10', 84.25, 'B'),
(33, 38, 'English', '9', 83.00, 'B'),
(34, 38, 'Sesotho', '5', 83.00, 'B'),
(35, 38, 'Mathematics', '10', 83.00, 'B'),
(36, 38, 'Science', '8', 83.00, 'B'),
(39, 39, 'English', '7', 63.25, 'D'),
(40, 39, 'Sesotho', '10', 63.25, 'D'),
(41, 39, 'Mathematics', '9', 63.25, 'D'),
(42, 39, 'Science', '9', 63.25, 'D'),
(45, 42, 'English', '10', 75.25, 'C'),
(46, 42, 'Sesotho', '10', 75.25, 'C'),
(47, 42, 'Mathematics', '4', 75.25, 'C'),
(48, 42, 'Science', '6', 75.25, 'C'),
(51, 29, 'English', '100', 84.25, 'B'),
(52, 29, 'Sesotho', '95', 84.25, 'B'),
(53, 29, 'Mathematics', '91', 84.25, 'B'),
(54, 29, 'Science', '90', 84.25, 'B'),
(55, 29, 'Overall', '94.00', 84.25, 'B'),
(56, 29, 'Symbol', 'A', 84.25, 'B'),
(57, 29, 'Overall', '94', 84.25, 'B'),
(58, 29, 'Symbol', 'A', 84.25, 'B'),
(59, 38, 'English', '100', 83.00, 'B'),
(60, 38, 'Sesotho', '100', 83.00, 'B'),
(61, 38, 'Mathematics', '93', 83.00, 'B'),
(62, 38, 'Science', '50', 83.00, 'B'),
(63, 38, 'Overall', '85.75', 83.00, 'B'),
(64, 38, 'Symbol', 'B', 83.00, 'B'),
(65, 38, 'Overall', '85.75', 83.00, 'B'),
(66, 38, 'Symbol', 'B', 83.00, 'B'),
(67, 39, 'English', '70', 63.25, 'D'),
(68, 39, 'Sesotho', '96', 63.25, 'D'),
(69, 39, 'Mathematics', '100', 63.25, 'D'),
(70, 39, 'Science', '90', 63.25, 'D'),
(71, 39, 'Overall', '89.00', 63.25, 'D'),
(72, 39, 'Symbol', 'B', 63.25, 'D'),
(73, 39, 'Overall', '89', 63.25, 'D'),
(74, 39, 'Symbol', 'B', 63.25, 'D'),
(75, 42, 'English', '40', 75.25, 'C'),
(76, 42, 'Sesotho', '57', 75.25, 'C'),
(77, 42, 'Mathematics', '31', 75.25, 'C'),
(78, 42, 'Science', '00', 75.25, 'C'),
(79, 42, 'Overall', '32.00', 75.25, 'C'),
(80, 42, 'Symbol', 'F', 75.25, 'C'),
(81, 42, 'Overall', '32', 75.25, 'C'),
(82, 42, 'Symbol', 'F', 75.25, 'C'),
(83, 29, 'English', '100', 84.25, 'B'),
(84, 29, 'Sesotho', '95', 84.25, 'B'),
(85, 29, 'Mathematics', '91', 84.25, 'B'),
(86, 29, 'Science', '90', 84.25, 'B'),
(87, 29, 'Overall', '94.00', 84.25, 'B'),
(88, 29, 'Symbol', 'A', 84.25, 'B'),
(89, 29, 'Overall', '94', 84.25, 'B'),
(90, 29, 'Symbol', 'A', 84.25, 'B'),
(91, 38, 'English', '100', 83.00, 'B'),
(92, 38, 'Sesotho', '100', 83.00, 'B'),
(93, 38, 'Mathematics', '93', 83.00, 'B'),
(94, 38, 'Science', '50', 83.00, 'B'),
(95, 38, 'Overall', '85.75', 83.00, 'B'),
(96, 38, 'Symbol', 'B', 83.00, 'B'),
(97, 38, 'Overall', '85.75', 83.00, 'B'),
(98, 38, 'Symbol', 'B', 83.00, 'B'),
(99, 39, 'English', '70', 63.25, 'D'),
(100, 39, 'Sesotho', '96', 63.25, 'D'),
(101, 39, 'Mathematics', '100', 63.25, 'D'),
(102, 39, 'Science', '90', 63.25, 'D'),
(103, 39, 'Overall', '89.00', 63.25, 'D'),
(104, 39, 'Symbol', 'B', 63.25, 'D'),
(105, 39, 'Overall', '89', 63.25, 'D'),
(106, 39, 'Symbol', 'B', 63.25, 'D'),
(107, 42, 'English', '40', 75.25, 'C'),
(108, 42, 'Sesotho', '57', 75.25, 'C'),
(109, 42, 'Mathematics', '31', 75.25, 'C'),
(110, 42, 'Science', '00', 75.25, 'C'),
(111, 42, 'Overall', '32.00', 75.25, 'C'),
(112, 42, 'Symbol', 'F', 75.25, 'C'),
(113, 42, 'Overall', '32', 75.25, 'C'),
(114, 42, 'Symbol', 'F', 75.25, 'C'),
(115, 29, 'English', '90', 84.25, 'B'),
(116, 29, 'Sesotho', '97', 84.25, 'B'),
(117, 29, 'Mathematics', '80', 84.25, 'B'),
(118, 29, 'Science', '70', 84.25, 'B'),
(119, 29, 'Overall', '84.25', 84.25, 'B'),
(120, 29, 'Symbol', 'B', 84.25, 'B'),
(121, 29, 'Overall', '84.25', 84.25, 'B'),
(122, 29, 'Symbol', 'B', 84.25, 'B'),
(123, 38, 'English', '62', 83.00, 'B'),
(124, 38, 'Sesotho', '70', 83.00, 'B'),
(125, 38, 'Mathematics', '100', 83.00, 'B'),
(126, 38, 'Science', '100', 83.00, 'B'),
(127, 38, 'Overall', '83.00', 83.00, 'B'),
(128, 38, 'Symbol', 'B', 83.00, 'B'),
(129, 38, 'Overall', '83', 83.00, 'B'),
(130, 38, 'Symbol', 'B', 83.00, 'B'),
(131, 39, 'English', '31', 63.25, 'D'),
(132, 39, 'Sesotho', '46', 63.25, 'D'),
(133, 39, 'Mathematics', '100', 63.25, 'D'),
(134, 39, 'Science', '76', 63.25, 'D'),
(135, 39, 'Overall', '63.25', 63.25, 'D'),
(136, 39, 'Symbol', 'D', 63.25, 'D'),
(137, 39, 'Overall', '63.25', 63.25, 'D'),
(138, 39, 'Symbol', 'D', 63.25, 'D'),
(139, 42, 'English', '98', 75.25, 'C'),
(140, 42, 'Sesotho', '100', 75.25, 'C'),
(141, 42, 'Mathematics', '47', 75.25, 'C'),
(142, 42, 'Science', '56', 75.25, 'C'),
(143, 42, 'Overall', '75.25', 75.25, 'C'),
(144, 42, 'Symbol', 'C', 75.25, 'C'),
(145, 42, 'Overall', '75.25', 75.25, 'C'),
(146, 42, 'Symbol', 'C', 75.25, 'C'),
(147, 29, 'English', '90', 84.25, 'B'),
(148, 29, 'Sesotho', '97', 84.25, 'B'),
(149, 29, 'Mathematics', '80', 84.25, 'B'),
(150, 29, 'Science', '70', 84.25, 'B'),
(151, 29, 'Overall', '84.25', 84.25, 'B'),
(152, 29, 'Symbol', 'B', 84.25, 'B'),
(153, 29, 'Overall', '84.25', 84.25, 'B'),
(154, 29, 'Symbol', 'B', 84.25, 'B'),
(155, 38, 'English', '62', 83.00, 'B'),
(156, 38, 'Sesotho', '70', 83.00, 'B'),
(157, 38, 'Mathematics', '100', 83.00, 'B'),
(158, 38, 'Science', '100', 83.00, 'B'),
(159, 38, 'Overall', '83', 83.00, 'B'),
(160, 38, 'Symbol', 'B', 83.00, 'B'),
(161, 38, 'Overall', '83', 83.00, 'B'),
(162, 38, 'Symbol', 'B', 83.00, 'B'),
(163, 39, 'English', '31', 63.25, 'D'),
(164, 39, 'Sesotho', '46', 63.25, 'D'),
(165, 39, 'Mathematics', '100', 63.25, 'D'),
(166, 39, 'Science', '76', 63.25, 'D'),
(167, 39, 'Overall', '63.25', 63.25, 'D'),
(168, 39, 'Symbol', 'D', 63.25, 'D'),
(169, 39, 'Overall', '63.25', 63.25, 'D'),
(170, 39, 'Symbol', 'D', 63.25, 'D'),
(171, 42, 'English', '98', 75.25, 'C'),
(172, 42, 'Sesotho', '100', 75.25, 'C'),
(173, 42, 'Mathematics', '47', 75.25, 'C'),
(174, 42, 'Science', '56', 75.25, 'C'),
(175, 42, 'Overall', '75.25', 75.25, 'C'),
(176, 42, 'Symbol', 'C', 75.25, 'C'),
(177, 42, 'Overall', '75.25', 75.25, 'C'),
(178, 42, 'Symbol', 'C', 75.25, 'C'),
(179, 29, 'English', '90', 84.25, 'B'),
(180, 29, 'Sesotho', '97', 84.25, 'B'),
(181, 29, 'Mathematics', '80', 84.25, 'B'),
(182, 29, 'Science', '70', 84.25, 'B'),
(183, 29, 'Overall', '84.25', 84.25, 'B'),
(184, 29, 'Symbol', 'B', 84.25, 'B'),
(185, 29, 'Overall', '84.25', 84.25, 'B'),
(186, 29, 'Symbol', 'B', 84.25, 'B'),
(187, 38, 'English', '62', 83.00, 'B'),
(188, 38, 'Sesotho', '70', 83.00, 'B'),
(189, 38, 'Mathematics', '100', 83.00, 'B'),
(190, 38, 'Science', '100', 83.00, 'B'),
(191, 38, 'Overall', '83', 83.00, 'B'),
(192, 38, 'Symbol', 'B', 83.00, 'B'),
(193, 38, 'Overall', '83', 83.00, 'B'),
(194, 38, 'Symbol', 'B', 83.00, 'B'),
(195, 39, 'English', '31', 63.25, 'D'),
(196, 39, 'Sesotho', '46', 63.25, 'D'),
(197, 39, 'Mathematics', '100', 63.25, 'D'),
(198, 39, 'Science', '76', 63.25, 'D'),
(199, 39, 'Overall', '63.25', 63.25, 'D'),
(200, 39, 'Symbol', 'D', 63.25, 'D'),
(201, 39, 'Overall', '63.25', 63.25, 'D'),
(202, 39, 'Symbol', 'D', 63.25, 'D'),
(203, 42, 'English', '98', 75.25, 'C'),
(204, 42, 'Sesotho', '100', 75.25, 'C'),
(205, 42, 'Mathematics', '47', 75.25, 'C'),
(206, 42, 'Science', '56', 75.25, 'C'),
(207, 42, 'Overall', '75.25', 75.25, 'C'),
(208, 42, 'Symbol', 'C', 75.25, 'C'),
(209, 42, 'Overall', '75.25', 75.25, 'C'),
(210, 42, 'Symbol', 'C', 75.25, 'C'),
(211, 29, 'English', '90', 84.25, 'B'),
(212, 29, 'Sesotho', '97', 84.25, 'B'),
(213, 29, 'Mathematics', '80', 84.25, 'B'),
(214, 29, 'Science', '70', 84.25, 'B'),
(215, 29, 'Overall', '84.25', 84.25, 'B'),
(216, 29, 'Symbol', 'B', 84.25, 'B'),
(217, 29, 'Overall', '84.25', 84.25, 'B'),
(218, 29, 'Symbol', 'B', 84.25, 'B'),
(219, 38, 'English', '62', 83.00, 'B'),
(220, 38, 'Sesotho', '70', 83.00, 'B'),
(221, 38, 'Mathematics', '100', 83.00, 'B'),
(222, 38, 'Science', '100', 83.00, 'B'),
(223, 38, 'Overall', '83', 83.00, 'B'),
(224, 38, 'Symbol', 'B', 83.00, 'B'),
(225, 38, 'Overall', '83', 83.00, 'B'),
(226, 38, 'Symbol', 'B', 83.00, 'B'),
(227, 39, 'English', '31', 63.25, 'D'),
(228, 39, 'Sesotho', '46', 63.25, 'D'),
(229, 39, 'Mathematics', '100', 63.25, 'D'),
(230, 39, 'Science', '76', 63.25, 'D'),
(231, 39, 'Overall', '63.25', 63.25, 'D'),
(232, 39, 'Symbol', 'D', 63.25, 'D'),
(233, 39, 'Overall', '63.25', 63.25, 'D'),
(234, 39, 'Symbol', 'D', 63.25, 'D'),
(235, 42, 'English', '98', 75.25, 'C'),
(236, 42, 'Sesotho', '100', 75.25, 'C'),
(237, 42, 'Mathematics', '47', 75.25, 'C'),
(238, 42, 'Science', '56', 75.25, 'C'),
(239, 42, 'Overall', '75.25', 75.25, 'C'),
(240, 42, 'Symbol', 'C', 75.25, 'C'),
(241, 42, 'Overall', '75.25', 75.25, 'C'),
(242, 42, 'Symbol', 'C', 75.25, 'C'),
(243, 29, 'English', '90', 84.25, 'B'),
(244, 29, 'Sesotho', '97', 84.25, 'B'),
(245, 29, 'Mathematics', '80', 84.25, 'B'),
(246, 29, 'Science', '70', 84.25, 'B'),
(247, 38, 'English', '62', 83.00, 'B'),
(248, 38, 'Sesotho', '70', 83.00, 'B'),
(249, 38, 'Mathematics', '100', 83.00, 'B'),
(250, 38, 'Science', '100', 83.00, 'B'),
(251, 39, 'English', '31', 63.25, 'D'),
(252, 39, 'Sesotho', '46', 63.25, 'D'),
(253, 39, 'Mathematics', '100', 63.25, 'D'),
(254, 39, 'Science', '76', 63.25, 'D'),
(255, 42, 'English', '98', 75.25, 'C'),
(256, 42, 'Sesotho', '100', 75.25, 'C'),
(257, 42, 'Mathematics', '47', 75.25, 'C'),
(258, 42, 'Science', '56', 75.25, 'C');

-- --------------------------------------------------------

--
-- Table structure for table `fees`
--

CREATE TABLE `fees` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `amount_due` decimal(10,2) DEFAULT 0.00,
  `amount` decimal(10,2) NOT NULL,
  `amount_paid` decimal(10,2) DEFAULT 0.00,
  `status` enum('paid','unpaid') NOT NULL,
  `due_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fees`
--

INSERT INTO `fees` (`id`, `student_id`, `amount_due`, `amount`, `amount_paid`, `status`, `due_date`) VALUES
(1, 10, 50.00, 5000.00, 43000.00, 'paid', '2025-04-18'),
(2, 12, 200.00, 0.00, 200.00, 'paid', '2025-04-18'),
(4, 21, 600.00, 0.00, 80000.00, 'paid', '2025-05-30'),
(5, 22, 5000.00, 0.00, 57323.00, 'paid', '2025-05-30'),
(6, 23, 0.00, 0.00, 0.00, 'paid', '2025-05-30'),
(7, 29, 0.00, 0.00, 0.00, 'paid', '2025-05-30'),
(8, 38, 0.00, 0.00, 0.00, 'paid', '2025-05-30'),
(9, 39, 0.00, 0.00, 0.00, 'paid', '2025-05-30'),
(10, 40, 0.00, 0.00, 0.00, 'paid', '2025-05-30'),
(11, 41, 0.00, 0.00, 0.00, 'paid', '2025-05-30'),
(12, 42, 0.00, 0.00, 0.00, 'paid', '2025-05-30');

-- --------------------------------------------------------

--
-- Table structure for table `fee_documents`
--

CREATE TABLE `fee_documents` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `type` enum('invoice','receipt') NOT NULL,
  `content` text NOT NULL,
  `sent_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fee_documents`
--

INSERT INTO `fee_documents` (`id`, `student_id`, `type`, `content`, `sent_at`) VALUES
(1, 10, 'invoice', 'Student ID: 10\r\nAmount Due: 50.00\r\nAmount Paid: 43000.00\r\nStatus: Paid\r\nDue Date: 2025-04-18\r\n', '2025-04-27 09:39:53'),
(2, 10, 'receipt', 'Student ID: 10\r\nAmount Due: 50.00\r\nAmount Paid: 43000.00\r\nStatus: Paid\r\nDue Date: 2025-04-18\r\n', '2025-04-27 09:48:26'),
(3, 22, 'invoice', 'Student ID: 22\r\nAmount Due: 5000.00\r\nAmount Paid: 57323.00\r\nStatus: Paid\r\nDue Date: 2025-05-30\r\n', '2025-04-27 11:17:06'),
(4, 12, 'receipt', '\r\n        <div style=\'font-family: Arial, sans-serif; max-width: 600px; margin: auto; border: 1px solid #ddd; border-radius: 10px; padding: 20px; background-color: #f9f9f9;\'>\r\n            <header style=\'text-align: center; margin-bottom: 20px;\'>\r\n                <h1 style=\'color: #6a11cb; margin: 0;\'>Maluti Private Primary School</h1>\r\n                <p style=\'margin: 5px 0; color: #555;\'>Receipt</p>\r\n                <hr style=\'border: 1px solid #ddd;\'>\r\n            </header>\r\n            <section>\r\n                <h2 style=\'color: #333; font-size: 18px;\'>Student Details</h2>\r\n                <table style=\'width: 100%; border-collapse: collapse; margin-bottom: 20px;\'>\r\n                    <tr>\r\n                        <td style=\'padding: 10px; border: 1px solid #ddd;\'>Student ID:</td>\r\n                        <td style=\'padding: 10px; border: 1px solid #ddd;\'>12</td>\r\n                    </tr>\r\n                    <tr>\r\n                        <td style=\'padding: 10px; border: 1px solid #ddd;\'>Amount Due:</td>\r\n                        <td style=\'padding: 10px; border: 1px solid #ddd;\'>R 0.00</td>\r\n                    </tr>\r\n                    <tr>\r\n                        <td style=\'padding: 10px; border: 1px solid #ddd;\'>Amount Paid:</td>\r\n                        <td style=\'padding: 10px; border: 1px solid #ddd;\'>R 0.00</td>\r\n                    </tr>\r\n                    <tr>\r\n                        <td style=\'padding: 10px; border: 1px solid #ddd;\'>Status:</td>\r\n                        <td style=\'padding: 10px; border: 1px solid #ddd;\'>Paid</td>\r\n                    </tr>\r\n                    <tr>\r\n                        <td style=\'padding: 10px; border: 1px solid #ddd;\'>Due Date:</td>\r\n                        <td style=\'padding: 10px; border: 1px solid #ddd;\'>2025-04-18</td>\r\n                    </tr>\r\n                </table>\r\n            </section>\r\n            <footer style=\'text-align: center; margin-top: 20px;\'>\r\n                <p style=\'font-size: 14px; color: #555;\'>Thank you for choosing Maluti Private Primary School.</p>\r\n                <p style=\'font-size: 14px; color: #555;\'>Contact us: info@malutiprivateprimaryschool.mng | +266 222 222 222</p>\r\n            </footer>\r\n        </div>', '2025-05-08 02:21:01'),
(5, 12, 'receipt', '\r\n        <div style=\'font-family: Arial, sans-serif; max-width: 600px; margin: auto; border: 1px solid #ddd; border-radius: 10px; padding: 20px; background-color: #f9f9f9;\'>\r\n            <header style=\'text-align: center; margin-bottom: 20px;\'>\r\n                <h1 style=\'color: #6a11cb; margin: 0;\'>Maluti Private Primary School</h1>\r\n                <p style=\'margin: 5px 0; color: #555;\'>Receipt</p>\r\n                <hr style=\'border: 1px solid #ddd;\'>\r\n            </header>\r\n            <section>\r\n                <h2 style=\'color: #333; font-size: 18px;\'>Student Details</h2>\r\n                <table style=\'width: 100%; border-collapse: collapse; margin-bottom: 20px;\'>\r\n                    <tr>\r\n                        <td style=\'padding: 10px; border: 1px solid #ddd;\'>Student ID:</td>\r\n                        <td style=\'padding: 10px; border: 1px solid #ddd;\'>12</td>\r\n                    </tr>\r\n                    <tr>\r\n                        <td style=\'padding: 10px; border: 1px solid #ddd;\'>Amount Due:</td>\r\n                        <td style=\'padding: 10px; border: 1px solid #ddd;\'>R 0.00</td>\r\n                    </tr>\r\n                    <tr>\r\n                        <td style=\'padding: 10px; border: 1px solid #ddd;\'>Amount Paid:</td>\r\n                        <td style=\'padding: 10px; border: 1px solid #ddd;\'>R 0.00</td>\r\n                    </tr>\r\n                    <tr>\r\n                        <td style=\'padding: 10px; border: 1px solid #ddd;\'>Status:</td>\r\n                        <td style=\'padding: 10px; border: 1px solid #ddd;\'>Paid</td>\r\n                    </tr>\r\n                    <tr>\r\n                        <td style=\'padding: 10px; border: 1px solid #ddd;\'>Due Date:</td>\r\n                        <td style=\'padding: 10px; border: 1px solid #ddd;\'>2025-04-18</td>\r\n                    </tr>\r\n                </table>\r\n            </section>\r\n            <footer style=\'text-align: center; margin-top: 20px;\'>\r\n                <p style=\'font-size: 14px; color: #555;\'>Thank you for choosing Maluti Private Primary School.</p>\r\n                <p style=\'font-size: 14px; color: #555;\'>Contact us: info@malutiprivateprimaryschool.mng | +266 222 222 222</p>\r\n            </footer>\r\n        </div>', '2025-05-08 02:24:05');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `message` text NOT NULL,
  `type` enum('email','sms') NOT NULL,
  `sent_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `message`, `type`, `sent_at`) VALUES
(3, 21, '', 'email', '2025-04-22 09:44:30'),
(4, 22, '', 'email', '2025-04-22 10:07:22'),
(5, 23, '', 'email', '2025-04-22 10:52:48'),
(6, 24, '', 'email', '2025-04-22 10:55:39'),
(9, 29, '', 'email', '2025-04-22 11:25:46'),
(10, 30, '', 'email', '2025-04-22 11:27:16'),
(11, 31, '', 'email', '2025-04-22 11:45:45'),
(12, 32, '', 'email', '2025-04-22 13:41:00'),
(13, 33, '', 'email', '2025-04-22 14:07:09'),
(14, 34, '', 'email', '2025-04-22 14:59:32'),
(15, 35, '', 'email', '2025-04-22 15:11:49'),
(16, 36, '', 'email', '2025-04-22 17:33:30'),
(17, 37, '', 'email', '2025-04-22 18:50:36'),
(18, 38, '', 'email', '2025-04-23 21:58:28'),
(19, 39, '', 'email', '2025-04-23 21:59:09'),
(20, 40, '', 'email', '2025-04-23 22:00:08'),
(21, 41, '', 'email', '2025-04-23 22:00:49'),
(22, 42, '', 'email', '2025-04-23 22:01:54'),
(23, 36, 'where are you here is emergency at school come now ASAP', 'email', '2025-04-24 05:31:50'),
(24, 1, 'let\'s be at school around 07:00 tomorrow there is emergency', 'email', '2025-04-24 09:26:29'),
(25, 21, 'come and collect your warning letters tomorrow at 09:00', 'email', '2025-04-24 09:44:59'),
(26, 22, 'come and collect your warning letters tomorrow at 09:00', 'email', '2025-04-24 09:45:01'),
(27, 1, 'where have you been this week ', 'sms', '2025-04-24 09:57:39'),
(28, 4, 'where have you been this week ', 'sms', '2025-04-24 09:57:39'),
(29, 12, 'come to school tommorow young man', 'email', '2025-04-26 01:29:15'),
(30, 22, 'come collect your report with your parent tomorrow', 'email', '2025-04-27 01:17:52'),
(31, 22, 'where have you been since last week', 'email', '2025-04-27 01:35:56'),
(32, 24, 'come to school young man', 'email', '2025-04-27 01:39:35'),
(33, 22, 'let your parents to come for meeting on the 22/may/2025', 'email', '2025-04-27 02:02:58'),
(34, 29, 'wertfghj', 'email', '2025-05-08 02:25:57');

-- --------------------------------------------------------

--
-- Table structure for table `parents`
--

CREATE TABLE `parents` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `contact` varchar(15) DEFAULT NULL,
  `student_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `parents`
--

INSERT INTO `parents` (`id`, `name`, `email`, `contact`, `student_id`) VALUES
(24, 'malekhotla', 'malekhotla@malutiprivateprimaryschool.hae', '56789020', 23);

-- --------------------------------------------------------

--
-- Table structure for table `parent_student`
--

CREATE TABLE `parent_student` (
  `parent_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `parent_student`
--

INSERT INTO `parent_student` (`parent_id`, `student_id`) VALUES
(24, 22),
(32, 12),
(32, 21),
(33, 12),
(33, 21),
(33, 29),
(34, 10),
(46, 10);

-- --------------------------------------------------------

--
-- Table structure for table `reports`
--

CREATE TABLE `reports` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `report_type` enum('performance','attendance','finance') NOT NULL,
  `content` text NOT NULL,
  `generated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reports`
--

INSERT INTO `reports` (`id`, `student_id`, `report_type`, `content`, `generated_at`) VALUES
(2, 21, 'performance', '', '2025-04-22 09:44:30'),
(3, 22, 'performance', '', '2025-04-22 10:07:22'),
(4, 23, 'performance', '', '2025-04-22 10:52:48'),
(5, 29, 'performance', '', '2025-04-22 11:25:46'),
(6, 38, 'performance', '', '2025-04-23 21:58:28'),
(7, 39, 'performance', '', '2025-04-23 21:59:09'),
(8, 40, 'performance', '', '2025-04-23 22:00:08'),
(9, 41, 'performance', '', '2025-04-23 22:00:49'),
(10, 42, 'performance', '', '2025-04-23 22:01:54');

-- --------------------------------------------------------

--
-- Table structure for table `report_cards`
--

CREATE TABLE `report_cards` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `grade` varchar(10) NOT NULL,
  `overall` decimal(5,2) NOT NULL,
  `symbol` varchar(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `schedules`
--

CREATE TABLE `schedules` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `subject` varchar(100) NOT NULL,
  `class` varchar(50) NOT NULL,
  `date` date NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `schedules`
--

INSERT INTO `schedules` (`id`, `student_id`, `subject`, `class`, `date`, `start_time`, `end_time`) VALUES
(817, 29, 'English', '5', '2025-04-28', '09:00:00', '11:00:00'),
(818, 29, 'Sesotho', '5', '2025-04-28', '11:15:00', '13:00:00'),
(819, 29, 'Lunch', '5', '2025-04-28', '13:00:00', '14:00:00'),
(820, 29, 'Science', '5', '2025-04-28', '14:00:00', '16:00:00'),
(821, 29, 'Mathematics', '5', '2025-04-29', '09:00:00', '11:00:00'),
(822, 29, 'English', '5', '2025-04-29', '11:15:00', '13:00:00'),
(823, 29, 'Lunch', '5', '2025-04-29', '13:00:00', '14:00:00'),
(824, 29, 'Sesotho', '5', '2025-04-29', '14:00:00', '16:00:00'),
(825, 29, 'Science', '5', '2025-04-30', '09:00:00', '11:00:00'),
(826, 29, 'Mathematics', '5', '2025-04-30', '11:15:00', '13:00:00'),
(827, 29, 'Lunch', '5', '2025-04-30', '13:00:00', '14:00:00'),
(828, 29, 'English', '5', '2025-04-30', '14:00:00', '16:00:00'),
(829, 29, 'Sesotho', '5', '2025-05-01', '09:00:00', '11:00:00'),
(830, 29, 'Science', '5', '2025-05-01', '11:15:00', '13:00:00'),
(831, 29, 'Lunch', '5', '2025-05-01', '13:00:00', '14:00:00'),
(832, 29, 'Mathematics', '5', '2025-05-01', '14:00:00', '16:00:00'),
(833, 29, 'Mathematics', '5', '2025-05-02', '10:00:00', '13:00:00'),
(834, 38, 'English', '5', '2025-04-28', '09:00:00', '11:00:00'),
(835, 38, 'Sesotho', '5', '2025-04-28', '11:15:00', '13:00:00'),
(836, 38, 'Lunch', '5', '2025-04-28', '13:00:00', '14:00:00'),
(837, 38, 'Science', '5', '2025-04-28', '14:00:00', '16:00:00'),
(838, 38, 'Mathematics', '5', '2025-04-29', '09:00:00', '11:00:00'),
(839, 38, 'English', '5', '2025-04-29', '11:15:00', '13:00:00'),
(840, 38, 'Lunch', '5', '2025-04-29', '13:00:00', '14:00:00'),
(841, 38, 'Sesotho', '5', '2025-04-29', '14:00:00', '16:00:00'),
(842, 38, 'Science', '5', '2025-04-30', '09:00:00', '11:00:00'),
(843, 38, 'Mathematics', '5', '2025-04-30', '11:15:00', '13:00:00'),
(844, 38, 'Lunch', '5', '2025-04-30', '13:00:00', '14:00:00'),
(845, 38, 'English', '5', '2025-04-30', '14:00:00', '16:00:00'),
(846, 38, 'Sesotho', '5', '2025-05-01', '09:00:00', '11:00:00'),
(847, 38, 'Science', '5', '2025-05-01', '11:15:00', '13:00:00'),
(848, 38, 'Lunch', '5', '2025-05-01', '13:00:00', '14:00:00'),
(849, 38, 'Mathematics', '5', '2025-05-01', '14:00:00', '16:00:00'),
(850, 38, 'Mathematics', '5', '2025-05-02', '10:00:00', '13:00:00'),
(851, 39, 'English', '5', '2025-04-28', '09:00:00', '11:00:00'),
(852, 39, 'Sesotho', '5', '2025-04-28', '11:15:00', '13:00:00'),
(853, 39, 'Lunch', '5', '2025-04-28', '13:00:00', '14:00:00'),
(854, 39, 'Science', '5', '2025-04-28', '14:00:00', '16:00:00'),
(855, 39, 'Mathematics', '5', '2025-04-29', '09:00:00', '11:00:00'),
(856, 39, 'English', '5', '2025-04-29', '11:15:00', '13:00:00'),
(857, 39, 'Lunch', '5', '2025-04-29', '13:00:00', '14:00:00'),
(858, 39, 'Sesotho', '5', '2025-04-29', '14:00:00', '16:00:00'),
(859, 39, 'Science', '5', '2025-04-30', '09:00:00', '11:00:00'),
(860, 39, 'Mathematics', '5', '2025-04-30', '11:15:00', '13:00:00'),
(861, 39, 'Lunch', '5', '2025-04-30', '13:00:00', '14:00:00'),
(862, 39, 'English', '5', '2025-04-30', '14:00:00', '16:00:00'),
(863, 39, 'Sesotho', '5', '2025-05-01', '09:00:00', '11:00:00'),
(864, 39, 'Science', '5', '2025-05-01', '11:15:00', '13:00:00'),
(865, 39, 'Lunch', '5', '2025-05-01', '13:00:00', '14:00:00'),
(866, 39, 'Mathematics', '5', '2025-05-01', '14:00:00', '16:00:00'),
(867, 39, 'Mathematics', '5', '2025-05-02', '10:00:00', '13:00:00'),
(868, 42, 'English', '5', '2025-04-28', '09:00:00', '11:00:00'),
(869, 42, 'Sesotho', '5', '2025-04-28', '11:15:00', '13:00:00'),
(870, 42, 'Lunch', '5', '2025-04-28', '13:00:00', '14:00:00'),
(871, 42, 'Science', '5', '2025-04-28', '14:00:00', '16:00:00'),
(872, 42, 'Mathematics', '5', '2025-04-29', '09:00:00', '11:00:00'),
(873, 42, 'English', '5', '2025-04-29', '11:15:00', '13:00:00'),
(874, 42, 'Lunch', '5', '2025-04-29', '13:00:00', '14:00:00'),
(875, 42, 'Sesotho', '5', '2025-04-29', '14:00:00', '16:00:00'),
(876, 42, 'Science', '5', '2025-04-30', '09:00:00', '11:00:00'),
(877, 42, 'Mathematics', '5', '2025-04-30', '11:15:00', '13:00:00'),
(878, 42, 'Lunch', '5', '2025-04-30', '13:00:00', '14:00:00'),
(879, 42, 'English', '5', '2025-04-30', '14:00:00', '16:00:00'),
(880, 42, 'Sesotho', '5', '2025-05-01', '09:00:00', '11:00:00'),
(881, 42, 'Science', '5', '2025-05-01', '11:15:00', '13:00:00'),
(882, 42, 'Lunch', '5', '2025-05-01', '13:00:00', '14:00:00'),
(883, 42, 'Mathematics', '5', '2025-05-01', '14:00:00', '16:00:00'),
(884, 42, 'Mathematics', '5', '2025-05-02', '10:00:00', '13:00:00'),
(885, 22, 'English', '6', '2025-04-28', '09:00:00', '11:00:00'),
(886, 22, 'Sesotho', '6', '2025-04-28', '11:15:00', '13:00:00'),
(887, 22, 'Lunch', '6', '2025-04-28', '13:00:00', '14:00:00'),
(888, 22, 'Science', '6', '2025-04-28', '14:00:00', '16:00:00'),
(889, 22, 'Mathematics', '6', '2025-04-29', '09:00:00', '11:00:00'),
(890, 22, 'English', '6', '2025-04-29', '11:15:00', '13:00:00'),
(891, 22, 'Lunch', '6', '2025-04-29', '13:00:00', '14:00:00'),
(892, 22, 'Sesotho', '6', '2025-04-29', '14:00:00', '16:00:00'),
(893, 22, 'Science', '6', '2025-04-30', '09:00:00', '11:00:00'),
(894, 22, 'Mathematics', '6', '2025-04-30', '11:15:00', '13:00:00'),
(895, 22, 'Lunch', '6', '2025-04-30', '13:00:00', '14:00:00'),
(896, 22, 'English', '6', '2025-04-30', '14:00:00', '16:00:00'),
(897, 22, 'Sesotho', '6', '2025-05-01', '09:00:00', '11:00:00'),
(898, 22, 'Science', '6', '2025-05-01', '11:15:00', '13:00:00'),
(899, 22, 'Lunch', '6', '2025-05-01', '13:00:00', '14:00:00'),
(900, 22, 'Mathematics', '6', '2025-05-01', '14:00:00', '16:00:00'),
(901, 22, 'Mathematics', '6', '2025-05-02', '10:00:00', '13:00:00'),
(902, 23, 'English', '6', '2025-04-28', '09:00:00', '11:00:00'),
(903, 23, 'Sesotho', '6', '2025-04-28', '11:15:00', '13:00:00'),
(904, 23, 'Lunch', '6', '2025-04-28', '13:00:00', '14:00:00'),
(905, 23, 'Science', '6', '2025-04-28', '14:00:00', '16:00:00'),
(906, 23, 'Mathematics', '6', '2025-04-29', '09:00:00', '11:00:00'),
(907, 23, 'English', '6', '2025-04-29', '11:15:00', '13:00:00'),
(908, 23, 'Lunch', '6', '2025-04-29', '13:00:00', '14:00:00'),
(909, 23, 'Sesotho', '6', '2025-04-29', '14:00:00', '16:00:00'),
(910, 23, 'Science', '6', '2025-04-30', '09:00:00', '11:00:00'),
(911, 23, 'Mathematics', '6', '2025-04-30', '11:15:00', '13:00:00'),
(912, 23, 'Lunch', '6', '2025-04-30', '13:00:00', '14:00:00'),
(913, 23, 'English', '6', '2025-04-30', '14:00:00', '16:00:00'),
(914, 23, 'Sesotho', '6', '2025-05-01', '09:00:00', '11:00:00'),
(915, 23, 'Science', '6', '2025-05-01', '11:15:00', '13:00:00'),
(916, 23, 'Lunch', '6', '2025-05-01', '13:00:00', '14:00:00'),
(917, 23, 'Mathematics', '6', '2025-05-01', '14:00:00', '16:00:00'),
(918, 23, 'Mathematics', '6', '2025-05-02', '10:00:00', '13:00:00'),
(919, 40, 'English', '6', '2025-04-28', '09:00:00', '11:00:00'),
(920, 40, 'Sesotho', '6', '2025-04-28', '11:15:00', '13:00:00'),
(921, 40, 'Lunch', '6', '2025-04-28', '13:00:00', '14:00:00'),
(922, 40, 'Science', '6', '2025-04-28', '14:00:00', '16:00:00'),
(923, 40, 'Mathematics', '6', '2025-04-29', '09:00:00', '11:00:00'),
(924, 40, 'English', '6', '2025-04-29', '11:15:00', '13:00:00'),
(925, 40, 'Lunch', '6', '2025-04-29', '13:00:00', '14:00:00'),
(926, 40, 'Sesotho', '6', '2025-04-29', '14:00:00', '16:00:00'),
(927, 40, 'Science', '6', '2025-04-30', '09:00:00', '11:00:00'),
(928, 40, 'Mathematics', '6', '2025-04-30', '11:15:00', '13:00:00'),
(929, 40, 'Lunch', '6', '2025-04-30', '13:00:00', '14:00:00'),
(930, 40, 'English', '6', '2025-04-30', '14:00:00', '16:00:00'),
(931, 40, 'Sesotho', '6', '2025-05-01', '09:00:00', '11:00:00'),
(932, 40, 'Science', '6', '2025-05-01', '11:15:00', '13:00:00'),
(933, 40, 'Lunch', '6', '2025-05-01', '13:00:00', '14:00:00'),
(934, 40, 'Mathematics', '6', '2025-05-01', '14:00:00', '16:00:00'),
(935, 40, 'Mathematics', '6', '2025-05-02', '10:00:00', '13:00:00'),
(936, 41, 'English', '6', '2025-04-28', '09:00:00', '11:00:00'),
(937, 41, 'Sesotho', '6', '2025-04-28', '11:15:00', '13:00:00'),
(938, 41, 'Lunch', '6', '2025-04-28', '13:00:00', '14:00:00'),
(939, 41, 'Science', '6', '2025-04-28', '14:00:00', '16:00:00'),
(940, 41, 'Mathematics', '6', '2025-04-29', '09:00:00', '11:00:00'),
(941, 41, 'English', '6', '2025-04-29', '11:15:00', '13:00:00'),
(942, 41, 'Lunch', '6', '2025-04-29', '13:00:00', '14:00:00'),
(943, 41, 'Sesotho', '6', '2025-04-29', '14:00:00', '16:00:00'),
(944, 41, 'Science', '6', '2025-04-30', '09:00:00', '11:00:00'),
(945, 41, 'Mathematics', '6', '2025-04-30', '11:15:00', '13:00:00'),
(946, 41, 'Lunch', '6', '2025-04-30', '13:00:00', '14:00:00'),
(947, 41, 'English', '6', '2025-04-30', '14:00:00', '16:00:00'),
(948, 41, 'Sesotho', '6', '2025-05-01', '09:00:00', '11:00:00'),
(949, 41, 'Science', '6', '2025-05-01', '11:15:00', '13:00:00'),
(950, 41, 'Lunch', '6', '2025-05-01', '13:00:00', '14:00:00'),
(951, 41, 'Mathematics', '6', '2025-05-01', '14:00:00', '16:00:00'),
(952, 41, 'Mathematics', '6', '2025-05-02', '10:00:00', '13:00:00'),
(953, 10, 'English', '7', '2025-04-28', '09:00:00', '11:00:00'),
(954, 10, 'Sesotho', '7', '2025-04-28', '11:15:00', '13:00:00'),
(955, 10, 'Lunch', '7', '2025-04-28', '13:00:00', '14:00:00'),
(956, 10, 'Science', '7', '2025-04-28', '14:00:00', '16:00:00'),
(957, 10, 'Mathematics', '7', '2025-04-29', '09:00:00', '11:00:00'),
(958, 10, 'English', '7', '2025-04-29', '11:15:00', '13:00:00'),
(959, 10, 'Lunch', '7', '2025-04-29', '13:00:00', '14:00:00'),
(960, 10, 'Sesotho', '7', '2025-04-29', '14:00:00', '16:00:00'),
(961, 10, 'Science', '7', '2025-04-30', '09:00:00', '11:00:00'),
(962, 10, 'Mathematics', '7', '2025-04-30', '11:15:00', '13:00:00'),
(963, 10, 'Lunch', '7', '2025-04-30', '13:00:00', '14:00:00'),
(964, 10, 'English', '7', '2025-04-30', '14:00:00', '16:00:00'),
(965, 10, 'Sesotho', '7', '2025-05-01', '09:00:00', '11:00:00'),
(966, 10, 'Science', '7', '2025-05-01', '11:15:00', '13:00:00'),
(967, 10, 'Lunch', '7', '2025-05-01', '13:00:00', '14:00:00'),
(968, 10, 'Mathematics', '7', '2025-05-01', '14:00:00', '16:00:00'),
(969, 10, 'Mathematics', '7', '2025-05-02', '10:00:00', '13:00:00'),
(970, 12, 'English', '7', '2025-04-28', '09:00:00', '11:00:00'),
(971, 12, 'Sesotho', '7', '2025-04-28', '11:15:00', '13:00:00'),
(972, 12, 'Lunch', '7', '2025-04-28', '13:00:00', '14:00:00'),
(973, 12, 'Science', '7', '2025-04-28', '14:00:00', '16:00:00'),
(974, 12, 'Mathematics', '7', '2025-04-29', '09:00:00', '11:00:00'),
(975, 12, 'English', '7', '2025-04-29', '11:15:00', '13:00:00'),
(976, 12, 'Lunch', '7', '2025-04-29', '13:00:00', '14:00:00'),
(977, 12, 'Sesotho', '7', '2025-04-29', '14:00:00', '16:00:00'),
(978, 12, 'Science', '7', '2025-04-30', '09:00:00', '11:00:00'),
(979, 12, 'Mathematics', '7', '2025-04-30', '11:15:00', '13:00:00'),
(980, 12, 'Lunch', '7', '2025-04-30', '13:00:00', '14:00:00'),
(981, 12, 'English', '7', '2025-04-30', '14:00:00', '16:00:00'),
(982, 12, 'Sesotho', '7', '2025-05-01', '09:00:00', '11:00:00'),
(983, 12, 'Science', '7', '2025-05-01', '11:15:00', '13:00:00'),
(984, 12, 'Lunch', '7', '2025-05-01', '13:00:00', '14:00:00'),
(985, 12, 'Mathematics', '7', '2025-05-01', '14:00:00', '16:00:00'),
(986, 12, 'Mathematics', '7', '2025-05-02', '10:00:00', '13:00:00'),
(987, 21, 'English', '7', '2025-04-28', '09:00:00', '11:00:00'),
(988, 21, 'Sesotho', '7', '2025-04-28', '11:15:00', '13:00:00'),
(989, 21, 'Lunch', '7', '2025-04-28', '13:00:00', '14:00:00'),
(990, 21, 'Science', '7', '2025-04-28', '14:00:00', '16:00:00'),
(991, 21, 'Mathematics', '7', '2025-04-29', '09:00:00', '11:00:00'),
(992, 21, 'English', '7', '2025-04-29', '11:15:00', '13:00:00'),
(993, 21, 'Lunch', '7', '2025-04-29', '13:00:00', '14:00:00'),
(994, 21, 'Sesotho', '7', '2025-04-29', '14:00:00', '16:00:00'),
(995, 21, 'Science', '7', '2025-04-30', '09:00:00', '11:00:00'),
(996, 21, 'Mathematics', '7', '2025-04-30', '11:15:00', '13:00:00'),
(997, 21, 'Lunch', '7', '2025-04-30', '13:00:00', '14:00:00'),
(998, 21, 'English', '7', '2025-04-30', '14:00:00', '16:00:00'),
(999, 21, 'Sesotho', '7', '2025-05-01', '09:00:00', '11:00:00'),
(1000, 21, 'Science', '7', '2025-05-01', '11:15:00', '13:00:00'),
(1001, 21, 'Lunch', '7', '2025-05-01', '13:00:00', '14:00:00'),
(1002, 21, 'Mathematics', '7', '2025-05-01', '14:00:00', '16:00:00'),
(1003, 21, 'Mathematics', '7', '2025-05-02', '10:00:00', '13:00:00'),
(1004, 22, 'English', '6', '2025-04-28', '09:00:00', '11:00:00'),
(1005, 22, 'Sesotho', '6', '2025-04-28', '11:15:00', '13:00:00'),
(1006, 22, 'Lunch', '6', '2025-04-28', '13:00:00', '14:00:00'),
(1007, 22, 'Science', '6', '2025-04-28', '14:00:00', '16:00:00'),
(1008, 22, 'Mathematics', '6', '2025-04-29', '09:00:00', '11:00:00'),
(1009, 22, 'English', '6', '2025-04-29', '11:15:00', '13:00:00'),
(1010, 22, 'Lunch', '6', '2025-04-29', '13:00:00', '14:00:00'),
(1011, 22, 'Sesotho', '6', '2025-04-29', '14:00:00', '16:00:00'),
(1012, 22, 'Science', '6', '2025-04-30', '09:00:00', '11:00:00'),
(1013, 22, 'Mathematics', '6', '2025-04-30', '11:15:00', '13:00:00'),
(1014, 22, 'Lunch', '6', '2025-04-30', '13:00:00', '14:00:00'),
(1015, 22, 'English', '6', '2025-04-30', '14:00:00', '16:00:00'),
(1016, 22, 'Sesotho', '6', '2025-05-01', '09:00:00', '11:00:00'),
(1017, 22, 'Science', '6', '2025-05-01', '11:15:00', '13:00:00'),
(1018, 22, 'Lunch', '6', '2025-05-01', '13:00:00', '14:00:00'),
(1019, 22, 'Mathematics', '6', '2025-05-01', '14:00:00', '16:00:00'),
(1020, 22, 'Mathematics', '6', '2025-05-02', '10:00:00', '13:00:00'),
(1021, 23, 'English', '6', '2025-04-28', '09:00:00', '11:00:00'),
(1022, 23, 'Sesotho', '6', '2025-04-28', '11:15:00', '13:00:00'),
(1023, 23, 'Lunch', '6', '2025-04-28', '13:00:00', '14:00:00'),
(1024, 23, 'Science', '6', '2025-04-28', '14:00:00', '16:00:00'),
(1025, 23, 'Mathematics', '6', '2025-04-29', '09:00:00', '11:00:00'),
(1026, 23, 'English', '6', '2025-04-29', '11:15:00', '13:00:00'),
(1027, 23, 'Lunch', '6', '2025-04-29', '13:00:00', '14:00:00'),
(1028, 23, 'Sesotho', '6', '2025-04-29', '14:00:00', '16:00:00'),
(1029, 23, 'Science', '6', '2025-04-30', '09:00:00', '11:00:00'),
(1030, 23, 'Mathematics', '6', '2025-04-30', '11:15:00', '13:00:00'),
(1031, 23, 'Lunch', '6', '2025-04-30', '13:00:00', '14:00:00'),
(1032, 23, 'English', '6', '2025-04-30', '14:00:00', '16:00:00'),
(1033, 23, 'Sesotho', '6', '2025-05-01', '09:00:00', '11:00:00'),
(1034, 23, 'Science', '6', '2025-05-01', '11:15:00', '13:00:00'),
(1035, 23, 'Lunch', '6', '2025-05-01', '13:00:00', '14:00:00'),
(1036, 23, 'Mathematics', '6', '2025-05-01', '14:00:00', '16:00:00'),
(1037, 23, 'Mathematics', '6', '2025-05-02', '10:00:00', '13:00:00'),
(1038, 40, 'English', '6', '2025-04-28', '09:00:00', '11:00:00'),
(1039, 40, 'Sesotho', '6', '2025-04-28', '11:15:00', '13:00:00'),
(1040, 40, 'Lunch', '6', '2025-04-28', '13:00:00', '14:00:00'),
(1041, 40, 'Science', '6', '2025-04-28', '14:00:00', '16:00:00'),
(1042, 40, 'Mathematics', '6', '2025-04-29', '09:00:00', '11:00:00'),
(1043, 40, 'English', '6', '2025-04-29', '11:15:00', '13:00:00'),
(1044, 40, 'Lunch', '6', '2025-04-29', '13:00:00', '14:00:00'),
(1045, 40, 'Sesotho', '6', '2025-04-29', '14:00:00', '16:00:00'),
(1046, 40, 'Science', '6', '2025-04-30', '09:00:00', '11:00:00'),
(1047, 40, 'Mathematics', '6', '2025-04-30', '11:15:00', '13:00:00'),
(1048, 40, 'Lunch', '6', '2025-04-30', '13:00:00', '14:00:00'),
(1049, 40, 'English', '6', '2025-04-30', '14:00:00', '16:00:00'),
(1050, 40, 'Sesotho', '6', '2025-05-01', '09:00:00', '11:00:00'),
(1051, 40, 'Science', '6', '2025-05-01', '11:15:00', '13:00:00'),
(1052, 40, 'Lunch', '6', '2025-05-01', '13:00:00', '14:00:00'),
(1053, 40, 'Mathematics', '6', '2025-05-01', '14:00:00', '16:00:00'),
(1054, 40, 'Mathematics', '6', '2025-05-02', '10:00:00', '13:00:00'),
(1055, 41, 'English', '6', '2025-04-28', '09:00:00', '11:00:00'),
(1056, 41, 'Sesotho', '6', '2025-04-28', '11:15:00', '13:00:00'),
(1057, 41, 'Lunch', '6', '2025-04-28', '13:00:00', '14:00:00'),
(1058, 41, 'Science', '6', '2025-04-28', '14:00:00', '16:00:00'),
(1059, 41, 'Mathematics', '6', '2025-04-29', '09:00:00', '11:00:00'),
(1060, 41, 'English', '6', '2025-04-29', '11:15:00', '13:00:00'),
(1061, 41, 'Lunch', '6', '2025-04-29', '13:00:00', '14:00:00'),
(1062, 41, 'Sesotho', '6', '2025-04-29', '14:00:00', '16:00:00'),
(1063, 41, 'Science', '6', '2025-04-30', '09:00:00', '11:00:00'),
(1064, 41, 'Mathematics', '6', '2025-04-30', '11:15:00', '13:00:00'),
(1065, 41, 'Lunch', '6', '2025-04-30', '13:00:00', '14:00:00'),
(1066, 41, 'English', '6', '2025-04-30', '14:00:00', '16:00:00'),
(1067, 41, 'Sesotho', '6', '2025-05-01', '09:00:00', '11:00:00'),
(1068, 41, 'Science', '6', '2025-05-01', '11:15:00', '13:00:00'),
(1069, 41, 'Lunch', '6', '2025-05-01', '13:00:00', '14:00:00'),
(1070, 41, 'Mathematics', '6', '2025-05-01', '14:00:00', '16:00:00'),
(1071, 41, 'Mathematics', '6', '2025-05-02', '10:00:00', '13:00:00'),
(1072, 29, 'English', '5', '2025-05-12', '09:00:00', '11:00:00'),
(1073, 29, 'Sesotho', '5', '2025-05-12', '11:15:00', '13:00:00'),
(1074, 29, 'Lunch', '5', '2025-05-12', '13:00:00', '14:00:00'),
(1075, 29, 'Science', '5', '2025-05-12', '14:00:00', '16:00:00'),
(1076, 29, 'Mathematics', '5', '2025-05-13', '09:00:00', '11:00:00'),
(1077, 29, 'English', '5', '2025-05-13', '11:15:00', '13:00:00'),
(1078, 29, 'Lunch', '5', '2025-05-13', '13:00:00', '14:00:00'),
(1079, 29, 'Sesotho', '5', '2025-05-13', '14:00:00', '16:00:00'),
(1080, 29, 'Science', '5', '2025-05-14', '09:00:00', '11:00:00'),
(1081, 29, 'Mathematics', '5', '2025-05-14', '11:15:00', '13:00:00'),
(1082, 29, 'Lunch', '5', '2025-05-14', '13:00:00', '14:00:00'),
(1083, 29, 'English', '5', '2025-05-14', '14:00:00', '16:00:00'),
(1084, 29, 'Sesotho', '5', '2025-05-15', '09:00:00', '11:00:00'),
(1085, 29, 'Science', '5', '2025-05-15', '11:15:00', '13:00:00'),
(1086, 29, 'Lunch', '5', '2025-05-15', '13:00:00', '14:00:00'),
(1087, 29, 'Mathematics', '5', '2025-05-15', '14:00:00', '16:00:00'),
(1088, 29, 'Mathematics', '5', '2025-05-09', '10:00:00', '13:00:00'),
(1089, 38, 'English', '5', '2025-05-12', '09:00:00', '11:00:00'),
(1090, 38, 'Sesotho', '5', '2025-05-12', '11:15:00', '13:00:00'),
(1091, 38, 'Lunch', '5', '2025-05-12', '13:00:00', '14:00:00'),
(1092, 38, 'Science', '5', '2025-05-12', '14:00:00', '16:00:00'),
(1093, 38, 'Mathematics', '5', '2025-05-13', '09:00:00', '11:00:00'),
(1094, 38, 'English', '5', '2025-05-13', '11:15:00', '13:00:00'),
(1095, 38, 'Lunch', '5', '2025-05-13', '13:00:00', '14:00:00'),
(1096, 38, 'Sesotho', '5', '2025-05-13', '14:00:00', '16:00:00'),
(1097, 38, 'Science', '5', '2025-05-14', '09:00:00', '11:00:00'),
(1098, 38, 'Mathematics', '5', '2025-05-14', '11:15:00', '13:00:00'),
(1099, 38, 'Lunch', '5', '2025-05-14', '13:00:00', '14:00:00'),
(1100, 38, 'English', '5', '2025-05-14', '14:00:00', '16:00:00'),
(1101, 38, 'Sesotho', '5', '2025-05-15', '09:00:00', '11:00:00'),
(1102, 38, 'Science', '5', '2025-05-15', '11:15:00', '13:00:00'),
(1103, 38, 'Lunch', '5', '2025-05-15', '13:00:00', '14:00:00'),
(1104, 38, 'Mathematics', '5', '2025-05-15', '14:00:00', '16:00:00'),
(1105, 38, 'Mathematics', '5', '2025-05-09', '10:00:00', '13:00:00'),
(1106, 39, 'English', '5', '2025-05-12', '09:00:00', '11:00:00'),
(1107, 39, 'Sesotho', '5', '2025-05-12', '11:15:00', '13:00:00'),
(1108, 39, 'Lunch', '5', '2025-05-12', '13:00:00', '14:00:00'),
(1109, 39, 'Science', '5', '2025-05-12', '14:00:00', '16:00:00'),
(1110, 39, 'Mathematics', '5', '2025-05-13', '09:00:00', '11:00:00'),
(1111, 39, 'English', '5', '2025-05-13', '11:15:00', '13:00:00'),
(1112, 39, 'Lunch', '5', '2025-05-13', '13:00:00', '14:00:00'),
(1113, 39, 'Sesotho', '5', '2025-05-13', '14:00:00', '16:00:00'),
(1114, 39, 'Science', '5', '2025-05-14', '09:00:00', '11:00:00'),
(1115, 39, 'Mathematics', '5', '2025-05-14', '11:15:00', '13:00:00'),
(1116, 39, 'Lunch', '5', '2025-05-14', '13:00:00', '14:00:00'),
(1117, 39, 'English', '5', '2025-05-14', '14:00:00', '16:00:00'),
(1118, 39, 'Sesotho', '5', '2025-05-15', '09:00:00', '11:00:00'),
(1119, 39, 'Science', '5', '2025-05-15', '11:15:00', '13:00:00'),
(1120, 39, 'Lunch', '5', '2025-05-15', '13:00:00', '14:00:00'),
(1121, 39, 'Mathematics', '5', '2025-05-15', '14:00:00', '16:00:00'),
(1122, 39, 'Mathematics', '5', '2025-05-09', '10:00:00', '13:00:00'),
(1123, 42, 'English', '5', '2025-05-12', '09:00:00', '11:00:00'),
(1124, 42, 'Sesotho', '5', '2025-05-12', '11:15:00', '13:00:00'),
(1125, 42, 'Lunch', '5', '2025-05-12', '13:00:00', '14:00:00'),
(1126, 42, 'Science', '5', '2025-05-12', '14:00:00', '16:00:00'),
(1127, 42, 'Mathematics', '5', '2025-05-13', '09:00:00', '11:00:00'),
(1128, 42, 'English', '5', '2025-05-13', '11:15:00', '13:00:00'),
(1129, 42, 'Lunch', '5', '2025-05-13', '13:00:00', '14:00:00'),
(1130, 42, 'Sesotho', '5', '2025-05-13', '14:00:00', '16:00:00'),
(1131, 42, 'Science', '5', '2025-05-14', '09:00:00', '11:00:00'),
(1132, 42, 'Mathematics', '5', '2025-05-14', '11:15:00', '13:00:00'),
(1133, 42, 'Lunch', '5', '2025-05-14', '13:00:00', '14:00:00'),
(1134, 42, 'English', '5', '2025-05-14', '14:00:00', '16:00:00'),
(1135, 42, 'Sesotho', '5', '2025-05-15', '09:00:00', '11:00:00'),
(1136, 42, 'Science', '5', '2025-05-15', '11:15:00', '13:00:00'),
(1137, 42, 'Lunch', '5', '2025-05-15', '13:00:00', '14:00:00'),
(1138, 42, 'Mathematics', '5', '2025-05-15', '14:00:00', '16:00:00'),
(1139, 42, 'Mathematics', '5', '2025-05-09', '10:00:00', '13:00:00'),
(1140, 48, 'English', '5', '2025-05-12', '09:00:00', '11:00:00'),
(1141, 48, 'Sesotho', '5', '2025-05-12', '11:15:00', '13:00:00'),
(1142, 48, 'Lunch', '5', '2025-05-12', '13:00:00', '14:00:00'),
(1143, 48, 'Science', '5', '2025-05-12', '14:00:00', '16:00:00'),
(1144, 48, 'Mathematics', '5', '2025-05-13', '09:00:00', '11:00:00'),
(1145, 48, 'English', '5', '2025-05-13', '11:15:00', '13:00:00'),
(1146, 48, 'Lunch', '5', '2025-05-13', '13:00:00', '14:00:00'),
(1147, 48, 'Sesotho', '5', '2025-05-13', '14:00:00', '16:00:00'),
(1148, 48, 'Science', '5', '2025-05-14', '09:00:00', '11:00:00'),
(1149, 48, 'Mathematics', '5', '2025-05-14', '11:15:00', '13:00:00'),
(1150, 48, 'Lunch', '5', '2025-05-14', '13:00:00', '14:00:00'),
(1151, 48, 'English', '5', '2025-05-14', '14:00:00', '16:00:00'),
(1152, 48, 'Sesotho', '5', '2025-05-15', '09:00:00', '11:00:00'),
(1153, 48, 'Science', '5', '2025-05-15', '11:15:00', '13:00:00'),
(1154, 48, 'Lunch', '5', '2025-05-15', '13:00:00', '14:00:00'),
(1155, 48, 'Mathematics', '5', '2025-05-15', '14:00:00', '16:00:00'),
(1156, 48, 'Mathematics', '5', '2025-05-09', '10:00:00', '13:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `contact` varchar(15) DEFAULT NULL,
  `class` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `name`, `email`, `contact`, `class`) VALUES
(10, 'maphorisa34', 'maphorisa34@malutiprivateprimaryschool.com', '072398976', '7'),
(12, 'maphorisa', 'maphorisa@malutiprivateprimaryschool.com', '072398976', '7'),
(21, 'sangoma', 'sangoma@malutiprivateprimaryschool.com', '63334611', '7'),
(22, 'owner', 'owner@malutiprivateprimaryschool.com', '62134611', '6'),
(23, 'mphofu', 'mphofu@malutiprivateprimaryschool.com', '54546712', '6'),
(29, 'Mokhutli', 'sthuzen@malutiprivateprimaryschool.com', '63234534', '5'),
(38, 'Moretlo', 'Mohwase@malutiprivateprimaryschool.com', '57230956', '5'),
(39, 'Mampho', 'pheko@malutiprivateprimaryschool.com', '54768109', '5'),
(40, 'Angelina', 'swizola@malutiprivateprimaryschool.com', '254 23456788654', '6'),
(41, 'Tanki', 'motankana@malutiprivateprimaryschool.com', '52322178', '6'),
(42, 'Seithati', 'menice@malutiprivateprimaryschool.com', '60897664', '5'),
(48, 'pythonse', 'lakabane@malutiprivateprimaryschool.com', '64532234', '5'),
(51, 'wewe', 'dew@malutiprivateprimaryschool.com', '53421312', '6');

-- --------------------------------------------------------

--
-- Table structure for table `teachers`
--

CREATE TABLE `teachers` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `contact` varchar(15) DEFAULT NULL,
  `subject` varchar(50) NOT NULL,
  `class` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `teachers`
--

INSERT INTO `teachers` (`id`, `name`, `email`, `contact`, `subject`, `class`) VALUES
(31, 'Manvy', 'ntjamasapo@malutiprivateprimaryschool.tc', '56458312', 'mathematics', '7'),
(35, 'Albert', 'jumanji@malutiprivateprimaryschool.tc', '62135900', 'english', '6'),
(36, 'Michael', 'matosolla@malutiprivateprimaryschool.tc', '254 343456789', 'science', '5'),
(37, 'Moloto', 'shimy@malutiprivateprimaryschool.tc', '22222222', 'sesotho', '7');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `contact` varchar(15) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `actual_password` varchar(255) NOT NULL,
  `role` enum('admin','teacher','student','parent') NOT NULL,
  `registered_by` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `contact`, `password`, `actual_password`, `role`, `registered_by`) VALUES
(1, 'sechaba1s', 'sechaba1s@malutiprivateprimaryschool.ad', '1234567890', '$2y$10$eImiTXuWVxfM37uY4JANjOqF9J9XyZ9b3Q3Q3Q3Q3Q3Q3Q3Q3Q3', 'AdminSechaba1@123', 'admin', 'System'),
(2, 'wizzy1s', 'wizzy1s@malutiprivateprimaryschool.ad', '1234567891', '$2y$10$eImiTXuWVxfM37uY4JANjOqF9J9XyZ9b3Q3Q3Q3Q3Q3Q3Q3Q3Q3', 'AdminWizzy1@123', 'admin', 'System'),
(3, 'john1s', 'john1s@malutiprivateprimaryschool.ad', '1234567892', '$2y$10$eImiTXuWVxfM37uY4JANjOqF9J9XyZ9b3Q3Q3Q3Q3Q3Q3Q3Q3Q3', 'AdminJohn1@123', 'admin', 'System'),
(4, 'stanza1s', 'stanza1s@malutiprivateprimaryschool.ad', '1234567893', '$2y$10$eImiTXuWVxfM37uY4JANjOqF9J9XyZ9b3Q3Q3Q3Q3Q3Q3Q3Q3Q3', 'AdminStanza1@123', 'admin', 'System'),
(5, 'kelvin1s', 'kelvin1s@malutiprivateprimaryschool.ad', '1234567894', '$2y$10$eImiTXuWVxfM37uY4JANjOqF9J9XyZ9b3Q3Q3Q3Q3Q3Q3Q3Q3Q3', 'AdminKelvin1@123', 'admin', 'System'),
(6, 'defaultadmin', 'defaultadmin@malutiprivateprimaryschool.ad', NULL, '$2y$10$eImiTXuWVxfM37uY4JANjOqF9J9XyZ9b3Q3Q3Q3Q3Q3Q3Q3Q3Q3', 'AdminDefault@123', 'admin', 'System'),
(10, 'maphorisa34', 'maphorisa34@malutiprivateprimaryschool.com', NULL, '$2y$10$/h3osu0GKbyMj2nCeD97J.LsAO2sX7qW7UluXhoo5l9Y0wRgUOk5u', 'StudentMaphorisa34@123', 'student', 'sechaba1s'),
(12, 'maphorisa', 'maphorisa@malutiprivateprimaryschool.com', NULL, '$2y$10$lFvMRCDwDzlIEVFhvWufreGPbNbHkikwVHKMUFcSeghSoXeT3fr8i', 'StudentMaphorisa@123', 'student', 'sechaba1s'),
(21, 'sangoma', 'sangoma@malutiprivateprimaryschool.com', NULL, '$2y$10$OcapXhkq8oLJcNJUp2BvWOeBL979yrtG/XdB9oR4QnlWMmfVVs2vy', 'StudentSangoma@123', 'student', 'sechaba1s'),
(22, 'owner', 'owner@malutiprivateprimaryschool.com', NULL, '$2y$10$ImM1O3JA0YFaKVrG/2sJv.TVoPQqnEJQ0sdnSm5.cYL30M/JmGZrW', 'StudentOwner@123', 'student', 'sechaba1s'),
(23, 'mphofu', 'mphofu@malutiprivateprimaryschool.com', NULL, '$2y$10$RdKDBjyRD3YdqnoV9sJtreITKwSGB.UuzvzN3tN1zPvVHiAHtmlsG', 'StudentMphofu@123', 'student', 'sechaba1s'),
(24, 'malekhotla', 'malekhotla@malutiprivateprimaryschool.hae', NULL, '$2y$10$CQpheWvVrIgKWOs9BFAlz.HC1VIkaxxrM2PNlENdZMmlHgbYFEl.6', 'ParentMalekhotla@123', 'parent', 'sechaba1s'),
(29, 'Mokhutli', 'sthuzen@malutiprivateprimaryschool.com', NULL, '$2y$10$pkVt9SvN3fAKA/nV43s5Q.IZcXh71KqS8M3CJDKyE3uxhybcZntoi', 'StudentSthuzen@123', 'student', 'sechaba1s'),
(30, 'mokwao', 'mokwao@malutiprivateprimaryschool.ad', NULL, '$2y$10$vduMD5aN4JBfil2n6xj3FOvGNwp8Icv/JO40Np.NSwswUhyx9Su1.', 'AdminMokwao@123', 'admin', 'sechaba1s'),
(31, 'Manvy', 'ntjamasapo@malutiprivateprimaryschool.tc', NULL, '$2y$10$ILZWhyiLQu0.nHHZsVnykeJGfF6NET4MFzoZO2JwyXFaesELju/QG', 'TeacherNtjamasapo@123', 'teacher', 'wizzy1s'),
(32, 'letairi', 'letairi@malutiprivateprimaryschool.hae', NULL, '$2y$10$fxeLngjp6RLxCyhQLerh2.yQQWfNWSV7bXpAdAU5BdD/EEO11ltjS', 'ParentLetairi@123', 'parent', 'System'),
(33, 'moruti', 'moruti@malutiprivateprimaryschool.hae', NULL, '$2y$10$msS9cogRF2PnHA7x2CY57OvEaglGxkefExmJrJqTOLDw0mCBxMr0K', 'ParentMoruti@123', 'parent', 'System'),
(34, 'mokikiri', 'mokikiri@malutiprivateprimaryschool.hae', NULL, '$2y$10$LLlUMUXz.2uounPgOw2hB.YhQGa5RWKTQD87pkt0QrthwNikcrdw2', 'ParentMokikiri@123', 'parent', 'wizzy1s'),
(35, 'Albert', 'jumanji@malutiprivateprimaryschool.tc', NULL, '$2y$10$2HHjJhF09nhbOTLPH.2DFucjBHBHO6iN18EY6cO2ap85H4lPyl/vy', 'TeacherJumanji@123', 'teacher', 'wizzy1s'),
(36, 'Michael', 'matosolla@malutiprivateprimaryschool.tc', NULL, '$2y$10$G1V5YghSOtnYVrBAe/bBv.dMMnbmouPbXZpwXvaGz7cOSJxmaS2Pi', 'TeacherMatosolla@123', 'teacher', 'wizzy1s'),
(37, 'Moloto', 'shimy@malutiprivateprimaryschool.tc', NULL, '$2y$10$J3SXn.Yr8tCJV6JMNhuJAO/Y7axDju9Vk8d9P0J2Xn1ZjCfjcXl0G', 'TeacherShimy@123', 'teacher', 'wizzy1s'),
(38, 'Mohwase', 'Mohwase@malutiprivateprimaryschool.com', NULL, '$2y$10$AYIgnNz/NEEjScYti9tVPeWsWXW18/MIBQfBEld9MqsyF9YcQFzL2', 'StudentMohwase@123', 'student', 'wizzy1s'),
(39, 'pheko', 'pheko@malutiprivateprimaryschool.com', NULL, '$2y$10$VMVp2WqgPRkqupRKi0lL/OO64RsQfG.6jx23RC5xEsjiI1RMrNPGm', 'StudentPheko@123', 'student', 'wizzy1s'),
(40, 'swizola', 'swizola@malutiprivateprimaryschool.com', NULL, '$2y$10$414aXz8YqoLBlD5mQ15xXODYtPmV7SVuRYVZr85alAbUOvuTkhiPW', 'StudentSwizola@123', 'student', 'wizzy1s'),
(41, 'motankana', 'motankana@malutiprivateprimaryschool.com', NULL, '$2y$10$XN02..uJ3sfvv4zthMnGeu.XAeH6JpaLhLAfsM.vhWgkUPraVp7IS', 'StudentMotankana@123', 'student', 'wizzy1s'),
(42, 'menice', 'menice@malutiprivateprimaryschool.com', NULL, '$2y$10$uQAYv.t5Ghya/1XkBePRE.dQAsezsubC39MdvHZzCoAo/5dEQsD/i', 'StudentMenice@123', 'student', 'wizzy1s'),
(46, 'malitjale', 'malitjale@malutiprivateprimaryschool.hae', NULL, '$2y$10$Hx5/WNDghX5lX.z2UEnmmex8WZCGxw.GKf9/iLI03J8ddRsWO6XA6', 'ParentMalitjale@123', 'parent', 'wizzy1s'),
(47, 'poli', 'poli@malutiprivateprimaryschool.ad', NULL, '$2y$10$gcfhG4NrNqAVeMdPNX/u7uAlmoA/lC5t05B0HKq0RJzzbrmbRhHnG', 'AdminPoli@123', 'admin', 'wizzy1s'),
(48, 'pythonse', 'lakabane@malutiprivateprimaryschool.com', NULL, '$2y$10$oUAuHDlVesg.djho.o3uxOZuekiTe51.x7VUgqUW/dHaK55bypTVe', 'StudentLakabane@123', 'student', 'wizzy1s'),
(51, 'dew', 'dew@malutiprivateprimaryschool.com', NULL, '$2y$10$wjT0y.NbQz5UhWEf1RW1HuhSMT92yly5.5Y2/reFzwtQ5pQlJwZhC', 'StudentDew@123', 'student', 'System');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `assigned_classes`
--
ALTER TABLE `assigned_classes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `teacher_id` (`teacher_id`);

--
-- Indexes for table `attendance`
--
ALTER TABLE `attendance`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_id` (`student_id`);

--
-- Indexes for table `exams`
--
ALTER TABLE `exams`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_id` (`student_id`);

--
-- Indexes for table `fees`
--
ALTER TABLE `fees`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_id` (`student_id`);

--
-- Indexes for table `fee_documents`
--
ALTER TABLE `fee_documents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_id` (`student_id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `parents`
--
ALTER TABLE `parents`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `student_id` (`student_id`);

--
-- Indexes for table `parent_student`
--
ALTER TABLE `parent_student`
  ADD PRIMARY KEY (`parent_id`,`student_id`),
  ADD KEY `student_id` (`student_id`);

--
-- Indexes for table `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_id` (`student_id`);

--
-- Indexes for table `report_cards`
--
ALTER TABLE `report_cards`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_id` (`student_id`);

--
-- Indexes for table `schedules`
--
ALTER TABLE `schedules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_id` (`student_id`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `teachers`
--
ALTER TABLE `teachers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT for table `assigned_classes`
--
ALTER TABLE `assigned_classes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=409;

--
-- AUTO_INCREMENT for table `attendance`
--
ALTER TABLE `attendance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=84;

--
-- AUTO_INCREMENT for table `exams`
--
ALTER TABLE `exams`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=259;

--
-- AUTO_INCREMENT for table `fees`
--
ALTER TABLE `fees`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `fee_documents`
--
ALTER TABLE `fee_documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `reports`
--
ALTER TABLE `reports`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `report_cards`
--
ALTER TABLE `report_cards`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `schedules`
--
ALTER TABLE `schedules`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1157;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `assigned_classes`
--
ALTER TABLE `assigned_classes`
  ADD CONSTRAINT `assigned_classes_ibfk_1` FOREIGN KEY (`teacher_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `attendance`
--
ALTER TABLE `attendance`
  ADD CONSTRAINT `attendance_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `exams`
--
ALTER TABLE `exams`
  ADD CONSTRAINT `exams_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `fees`
--
ALTER TABLE `fees`
  ADD CONSTRAINT `fees_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `fee_documents`
--
ALTER TABLE `fee_documents`
  ADD CONSTRAINT `fee_documents_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `parents`
--
ALTER TABLE `parents`
  ADD CONSTRAINT `parents_ibfk_1` FOREIGN KEY (`id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `parents_ibfk_2` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `parent_student`
--
ALTER TABLE `parent_student`
  ADD CONSTRAINT `parent_student_ibfk_1` FOREIGN KEY (`parent_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `parent_student_ibfk_2` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reports`
--
ALTER TABLE `reports`
  ADD CONSTRAINT `reports_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `report_cards`
--
ALTER TABLE `report_cards`
  ADD CONSTRAINT `report_cards_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `schedules`
--
ALTER TABLE `schedules`
  ADD CONSTRAINT `schedules_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `students`
--
ALTER TABLE `students`
  ADD CONSTRAINT `students_ibfk_1` FOREIGN KEY (`id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `teachers`
--
ALTER TABLE `teachers`
  ADD CONSTRAINT `teachers_ibfk_1` FOREIGN KEY (`id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
