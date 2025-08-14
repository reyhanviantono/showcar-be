-- phpMyAdmin SQL Dump
-- version 5.0.4
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 10, 2024 at 08:35 AM
-- Server version: 10.4.17-MariaDB
-- PHP Version: 8.0.2

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `showcar`
--

-- --------------------------------------------------------

--
-- Table structure for table `ratings`
--

CREATE TABLE `ratings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `car_id` bigint(20) UNSIGNED NOT NULL,
  `rating` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ratings`
--

INSERT INTO `ratings` (`id`, `user_id`, `car_id`, `rating`, `created_at`, `updated_at`) VALUES
(36, 1, 17, 0, '2024-08-09 23:32:13', '2024-08-09 23:32:13'),
(37, 1, 13, 4, '2024-08-09 23:32:13', '2024-08-09 23:32:13'),
(38, 1, 14, 4, '2024-08-09 23:32:13', '2024-08-09 23:32:13'),
(39, 2, 17, 3, '2024-08-09 23:32:13', '2024-08-09 23:32:13'),
(40, 2, 13, 4, '2024-08-09 23:32:13', '2024-08-09 23:32:13'),
(41, 2, 14, 4, '2024-08-09 23:32:13', '2024-08-09 23:32:13'),
(42, 3, 17, 3, '2024-08-09 23:33:37', '2024-08-09 23:33:37'),
(43, 3, 13, 4, '2024-08-09 23:33:37', '2024-08-09 23:33:37'),
(44, 3, 14, 3, '2024-08-09 23:33:37', '2024-08-09 23:33:37'),
(45, 4, 17, 4, '2024-08-09 23:35:33', '2024-08-09 23:35:33'),
(46, 4, 13, 4, '2024-08-09 23:35:33', '2024-08-09 23:35:33'),
(47, 4, 14, 4, '2024-08-09 23:35:33', '2024-08-09 23:35:33'),
(48, 5, 17, 4, '2024-08-09 23:35:33', '2024-08-09 23:35:33'),
(49, 5, 13, 4, '2024-08-09 23:35:33', '2024-08-09 23:35:33'),
(50, 5, 14, 4, '2024-08-09 23:35:33', '2024-08-09 23:35:33');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `ratings`
--
ALTER TABLE `ratings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ratings_user_id_foreign` (`user_id`),
  ADD KEY `ratings_car_id_foreign` (`car_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `ratings`
--
ALTER TABLE `ratings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `ratings`
--
ALTER TABLE `ratings`
  ADD CONSTRAINT `ratings_car_id_foreign` FOREIGN KEY (`car_id`) REFERENCES `cars` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `ratings_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
