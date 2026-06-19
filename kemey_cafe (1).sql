-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 19, 2026 at 07:47 AM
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
-- Database: `kemey_cafe`
--

-- --------------------------------------------------------

--
-- Table structure for table `about_sections`
--

CREATE TABLE `about_sections` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(500) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `about_sections`
--

INSERT INTO `about_sections` (`id`, `title`, `description`, `image`, `created_at`, `updated_at`) VALUES
(2, 'kemey coffee', 'Kemey Coffee is dedicated to bringing the authentic taste of Ethiopian coffee to every cup. We carefully source premium beans, roast them with precision, and serve handcrafted beverages that celebrate Ethiopia\'s world-renowned coffee heritage. Our commitment to quality, sustainability, and exceptional customer experience makes Kemey Coffee a place where tradition meets modern coffee craftsmanship.', 'uploads/about_6a324462e8bca2.68978516_1781679202.png', '2026-06-17 06:53:23', '2026-06-17 08:38:31'),
(3, 'Tora Holding Company', 'Tora Holding Company is a diversified Ethiopian conglomerate operating across eight strategic sectors. Founded in 2012 and formally restructured as a holding company in 2023, TORA has grown into one of the most integrated industrial groups in the Horn of Africa.\n\nHeadquartered in Mekelle, Tigray, the company\'s subsidiaries span agriculture & agro-processing, manufacturing, logistics, ICT, construction & real estate, mining, hospitality, and international trade.\n\nEvery decision at TORA is guided by a commitment to operational excellence, community impact, and the long-term development of Ethiopia and East Africa\'s economic landscape.', 'uploads/about_6a3253294237c6.13899615_1781682985.png', '2026-06-17 07:56:25', '2026-06-17 07:56:25');

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `full_name` varchar(150) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `role` enum('admin','waiter') NOT NULL DEFAULT 'admin',
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `password_hash` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `username`, `full_name`, `phone`, `role`, `status`, `password_hash`, `created_at`, `updated_at`) VALUES
(1, 'admin', NULL, NULL, 'admin', 'active', '$2y$10$sh548PLuGhUXfX8RNeQwSOrjfXHgm5WSVmJ2p9cjJ7Zv/TyN3OwQe', '2026-06-16 13:03:52', '2026-06-16 13:06:16'),
(2, 'waiter1', 'John Doe', '+251911000000', 'waiter', 'inactive', '$2y$10$U.aB1rY1N97SjE.l85vL6.e32JbVwM9z1H1x9J2gq1w2H3y4r5s6t', '2026-06-18 07:44:19', '2026-06-18 11:58:13'),
(3, 'rahel', 'rahel', NULL, 'waiter', 'active', '$2y$10$xkYubst2Jwn70usveQwZr.Psz3HBHQf50BUOJ45DGfkRg4MPuVCmW', '2026-06-18 09:19:52', '2026-06-18 09:29:19');

-- --------------------------------------------------------

--
-- Table structure for table `bill_requests`
--

CREATE TABLE `bill_requests` (
  `id` int(11) NOT NULL,
  `table_id` int(11) NOT NULL,
  `status` enum('pending','completed') DEFAULT 'pending',
  `requested_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `completed_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bill_requests`
--

INSERT INTO `bill_requests` (`id`, `table_id`, `status`, `requested_at`, `completed_at`) VALUES
(2, 5, 'completed', '2026-06-16 13:40:35', '2026-06-18 11:49:43'),
(3, 2, 'completed', '2026-06-18 11:37:46', '2026-06-18 11:49:36'),
(4, 2, 'completed', '2026-06-18 11:52:57', '2026-06-18 11:53:19'),
(5, 2, 'completed', '2026-06-18 11:53:38', '2026-06-18 11:53:44'),
(7, 2, 'pending', '2026-06-18 13:37:55', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `description`, `is_active`, `created_at`) VALUES
(1, 'Espresso Drinks', 'Rich, concentrated espresso blended with water or steamed milk.', 1, '2026-06-16 13:03:52'),
(2, 'Cold Brew & Iced Coffee', 'Refreshing chilled coffees brewed hot or cold.', 1, '2026-06-16 13:03:52'),
(3, 'Teas & Matcha', 'Organic hot teas, iced teas, and stone-ground matcha latte.', 1, '2026-06-16 13:03:52'),
(4, 'Bakery & Pastries', 'Freshly baked croissants, cookies, and cakes.', 1, '2026-06-16 13:03:52');

-- --------------------------------------------------------

--
-- Table structure for table `company_information`
--

CREATE TABLE `company_information` (
  `id` int(11) NOT NULL,
  `company_name` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(100) DEFAULT NULL,
  `website` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `facebook_url` varchar(500) DEFAULT NULL,
  `instagram_url` varchar(500) DEFAULT NULL,
  `telegram_url` varchar(500) DEFAULT NULL,
  `tiktok_url` varchar(500) DEFAULT NULL,
  `youtube_url` varchar(500) DEFAULT NULL,
  `linkedin_url` varchar(500) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `company_information`
--

INSERT INTO `company_information` (`id`, `company_name`, `email`, `phone`, `website`, `address`, `facebook_url`, `instagram_url`, `telegram_url`, `tiktok_url`, `youtube_url`, `linkedin_url`, `created_at`, `updated_at`) VALUES
(3, 'kemey coffee', 'bsratwellerufael2024@gmail.com', '0963000598', 'https://toraaholding.com/', 'Commerial Bank of Ethiopia Addis Abeba', 'https://facebook.com/kemey', 'https://instagram.com/kemey', 'https://telegram.com/kemey', NULL, 'https://youtube.com/kemey', 'https://linkedin.com/kemey', '2026-06-16 17:36:38', '2026-06-16 18:39:41');

-- --------------------------------------------------------

--
-- Table structure for table `hero_sections`
--

CREATE TABLE `hero_sections` (
  `id` int(11) NOT NULL,
  `hero_title` varchar(255) NOT NULL,
  `hero_description` text DEFAULT NULL,
  `hero_image` varchar(500) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `hero_sections`
--

INSERT INTO `hero_sections` (`id`, `hero_title`, `hero_description`, `hero_image`, `created_at`, `updated_at`) VALUES
(1, 'welcome to kemey', '', 'uploads/hero_6a31513beae1c1.27635176_1781616955.png', '2026-06-16 13:35:56', '2026-06-16 13:35:56'),
(2, 'welcome to kemey', 'Thank you for choosing us', 'uploads/hero_6a31517bb77264.09568353_1781617019.png', '2026-06-16 13:36:59', '2026-06-17 09:03:07');

-- --------------------------------------------------------

--
-- Table structure for table `menus`
--

CREATE TABLE `menus` (
  `id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `is_available` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `menus`
--

INSERT INTO `menus` (`id`, `category_id`, `name`, `description`, `price`, `image_url`, `is_available`, `created_at`, `updated_at`) VALUES
(1, 1, 'Espresso Tea', 'A double shot of our house espresso blend, featuring notes of dark chocolate and citrus.', 299.71, 'uploads/menu_item_6a326c466d89f5.25182218_1781689414.png', 1, '2026-06-16 13:03:52', '2026-06-17 09:43:34'),
(2, 1, 'Cappuccino', 'Equal parts espresso, steamed milk, and silky milk foam.', 4.50, 'uploads/menu_item_6a33a28ba4a227.15207977_1781768843.png', 1, '2026-06-18 07:44:19', '2026-06-18 07:47:23'),
(3, 1, 'Caffè Latte', 'Double shot of espresso with steamed milk and a thin layer of microfoam.', 4.75, 'uploads/latte.jpg', 1, '2026-06-18 07:44:19', '2026-06-18 07:44:19'),
(4, 2, 'Cold Brew Coffee', 'Steeped for 18 hours in cold water, yielding a smooth, low-acid, and naturally sweet cup.', 4.50, 'uploads/menu_item_6a314affcc4590.04019460_1781615359.png', 1, '2026-06-16 13:03:52', '2026-06-16 13:09:19'),
(5, 2, 'Iced Caramel Macchiato', 'Espresso poured over milk and vanilla syrup, topped with a rich caramel drizzle.', 5.25, 'uploads/menu_item_6a326c20591553.19074791_1781689376.png', 1, '2026-06-16 13:03:52', '2026-06-17 09:42:56'),
(6, 3, 'Ceremonial Matcha Latte', 'High-grade Japanese matcha whisked with milk of your choice and a touch of honey.', 200.00, 'uploads/menu_item_6a326c725e1b64.16596735_1781689458.png', 1, '2026-06-16 13:03:52', '2026-06-17 09:44:18'),
(7, 4, 'Butter Croissant', 'Flaky, buttery, and baked fresh in-house every morning.', 3.50, 'uploads/menu_item_6a33a2768ccd55.50753308_1781768822.png', 1, '2026-06-18 07:44:19', '2026-06-18 07:47:02'),
(8, 4, 'Double Chocolate Brownie', 'Fudgy chocolate brownie made with premium 70% dark cocoa and chocolate chips.', 4.00, 'uploads/menu_item_6a314af34dfa41.51983721_1781615347.png', 1, '2026-06-16 13:03:52', '2026-06-16 13:09:07'),
(9, 4, 'coffe', '', 9.99, 'uploads/menu_item_6a314ac5ec74c6.44357634_1781615301.png', 1, '2026-06-16 13:08:22', '2026-06-16 13:08:22');

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` int(11) NOT NULL,
  `menu_id` int(11) NOT NULL,
  `rating` tinyint(4) NOT NULL CHECK (`rating` >= 1 and `rating` <= 5),
  `comment` text DEFAULT NULL,
  `is_hidden` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`id`, `menu_id`, `rating`, `comment`, `is_hidden`, `created_at`) VALUES
(1, 1, 5, 'Perfect extraction! Very clean notes.', 0, '2026-06-16 13:03:52'),
(2, 2, 4, 'Very nice foam, milk was steamed perfectly.', 0, '2026-06-18 07:44:19'),
(3, 7, 5, 'Best croissant in the city, so flaky!', 0, '2026-06-18 07:44:19'),
(4, 3, 3, 'Tasted good, but a bit too hot.', 0, '2026-06-18 07:44:19'),
(5, 5, 4, '', 0, '2026-06-16 13:21:13'),
(6, 9, 3, 'very nice coffe', 0, '2026-06-17 09:47:55'),
(7, 9, 4, '', 0, '2026-06-17 11:12:50'),
(8, 8, 4, '', 0, '2026-06-17 11:12:58'),
(9, 4, 4, '', 0, '2026-06-17 11:13:03'),
(10, 5, 4, '', 0, '2026-06-17 11:13:11'),
(11, 9, 1, '', 0, '2026-06-17 11:13:32'),
(12, 8, 1, '', 0, '2026-06-17 11:13:38'),
(13, 4, 2, '', 0, '2026-06-17 11:13:44'),
(14, 8, 5, '', 0, '2026-06-17 12:58:24');

-- --------------------------------------------------------

--
-- Table structure for table `tables`
--

CREATE TABLE `tables` (
  `id` int(11) NOT NULL,
  `table_code` varchar(20) NOT NULL,
  `label` varchar(50) NOT NULL,
  `qr_url` varchar(255) DEFAULT NULL,
  `nfc_identifier` varchar(100) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tables`
--

INSERT INTO `tables` (`id`, `table_code`, `label`, `qr_url`, `nfc_identifier`, `is_active`, `created_at`) VALUES
(1, 'T01', 'Table 1 (Window Side)', 'qr/T01.svg', 'NFC_KEMEY_T01', 1, '2026-06-16 13:03:52'),
(2, 'T02', 'Table 2 (Indoor Center)', 'qr/T02.svg', 'NFC_KEMEY_T02', 1, '2026-06-16 13:03:52'),
(3, 'T03', 'Table 3 (Outdoor Patio)', 'qr/T03.svg', 'NFC_KEMEY_T03', 1, '2026-06-16 13:03:52'),
(4, 'T04', 'Table 4 (Bar Lounge)', 'qr/T04.svg', 'NFC_KEMEY_T04', 1, '2026-06-16 13:03:52'),
(5, 'to90', 'helen', NULL, NULL, 1, '2026-06-16 13:39:34');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `about_sections`
--
ALTER TABLE `about_sections`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD KEY `idx_username` (`username`),
  ADD KEY `idx_role` (`role`),
  ADD KEY `idx_status` (`status`);

--
-- Indexes for table `bill_requests`
--
ALTER TABLE `bill_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_table_id` (`table_id`),
  ADD KEY `idx_status` (`status`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_is_active` (`is_active`);

--
-- Indexes for table `company_information`
--
ALTER TABLE `company_information`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `hero_sections`
--
ALTER TABLE `hero_sections`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `menus`
--
ALTER TABLE `menus`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_category_id` (`category_id`),
  ADD KEY `idx_is_available` (`is_available`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_menu_id` (`menu_id`),
  ADD KEY `idx_is_hidden` (`is_hidden`);

--
-- Indexes for table `tables`
--
ALTER TABLE `tables`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `table_code` (`table_code`),
  ADD UNIQUE KEY `nfc_identifier` (`nfc_identifier`),
  ADD KEY `idx_table_code` (`table_code`),
  ADD KEY `idx_is_active` (`is_active`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `about_sections`
--
ALTER TABLE `about_sections`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `bill_requests`
--
ALTER TABLE `bill_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `company_information`
--
ALTER TABLE `company_information`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `hero_sections`
--
ALTER TABLE `hero_sections`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `menus`
--
ALTER TABLE `menus`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `tables`
--
ALTER TABLE `tables`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bill_requests`
--
ALTER TABLE `bill_requests`
  ADD CONSTRAINT `fk_bill_requests_table` FOREIGN KEY (`table_id`) REFERENCES `tables` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `menus`
--
ALTER TABLE `menus`
  ADD CONSTRAINT `fk_menus_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `fk_reviews_menu` FOREIGN KEY (`menu_id`) REFERENCES `menus` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
