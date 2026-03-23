-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 18, 2024 at 05:08 AM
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
-- Database: `social_network`
--

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `user_profile` varchar(255) NOT NULL,
  `com_id` int(11) NOT NULL,
  `post_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `comment` varchar(255) NOT NULL,
  `comment_author` varchar(255) NOT NULL,
  `date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `comments`
--

INSERT INTO `comments` (`user_profile`, `com_id`, `post_id`, `user_id`, `comment`, `comment_author`, `date`) VALUES
('', 53, 96, 35, 'wow', 'test1@gmail.com', '2024-11-16 23:36:45'),
('', 54, 96, 35, 'qwer', 'test1@gmail.com', '2024-11-16 23:46:50');

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

CREATE TABLE `posts` (
  `post_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `post_content` varchar(255) NOT NULL,
  `upload_image` varchar(255) NOT NULL,
  `post_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `posts`
--

INSERT INTO `posts` (`post_id`, `user_id`, `post_content`, `upload_image`, `post_date`) VALUES
(96, 35, 'View', 'mountain-countryside-landscape-at-sunset-dramatic-sky-over-a-distant-valley-green-fields-and-trees-on-hill-beautiful-natural-landscapes-of-the-carpathians-generative-ai-variation-5-photo.png.54', '2024-11-15 08:37:17'),
(97, 36, 'qwer', 'gratisography-cool-cat-800x525.png.84', '2024-11-15 08:48:08'),
(98, 37, 'No', 'image-pictures-79gc4p3mqu7an848.png.34', '2024-11-15 13:34:08'),
(99, 37, 'OOPS', 'Screenshot 2024-11-17 001023.png.9', '2024-11-16 21:14:53');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `f_name` text NOT NULL,
  `l_name` text NOT NULL,
  `user_name` text NOT NULL,
  `describe_user` varchar(255) NOT NULL,
  `Relationship` text NOT NULL,
  `user_pass` varchar(255) NOT NULL,
  `user_email` varchar(255) NOT NULL,
  `user_country` text NOT NULL,
  `user_gender` text NOT NULL,
  `user_birthday` text NOT NULL,
  `user_image` varchar(255) NOT NULL,
  `user_cover` varchar(255) NOT NULL,
  `user_reg_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` text NOT NULL,
  `posts` text NOT NULL,
  `recovery_account` varchar(255) NOT NULL,
  `user_phone` varchar(20) NOT NULL,
  `report` text DEFAULT NULL,
  `report_status` varchar(20) DEFAULT 'Pending',
  `submitted_time` datetime DEFAULT current_timestamp(),
  `report_image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `f_name`, `l_name`, `user_name`, `describe_user`, `Relationship`, `user_pass`, `user_email`, `user_country`, `user_gender`, `user_birthday`, `user_image`, `user_cover`, `user_reg_date`, `status`, `posts`, `recovery_account`, `user_phone`, `report`, `report_status`, `submitted_time`, `report_image`) VALUES
(35, 'test', '1', 'test_1_962750', 'Hello Social Hub. This is the default status!', '...', 'test1@gmail.com', 'test1@gmail.com', 'Sri Lanka', 'Male', '1999-03-02', '1e03d5ac4cca6bf0558aa05b05805084.png', 'image-generator-info.png', '2024-11-15 08:36:10', 'verified', 'yes', '{\"best_friend\":\"a\",\"home_town\":\"a\",\"pet_name\":\"a\",\"favorite_color\":\"a\",\"favorite_food\":\"a\",\"favorite_movie\":\"a\"}', '', 'Big problem', 'Fixed', '2024-11-17 16:15:13', '../report_image/MicrosoftTeams-image551ad57e01403f080a9df51975ac40b6efba82553c323a742b42b1c71c1e45f1.png'),
(36, 'test', '2', 'test_2_833578', 'Hello Social Hub. This is the default status!', '...', 'test2@gmail.com', 'test2@gmail.com', 'India', 'Male', '2000-02-01', 'out-0-1.png', '1-nature-photography-spring-season-mumtazshamsee.png', '2024-11-15 08:47:26', 'verified', 'yes', '{\"best_friend\":\"b\",\"home_town\":\"b\",\"pet_name\":\"b\",\"favorite_color\":\"b\",\"favorite_food\":\"b\",\"favorite_movie\":\"b\"}', '', NULL, 'Pending', '2024-11-15 14:17:26', NULL),
(37, 'test', '3', 'test_3_491106', 'Hello Social Hub. This is the default status!', '...', 'test3@gmail.com', 'test3@gmail.com', 'Germany', 'Male', '1000-05-31', 'deblured-cutty-fox.png', '3-deer-wildlife-photography.png', '2024-11-15 13:33:22', 'verified', 'yes', '{\"best_friend\":\"C\",\"home_town\":\"C\",\"pet_name\":\"C\",\"favorite_color\":\"C\",\"favorite_food\":\"C\",\"favorite_movie\":\"C\"}', '', 'ss', 'Fixed', '2024-11-16 22:21:00', '../report_image/Screenshot 2024-11-15 181215.png'),
(38, 'admin', '2', 'admin_2_433818', 'Hello Social Hub. This is the default status!', '...', 'admin2@gmail.com', 'admin2@gmail.com', 'China', 'Male', '1999-03-02', 'piclumen-upscale-after.png', '360_F_571834789_ujYbUnH190iUokdDhZq7GXeTBRgqYVwa.jpg', '2024-11-15 19:14:08', 'verified', 'no', '{\"best_friend\":\"admin\",\"home_town\":\"admin\",\"pet_name\":\"admin\",\"favorite_color\":\"admin\",\"favorite_food\":\"admin\",\"favorite_movie\":\"admin\"}', '', NULL, 'Pending', '2024-11-16 00:44:08', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_messages`
--

CREATE TABLE `user_messages` (
  `id` int(11) NOT NULL,
  `sender` varchar(225) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `receiver` varchar(225) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `message` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `user_messages`
--

INSERT INTO `user_messages` (`id`, `sender`, `receiver`, `message`, `created_at`) VALUES
(13, 'test_1_962750', 'Test_3_491106', 'Hi Test 3', '2024-11-17 15:13:16'),
(14, 'test_3_491106', 'Test_1_962750', 'Hello', '2024-11-17 15:13:41');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`com_id`);

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`post_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`);

--
-- Indexes for table `user_messages`
--
ALTER TABLE `user_messages`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `com_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `post_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=100;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `user_messages`
--
ALTER TABLE `user_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
