-- Database: db_chill_movie
-- Skema lengkap Chill Movie Backend (Mission Advanced Backend)

CREATE DATABASE IF NOT EXISTS `db_chill_movie`
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_0900_ai_ci;

USE `db_chill_movie`;

-- --------------------------------------------------------
-- Table: users
-- --------------------------------------------------------
CREATE TABLE `users` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `fullname` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `verification_token` varchar(255) DEFAULT NULL,
  `is_verified` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `username` (`username`),
  KEY `idx_users_verification_token` (`verification_token`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `users` (`id`, `fullname`, `username`, `email`, `password`, `is_verified`, `created_at`, `updated_at`) VALUES
(1, 'Zidniy Farih', 'zidniy', 'zidniy@example.com', '$2b$10$e8wJtGg.eY9xR7X9XyX9Xe1234567890abcdefghijklmn', 1, '2026-12-07 07:14:25', '2026-12-07 07:14:25'),
(2, 'Budi Santoso', 'budi', 'budi@example.com', '$2b$10$e8wJtGg.eY9xR7X9XyX9Xe1234567890abcdefghijklmn', 1, '2026-12-07 07:14:25', '2026-12-07 07:14:25');

-- --------------------------------------------------------
-- Table: contents
-- --------------------------------------------------------
CREATE TABLE `contents` (
  `id` bigint NOT NULL AUTO_INCREMENT,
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
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `contents` (`id`, `title`, `type`, `synopsis`, `poster_url`, `banner_url`, `duration_minutes`, `total_episodes`, `release_year`, `age_rating`, `is_premium`, `is_top10`, `is_new_release`, `created_at`, `updated_at`) VALUES
(1, 'Clayface', 'movie', 'Sinopsis telah diperbarui via Postman PATCH request.', 'https://image.tmdb.org/t/p/w500/clayface_poster.jpg', 'https://image.tmdb.org/t/p/w1280/clayface_banner.jpg', 135, NULL, 2025, '18+', 1, 0, 1, '2026-12-07 07:14:25', '2026-12-07 07:35:42'),
(2, 'Avengers: Doomsday', 'movie', 'Para pahlawan terkuat bumi berhadapan dengan ancaman terbesar multiverse.', 'https://image.tmdb.org/t/p/w500/avengers_poster.jpg', 'https://image.tmdb.org/t/p/w1280/avengers_banner.jpg', 156, NULL, 2026, '13+', 1, 1, 0, '2026-12-07 07:14:25', '2026-12-07 07:14:25'),
(3, 'Avatar: Aang Legend', 'series', 'Perjalanan pengendali udara terakhir dalam mengembalikan keseimbangan dunia.', 'https://image.tmdb.org/t/p/w500/avatar_poster.jpg', 'https://image.tmdb.org/t/p/w1280/avatar_banner.jpg', NULL, 16, 2024, '13+', 0, 1, 1, '2026-12-07 07:14:25', '2026-12-07 07:14:25'),
(4, 'The Gallerist', 'movie', 'Seorang manajer seni terjebak dalam skandal pemalsuan lukisan kelas atas.', 'https://image.tmdb.org/t/p/w500/gallerist_poster.jpg', 'https://image.tmdb.org/t/p/w1280/gallerist_banner.jpg', 110, NULL, 2025, '16+', 1, 0, 1, '2026-12-07 07:14:25', '2026-12-07 07:14:25'),
(5, 'Batman: Knightfall', 'series', 'Serial kartun aksi kegelapan tentang kehancuran dan kebangkitan sang ksatria malam.', 'https://image.tmdb.org/t/p/w500/batman_poster.jpg', 'https://image.tmdb.org/t/p/w1280/batman_banner.jpg', NULL, 24, 2024, '16+', 1, 1, 0, '2026-12-07 07:14:25', '2026-12-07 07:14:25');

-- --------------------------------------------------------
-- Table: genres
-- --------------------------------------------------------
CREATE TABLE `genres` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `slug` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `genres` (`id`, `name`, `slug`) VALUES
(1, 'Aksi', 'aksi'),
(2, 'Drama', 'drama'),
(3, 'Komedi', 'komedi'),
(4, 'Petualangan', 'petualangan'),
(5, 'Animasi', 'animasi');

-- --------------------------------------------------------
-- Table: content_genres
-- --------------------------------------------------------
CREATE TABLE `content_genres` (
  `content_id` bigint NOT NULL,
  `genre_id` bigint NOT NULL,
  PRIMARY KEY (`content_id`,`genre_id`),
  KEY `fk_cg_genre` (`genre_id`),
  CONSTRAINT `fk_cg_content` FOREIGN KEY (`content_id`) REFERENCES `contents` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_cg_genre` FOREIGN KEY (`genre_id`) REFERENCES `genres` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `content_genres` (`content_id`, `genre_id`) VALUES
(1, 1), (2, 1), (5, 1), (1, 2), (4, 2), (2, 4), (3, 4), (3, 5), (5, 5);

-- --------------------------------------------------------
-- Table: episodes
-- --------------------------------------------------------
CREATE TABLE `episodes` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `content_id` bigint NOT NULL,
  `season_number` int NOT NULL DEFAULT '1',
  `episode_number` int NOT NULL,
  `title` varchar(255) NOT NULL,
  `synopsis` text,
  `duration_minutes` int DEFAULT NULL,
  `thumbnail_url` varchar(500) DEFAULT NULL,
  `video_url` varchar(500) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_episodes_content` (`content_id`),
  CONSTRAINT `fk_episodes_content` FOREIGN KEY (`content_id`) REFERENCES `contents` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------
-- Table: subscription_plans
-- --------------------------------------------------------
CREATE TABLE `subscription_plans` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `price` decimal(12,2) NOT NULL DEFAULT '0.00',
  `max_accounts` int NOT NULL DEFAULT '1',
  `max_quality` varchar(20) NOT NULL DEFAULT '720p',
  `can_download` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `subscription_plans` (`id`, `name`, `price`, `max_accounts`, `max_quality`, `can_download`, `created_at`) VALUES
(1, 'Individual', 49900.00, 1, '720p', 0, '2026-12-07 07:14:25'),
(2, 'Berdua', 73900.00, 2, '1080p', 1, '2026-12-07 07:14:25'),
(3, 'Keluarga', 159900.00, 4, '4K', 1, '2026-12-07 07:14:25');

-- --------------------------------------------------------
-- Table: transactions
-- --------------------------------------------------------
CREATE TABLE `transactions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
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
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `transaction_code` (`transaction_code`),
  KEY `fk_transactions_user` (`user_id`),
  KEY `fk_transactions_plan` (`plan_id`),
  CONSTRAINT `fk_transactions_plan` FOREIGN KEY (`plan_id`) REFERENCES `subscription_plans` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_transactions_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------
-- Table: watchlists
-- --------------------------------------------------------
CREATE TABLE `watchlists` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `content_id` bigint NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_user_content_watchlist` (`user_id`,`content_id`),
  KEY `fk_watchlists_content` (`content_id`),
  CONSTRAINT `fk_watchlists_content` FOREIGN KEY (`content_id`) REFERENCES `contents` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_watchlists_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------
-- Table: watch_progresses
-- --------------------------------------------------------
CREATE TABLE `watch_progresses` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `content_id` bigint NOT NULL,
  `episode_id` bigint DEFAULT NULL,
  `last_position_seconds` int NOT NULL DEFAULT '0',
  `progress_percentage` decimal(5,2) NOT NULL DEFAULT '0.00',
  `is_finished` tinyint(1) NOT NULL DEFAULT '0',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_wp_user` (`user_id`),
  KEY `fk_wp_content` (`content_id`),
  KEY `fk_wp_episode` (`episode_id`),
  CONSTRAINT `fk_wp_content` FOREIGN KEY (`content_id`) REFERENCES `contents` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_wp_episode` FOREIGN KEY (`episode_id`) REFERENCES `episodes` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_wp_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
