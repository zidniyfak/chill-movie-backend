-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 08, 2026 at 01:06 AM
-- Server version: 8.0.30
-- PHP Version: 8.3.8

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_chill_movie`
--

-- --------------------------------------------------------

--
-- Table structure for table `contents`
--

CREATE TABLE `contents` (
  `id` bigint NOT NULL,
  `title` varchar(255) NOT NULL,
  `type` enum('movie','series') NOT NULL DEFAULT 'movie',
  `synopsis` text,
  `poster_url` varchar(500) DEFAULT NULL,
  `banner_url` varchar(500) DEFAULT NULL,
  `duration_minutes` int DEFAULT NULL,
  `total_episodes` int DEFAULT NULL,
  `release_year` int DEFAULT NULL,
  `age_rating` varchar(10) DEFAULT 'SU',
  `is_premium` tinyint(1) NOT NULL DEFAULT '0',
  `is_top10` tinyint(1) NOT NULL DEFAULT '0',
  `is_new_release` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `contents`
--

INSERT INTO `contents` (`id`, `title`, `type`, `synopsis`, `poster_url`, `banner_url`, `duration_minutes`, `total_episodes`, `release_year`, `age_rating`, `is_premium`, `is_top10`, `is_new_release`, `created_at`, `updated_at`) VALUES
(1, 'Clayface', 'movie', 'Sinopsis telah diperbarui via Postman PATCH request.', 'https://image.tmdb.org/t/p/w500/clayface_poster.jpg', 'https://image.tmdb.org/t/p/w1280/clayface_banner.jpg', 135, NULL, 2025, '18+', 1, 0, 1, '2026-12-07 07:14:25', '2026-12-07 07:35:42'),
(2, 'Avengers: Doomsday', 'movie', 'Para pahlawan terkuat bumi berhadapan dengan ancaman terbesar multiverse.', 'https://image.tmdb.org/t/p/w500/avengers_poster.jpg', 'https://image.tmdb.org/t/p/w1280/avengers_banner.jpg', 156, NULL, 2026, '13+', 1, 1, 0, '2026-12-07 07:14:25', '2026-12-07 07:14:25'),
(3, 'Avatar: Aang Legend', 'series', 'Perjalanan pengendali udara terakhir dalam mengembalikan keseimbangan dunia.', 'https://image.tmdb.org/t/p/w500/avatar_poster.jpg', 'https://image.tmdb.org/t/p/w1280/avatar_banner.jpg', NULL, 16, 2024, '13+', 0, 1, 1, '2026-12-07 07:14:25', '2026-12-07 07:14:25'),
(4, 'The Gallerist', 'movie', 'Seorang manajer seni terjebak dalam skandal pemalsuan lukisan kelas atas.', 'https://image.tmdb.org/t/p/w500/gallerist_poster.jpg', 'https://image.tmdb.org/t/p/w1280/gallerist_banner.jpg', 110, NULL, 2025, '16+', 1, 0, 1, '2026-12-07 07:14:25', '2026-12-07 07:14:25'),
(5, 'Batman: Knightfall', 'series', 'Serial kartun aksi kegelapan tentang kehancuran dan kebangkitan sang ksatria malam.', 'https://image.tmdb.org/t/p/w500/batman_poster.jpg', 'https://image.tmdb.org/t/p/w1280/batman_banner.jpg', NULL, 24, 2024, '16+', 1, 1, 0, '2026-12-07 07:14:25', '2026-12-07 07:14:25');

-- --------------------------------------------------------

--
-- Table structure for table `content_genres`
--

CREATE TABLE `content_genres` (
  `content_id` bigint NOT NULL,
  `genre_id` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `content_genres`
--

INSERT INTO `content_genres` (`content_id`, `genre_id`) VALUES
(1, 1),
(2, 1),
(5, 1),
(1, 2),
(4, 2),
(2, 4),
(3, 4),
(3, 5),
(5, 5);

-- --------------------------------------------------------

--
-- Table structure for table `episodes`
--

CREATE TABLE `episodes` (
  `id` bigint NOT NULL,
  `content_id` bigint NOT NULL,
  `season_number` int NOT NULL DEFAULT '1',
  `episode_number` int NOT NULL,
  `title` varchar(255) NOT NULL,
  `synopsis` text,
  `duration_minutes` int DEFAULT NULL,
  `thumbnail_url` varchar(500) DEFAULT NULL,
  `video_url` varchar(500) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `genres`
--

CREATE TABLE `genres` (
  `id` bigint NOT NULL,
  `name` varchar(50) NOT NULL,
  `slug` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `genres`
--

INSERT INTO `genres` (`id`, `name`, `slug`) VALUES
(1, 'Aksi', 'aksi'),
(2, 'Drama', 'drama'),
(3, 'Komedi', 'komedi'),
(4, 'Petualangan', 'petualangan'),
(5, 'Animasi', 'animasi');

-- --------------------------------------------------------

--
-- Table structure for table `subscription_plans`
--

CREATE TABLE `subscription_plans` (
  `id` bigint NOT NULL,
  `name` varchar(50) NOT NULL,
  `price` decimal(12,2) NOT NULL DEFAULT '0.00',
  `max_accounts` int NOT NULL DEFAULT '1',
  `max_quality` varchar(20) NOT NULL DEFAULT '720p',
  `can_download` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `subscription_plans`
--

INSERT INTO `subscription_plans` (`id`, `name`, `price`, `max_accounts`, `max_quality`, `can_download`, `created_at`) VALUES
(1, 'Individual', 49900.00, 1, '720p', 0, '2026-12-07 07:14:25'),
(2, 'Berdua', 73900.00, 2, '1080p', 1, '2026-12-07 07:14:25'),
(3, 'Keluarga', 159900.00, 4, '4K', 1, '2026-12-07 07:14:25');

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint NOT NULL,
  `transaction_code` varchar(50) NOT NULL,
  `user_id` bigint NOT NULL,
  `plan_id` bigint NOT NULL,
  `payment_method` varchar(50) NOT NULL,
  `base_price` decimal(12,2) NOT NULL,
  `discount_amount` decimal(12,2) DEFAULT '0.00',
  `admin_fee` decimal(12,2) DEFAULT '3000.00',
  `total_amount` decimal(12,2) NOT NULL,
  `voucher_code` varchar(50) DEFAULT NULL,
  `status` enum('pending','success','cancelled') NOT NULL DEFAULT 'pending',
  `pay_code` varchar(50) NOT NULL,
  `expires_at` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `avatar_url` varchar(500) DEFAULT NULL,
  `is_subscribed` tinyint(1) NOT NULL DEFAULT '0',
  `current_plan_id` bigint DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `avatar_url`, `is_subscribed`, `current_plan_id`, `created_at`, `updated_at`) VALUES
(1, 'Zidniy Farih', 'zidniy@example.com', '$2b$10$e8wJtGg.eY9xR7X9XyX9Xe1234567890abcdefghijklmn', NULL, 1, 1, '2026-12-07 07:14:25', '2026-12-07 07:14:25'),
(2, 'Budi Santoso', 'budi@example.com', '$2b$10$e8wJtGg.eY9xR7X9XyX9Xe1234567890abcdefghijklmn', NULL, 0, NULL, '2026-12-07 07:14:25', '2026-12-07 07:14:25');

-- --------------------------------------------------------

--
-- Table structure for table `watchlists`
--

CREATE TABLE `watchlists` (
  `id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `content_id` bigint NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `watch_progresses`
--

CREATE TABLE `watch_progresses` (
  `id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `content_id` bigint NOT NULL,
  `episode_id` bigint DEFAULT NULL,
  `last_position_seconds` int NOT NULL DEFAULT '0',
  `progress_percentage` decimal(5,2) NOT NULL DEFAULT '0.00',
  `is_finished` tinyint(1) NOT NULL DEFAULT '0',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `contents`
--
ALTER TABLE `contents`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `content_genres`
--
ALTER TABLE `content_genres`
  ADD PRIMARY KEY (`content_id`,`genre_id`),
  ADD KEY `fk_cg_genre` (`genre_id`);

--
-- Indexes for table `episodes`
--
ALTER TABLE `episodes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_episodes_content` (`content_id`);

--
-- Indexes for table `genres`
--
ALTER TABLE `genres`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `subscription_plans`
--
ALTER TABLE `subscription_plans`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `transaction_code` (`transaction_code`),
  ADD KEY `fk_transactions_user` (`user_id`),
  ADD KEY `fk_transactions_plan` (`plan_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `fk_users_plan` (`current_plan_id`);

--
-- Indexes for table `watchlists`
--
ALTER TABLE `watchlists`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_user_content_watchlist` (`user_id`,`content_id`),
  ADD KEY `fk_watchlists_content` (`content_id`);

--
-- Indexes for table `watch_progresses`
--
ALTER TABLE `watch_progresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_wp_user` (`user_id`),
  ADD KEY `fk_wp_content` (`content_id`),
  ADD KEY `fk_wp_episode` (`episode_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `contents`
--
ALTER TABLE `contents`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `episodes`
--
ALTER TABLE `episodes`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `genres`
--
ALTER TABLE `genres`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `subscription_plans`
--
ALTER TABLE `subscription_plans`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `watchlists`
--
ALTER TABLE `watchlists`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `watch_progresses`
--
ALTER TABLE `watch_progresses`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `content_genres`
--
ALTER TABLE `content_genres`
  ADD CONSTRAINT `fk_cg_content` FOREIGN KEY (`content_id`) REFERENCES `contents` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_cg_genre` FOREIGN KEY (`genre_id`) REFERENCES `genres` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `episodes`
--
ALTER TABLE `episodes`
  ADD CONSTRAINT `fk_episodes_content` FOREIGN KEY (`content_id`) REFERENCES `contents` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `fk_transactions_plan` FOREIGN KEY (`plan_id`) REFERENCES `subscription_plans` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_transactions_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_users_plan` FOREIGN KEY (`current_plan_id`) REFERENCES `subscription_plans` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `watchlists`
--
ALTER TABLE `watchlists`
  ADD CONSTRAINT `fk_watchlists_content` FOREIGN KEY (`content_id`) REFERENCES `contents` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_watchlists_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `watch_progresses`
--
ALTER TABLE `watch_progresses`
  ADD CONSTRAINT `fk_wp_content` FOREIGN KEY (`content_id`) REFERENCES `contents` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_wp_episode` FOREIGN KEY (`episode_id`) REFERENCES `episodes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_wp_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
