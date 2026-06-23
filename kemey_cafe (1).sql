-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 23, 2026 at 03:32 PM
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
(3, 'rahel', 'rahel', NULL, 'waiter', 'active', '$2y$10$xkYubst2Jwn70usveQwZr.Psz3HBHQf50BUOJ45DGfkRg4MPuVCmW', '2026-06-18 09:19:52', '2026-06-18 09:29:19');

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` int(11) NOT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `admin_username` varchar(100) DEFAULT NULL,
  `action` varchar(50) NOT NULL,
  `module` varchar(100) NOT NULL,
  `entity_id` int(11) DEFAULT NULL,
  `entity_name` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `ip_address` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `admin_id`, `admin_username`, `action`, `module`, `entity_id`, `entity_name`, `description`, `ip_address`, `created_at`) VALUES
(1, 1, 'admin', 'LOGIN', 'Authentication', 1, 'admin', 'Admin logged into the system.', '127.0.0.1', '2026-06-23 11:27:14'),
(2, 1, 'admin', 'LOGOUT', 'Authentication', 1, 'admin', 'Admin logged out of the system.', '::1', '2026-06-23 11:28:19'),
(3, 3, 'rahel', 'LOGIN', 'Authentication', 3, 'rahel', 'Admin logged into the system.', '::1', '2026-06-23 11:34:06'),
(4, 3, 'rahel', 'LOGOUT', 'Authentication', 3, 'rahel', 'Admin logged out of the system.', '::1', '2026-06-23 11:46:26'),
(5, 1, 'admin', 'LOGIN', 'Authentication', 1, 'admin', 'Admin logged into the system.', '::1', '2026-06-23 11:46:28'),
(6, 1, 'admin', 'HIDE', 'ServiceFeedback', 6, NULL, 'Admin hid service feedback #6.', '::1', '2026-06-23 11:47:23'),
(7, 1, 'admin', 'SHOW', 'ServiceFeedback', 6, NULL, 'Admin unhid service feedback #6.', '::1', '2026-06-23 11:48:03'),
(8, 1, 'admin', 'COMPLETE', 'BillRequest', 9, NULL, 'Admin marked bill request #9 as completed.', '::1', '2026-06-23 12:06:52'),
(9, 1, 'admin', 'DELETE', 'ServiceFeedback', 6, NULL, 'Admin deleted service feedback #6.', '::1', '2026-06-23 12:31:27'),
(10, 1, 'admin', 'UPDATE', 'Menu', 20, 'Americano', 'Admin updated menu \"Americano\".', '::1', '2026-06-23 12:32:59'),
(11, 1, 'admin', 'LOGOUT', 'Authentication', 1, 'admin', 'Admin logged out of the system.', '::1', '2026-06-23 12:43:41'),
(12, 1, 'admin', 'LOGIN', 'Authentication', 1, 'admin', 'Admin logged into the system.', '::1', '2026-06-23 12:55:45'),
(13, 1, 'admin', 'LOGOUT', 'Authentication', 1, 'admin', 'Admin logged out of the system.', '::1', '2026-06-23 12:55:55'),
(14, 3, 'rahel', 'LOGIN', 'Authentication', 3, 'rahel', 'Admin logged into the system.', '::1', '2026-06-23 12:56:00'),
(15, 3, 'rahel', 'LOGOUT', 'Authentication', 3, 'rahel', 'Admin logged out of the system.', '::1', '2026-06-23 13:02:39'),
(16, 1, 'admin', 'LOGIN', 'Authentication', 1, 'admin', 'Admin logged into the system.', '::1', '2026-06-23 13:02:41'),
(17, 1, 'admin', 'LOGOUT', 'Authentication', 1, 'admin', 'Admin logged out of the system.', '::1', '2026-06-23 13:08:22'),
(18, 3, 'rahel', 'LOGIN', 'Authentication', 3, 'rahel', 'Admin logged into the system.', '::1', '2026-06-23 13:08:47'),
(19, 3, 'rahel', 'LOGOUT', 'Authentication', 3, 'rahel', 'Admin logged out of the system.', '::1', '2026-06-23 13:17:29'),
(20, 1, 'admin', 'LOGIN', 'Authentication', 1, 'admin', 'Admin logged into the system.', '::1', '2026-06-23 13:17:31'),
(21, 1, 'admin', 'HIDE', 'ServiceFeedback', 5, NULL, 'Admin hid service feedback #5.', '::1', '2026-06-23 13:23:53'),
(22, 1, 'admin', 'SHOW', 'ServiceFeedback', 5, NULL, 'Admin unhid service feedback #5.', '::1', '2026-06-23 13:23:54');

-- --------------------------------------------------------

--
-- Table structure for table `bill_requests`
--

CREATE TABLE `bill_requests` (
  `id` int(11) NOT NULL,
  `table_id` int(11) NOT NULL,
  `request_type` enum('bill_request','call_waiter') NOT NULL DEFAULT 'bill_request',
  `status` enum('pending','completed') DEFAULT 'pending',
  `requested_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `completed_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bill_requests`
--

INSERT INTO `bill_requests` (`id`, `table_id`, `request_type`, `status`, `requested_at`, `completed_at`) VALUES
(3, 2, 'bill_request', 'completed', '2026-06-18 11:37:46', '2026-06-18 11:49:36'),
(4, 2, 'bill_request', 'completed', '2026-06-18 11:52:57', '2026-06-18 11:53:19'),
(5, 2, 'bill_request', 'completed', '2026-06-18 11:53:38', '2026-06-18 11:53:44'),
(7, 2, 'bill_request', 'completed', '2026-06-18 13:37:55', '2026-06-19 12:31:36'),
(8, 3, 'bill_request', 'completed', '2026-06-19 12:08:15', '2026-06-22 11:53:48'),
(9, 3, 'call_waiter', 'completed', '2026-06-19 12:38:29', '2026-06-23 12:06:52'),
(10, 4, 'call_waiter', 'pending', '2026-06-19 12:54:11', NULL),
(12, 6, 'call_waiter', 'pending', '2026-06-21 05:01:55', NULL),
(13, 3, 'bill_request', 'pending', '2026-06-23 11:46:17', NULL);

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
(8, 'Milk', '', 1, '2026-06-22 08:12:21'),
(9, 'Coffee', '', 1, '2026-06-22 08:27:19'),
(10, 'Tea', '', 1, '2026-06-22 08:42:33'),
(11, 'Juice', '', 1, '2026-06-22 08:54:31'),
(12, 'Smoothies', '', 1, '2026-06-22 09:04:12'),
(13, 'hot drinks', '', 1, '2026-06-22 11:36:26'),
(14, 'soft drinks', '', 1, '2026-06-22 11:36:37'),
(15, 'vegetables', '', 1, '2026-06-22 11:36:47'),
(16, 'fruits', '', 1, '2026-06-22 11:36:54'),
(17, 'vegetables11', '', 1, '2026-06-22 11:37:26'),
(18, 'fruits22', '', 1, '2026-06-22 11:37:36'),
(19, 'hot drinks22', '', 1, '2026-06-22 11:37:45');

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
(3, 'kemey coffee', 'bsratwellerufael2024@gmail.com', '0963000598', 'https://toraaholding.com/', 'Commerial Bank of Ethiopia Addis Abeba', 'https://facebook.com/kemey', 'https://instagram.com/kemey', 'https://telegram.com/kemey', 'https://tiktok.com/bsrat', 'https://youtube.com/kemey', 'https://linkedin.com/kemey', '2026-06-16 17:36:38', '2026-06-22 12:08:37');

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
(1, 'More Than Just Coffee', 'Gather, relax, and enjoy expertly crafted drinks and delicious bites.', 'uploads/hero_6a3504167d1c72.98484166_1781859350.png', '2026-06-16 13:35:56', '2026-06-22 12:16:08'),
(2, 'Brewed to Inspire', 'Premium coffee, authentic flavors, and moments worth sharing.', 'uploads/hero_6a31517bb77264.09568353_1781617019.png', '2026-06-16 13:36:59', '2026-06-22 12:15:14');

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
(16, 8, 'Caramel Macchiato', 'Crafted with freshly brewed espresso, silky steamed milk, and a touch of vanilla, then finished with luxurious caramel drizzle. A delightful harmony of bold coffee flavor and creamy sweetness that keeps you coming back for more.', 220.00, 'uploads/menu_item_6a38ef1e15e372.12628396_1782116126.png', 1, '2026-06-22 08:15:26', '2026-06-22 08:15:26'),
(17, 8, 'Chocolate Macchiato', 'An irresistible blend of rich espresso, silky steamed milk, and smooth chocolate, finished with a delicate foam layer and a drizzle of chocolate goodness. The perfect balance of bold coffee flavor and decadent sweetness in every sip.', 220.00, 'uploads/menu_item_6a38f028a90095.10495931_1782116392.png', 1, '2026-06-22 08:19:52', '2026-06-22 08:19:52'),
(18, 8, 'Fasting Latte', 'Crafted for fasting-friendly enjoyment, this smooth latte combines freshly brewed espresso with creamy plant-based milk, delivering a rich coffee flavor and velvety texture without dairy. A comforting and satisfying choice for any time of the day.', 300.00, 'uploads/menu_item_6a38f100d19901.28711088_1782116608.png', 1, '2026-06-22 08:23:28', '2026-06-22 08:23:28'),
(19, 8, 'Hot Milk', 'Warm, creamy, and comforting, our Hot Milk is carefully steamed to a smooth, velvety texture, making it a perfect choice for a soothing and relaxing drink at any time of the day.', 200.00, 'uploads/menu_item_6a38f1be744385.38205856_1782116798.png', 1, '2026-06-22 08:26:38', '2026-06-22 08:26:38'),
(20, 9, 'Americano', 'Made with freshly pulled espresso and hot water, the Americano delivers a smooth, rich coffee experience with bold flavor and a clean finish. Perfect for those who enjoy the depth of espresso in a lighter, longer cup.', 145.00, 'uploads/menu_item_6a38f2971d49e1.84617586_1782117015.png', 1, '2026-06-22 08:30:15', '2026-06-23 12:32:59'),
(21, 9, 'Family Coffee', 'A generous sharing pot of freshly brewed coffee, crafted to bring people together. Smooth, aromatic, and well-balanced, our Family Coffee is perfect for group moments, conversations, and shared enjoyment.', 1500.00, 'uploads/menu_item_6a38f3379dcfc3.28442392_1782117175.png', 1, '2026-06-22 08:32:55', '2026-06-22 08:32:55'),
(22, 9, 'Traditional Coffee', 'Prepared the authentic way, our Traditional Coffee is brewed from carefully roasted beans to deliver a deep, bold aroma and rich, earthy flavor. Served in a classic style, it reflects the true coffee culture and timeless ritual of sharing a strong, memorable cup.', 100.00, 'uploads/menu_item_6a38f4cf716724.30024363_1782117583.webp', 1, '2026-06-22 08:39:43', '2026-06-22 08:39:43'),
(23, 10, 'Blon Tea', 'A smooth and refreshing tea blend crafted with carefully selected leaves, offering a light aroma and naturally balanced flavor. Perfect for relaxation and a gentle, soothing tea experience any time of the day.', 139.99, 'uploads/menu_item_6a38f6da19e786.68013114_1782118106.jpg', 1, '2026-06-22 08:48:26', '2026-06-22 08:48:26'),
(24, 10, 'Special Tea', 'A signature blend of carefully selected tea leaves infused with aromatic spices and herbs, creating a rich, flavorful, and comforting cup. Perfectly balanced to deliver a unique taste experience that feels both refreshing and soothing.', 300.00, 'uploads/menu_item_6a38f7b8e6e515.54204317_1782118328.webp', 1, '2026-06-22 08:52:09', '2026-06-22 08:52:36'),
(25, 11, 'Mango Juice', 'Freshly prepared and naturally refreshing, our Juice is made from carefully selected fruits to deliver a vibrant, sweet, and nourishing taste. A perfect way to stay cool, energized, and revitalized at any time of the day.', 400.00, 'uploads/menu_item_6a38fa3c12a687.22588293_1782118972.png', 1, '2026-06-22 09:02:52', '2026-06-22 09:02:52'),
(26, 12, 'Yoghurt', 'Smooth, creamy, and naturally refreshing, our Yoghurt is prepared to deliver a rich and wholesome taste with a light tanginess. Perfect as a refreshing drink or a healthy complement to your meal.', 480.00, 'uploads/menu_item_6a38fb2109aff4.64395778_1782119201.png', 1, '2026-06-22 09:06:41', '2026-06-22 09:06:41');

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
(18, 20, 4, '', 0, '2026-06-22 09:42:49'),
(19, 22, 5, 'nice traditional coffee', 0, '2026-06-22 11:45:55'),
(20, 22, 1, '', 0, '2026-06-22 12:59:17'),
(21, 22, 5, '', 0, '2026-06-22 12:59:31'),
(22, 22, 5, '', 0, '2026-06-22 12:59:37'),
(23, 21, 4, '', 0, '2026-06-22 13:20:23'),
(24, 20, 4, '', 0, '2026-06-22 13:21:22'),
(25, 17, 3, 'good chocolate', 0, '2026-06-23 06:18:19');

-- --------------------------------------------------------

--
-- Table structure for table `service_feedbacks`
--

CREATE TABLE `service_feedbacks` (
  `id` int(11) NOT NULL,
  `table_id` int(11) DEFAULT NULL,
  `customer_name` varchar(255) DEFAULT NULL,
  `rating` tinyint(4) NOT NULL,
  `comment` text DEFAULT NULL,
  `status` enum('visible','hidden') DEFAULT 'visible',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `service_feedbacks`
--

INSERT INTO `service_feedbacks` (`id`, `table_id`, `customer_name`, `rating`, `comment`, `status`, `created_at`, `updated_at`) VALUES
(4, 3, 'Haben', 5, 'Excellent coffee and a very welcoming atmosphere. The staff were friendly and the service was fast. I will definitely visit again.', 'visible', '2026-06-23 07:49:11', '2026-06-23 07:49:11'),
(5, 3, 'Jhon', 4, 'The café is clean, comfortable, and perfect for meetings. The coffee quality exceeded my expectations', 'visible', '2026-06-23 07:49:51', '2026-06-23 13:23:54');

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
(5, 'to90', 'helen', NULL, NULL, 1, '2026-06-16 13:39:34'),
(6, 'T10', 'In Door(Merhawit)', NULL, NULL, 1, '2026-06-19 13:07:29');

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
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `service_feedbacks`
--
ALTER TABLE `service_feedbacks`
  ADD PRIMARY KEY (`id`);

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
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `bill_requests`
--
ALTER TABLE `bill_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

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
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `service_feedbacks`
--
ALTER TABLE `service_feedbacks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `tables`
--
ALTER TABLE `tables`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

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
