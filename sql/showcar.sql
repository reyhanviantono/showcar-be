-- phpMyAdmin SQL Dump
-- version 5.0.4
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 12, 2024 at 05:00 PM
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
-- Table structure for table `cars`
--

CREATE TABLE `cars` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `desc` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `brand` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cars`
--

INSERT INTO `cars` (`id`, `name`, `image`, `desc`, `brand`, `created_at`, `updated_at`) VALUES
(13, 'Brv', 'https://imgcdn.oto.com/large/gallery/exterior/14/891/honda-br-v-front-angle-low-view-310844.jpg', 'Temukan kenyamanan berkendara dengan Honda BRV, SUV keluarga yang ideal untuk liburan Anda. Dengan ruang yang luas dan fitur keselamatan canggih, BRV siap membawa keluarga Anda ke tujuan dengan nyaman dan aman.', 'Honda', '2024-08-08 14:10:34', '2024-08-08 14:10:34'),
(14, 'HRV', 'https://imgcdn.oto.com/large/gallery/exterior/14/2435/honda-hr-v-2022-front-angle-low-view-753385.jpg', 'Honda HRV menawarkan desain stylish dan performa yang responsif. Ideal untuk perjalanan sehari-hari maupun liburan akhir pekan, HRV menggabungkan efisiensi bahan bakar dengan teknologi mutakhir.', 'Honda', '2024-08-08 14:10:45', '2024-08-08 14:10:45'),
(15, 'Civic', 'https://www.blibli.com/friends-backend/wp-content/uploads/2021/11/Untitled-design-43.jpg', 'Nikmati sensasi berkendara yang sporty dan elegan dengan Honda Civic. Dengan desain yang modern dan fitur-fitur canggih, Civic adalah pilihan sempurna untuk perjalanan bisnis atau liburan dengan gaya.', 'Honda', '2024-08-08 14:10:58', '2024-08-08 14:10:58'),
(16, 'Odyssey', 'https://imgx.gridoto.com/crop/30x0:741x461/700x465/filters:watermark(file/2017/gridoto/img/watermark.png,5,5,60)/photo/2019/02/02/2194020067.jpg', 'Honda Odyssey menawarkan ruang yang luas dan fitur-fitur premium untuk perjalanan keluarga yang nyaman. Dengan kursi yang dapat diatur dan sistem hiburan canggih, Odyssey adalah MPV pilihan ideal untuk keluarga besar.', 'Honda', '2024-08-08 14:11:20', '2024-08-08 14:11:20'),
(17, 'Jazz', 'https://www.gemcarrental.com.my/wp-content/uploads/2023/12/WhatsApp-Image-2023-12-05-at-4.03.51-PM-1-1.jpeg', 'Honda Jazz adalah hatchback yang menggabungkan desain kompak dengan kapasitas interior yang mengesankan. Ideal untuk perjalanan di kota atau liburan, Jazz menawarkan efisiensi bahan bakar dan kenyamanan berkendara.', 'Honda', '2024-08-08 14:11:33', '2024-08-08 14:11:33'),
(23, 'Innova Zenix', 'https://awsimages.detik.net.id/community/media/visual/2023/06/22/toyota-innova-zenix-meluncur-di-malaysia-1.png?w=600&q=90', 'Toyota Innova Zenix menghadirkan kenyamanan dan kemewahan dengan ruang yang luas dan fitur premium. Cocok untuk perjalanan keluarga atau bisnis, Innova Zenix memberikan pengalaman berkendara yang tak tertandingi.', 'Toyota', '2024-08-08 14:15:27', '2024-08-08 14:15:27'),
(24, 'Fortuner', 'https://static.wixstatic.com/media/261cbb_154c14cfc9d047e9ae3386473feddc92~mv2.png/v1/fill/w_560,h_336,al_c,q_85,usm_0.66_1.00_0.01,enc_auto/261cbb_154c14cfc9d047e9ae3386473feddc92~mv2.png', 'Toyota Fortuner adalah SUV yang tangguh dan mewah, dirancang untuk menghadapi berbagai medan dengan gaya. Dengan kabin yang nyaman dan teknologi canggih, Fortuner adalah pilihan tepat untuk petualangan Anda.', 'Toyota', '2024-08-08 14:15:27', '2024-08-08 14:15:27'),
(25, 'Raize', 'https://imgcdn.oto.com/large/gallery/color/38/2367/toyota-raize-color-463203.jpg', 'Toyota Raize menawarkan desain yang modern dan performa yang gesit. SUV kompak ini ideal untuk perjalanan sehari-hari maupun liburan, menggabungkan efisiensi bahan bakar dengan fitur-fitur terkini.', 'Toyota', '2024-08-08 14:15:27', '2024-08-08 14:15:27'),
(26, 'CX 5', 'https://imgcdn.oto.com/large/gallery/exterior/23/1595/mazda-cx-5-front-angle-low-view-920341.jpg', 'Mazda CX-5 menawarkan desain premium dan performa yang mengesankan. Dengan interior yang elegan dan teknologi terbaru, CX-5 adalah SUV yang sempurna untuk perjalanan panjang atau sehari-hari.', 'Mazda', '2024-08-08 14:19:40', '2024-08-08 14:19:40'),
(27, 'Hatchback', 'https://imgcdn.oto.com/large/gallery/color/23/2199/mazda-3-2019-color-157794.jpg', 'Mazda 3 Hatchback menawarkan desain sporty dan performa yang responsif. Ideal untuk berkendara di kota atau perjalanan jauh, Mazda 3 memberikan pengalaman berkendara yang menyenangkan dengan efisiensi bahan bakar yang baik.', 'Mazda', '2024-08-08 14:19:40', '2024-08-08 14:19:40'),
(28, 'Mazda 2', 'https://imgcdn.oto.com/large/gallery/exterior/23/190/mazda-2-front-angle-low-view-869943.jpg', 'Mazda 2 adalah hatchback yang kompak dan ekonomis, menawarkan kenyamanan dan efisiensi dalam satu paket. Ideal untuk perjalanan sehari-hari di kota atau liburan singkat, Mazda 2 adalah pilihan cerdas untuk mobilitas Anda.', 'Mazda', '2024-08-08 14:19:40', '2024-08-08 14:19:40');

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `car_id` bigint(20) UNSIGNED NOT NULL,
  `message` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2014_10_12_100000_create_password_resets_table', 2),
(5, '2024_07_23_130106_create_cars_table', 2),
(6, '2024_07_23_144029_create_ratings_table', 2),
(7, '2024_07_24_135057_add_image_to_cars_table', 3),
(8, '2019_12_14_000001_create_personal_access_tokens_table', 4),
(9, '2024_08_03_123444_add_desc_to_cars_table', 5),
(10, '2024_08_08_135818_add_brands_to_cars_table', 6),
(11, '2024_08_10_130731_create_comments_table', 7);

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\User', 7, 'Personal Access Token', 'f11aef3d0e0824ccea928b6d192dbe7566427652401c635d6d277841f8fa7796', '[\"*\"]', NULL, '2024-08-02 08:42:29', '2024-08-02 08:42:29'),
(2, 'App\\User', 7, 'Personal Access Token', 'af22bf7d11d1f2abed2b9c595cfd093a63e40753e7746b759f591f72992c56c6', '[\"*\"]', '2024-08-02 08:44:43', '2024-08-02 08:42:35', '2024-08-02 08:44:43'),
(3, 'App\\User', 7, 'Personal Access Token', '08a749f9e33cfaae4b5822e3c9d445e288213bacdc7427601ae621e74cc42149', '[\"*\"]', NULL, '2024-08-02 09:23:46', '2024-08-02 09:23:46'),
(4, 'App\\User', 7, 'Personal Access Token', 'f7e0a07383d14955e17f29bdf66666b791b966b6e81cf53b20ab86810c6ddfb3', '[\"*\"]', NULL, '2024-08-02 09:26:29', '2024-08-02 09:26:29'),
(5, 'App\\User', 7, 'Personal Access Token', '49e2dc7500a384073a845bd29ae6845f3917912d7709b33f12f3db2ecc2dd576', '[\"*\"]', NULL, '2024-08-02 09:31:31', '2024-08-02 09:31:31'),
(6, 'App\\User', 7, 'Personal Access Token', '61b2ed44531e3e31cf6e517fecc723bb20042ae1309ee411cf84266559af6325', '[\"*\"]', NULL, '2024-08-02 09:31:42', '2024-08-02 09:31:42'),
(7, 'App\\User', 7, 'Personal Access Token', '9e5bca8b9d16ee901b4e298db3a0a0694670817c7d6e88daa70600583a47fa8c', '[\"*\"]', NULL, '2024-08-02 09:32:09', '2024-08-02 09:32:09'),
(8, 'App\\User', 7, 'Personal Access Token', '3212c98b5fdb157ea8b2e1b6d078f79ad31948e97dc61140a59d86cd72da2d3e', '[\"*\"]', NULL, '2024-08-02 09:38:09', '2024-08-02 09:38:09'),
(9, 'App\\User', 9, 'Personal Access Token', '8782d8d33cb0717c4fc7375eb134b1118a2721a15f12a687df6f99b0d81ad301', '[\"*\"]', NULL, '2024-08-02 09:56:04', '2024-08-02 09:56:04'),
(10, 'App\\User', 10, 'Personal Access Token', '05d2ebd6a132cae4a052d1dee4d495bce02d9fa2c2e5c8234d80fd78edf645b6', '[\"*\"]', NULL, '2024-08-03 07:30:05', '2024-08-03 07:30:05'),
(11, 'App\\User', 10, 'Personal Access Token', 'f2b2b370f0fc8a62fd1adbeabed0348adfc8e1a54e935ba6f00906506bc1831c', '[\"*\"]', NULL, '2024-08-03 07:35:00', '2024-08-03 07:35:00'),
(12, 'App\\User', 10, 'Personal Access Token', 'cbbefa95c1a242d57f1378d4de076a72f470d2eb24d2489eeee6f83e01220a42', '[\"*\"]', NULL, '2024-08-03 07:42:11', '2024-08-03 07:42:11'),
(13, 'App\\User', 10, 'Personal Access Token', '63a2c7b1afc6280d8807b803ec6c63241e85a187c9f23fd6d1d58ad1a71665aa', '[\"*\"]', NULL, '2024-08-03 07:42:48', '2024-08-03 07:42:48'),
(14, 'App\\User', 11, 'Personal Access Token', '567794aa6cc9615c34cf90425ff0133a7d37a481fc894e740dd195cde41d9349', '[\"*\"]', NULL, '2024-08-06 06:43:09', '2024-08-06 06:43:09'),
(15, 'App\\User', 11, 'Personal Access Token', '07544cb9cc151eee1f17d8055223706097f1f2a57e5a7f4156bbb5bc72aa880f', '[\"*\"]', NULL, '2024-08-06 06:43:10', '2024-08-06 06:43:10'),
(16, 'App\\User', 12, 'Personal Access Token', '1b068b17940f9f8e6641107139f884f120242a4135e1d98fd7b4cff55ee73322', '[\"*\"]', NULL, '2024-08-08 08:56:36', '2024-08-08 08:56:36'),
(17, 'App\\User', 13, 'Personal Access Token', '3f7d5eed7f0279dd04a1534968c1107a7fc9f814828337cc9ce3786f7bd8a8c7', '[\"*\"]', NULL, '2024-08-10 06:45:35', '2024-08-10 06:45:35'),
(18, 'App\\User', 14, 'Personal Access Token', 'a16722de8d101b03fa46498b1325fba18c33ca980296c203164fbf10cfcfc119', '[\"*\"]', NULL, '2024-08-12 07:44:06', '2024-08-12 07:44:06');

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
(18, 1, 17, 0, '2024-08-08 07:26:24', '2024-08-08 07:26:24'),
(19, 1, 13, 4, '2024-08-08 07:26:24', '2024-08-08 07:26:24'),
(20, 1, 14, 5, '2024-08-08 07:26:24', '2024-08-08 07:26:24'),
(21, 2, 17, 3, '2024-08-08 07:30:31', '2024-08-08 07:30:31'),
(22, 2, 13, 4, '2024-08-08 07:30:31', '2024-08-08 07:30:31'),
(23, 2, 14, 5, '2024-08-08 07:30:31', '2024-08-08 07:30:31'),
(24, 3, 17, 4, '2024-08-08 07:30:31', '2024-08-08 07:30:31'),
(25, 3, 13, 4, '2024-08-08 07:30:31', '2024-08-08 07:30:31'),
(26, 3, 14, 4, '2024-08-08 07:30:31', '2024-08-08 07:30:31'),
(27, 4, 17, 3, '2024-08-08 07:30:31', '2024-08-08 07:30:31'),
(28, 4, 13, 3, '2024-08-08 07:30:31', '2024-08-08 07:30:31'),
(29, 4, 14, 4, '2024-08-08 07:30:31', '2024-08-08 07:30:31'),
(30, 5, 17, 2, '2024-08-08 07:30:31', '2024-08-08 07:30:31'),
(31, 5, 13, 3, '2024-08-08 07:30:31', '2024-08-08 07:30:31'),
(32, 5, 14, 3, '2024-08-08 07:30:31', '2024-08-08 07:30:31');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Daniel', 'daniel@gmail.com', NULL, '$2y$10$9vBav5McTh2ngyLca5toXuJcVN1KDh20HUSYeHcuY94gbOXaRQCsK', NULL, '2024-07-23 08:06:55', '2024-07-23 08:06:55'),
(2, 'indah', 'indah@gmail.com', NULL, '$2y$10$IE2K3GGrEKei2Pl/UHCWXOqmr6iS7ZDLc4nSw48sIwpps3r6q9eLS', NULL, '2024-07-23 08:07:28', '2024-07-23 08:07:28'),
(3, 'baskara', 'bas@gmail.com', NULL, '$2y$10$wo7RRRvA5LDXhtfgUo6FPeM0QpPioDinXYwPpJhimOfiunrO5bI5q', NULL, '2024-07-23 08:08:05', '2024-07-23 08:08:05'),
(4, 'dewi', 'dewi@gmail.com', NULL, '$2y$10$hct7LR.S3V1H3O2EwWiSOem8urTjPXjc2R5vCH4/AiklzRW0mBVLm', NULL, '2024-07-23 08:08:28', '2024-07-23 08:08:28'),
(5, 'emon', 'emon@gmail.com', NULL, '$2y$10$tDx4qLpqrVHUD2lfNXihw.DDFIZiOS9gBhZf9KfzMvQD54beSYbaG', NULL, '2024-07-23 08:08:51', '2024-07-23 08:08:51');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cars`
--
ALTER TABLE `cars`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `comments_user_id_foreign` (`user_id`),
  ADD KEY `comments_car_id_foreign` (`car_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `ratings`
--
ALTER TABLE `ratings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ratings_user_id_foreign` (`user_id`),
  ADD KEY `ratings_car_id_foreign` (`car_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cars`
--
ALTER TABLE `cars`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `ratings`
--
ALTER TABLE `ratings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `comments`
--
ALTER TABLE `comments`
  ADD CONSTRAINT `comments_car_id_foreign` FOREIGN KEY (`car_id`) REFERENCES `cars` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `comments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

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
