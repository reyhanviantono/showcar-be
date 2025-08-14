-- phpMyAdmin SQL Dump
-- version 5.0.4
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 10, 2024 at 01:23 AM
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
(18, 1, 17, 0, '2024-08-08 14:26:24', '2024-08-08 14:26:24'),
(19, 1, 13, 4, '2024-08-08 14:26:24', '2024-08-08 14:26:24'),
(20, 1, 14, 5, '2024-08-08 14:26:24', '2024-08-08 14:26:24'),
(21, 2, 17, 3, '2024-08-08 14:30:31', '2024-08-08 14:30:31'),
(22, 2, 13, 4, '2024-08-08 14:30:31', '2024-08-08 14:30:31'),
(23, 2, 14, 5, '2024-08-08 14:30:31', '2024-08-08 14:30:31'),
(24, 3, 17, 4, '2024-08-08 14:30:31', '2024-08-08 14:30:31'),
(25, 3, 13, 4, '2024-08-08 14:30:31', '2024-08-08 14:30:31'),
(26, 3, 14, 4, '2024-08-08 14:30:31', '2024-08-08 14:30:31'),
(27, 4, 17, 3, '2024-08-08 14:30:31', '2024-08-08 14:30:31'),
(28, 4, 13, 3, '2024-08-08 14:30:31', '2024-08-08 14:30:31'),
(29, 4, 14, 4, '2024-08-08 14:30:31', '2024-08-08 14:30:31'),
(30, 5, 17, 2, '2024-08-08 14:30:31', '2024-08-08 14:30:31'),
(31, 5, 13, 3, '2024-08-08 14:30:31', '2024-08-08 14:30:31'),
(32, 5, 14, 3, '2024-08-08 14:30:31', '2024-08-08 14:30:31');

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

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
