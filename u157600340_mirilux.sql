-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 06, 2026 at 06:11 AM
-- Server version: 11.8.9-MariaDB-log
-- PHP Version: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `u157600340_mirilux`
--

-- --------------------------------------------------------

--
-- Table structure for table `coupons`
--

CREATE TABLE `coupons` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `discount_percentage` varchar(100) DEFAULT NULL,
  `coupon_code` varchar(100) DEFAULT NULL COMMENT 'it will apply global price discount',
  `category` varchar(191) NOT NULL,
  `expires_at` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `enquiries`
--

CREATE TABLE `enquiries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `email` varchar(191) NOT NULL,
  `phone_no` varchar(15) DEFAULT NULL,
  `message` varchar(500) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `enquiries`
--

INSERT INTO `enquiries` (`id`, `full_name`, `email`, `phone_no`, `message`, `created_at`, `updated_at`) VALUES
(70, 'Sajid Ali', 'sajid@gmail.com', '7065221377', 'Hello world', '2026-02-11 05:19:24', '2026-02-11 05:19:24'),
(71, 'Sajid Ali', 'sajid@gmail.com', '7065221344', 'hey bro, how are you ??', '2026-02-11 05:20:08', '2026-02-11 05:20:08'),
(72, 'Krishan', 'krishan@gmail.com', '7065221377', 'S, or s, is the nineteenth letter of the Latin alphabet, used in the English alphabet, the alphabets of other western European languages and other latin alphabets worldwide.', '2026-02-11 15:11:17', '2026-02-11 15:11:17'),
(73, 'Rahul Kumar', 'rahul@gmail.com', '7065221344', 'hey, i need some help', '2026-02-12 05:56:36', '2026-02-12 05:56:36'),
(74, 'Krishan', 'krishan@gmail.com', '7065221377', 'Hello bro message, me', '2026-02-14 13:02:22', '2026-02-14 13:02:22'),
(75, 'Aman', 'Krishan@gmail.com', '7065221344', 'Hey, How are you ??', '2026-02-14 13:03:26', '2026-02-14 13:03:26');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_number` varchar(50) NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL COMMENT 'who placed the order',
  `product_amount` decimal(10,2) NOT NULL COMMENT 'GST inclusive product total [new/subtotal price]',
  `shipping_amount` decimal(10,2) DEFAULT 0.00 COMMENT 'delivery charges amount',
  `discount_amount` decimal(10,2) DEFAULT NULL,
  `coupon_amount` decimal(10,2) DEFAULT 0.00 COMMENT 'apply to all orderItems,  if one item return, then coupon_item_amt = coupon_amount/total_items',
  `coupon_percentage` varchar(100) DEFAULT NULL,
  `total_amount` decimal(10,2) NOT NULL COMMENT 'product_amount+shipping_amount-(coupon_discount_amount)',
  `order_token` varchar(255) DEFAULT NULL,
  `order_date` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `order_number`, `user_id`, `product_amount`, `shipping_amount`, `discount_amount`, `coupon_amount`, `coupon_percentage`, `total_amount`, `order_token`, `order_date`, `created_at`, `updated_at`) VALUES
(65, 'OD-SAJI-65', 49, 2097.00, 0.00, 990.00, 0.00, '0', 2097.00, '37ffcc884965d486571d4a75a73fddff', '2026-01-20 15:11:50', '2026-01-20 15:11:50', '2026-01-20 15:11:50'),
(67, 'OD-AMAN-67', 51, 1000.00, 0.00, 500.00, 0.00, '0', 1000.00, 'e20bfd53272b123f678b2b74b0d43cfb', '2026-01-20 15:26:32', '2026-01-20 15:26:33', '2026-01-20 15:26:33'),
(69, 'OD-AMAN-69', 52, 950.00, 0.00, 520.00, 0.00, '0', 950.00, 'c6f1cc915f51633be3fce9f139b3df94', '2026-01-20 21:17:53', '2026-01-20 15:47:55', '2026-01-20 15:47:55'),
(70, 'OD-SAJI-70', 49, 2097.00, 0.00, 990.00, 0.00, '0', 2097.00, '67d06a4da7f25044f54e4c2353316d5b', '2026-01-21 09:13:16', '2026-01-21 03:43:16', '2026-01-21 03:43:16'),
(71, 'OD-SAJI-71', 49, 960.00, 0.00, 430.00, 0.00, '0', 960.00, 'cbe6205f0dd1d8d3ea0dbf0ed12636d5', '2026-01-21 11:57:25', '2026-01-21 06:27:26', '2026-01-21 06:27:26'),
(72, 'OD-SAJI-72', 49, 450.00, 0.00, 270.00, 0.00, '0', 450.00, 'fee9cf7981299304d732c524b44cc2d4', '2026-01-21 12:01:39', '2026-01-21 06:31:40', '2026-01-21 06:31:40'),
(73, 'OD-SAJI-73', 49, 0.00, 0.00, 0.00, 0.00, '0', 0.00, '6afc93bb595ffdf90748c50d67f56fbf', '2026-01-21 12:02:20', '2026-01-21 06:32:20', '2026-01-21 06:32:20'),
(74, 'OD-SAJI-74', 49, 0.00, 0.00, 0.00, 0.00, '0', 0.00, 'd7e43b2e210ed8df181deb37f13e7788', '2026-01-21 12:02:21', '2026-01-21 06:32:22', '2026-01-21 06:32:22'),
(75, 'OD-SAJI-75', 49, 0.00, 0.00, 0.00, 0.00, '0', 0.00, '2f90e1208a2bffad00a4f8c1fa640d3e', '2026-01-21 12:02:22', '2026-01-21 06:32:22', '2026-01-21 06:32:22'),
(76, 'OD-SAJI-76', 49, 0.00, 0.00, 0.00, 0.00, '0', 0.00, '954ecfc9697918e9a45d767f2240ca16', '2026-01-21 12:02:22', '2026-01-21 06:32:23', '2026-01-21 06:32:23'),
(77, 'OD-SAJI-77', 49, 0.00, 0.00, 0.00, 0.00, '0', 0.00, 'ababde30e1539d54baac176f39970443', '2026-01-21 12:02:23', '2026-01-21 06:32:23', '2026-01-21 06:32:23'),
(78, 'OD-SAJI-78', 49, 0.00, 0.00, 0.00, 0.00, '0', 0.00, '2aa3c28f175a8dd752f2cec1dd28f8db', '2026-01-21 12:02:23', '2026-01-21 06:32:24', '2026-01-21 06:32:24'),
(79, 'OD-SAJI-79', 49, 0.00, 0.00, 0.00, 0.00, '0', 0.00, 'abbabab4e824f3c4ffbdab1fc99a58aa', '2026-01-21 12:02:23', '2026-01-21 06:32:24', '2026-01-21 06:32:24'),
(80, 'OD-SAJI-80', 49, 0.00, 0.00, 0.00, 0.00, '0', 0.00, 'cf57b41e902bc983baa87b5e6cccd376', '2026-01-21 12:02:23', '2026-01-21 06:32:24', '2026-01-21 06:32:24'),
(81, 'OD-SAJI-81', 49, 420.00, 0.00, 170.00, 0.00, '0', 420.00, '6795818e261534448a2d86eacf94bd94', '2026-01-21 12:28:11', '2026-01-21 06:58:11', '2026-01-21 06:58:11'),
(82, 'OD-SAJI-82', 49, 450.00, 0.00, 270.00, 0.00, '0', 450.00, 'd720949de9c89d17556f38ee34b98865', '2026-01-21 12:35:30', '2026-01-21 07:05:31', '2026-01-21 07:05:31'),
(83, 'OD-SAJI-83', 49, 949.00, 0.00, 470.00, 0.00, '0', 949.00, '706c1aa612f8bb89a77b0ed026319e82', '2026-01-21 13:47:43', '2026-01-21 08:17:44', '2026-01-21 08:17:44'),
(84, 'OD-SAJI-84', 49, 0.00, 0.00, 0.00, 0.00, '0', 0.00, '5c6757e1183bdf4019d5d52f05a236a7', '2026-01-21 13:47:49', '2026-01-21 08:17:50', '2026-01-21 08:17:50'),
(85, 'OD-SAJI-85', 49, 0.00, 0.00, 0.00, 0.00, '0', 0.00, '22a72f7fc1f89a32049c33ba39245a06', '2026-01-21 13:48:27', '2026-01-21 08:18:28', '2026-01-21 08:18:28'),
(86, 'OD-SAJI-86', 49, 0.00, 0.00, 0.00, 0.00, '0', 0.00, 'b28846b63b9313696f8a48fe1c9b6293', '2026-01-21 13:48:30', '2026-01-21 08:18:30', '2026-01-21 08:18:30'),
(87, 'OD-SAJI-87', 49, 0.00, 0.00, 0.00, 0.00, '0', 0.00, '2d32e5e9882ec1db0dce9bd74dd3106d', '2026-01-21 13:48:32', '2026-01-21 08:18:32', '2026-01-21 08:18:32'),
(88, 'OD-SAJI-88', 49, 0.00, 0.00, 0.00, 0.00, '0', 0.00, 'bee832bab59307f3d12c503044ff4290', '2026-01-21 13:48:34', '2026-01-21 08:18:35', '2026-01-21 08:18:35'),
(89, 'OD-SAJI-89', 49, 0.00, 0.00, 0.00, 0.00, '0', 0.00, 'b6f94820ea6fe8265e1fe686ed79d32c', '2026-01-21 13:48:35', '2026-01-21 08:18:36', '2026-01-21 08:18:36'),
(90, 'OD-SAJI-90', 49, 0.00, 0.00, 0.00, 0.00, '0', 0.00, '20bd3c2a3bbf290378b6bbf7df8617f6', '2026-01-21 13:48:36', '2026-01-21 08:18:36', '2026-01-21 08:18:36'),
(91, 'OD-SAJI-91', 49, 0.00, 0.00, 0.00, 0.00, '0', 0.00, 'fd2212ba3d06ed15656995fcfc54480a', '2026-01-21 13:48:36', '2026-01-21 08:18:37', '2026-01-21 08:18:37'),
(92, 'OD-SAJI-92', 49, 0.00, 0.00, 0.00, 0.00, '0', 0.00, 'e27acde2a71f4b5e58d8c647e87f26d9', '2026-01-21 13:48:37', '2026-01-21 08:18:38', '2026-01-21 08:18:38'),
(93, 'OD-SAJI-93', 49, 0.00, 0.00, 0.00, 0.00, '0', 0.00, '1562b5e50307e42f4bd18daa7feff41b', '2026-01-21 13:48:38', '2026-01-21 08:18:38', '2026-01-21 08:18:38'),
(94, 'OD-SAJI-94', 49, 0.00, 0.00, 0.00, 0.00, '0', 0.00, 'df9552ef88da1f9a734a6a5bcb4bc9ea', '2026-01-21 13:48:39', '2026-01-21 08:18:39', '2026-01-21 08:18:39'),
(95, 'OD-SAJI-95', 49, 1279.00, 0.00, 540.00, 0.00, '0', 1279.00, '190169efa49fd35cc52a634cee803d34', '2026-01-21 13:49:17', '2026-01-21 08:19:18', '2026-01-21 08:19:18'),
(96, 'OD-SAJI-96', 49, 5354.00, 0.00, 2280.00, 0.00, '0', 5354.00, '026bf65bd75c191dc2fac91d5aaa619b', '2026-01-21 13:50:06', '2026-01-21 08:20:06', '2026-01-21 08:20:07'),
(97, 'OD-SAJI-97', 49, 779.00, 0.00, 290.00, 0.00, '0', 779.00, 'dac975c82959291d9e08b19f2473b29a', '2026-01-24 15:28:58', '2026-01-24 15:28:58', '2026-01-24 15:28:59'),
(98, 'OD-SAJI-98', 49, 1249.00, 0.00, 620.00, 0.00, '0', 1249.00, 'f7a9226c014a521aea77088ede49e7b7', '2026-01-24 15:31:24', '2026-01-24 15:31:24', '2026-01-24 15:31:25'),
(99, 'OD-SAJI-99', 49, 648.00, 0.00, 260.00, 0.00, '0', 648.00, '3384326dc31ded0e0f0904a8f341af9c', '2026-01-26 09:52:08', '2026-01-26 04:22:08', '2026-01-26 04:22:08'),
(100, 'OD-SAJI-100', 49, 999.00, 0.00, 450.00, 0.00, '0', 999.00, '47a98b4a3e623426de6bb9027cd4d9dd', '2026-01-26 09:52:56', '2026-01-26 04:22:56', '2026-01-26 04:22:56'),
(101, 'OD-SAJI-101', 49, 450.00, 0.00, 270.00, 0.00, '0', 450.00, '2af1cd5d7e3500e81c04613d449c771a', '2026-01-26 06:05:51', '2026-01-26 06:05:51', '2026-01-26 06:05:51'),
(102, 'OD-SAJI-102', 49, 450.00, 0.00, 270.00, 0.00, '0', 450.00, 'b47337421aad654833ef36098f34b8cd', '2026-01-26 06:05:54', '2026-01-26 06:05:54', '2026-01-26 06:05:54'),
(103, 'OD-SAJI-103', 49, 450.00, 0.00, 270.00, 0.00, '0', 450.00, '75896cac077f2af96829589d435d9608', '2026-01-30 10:46:33', '2026-01-30 05:16:33', '2026-01-30 05:16:34'),
(104, 'OD-SAJI104', 49, 450.00, 0.00, 270.00, 0.00, '0', 450.00, 'd87134860ef34710f7ce82768deed26f', '2026-01-30 12:34:40', '2026-01-30 07:04:41', '2026-01-30 07:04:41'),
(105, 'OD-SAJI105', 49, 898.00, 0.00, 350.00, 0.00, '0', 898.00, '153da18687b27be8ac1ac14ba4fd0a7a', '2026-01-30 12:35:27', '2026-01-30 07:05:27', '2026-01-30 07:05:28'),
(106, 'OD-SAJI106', 49, 299.00, 0.00, 100.00, 0.00, '0', 299.00, '0d9f311619b15c5c9689f96790fcf49c', '2026-01-30 13:19:29', '2026-01-30 07:49:30', '2026-01-30 07:49:30'),
(107, 'OD-KRIS107', 53, 450.00, 0.00, 270.00, 0.00, '0', 450.00, '3c1aed56599f9558f6567d11614ba017', '2026-01-30 14:56:54', '2026-01-30 09:26:55', '2026-01-30 09:26:56'),
(108, 'OD-KRIS108', 54, 450.00, 0.00, 270.00, 0.00, '0', 450.00, 'd17c025a0f1aa1140bf3e0fc53f68b0f', '2026-01-30 15:09:16', '2026-01-30 09:39:17', '2026-01-30 09:39:17'),
(109, 'OD-KRIS109', 55, 450.00, 0.00, 270.00, 0.00, '0', 450.00, '274653a3a61921f0e05f930cec94cb7e', '2026-01-30 15:12:02', '2026-01-30 09:42:03', '2026-01-30 09:42:03'),
(110, 'OD-SALM110', 57, 450.00, 0.00, 270.00, 0.00, '0', 450.00, '36194b1abad59038204fda24bef20b1d', '2026-01-30 14:38:06', '2026-01-30 14:38:07', '2026-01-30 14:38:07'),
(111, 'OD-SAJI111', 58, 450.00, 0.00, 270.00, 0.00, '0', 450.00, '7131941523c56f34a9b3b21aabd364ef', '2026-01-30 16:08:23', '2026-01-30 16:08:24', '2026-01-30 16:08:24'),
(112, 'OD-AMAN112', 56, 1350.00, 0.00, 810.00, 0.00, '0', 1350.00, '5faaf19606389e56781f6abd069dc912', '2026-02-01 11:07:47', '2026-02-01 05:37:47', '2026-02-01 05:37:47'),
(113, 'OD-AMAN113', 56, 450.00, 0.00, 270.00, 0.00, '0', 450.00, '11b7eedaa902dfdcf21a3b619d7380dd', '2026-02-01 11:42:30', '2026-02-01 06:12:30', '2026-02-01 06:12:30'),
(115, 'OD-AMAN115', 56, 450.00, 0.00, 270.00, 0.00, '0', 450.00, 'cba70c6d2d90c8faf0ff38f0877e8ad1', '2026-02-01 18:52:48', '2026-02-01 13:22:49', '2026-02-01 13:22:49'),
(116, 'OD-AMAN116', 56, 450.00, 0.00, 270.00, 0.00, '0', 450.00, 'e5f63ee27697ce9283afeb2f1250ad9e', '2026-02-01 18:55:22', '2026-02-01 13:25:23', '2026-02-01 13:25:23'),
(117, 'OD-AMAN117', 56, 0.00, 0.00, 0.00, 0.00, '0', 0.00, 'db49cef6404e1d3d2cb870895ea28749', '2026-02-01 19:00:55', '2026-02-01 13:30:56', '2026-02-01 13:30:56'),
(118, 'OD-AMAN118', 56, 0.00, 0.00, 0.00, 0.00, '0', 0.00, 'dd349088e7198b3b455c1ac8da51931f', '2026-02-01 19:01:01', '2026-02-01 13:31:01', '2026-02-01 13:31:01'),
(119, 'OD-SAJI119', 59, 450.00, 0.00, 270.00, 0.00, '0', 450.00, '70070e7f353addbc78be578ce5a200e3', '2026-02-01 19:24:00', '2026-02-01 13:54:01', '2026-02-01 13:54:01'),
(120, 'OD-SAJI120', 60, 900.00, 0.00, 540.00, 0.00, '0', 900.00, 'fa07b02e1a4039d7b05cefe10926df81', '2026-02-01 14:27:16', '2026-02-01 14:27:17', '2026-02-01 14:27:17'),
(121, 'OD-KRIS121', 61, 450.00, 0.00, 270.00, 0.00, '0', 450.00, 'd41e8a2718fc7ff309dafaf02e3fb215', '2026-02-01 14:31:45', '2026-02-01 14:31:46', '2026-02-01 14:31:47'),
(125, 'OD-SAJI125', 65, 12600.00, 0.00, 7560.00, 0.00, '0', 12600.00, '8217d710df5119df1b9279c7a7b20a46', '2026-02-01 17:26:25', '2026-02-01 17:26:26', '2026-02-01 17:26:26'),
(127, 'OD-MIRI127', 67, 450.00, 0.00, 270.00, 0.00, '0', 450.00, '65f92e557a41d3978d20b8eb7d621514', '2026-02-10 22:53:40', '2026-02-10 17:23:40', '2026-02-10 17:23:40'),
(128, 'OD-SAJI128', 69, 450.00, 0.00, 270.00, 0.00, '0', 450.00, '2108c9aaebef594e5c9f85ba031d75c1', '2026-02-11 06:30:38', '2026-02-11 06:30:38', '2026-02-11 06:30:39'),
(129, 'OD-MIRI129', 67, 450.00, 0.00, 270.00, 0.00, '0', 450.00, 'c5d42a9ab0848a8fdfb6c9b7a493cb15', '2026-02-11 20:04:47', '2026-02-11 14:34:47', '2026-02-11 14:34:47'),
(130, 'OD-MIRI130', 67, 450.00, 0.00, 270.00, 0.00, '0', 450.00, '2c6e6b65f66d0ff67d4b975ea20d80ab', '2026-02-11 20:08:50', '2026-02-11 14:38:50', '2026-02-11 14:38:50'),
(131, 'OD-MIRI131', 67, 450.00, 0.00, 270.00, 0.00, '0', 450.00, '5203372a42ab500e519ab970eaa9f7a1', '2026-02-13 09:27:50', '2026-02-13 03:57:49', '2026-02-13 03:57:49'),
(132, 'OD-MIRI132', 67, 0.00, 0.00, 0.00, 0.00, '0', 0.00, 'b22ed5ed36d94671e3c9a673cb8ffe7a', '2026-02-13 09:32:45', '2026-02-13 04:02:44', '2026-02-13 04:02:44'),
(133, 'OD-MIRI133', 67, 450.00, 0.00, 270.00, 0.00, '0', 450.00, '202a384efce5f6a3a290155cad324a23', '2026-02-13 09:34:57', '2026-02-13 04:04:56', '2026-02-13 04:04:56'),
(134, 'OD-MIRI134', 67, 450.00, 0.00, 270.00, 0.00, '0', 450.00, '62382252da37ffbef80f55dacfd9a5b2', '2026-02-13 09:36:22', '2026-02-13 04:06:22', '2026-02-13 04:06:22'),
(135, 'OD-MIRI135', 67, 450.00, 0.00, 270.00, 0.00, '0', 450.00, 'a45ab4a8f4a7d58eb50d9d2564bf9310', '2026-02-13 10:01:28', '2026-02-13 04:31:27', '2026-02-13 04:31:27'),
(136, 'OD-MIRI136', 67, 450.00, 0.00, 270.00, 0.00, '0', 450.00, '78f9586e6cf2b9d039d4289e8b0804fd', '2026-02-13 10:03:25', '2026-02-13 04:33:24', '2026-02-13 04:33:24'),
(137, 'OD-MIRI137', 67, 450.00, 0.00, 270.00, 0.00, '0', 450.00, '69196c03c502f19aa0c8d1c9a2abcf9a', '2026-02-13 10:05:20', '2026-02-13 04:35:19', '2026-02-13 04:35:19'),
(138, 'OD-MIRI138', 67, 450.00, 0.00, 270.00, 0.00, '0', 450.00, 'c0e585734f7f28f7fbb66117963dd83f', '2026-02-13 10:07:15', '2026-02-13 04:37:14', '2026-02-13 04:37:14'),
(139, 'OD-MIRI139', 67, 450.00, 0.00, 270.00, 0.00, '0', 450.00, 'd95e7aea3592c6935df1e346cdbe2327', '2026-02-13 10:11:37', '2026-02-13 04:41:36', '2026-02-13 04:41:36'),
(140, 'OD-MIRI140', 67, 450.00, 0.00, 270.00, 0.00, '0', 450.00, 'cdd576f6a92044018fb968798d2e7d6e', '2026-02-13 10:15:33', '2026-02-13 04:45:32', '2026-02-13 04:45:33'),
(141, 'OD-MIRI141', 67, 450.00, 0.00, 270.00, 0.00, '0', 450.00, '00636cc7ee812347e66a48efc2616b12', '2026-02-14 13:04:13', '2026-02-14 13:04:14', '2026-02-14 13:04:14'),
(142, 'OD-KRIS142', 70, 499.00, 0.00, 200.00, 0.00, '0', 499.00, 'b59ad49faa15035c2e978b3b83427b59', '2026-04-05 14:39:41', '2026-04-05 14:39:42', '2026-04-05 14:39:42');

-- --------------------------------------------------------

--
-- Table structure for table `order_addresses`
--

CREATE TABLE `order_addresses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `phone_no` varchar(20) NOT NULL,
  `email` varchar(191) DEFAULT NULL,
  `address_line` varchar(255) DEFAULT NULL,
  `state` varchar(100) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `pincode` varchar(6) NOT NULL,
  `country` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_addresses`
--

INSERT INTO `order_addresses` (`id`, `order_id`, `full_name`, `phone_no`, `email`, `address_line`, `state`, `city`, `pincode`, `country`, `created_at`, `updated_at`) VALUES
(46, 65, 'Krishan', '1271982712', 'krishan@gmail.com', 'House No. 702, Gali No. 11', 'Delhi', 'Dwarka', '11002', 'India', '2026-01-20 15:11:51', '2026-01-20 15:11:51'),
(48, 67, 'Aman', '8527637845', 'sajid.rapidexworldwide@gmail.com', 'House No. 702, Gali No. 11', 'Delhi', 'West Delhi', '110058', 'India', '2026-01-20 15:26:34', '2026-01-20 15:26:34'),
(49, 69, 'Aman', '7126454545', 'aman@gmail.com', 'Flat No. 702, Gali No. 11', 'Delhi', 'Central Delhi', '110011', 'India', '2026-01-20 15:47:56', '2026-01-20 15:47:56'),
(50, 70, 'Krishan', '1271982712', 'krishan@gmail.com', 'House No. 702, Gali No. 11', 'Delhi', 'Dwarka', '11002', 'India', '2026-01-21 03:43:17', '2026-01-21 03:43:17'),
(51, 71, 'Sajid Ali', '7065221377', 'sajid.phpmaster@gmail.com', 'House No. 702, Gali No. 11', 'Delhi', 'Dwarka', '110011', 'India', '2026-01-21 06:27:26', '2026-01-21 06:27:26'),
(52, 72, 'Sajid Ali', '7065221377', 'sajid.phpmaster@gmail.com', 'House No. 702, Gali No. 11', 'Delhi', 'Dwarka', '110011', 'India', '2026-01-21 06:31:40', '2026-01-21 06:31:40'),
(53, 81, 'Krishan', '7065221377', 'sajid.phpmaster@gmail.com', 'House No. 702, Gali No. 11', 'Delhi', 'Dwarka', '110011', 'India', '2026-01-21 06:58:12', '2026-01-21 06:58:12'),
(54, 82, 'Krishan', '7065221377', 'sajid.phpmaster@gmail.com', 'House No. 702, Gali No. 11', 'Delhi', 'Dwarka', '110011', 'India', '2026-01-21 07:05:31', '2026-01-21 07:05:31'),
(55, 83, 'Krishan', '7065221377', 'sajid.phpmaster@gmail.com', 'House No. 702, Gali No. 11', 'Delhi', 'Dwarka', '110011', 'India', '2026-01-21 08:17:44', '2026-01-21 08:17:44'),
(56, 95, 'Sajid Ali', '7065221377', 'sajid.phpmaster@gmail.com', 'House No. 702, Gali No. 11', 'Delhi', 'Dwarka', '110011', 'India', '2026-01-21 08:19:18', '2026-01-21 08:19:18'),
(57, 96, 'Sajid Ali', '7065221377', 'sajid.phpmaster@gmail.com', 'House No. 702, Gali No. 11', 'Delhi', 'Dwarka', '110011', 'India', '2026-01-21 08:20:07', '2026-01-21 08:20:07'),
(58, 97, 'Krishan', '7065221377', 'sajid.phpmaster@gmail.com', 'House No. 702, Gali No. 11', 'Delhi', 'Dwarka', '110011', 'India', '2026-01-24 15:28:59', '2026-01-24 15:28:59'),
(59, 98, 'Krishan', '7065221377', 'sajid.phpmaster@gmail.com', 'House No. 702, Gali No. 11', 'Delhi', 'Dwarka', '110011', 'India', '2026-01-24 15:31:26', '2026-01-24 15:31:26'),
(60, 99, 'Krishan', '7065221377', 'sajid.phpmaster@gmail.com', 'House No. 702, Gali No. 11', 'Delhi', 'Dwarka', '110011', 'India', '2026-01-26 04:22:08', '2026-01-26 04:22:08'),
(61, 100, 'Krishan', '7065221377', 'sajid.phpmaster@gmail.com', 'House No. 702, Gali No. 11', 'Delhi', 'Dwarka', '110011', 'India', '2026-01-26 04:22:56', '2026-01-26 04:22:56'),
(62, 101, 'Krishan', '7065221377', 'UPSTOSALMAN@GMAIL.COM', 'House No. 702, Gali No. 11', 'Delhi', 'Dwarka', '110011', 'India', '2026-01-26 06:05:52', '2026-01-26 06:05:52'),
(63, 102, 'Krishan', '7065221377', 'UPSTOSALMAN@GMAIL.COM', 'House No. 702, Gali No. 11', 'Delhi', 'Dwarka', '110011', 'India', '2026-01-26 06:05:55', '2026-01-26 06:05:55'),
(64, 103, 'Sajid Ali', '7065221377', 'sajid.phpmaster@gmail.com', 'House No. 702, Gali No. 11', 'Delh', 'South West Delhi', '110037', 'India', '2026-01-30 05:16:34', '2026-01-30 05:16:34'),
(65, 104, 'Sajid Ali', '6205881326', 'sajid.phpmaster@gmail.com', 'House No. 702, Gali No. 11', 'Delh', 'South West Delhi', '110037', 'India', '2026-01-30 07:04:42', '2026-01-30 07:04:42'),
(66, 105, 'Sajid Ali', '6205881326', 'sajid.phpmaster@gmail.com', 'House No. 702, Gali No. 11', 'Delh', 'South West Delhi', '110037', 'India', '2026-01-30 07:05:28', '2026-01-30 07:05:28'),
(67, 106, 'Sajid Ali', '6205881326', 'sajid.phpmaster@gmail.com', 'House No. 702, Gali No. 11', 'Delh', 'South West Delhi', '110037', 'India', '2026-01-30 07:49:30', '2026-01-30 07:49:30'),
(68, 107, 'Krishan', '6205881326', 'sajid.globalheight@gmail.com', 'House No. 702, Gali No. 11', 'Delhi', 'North West Delhi', '110056', 'India', '2026-01-30 09:26:56', '2026-01-30 09:26:56'),
(69, 108, 'Krishan', '7054646546', 'krishan@gmail.com', 'House No. 702, Gali No .11', 'Delhi', 'Central Delhi', '110011', 'India', '2026-01-30 09:39:18', '2026-01-30 09:39:18'),
(70, 109, 'Krishan', '6205881322', 'sajid.globalheight1@gmail.com', 'House No. 702, Gali No. 11', 'Delhi', 'North West Delhi', '110056', 'India', '2026-01-30 09:42:03', '2026-01-30 09:42:03'),
(71, 110, 'Salman ', '7078240271', 'CEO.sharpedge@gmail.com', 'Salman', 'Uttar Pradesh', 'Aligarh', '202001', 'India', '2026-01-30 14:38:08', '2026-01-30 14:38:08'),
(72, 111, 'Sajid', '4065221377', 'krishan@gmai.com', 'House No. 702, Gali No. 11, Near Fun Food Village', 'Delhi', 'South West Delhi', '110037', 'India', '2026-01-30 16:08:25', '2026-01-30 16:08:25'),
(73, 112, 'Aman', '7546464455', 'aman1@gmail.com', 'House No. 702, Gali NO. 11', 'Delhi', 'Central Delhi', '110055', 'India', '2026-02-01 05:37:47', '2026-02-01 05:37:47'),
(74, 113, 'Aman', '7546464455', 'aman1@gmail.com', 'House No. 702, Gali NO. 11', 'Delhi', 'Central Delhi', '110055', 'India', '2026-02-01 06:12:31', '2026-02-01 06:12:31'),
(76, 115, 'Aman', '7546464455', 'aman1@gmail.com', 'House No. 702, Gali NO. 11', 'Delhi', 'Central Delhi', '110055', 'India', '2026-02-01 13:22:49', '2026-02-01 13:22:49'),
(77, 116, 'Aman', '7546464455', 'aman1@gmail.com', 'House No. 702, Gali NO. 11', 'Delhi', 'Central Delhi', '110055', 'India', '2026-02-01 13:25:23', '2026-02-01 13:25:23'),
(78, 119, 'Sajid Ali', '7061221377', 'krisha1@gmail.com', 'House NO. 7022, Gali No. 11', 'Delhi', 'South West Delhi', '110022', 'India', '2026-02-01 13:54:02', '2026-02-01 13:54:02'),
(79, 120, 'Sajid Ali', '7065021377', 'sajid@gmail.com', 'House No 702, Gali 11', 'Delhi', 'North East Delhi', '110032', 'India', '2026-02-01 14:27:18', '2026-02-01 14:27:18'),
(80, 121, 'Krishan', '7078888888', 'Krishaa@gmail.com', 'House No. 702 Gali ', 'Delhi', 'North East Delhi', '110032', 'India', '2026-02-01 14:31:48', '2026-02-01 14:31:48'),
(84, 125, 'Sajid', '3222222222', 'sad@g.xom', 'House No. 702, Gali No. 11, Near Fun Food Village', 'Delhi', 'South West Delhi', '110037', 'India', '2026-02-01 17:26:28', '2026-02-01 17:26:28'),
(86, 127, 'MiriLuxe', '6205844545', 'admin@miriluxe.com', 'House No. 702, Gali No. 11, Near Fun Food Village', 'Delhi', 'South West Delhi', '110037', 'India', '2026-02-10 17:23:41', '2026-02-10 17:23:41'),
(87, 128, 'Sajid', '7065021370', 'sajidphpm6aster@gmail.com', 'House No. 702, Gali No. 11, Near Fun Food Village', 'Delhi', 'South West Delhi', '110037', 'India', '2026-02-11 06:30:40', '2026-02-11 06:30:40'),
(88, 129, 'MiriLuxe', '6205844545', 'admin@miriluxe.com', 'House No. 702, Gali No. 11, Near Fun Food Village', 'Delhi', 'South West Delhi', '110037', 'India', '2026-02-11 14:34:47', '2026-02-11 14:34:47'),
(89, 130, 'MiriLuxe', '6205844545', 'admin@miriluxe.com', 'House No. 702, Gali No. 11, Near Fun Food Village', 'Delhi', 'South West Delhi', '110037', 'India', '2026-02-11 14:38:51', '2026-02-11 14:38:51'),
(90, 131, 'MiriLuxe', '6205844545', 'admin@miriluxe.com', 'House No. 702, Gali No. 11, Near Fun Food Village', 'Delhi', 'South West Delhi', '110037', 'India', '2026-02-13 03:57:49', '2026-02-13 03:57:49'),
(91, 133, 'MiriLuxe', '6205844545', 'admin@miriluxe.com', 'House No. 702, Gali No. 11, Near Fun Food Village', 'Delhi', 'South West Delhi', '110037', 'India', '2026-02-13 04:04:56', '2026-02-13 04:04:56'),
(92, 134, 'MiriLuxe', '6205844545', 'admin@miriluxe.com', 'House No. 702, Gali No. 11, Near Fun Food Village', 'Delhi', 'South West Delhi', '110037', 'India', '2026-02-13 04:06:22', '2026-02-13 04:06:22'),
(93, 135, 'MiriLuxe', '6205844545', 'admin@miriluxe.com', 'House No. 702, Gali No. 11, Near Fun Food Village', 'Delhi', 'South West Delhi', '110037', 'India', '2026-02-13 04:31:27', '2026-02-13 04:31:27'),
(94, 136, 'MiriLuxe', '6205844545', 'admin@miriluxe.com', 'House No. 702, Gali No. 11, Near Fun Food Village', 'Delhi', 'South West Delhi', '110037', 'India', '2026-02-13 04:33:24', '2026-02-13 04:33:24'),
(95, 137, 'MiriLuxe', '6205844545', 'admin@miriluxe.com', 'House No. 702, Gali No. 11, Near Fun Food Village', 'Delhi', 'South West Delhi', '110037', 'India', '2026-02-13 04:35:19', '2026-02-13 04:35:19'),
(96, 138, 'MiriLuxe', '6205844545', 'admin@miriluxe.com', 'House No. 702, Gali No. 11, Near Fun Food Village', 'Delhi', 'South West Delhi', '110037', 'India', '2026-02-13 04:37:15', '2026-02-13 04:37:15'),
(97, 139, 'MiriLuxe', '6205844545', 'admin@miriluxe.com', 'House No. 702, Gali No. 11, Near Fun Food Village', 'Delhi', 'South West Delhi', '110037', 'India', '2026-02-13 04:41:36', '2026-02-13 04:41:36'),
(98, 140, 'MiriLuxe', '6205844545', 'admin@miriluxe.com', 'House No. 702, Gali No. 11, Near Fun Food Village', 'Delhi', 'South West Delhi', '110037', 'India', '2026-02-13 04:45:33', '2026-02-13 04:45:33'),
(99, 141, 'MiriLuxe', '6205844545', 'admin@miriluxe.com', 'House No. 702, Gali No. 11, Near Fun Food Village', 'Delhi', 'South West Delhi', '110037', 'India', '2026-02-14 13:04:15', '2026-02-14 13:04:15'),
(100, 142, 'Krishan', '7975218188', 'sajid@gma8l.fom', 'House no. 22', 'Delhi', 'South West Delhi', '110022', 'India', '2026-04-05 14:39:43', '2026-04-05 14:39:43');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `product_long_name` varchar(255) DEFAULT NULL,
  `product_size` varchar(50) DEFAULT NULL,
  `product_image` varchar(255) DEFAULT NULL,
  `unit_price` decimal(10,2) NOT NULL COMMENT 'GST included unit price',
  `qty` int(11) NOT NULL DEFAULT 1,
  `product_amount` decimal(10,2) NOT NULL COMMENT 'qty * unit_price with discount & gst added',
  `discount_amount` decimal(10,2) DEFAULT NULL COMMENT ' old_unit_price - unit_price',
  `discount_percentage` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `product_name`, `product_long_name`, `product_size`, `product_image`, `unit_price`, `qty`, `product_amount`, `discount_amount`, `discount_percentage`, `created_at`, `updated_at`) VALUES
(83, 65, 1, 'Into Waves Men', 'Waves inspired fresh fragrance', '100ml', 'p1.png', 450.00, 2, 900.00, 540.00, NULL, '2026-01-20 15:11:51', '2026-01-20 15:11:51'),
(84, 65, 2, 'Into Valley Women', 'Valley inspired floral fragrance', '100ml', 'p2.png', 399.00, 3, 1197.00, 450.00, NULL, '2026-01-20 15:11:51', '2026-01-20 15:11:51'),
(87, 67, 4, 'Royal Oud Luxury', 'Oud rich luxury fragrance', '100ml', 'p4.png', 500.00, 1, 500.00, 250.00, NULL, '2026-01-20 15:26:34', '2026-01-20 15:26:34'),
(88, 67, 20, 'Elite Oud Unisex', 'Oud inspired elite aroma', '100ml', 'p2.png', 500.00, 1, 500.00, 250.00, NULL, '2026-01-20 15:26:34', '2026-01-20 15:26:34'),
(89, 69, 1, 'Into Waves Men', 'Waves inspired fresh fragrance', '100ml', 'p1.png', 450.00, 1, 450.00, 270.00, NULL, '2026-01-20 15:47:56', '2026-01-20 15:47:56'),
(90, 69, 4, 'Royal Oud Luxury', 'Oud rich luxury fragrance', '100ml', 'p4.png', 500.00, 1, 500.00, 250.00, NULL, '2026-01-20 15:47:56', '2026-01-20 15:47:56'),
(91, 70, 1, 'Into Waves Men', 'Waves inspired fresh fragrance', '100ml', 'p1.png', 450.00, 2, 900.00, 540.00, NULL, '2026-01-21 03:43:16', '2026-01-21 03:43:16'),
(92, 70, 2, 'Into Valley Women', 'Valley inspired floral fragrance', '100ml', 'p2.png', 399.00, 3, 1197.00, 450.00, NULL, '2026-01-21 03:43:16', '2026-01-21 03:43:16'),
(93, 71, 10, 'Golden Oud Luxury', 'Oud infused royal fragrance', '100ml', 'p1.png', 500.00, 1, 500.00, 250.00, NULL, '2026-01-21 06:27:26', '2026-01-21 06:27:26'),
(94, 71, 12, 'Mystic Woods Unisex', 'Woods inspired deep aroma', '100ml', 'p3.png', 460.00, 1, 460.00, 180.00, NULL, '2026-01-21 06:27:26', '2026-01-21 06:27:26'),
(95, 72, 1, 'Into Waves Men', 'Waves inspired fresh fragrance', '100ml', 'p1.png', 450.00, 1, 450.00, 270.00, NULL, '2026-01-21 06:31:40', '2026-01-21 06:31:40'),
(96, 81, 8, 'Woody Aura Unisex', 'Aura inspired woody notes', '100ml', 'p8.png', 420.00, 1, 420.00, 170.00, NULL, '2026-01-21 06:58:12', '2026-01-21 06:58:12'),
(97, 82, 1, 'Into Waves Men', 'Waves inspired fresh fragrance', '100ml', 'p1.png', 450.00, 1, 450.00, 270.00, NULL, '2026-01-21 07:05:31', '2026-01-21 07:05:31'),
(98, 83, 1, 'Into Waves Men', 'Waves inspired fresh fragrance', '100ml', 'p1.png', 450.00, 1, 450.00, 270.00, NULL, '2026-01-21 08:17:44', '2026-01-21 08:17:44'),
(99, 83, 3, 'Midnight Musk Unisex', 'Musk based intense fragrance', '100ml', 'p3.png', 499.00, 1, 499.00, 200.00, NULL, '2026-01-21 08:17:44', '2026-01-21 08:17:44'),
(100, 95, 4, 'Royal Oud Luxury', 'Oud rich luxury fragrance', '100ml', 'p4.png', 500.00, 1, 500.00, 250.00, NULL, '2026-01-21 08:19:18', '2026-01-21 08:19:18'),
(101, 95, 5, 'Citrus Bloom Fresh', 'Bloom inspired citrus freshness', '100ml', 'p5.png', 299.00, 1, 299.00, 100.00, NULL, '2026-01-21 08:19:18', '2026-01-21 08:19:18'),
(102, 95, 6, 'Amber Nights Men', 'Nights inspired warm fragrance', '100ml', 'p6.png', 480.00, 1, 480.00, 190.00, NULL, '2026-01-21 08:19:18', '2026-01-21 08:19:18'),
(103, 96, 6, 'Amber Nights Men', 'Nights inspired warm fragrance', '100ml', 'p6.png', 480.00, 1, 480.00, 190.00, NULL, '2026-01-21 08:20:07', '2026-01-21 08:20:07'),
(104, 96, 13, 'Ocean Mist Fresh', 'Mist inspired aquatic freshness', '100ml', 'p4.png', 320.00, 1, 320.00, 130.00, NULL, '2026-01-21 08:20:07', '2026-01-21 08:20:07'),
(105, 96, 12, 'Mystic Woods Unisex', 'Woods inspired deep aroma', '100ml', 'p3.png', 460.00, 1, 460.00, 180.00, NULL, '2026-01-21 08:20:07', '2026-01-21 08:20:07'),
(106, 96, 11, 'Velvet Rose Women', 'Rose inspired elegant floral', '100ml', 'p2.png', 379.00, 1, 379.00, 130.00, NULL, '2026-01-21 08:20:07', '2026-01-21 08:20:07'),
(107, 96, 10, 'Golden Oud Luxury', 'Oud infused royal fragrance', '100ml', 'p1.png', 500.00, 1, 500.00, 250.00, NULL, '2026-01-21 08:20:07', '2026-01-21 08:20:07'),
(108, 96, 9, 'Fresh Spark Men', 'Spark inspired fresh energy', '100ml', 'p9.png', 299.00, 1, 299.00, 120.00, NULL, '2026-01-21 08:20:07', '2026-01-21 08:20:07'),
(109, 96, 8, 'Woody Aura Unisex', 'Aura inspired woody notes', '100ml', 'p8.png', 420.00, 1, 420.00, 170.00, NULL, '2026-01-21 08:20:07', '2026-01-21 08:20:07'),
(110, 96, 7, 'Floral Whisper Women', 'Whisper inspired soft floral', '100ml', 'p7.png', 349.00, 1, 349.00, 140.00, NULL, '2026-01-21 08:20:07', '2026-01-21 08:20:07'),
(111, 96, 5, 'Citrus Bloom Fresh', 'Bloom inspired citrus freshness', '100ml', 'p5.png', 299.00, 1, 299.00, 100.00, NULL, '2026-01-21 08:20:07', '2026-01-21 08:20:07'),
(112, 96, 4, 'Royal Oud Luxury', 'Oud rich luxury fragrance', '100ml', 'p4.png', 500.00, 1, 500.00, 250.00, NULL, '2026-01-21 08:20:07', '2026-01-21 08:20:07'),
(113, 96, 3, 'Midnight Musk Unisex', 'Musk based intense fragrance', '100ml', 'p3.png', 499.00, 1, 499.00, 200.00, NULL, '2026-01-21 08:20:07', '2026-01-21 08:20:07'),
(114, 96, 2, 'Into Valley Women', 'Valley inspired floral fragrance', '100ml', 'p2.png', 399.00, 1, 399.00, 150.00, NULL, '2026-01-21 08:20:07', '2026-01-21 08:20:07'),
(115, 96, 1, 'Into Waves Men', 'Waves inspired fresh fragrance', '100ml', 'p1.png', 450.00, 1, 450.00, 270.00, NULL, '2026-01-21 08:20:07', '2026-01-21 08:20:07'),
(116, 97, 5, 'Citrus Bloom Fresh', 'Bloom inspired citrus freshness', '100ml', 'p5.png', 299.00, 1, 299.00, 100.00, NULL, '2026-01-24 15:28:59', '2026-01-24 15:28:59'),
(117, 97, 6, 'Amber Nights Men', 'Nights inspired warm fragrance', '100ml', 'p6.png', 480.00, 1, 480.00, 190.00, NULL, '2026-01-24 15:28:59', '2026-01-24 15:28:59'),
(118, 98, 4, 'Royal Oud Luxury', 'Oud rich luxury fragrance', '100ml', 'p4.png', 500.00, 1, 500.00, 250.00, NULL, '2026-01-24 15:31:25', '2026-01-24 15:31:25'),
(119, 98, 1, 'Into Waves Men', 'Waves inspired fresh fragrance', '100ml', 'p1.png', 450.00, 1, 450.00, 270.00, NULL, '2026-01-24 15:31:25', '2026-01-24 15:31:25'),
(120, 98, 5, 'Citrus Bloom Fresh', 'Bloom inspired citrus freshness', '100ml', 'p5.png', 299.00, 1, 299.00, 100.00, NULL, '2026-01-24 15:31:25', '2026-01-24 15:31:25'),
(121, 99, 7, 'Floral Whisper Women', 'Whisper inspired soft floral', '100ml', 'p7.png', 349.00, 1, 349.00, 140.00, NULL, '2026-01-26 04:22:08', '2026-01-26 04:22:08'),
(122, 99, 15, 'Pure Bloom Women', 'Bloom inspired floral purity', '100ml', 'p6.png', 299.00, 1, 299.00, 120.00, NULL, '2026-01-26 04:22:08', '2026-01-26 04:22:08'),
(123, 100, 3, 'Midnight Musk Unisex', 'Musk based intense fragrance', '100ml', 'p3.png', 499.00, 1, 499.00, 200.00, NULL, '2026-01-26 04:22:56', '2026-01-26 04:22:56'),
(124, 100, 4, 'Royal Oud Luxury', 'Oud rich luxury fragrance', '100ml', 'p4.png', 500.00, 1, 500.00, 250.00, NULL, '2026-01-26 04:22:56', '2026-01-26 04:22:56'),
(125, 101, 1, 'Into Waves Men', 'Waves inspired fresh fragrance', '100ml', 'p1.png', 450.00, 1, 450.00, 270.00, NULL, '2026-01-26 06:05:52', '2026-01-26 06:05:52'),
(126, 102, 1, 'Into Waves Men', 'Waves inspired fresh fragrance', '100ml', 'p1.png', 450.00, 1, 450.00, 270.00, NULL, '2026-01-26 06:05:54', '2026-01-26 06:05:54'),
(127, 103, 21, 'Dehnul Oud Alarbiya', 'Premium & Long Lasting Fragrance', '100ml', 'p1.png', 450.00, 1, 450.00, 270.00, NULL, '2026-01-30 05:16:34', '2026-01-30 05:16:34'),
(128, 104, 21, 'Dehnul Oud Alarbiya', 'Premium & Long Lasting Fragrance', '100ml', 'p1.png', 450.00, 1, 450.00, 270.00, NULL, '2026-01-30 07:04:41', '2026-01-30 07:04:41'),
(129, 105, 2, 'Into Valley Women', 'Valley inspired floral fragrance', '100ml', 'p2.png', 399.00, 1, 399.00, 150.00, NULL, '2026-01-30 07:05:28', '2026-01-30 07:05:28'),
(130, 105, 3, 'Midnight Musk Unisex', 'Musk based intense fragrance', '100ml', 'p3.png', 499.00, 1, 499.00, 200.00, NULL, '2026-01-30 07:05:28', '2026-01-30 07:05:28'),
(131, 106, 5, 'Citrus Bloom Fresh', 'Bloom inspired citrus freshness', '100ml', 'placeholder.png', 299.00, 1, 299.00, 100.00, NULL, '2026-01-30 07:49:30', '2026-01-30 07:49:30'),
(132, 107, 21, 'Dehnul Oud Alarbiya', 'Premium & Long Lasting Fragrance', '100ml', 'placeholder.png', 450.00, 1, 450.00, 270.00, NULL, '2026-01-30 09:26:56', '2026-01-30 09:26:56'),
(133, 108, 21, 'Dehnul Oud Alarbiya', 'Premium & Long Lasting Fragrance', '100ml', 'placeholder.png', 450.00, 1, 450.00, 270.00, NULL, '2026-01-30 09:39:17', '2026-01-30 09:39:17'),
(134, 109, 21, 'Dehnul Oud Alarbiya', 'Premium & Long Lasting Fragrance', '100ml', 'placeholder.png', 450.00, 1, 450.00, 270.00, NULL, '2026-01-30 09:42:03', '2026-01-30 09:42:03'),
(135, 110, 21, 'Dehnul Oud Alarbiya', 'Premium & Long Lasting Fragrance', '100ml', 'placeholder.png', 450.00, 1, 450.00, 270.00, NULL, '2026-01-30 14:38:08', '2026-01-30 14:38:08'),
(136, 111, 21, 'Dehnul Oud Alarbiya', 'Premium & Long Lasting Fragrance', '100ml', 'placeholder.png', 450.00, 1, 450.00, 270.00, NULL, '2026-01-30 16:08:25', '2026-01-30 16:08:25'),
(137, 112, 21, 'Dehnul Oud Alarbiya', 'Premium & Long Lasting Fragrance', '100ml', 'placeholder.png', 450.00, 3, 1350.00, 810.00, NULL, '2026-02-01 05:37:47', '2026-02-01 05:37:47'),
(138, 113, 21, 'Dehnul Oud Alarbiya', 'Premium & Long Lasting Fragrance', '100ml', 'placeholder.png', 450.00, 1, 450.00, 270.00, NULL, '2026-02-01 06:12:31', '2026-02-01 06:12:31'),
(140, 115, 21, 'Dehnul Oud Alarbiya', 'Premium & Long Lasting Fragrance', '100ml', 'placeholder.png', 450.00, 1, 450.00, 270.00, NULL, '2026-02-01 13:22:49', '2026-02-01 13:22:49'),
(141, 116, 21, 'Dehnul Oud Alarbiya', 'Premium & Long Lasting Fragrance', '100ml', 'placeholder.png', 450.00, 1, 450.00, 270.00, NULL, '2026-02-01 13:25:23', '2026-02-01 13:25:23'),
(142, 119, 21, 'Dehnul Oud Alarbiya', 'Premium & Long Lasting Fragrance', '100ml', 'placeholder.png', 450.00, 1, 450.00, 270.00, NULL, '2026-02-01 13:54:01', '2026-02-01 13:54:01'),
(143, 120, 21, 'Dehnul Oud Alarbiya', 'Premium & Long Lasting Fragrance', '100ml', 'pl10.png', 450.00, 2, 900.00, 540.00, NULL, '2026-02-01 14:27:18', '2026-02-01 14:27:18'),
(144, 121, 21, 'Dehnul Oud Alarbiya', 'Premium & Long Lasting Fragrance', '100ml', 'pl10.png', 450.00, 1, 450.00, 270.00, NULL, '2026-02-01 14:31:47', '2026-02-01 14:31:47'),
(148, 125, 21, 'Dehnul Oud Alarbiya', 'Premium & Long Lasting Fragrance', '100ml', 'pl10.png', 450.00, 28, 12600.00, 7560.00, NULL, '2026-02-01 17:26:27', '2026-02-01 17:26:27'),
(151, 127, 21, 'Dehnul Oud Alarbiya', 'Premium & Long Lasting Fragrance', '100ml', 'pl10.png', 450.00, 1, 450.00, 270.00, NULL, '2026-02-10 17:23:40', '2026-02-10 17:23:40'),
(152, 128, 21, 'Dehnul Oud Alarbiya', 'Premium & Long Lasting Fragrance', '100ml', 'pl10.png', 450.00, 1, 450.00, 270.00, NULL, '2026-02-11 06:30:40', '2026-02-11 06:30:40'),
(153, 129, 21, 'Dehnul Oud Alarbiya', 'Premium & Long Lasting Fragrance', '100ml', 'pl10.png', 450.00, 1, 450.00, 270.00, NULL, '2026-02-11 14:34:47', '2026-02-11 14:34:47'),
(154, 130, 21, 'Dehnul Oud Alarbiya', 'Premium & Long Lasting Fragrance', '100ml', 'pl10.png', 450.00, 1, 450.00, 270.00, NULL, '2026-02-11 14:38:50', '2026-02-11 14:38:50'),
(155, 131, 21, 'Dehnul Oud Alarbiya', 'Premium & Long Lasting Fragrance', '100ml', 'pl10.png', 450.00, 1, 450.00, 270.00, NULL, '2026-02-13 03:57:49', '2026-02-13 03:57:49'),
(156, 133, 21, 'Dehnul Oud Alarbiya', 'Premium & Long Lasting Fragrance', '100ml', 'pl10.png', 450.00, 1, 450.00, 270.00, NULL, '2026-02-13 04:04:56', '2026-02-13 04:04:56'),
(157, 134, 21, 'Dehnul Oud Alarbiya', 'Premium & Long Lasting Fragrance', '100ml', 'pl10.png', 450.00, 1, 450.00, 270.00, NULL, '2026-02-13 04:06:22', '2026-02-13 04:06:22'),
(158, 135, 21, 'Dehnul Oud Alarbiya', 'Premium & Long Lasting Fragrance', '100ml', 'pl10.png', 450.00, 1, 450.00, 270.00, NULL, '2026-02-13 04:31:27', '2026-02-13 04:31:27'),
(159, 136, 21, 'Dehnul Oud Alarbiya', 'Premium & Long Lasting Fragrance', '100ml', 'pl10.png', 450.00, 1, 450.00, 270.00, NULL, '2026-02-13 04:33:24', '2026-02-13 04:33:24'),
(160, 137, 21, 'Dehnul Oud Alarbiya', 'Premium & Long Lasting Fragrance', '100ml', 'pl10.png', 450.00, 1, 450.00, 270.00, NULL, '2026-02-13 04:35:19', '2026-02-13 04:35:19'),
(161, 138, 21, 'Dehnul Oud Alarbiya', 'Premium & Long Lasting Fragrance', '100ml', 'pl10.png', 450.00, 1, 450.00, 270.00, NULL, '2026-02-13 04:37:14', '2026-02-13 04:37:14'),
(162, 139, 21, 'Dehnul Oud Alarbiya', 'Premium & Long Lasting Fragrance', '100ml', 'pl10.png', 450.00, 1, 450.00, 270.00, NULL, '2026-02-13 04:41:36', '2026-02-13 04:41:36'),
(163, 140, 21, 'Dehnul Oud Alarbiya', 'Premium & Long Lasting Fragrance', '100ml', 'pl10.png', 450.00, 1, 450.00, 270.00, NULL, '2026-02-13 04:45:33', '2026-02-13 04:45:33'),
(164, 141, 21, 'Dehnul Oud Alarbiya', 'Premium & Long Lasting Fragrance', '100ml', 'pl10.png', 450.00, 1, 450.00, 270.00, NULL, '2026-02-14 13:04:15', '2026-02-14 13:04:15'),
(165, 142, 3, 'Midnight Musk Unisex', 'Musk based intense fragrance', '100ml', 'placeholder.png', 499.00, 1, 499.00, 200.00, NULL, '2026-04-05 14:39:43', '2026-04-05 14:39:43');

-- --------------------------------------------------------

--
-- Table structure for table `order_logs`
--

CREATE TABLE `order_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `status` varchar(50) NOT NULL,
  `message` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_payments`
--

CREATE TABLE `order_payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED DEFAULT NULL,
  `transaction_id` varchar(100) DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT NULL COMMENT 'upi, card, cod, wallet',
  `payment_attempt_status` varchar(100) DEFAULT NULL COMMENT 'PENDING | SUCCESS | FAILED',
  `collection_status` varchar(100) DEFAULT NULL COMMENT '| PENDING | COLLECTED',
  `settlement_status` varchar(100) DEFAULT NULL COMMENT 'PENDING | SETTLED',
  `paid_amount` decimal(10,2) DEFAULT NULL,
  `currency` varchar(10) DEFAULT NULL,
  `collected_by` varchar(100) DEFAULT NULL COMMENT ' Razorpay | PhonePe | Delhivery | etc',
  `gateway_response` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`gateway_response`)),
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_payments`
--

INSERT INTO `order_payments` (`id`, `order_id`, `transaction_id`, `payment_method`, `payment_attempt_status`, `collection_status`, `settlement_status`, `paid_amount`, `currency`, `collected_by`, `gateway_response`, `created_at`, `updated_at`) VALUES
(20, 67, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-01-20 15:26:42', '2026-01-20 15:26:42'),
(21, 81, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-01-21 06:58:15', '2026-01-21 06:58:15'),
(22, 82, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-01-21 08:15:44', '2026-01-21 08:15:44'),
(23, 95, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-01-21 08:19:36', '2026-01-21 08:19:36'),
(24, 96, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-01-21 08:20:11', '2026-01-21 08:20:11'),
(25, 97, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-01-24 15:29:11', '2026-01-24 15:29:11'),
(26, 98, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-01-24 15:31:41', '2026-01-24 15:31:41'),
(27, 99, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-01-26 04:22:12', '2026-01-26 04:22:12'),
(28, 100, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-01-26 04:23:19', '2026-01-26 04:23:19'),
(29, 101, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-01-26 06:06:02', '2026-01-26 06:06:02'),
(30, 103, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-01-30 05:16:46', '2026-01-30 05:16:46'),
(31, 104, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-01-30 07:04:45', '2026-01-30 07:04:45'),
(32, 105, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-01-30 07:05:31', '2026-01-30 07:05:31'),
(33, 106, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-01-30 07:49:37', '2026-01-30 07:49:37'),
(34, 107, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-01-30 09:27:00', '2026-01-30 09:27:00'),
(35, 108, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-01-30 09:39:21', '2026-01-30 09:39:21'),
(36, 109, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-01-30 09:42:09', '2026-01-30 09:42:09'),
(37, 110, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-01-30 14:38:23', '2026-01-30 14:38:23'),
(38, 112, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-02-01 05:42:23', '2026-02-01 05:42:23'),
(39, 113, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-02-01 11:00:23', '2026-02-01 11:00:23'),
(40, 113, 'pay_SAsPDM4eTPHNb5', 'upi', 'Success', 'Collected', NULL, 450.00, 'INR', 'RazorPay', '{\"razorpay_payment_id\":\"pay_SAsPDM4eTPHNb5\",\"razorpay_order_id\":\"order_SAs7n1BWWTVRpc\",\"razorpay_signature\":\"56d4d5b233f4800adb5b3e7b88d6d17165651d224457674b6ad903557b871797\",\"id\":\"pay_SAsPDM4eTPHNb5\",\"entity\":\"payment\",\"amount\":45000,\"currency\":\"INR\",\"status\":\"captured\",\"order_id\":\"order_SAs7n1BWWTVRpc\",\"invoice_id\":null,\"international\":false,\"method\":\"upi\",\"amount_refunded\":0,\"refund_status\":null,\"captured\":true,\"description\":null,\"card_id\":null,\"bank\":null,\"wallet\":null,\"vpa\":\"7065221377@pthdfc\",\"email\":\"sajid@gmail.com\",\"contact\":\"+917065221377\",\"notes\":[],\"fee\":1062,\"tax\":162,\"error_code\":null,\"error_description\":null,\"error_source\":null,\"error_step\":null,\"error_reason\":null,\"acquirer_data\":{\"rrn\":\"920299415320\",\"upi_transaction_id\":\"81E073E19D1D14A2711312C363CBDD29\"},\"created_at\":1769947824,\"upi\":{\"vpa\":\"7065221377@pthdfc\",\"flow\":\"collect\"}}', '2026-02-01 12:55:15', '2026-02-01 12:55:15'),
(41, 113, 'pay_SAtEX9e1jqVNVh', 'upi', 'Success', 'Collected', NULL, 450.00, 'INR', 'RazorPay', '{\"razorpay_payment_id\":\"pay_SAtEX9e1jqVNVh\",\"razorpay_order_id\":\"order_SAtE9r4uouTjWj\",\"razorpay_signature\":\"46410341f1808194efc62f4ff2a4aa5d89f61b79954ba4109fe10c373e926c33\",\"id\":\"pay_SAtEX9e1jqVNVh\",\"entity\":\"payment\",\"amount\":45000,\"currency\":\"INR\",\"status\":\"captured\",\"order_id\":\"order_SAtE9r4uouTjWj\",\"invoice_id\":null,\"international\":false,\"method\":\"upi\",\"amount_refunded\":0,\"refund_status\":null,\"captured\":true,\"description\":null,\"card_id\":null,\"bank\":null,\"wallet\":null,\"vpa\":\"1065221377@pthdfc\",\"email\":\"sajid@gmail.com\",\"contact\":\"+917065221377\",\"notes\":[],\"fee\":1062,\"tax\":162,\"error_code\":null,\"error_description\":null,\"error_source\":null,\"error_step\":null,\"error_reason\":null,\"acquirer_data\":{\"rrn\":\"839165047009\",\"upi_transaction_id\":\"905F22CC32E83DA4439F604451411127\"},\"created_at\":1769950739,\"upi\":{\"vpa\":\"1065221377@pthdfc\",\"flow\":\"collect\"}}', '2026-02-01 12:59:15', '2026-02-01 12:59:15'),
(42, 113, 'pay_SAtIJ9PtZOg54Y', 'upi', 'Success', 'Collected', NULL, 450.00, 'INR', 'RazorPay', '{\"razorpay_payment_id\":\"pay_SAtIJ9PtZOg54Y\",\"razorpay_order_id\":\"order_SAtIDWBOFxHWOl\",\"razorpay_signature\":\"55d86d22b88dc857dd835ca4e8f034a40d7c0ccb752650496894067033abfba6\",\"id\":\"pay_SAtIJ9PtZOg54Y\",\"entity\":\"payment\",\"amount\":45000,\"currency\":\"INR\",\"status\":\"captured\",\"order_id\":\"order_SAtIDWBOFxHWOl\",\"invoice_id\":null,\"international\":false,\"method\":\"upi\",\"amount_refunded\":0,\"refund_status\":null,\"captured\":true,\"description\":null,\"card_id\":null,\"bank\":null,\"wallet\":null,\"vpa\":\"7065221377@pthdfc\",\"email\":\"sajid@gmail.com\",\"contact\":\"+917065221377\",\"notes\":[],\"fee\":1062,\"tax\":162,\"error_code\":null,\"error_description\":null,\"error_source\":null,\"error_step\":null,\"error_reason\":null,\"acquirer_data\":{\"rrn\":\"416211939695\",\"upi_transaction_id\":\"AE9C6A2A3733E4455CF9E3B2F7638831\"},\"created_at\":1769950953,\"upi\":{\"vpa\":\"7065221377@pthdfc\",\"flow\":\"collect\"}}', '2026-02-01 13:02:49', '2026-02-01 13:02:49'),
(43, 113, 'pay_SAtJVBC3XibtIH', 'upi', 'Success', 'Collected', NULL, 450.00, 'INR', 'RazorPay', '{\"razorpay_payment_id\":\"pay_SAtJVBC3XibtIH\",\"razorpay_order_id\":\"order_SAtJOeyFvTpkf6\",\"razorpay_signature\":\"66c40f231063cbcafcf51d00092c9c1d66128029f790a1b191321c0325dbf3ae\",\"id\":\"pay_SAtJVBC3XibtIH\",\"entity\":\"payment\",\"amount\":45000,\"currency\":\"INR\",\"status\":\"captured\",\"order_id\":\"order_SAtJOeyFvTpkf6\",\"invoice_id\":null,\"international\":false,\"method\":\"upi\",\"amount_refunded\":0,\"refund_status\":null,\"captured\":true,\"description\":null,\"card_id\":null,\"bank\":null,\"wallet\":null,\"vpa\":\"7065221377@pthdfc\",\"email\":\"sajid@gmail.com\",\"contact\":\"+917065221377\",\"notes\":[],\"fee\":1062,\"tax\":162,\"error_code\":null,\"error_description\":null,\"error_source\":null,\"error_step\":null,\"error_reason\":null,\"acquirer_data\":{\"rrn\":\"706162327554\",\"upi_transaction_id\":\"535F930BCB814B78D0B7F24CA0596DE0\"},\"created_at\":1769951021,\"upi\":{\"vpa\":\"7065221377@pthdfc\",\"flow\":\"collect\"}}', '2026-02-01 13:03:57', '2026-02-01 13:03:57'),
(44, 113, 'pay_SAtKujspt0Jvsh', 'upi', 'Success', 'Collected', NULL, 450.00, 'INR', 'RazorPay', '{\"razorpay_payment_id\":\"pay_SAtKujspt0Jvsh\",\"razorpay_order_id\":\"order_SAtKoXU2zUqs78\",\"razorpay_signature\":\"d26847ccdb265dfb3d9482cbc1b01c2256ccc5ba6870aee1f424f2cb24b1bffe\",\"id\":\"pay_SAtKujspt0Jvsh\",\"entity\":\"payment\",\"amount\":45000,\"currency\":\"INR\",\"status\":\"captured\",\"order_id\":\"order_SAtKoXU2zUqs78\",\"invoice_id\":null,\"international\":false,\"method\":\"upi\",\"amount_refunded\":0,\"refund_status\":null,\"captured\":true,\"description\":null,\"card_id\":null,\"bank\":null,\"wallet\":null,\"vpa\":\"7065221377@pthdfc\",\"email\":\"sajid@gmail.com\",\"contact\":\"+917065221377\",\"notes\":[],\"fee\":1062,\"tax\":162,\"error_code\":null,\"error_description\":null,\"error_source\":null,\"error_step\":null,\"error_reason\":null,\"acquirer_data\":{\"rrn\":\"395368161385\",\"upi_transaction_id\":\"9F8B488AAE11261A5CAAEE65329844A0\"},\"created_at\":1769951101,\"upi\":{\"vpa\":\"7065221377@pthdfc\",\"flow\":\"collect\"}}', '2026-02-01 13:05:18', '2026-02-01 13:05:18'),
(47, 115, 'pay_SAtfBQJJ4zaA13', 'card', 'Success', 'Collected', NULL, 450.00, 'INR', 'RazorPay', '{\"razorpay_payment_id\":\"pay_SAtfBQJJ4zaA13\",\"razorpay_order_id\":\"order_SAtdnPqecGLWmQ\",\"razorpay_signature\":\"01ab6b3afc0b6a52367ab14780f60112878b127012b82e8363940713caa95f99\",\"id\":\"pay_SAtfBQJJ4zaA13\",\"entity\":\"payment\",\"amount\":45000,\"currency\":\"INR\",\"status\":\"captured\",\"order_id\":\"order_SAtdnPqecGLWmQ\",\"invoice_id\":null,\"international\":true,\"method\":\"card\",\"amount_refunded\":0,\"refund_status\":null,\"captured\":true,\"description\":null,\"card_id\":\"card_SAtfBcAR6RayeQ\",\"card\":{\"id\":\"card_SAtfBcAR6RayeQ\",\"entity\":\"card\",\"name\":\"Sajid\",\"last4\":\"5558\",\"network\":\"MasterCard\",\"type\":\"debit\",\"issuer\":\"KARB\",\"international\":true,\"emi\":false,\"sub_type\":\"consumer\",\"token_iin\":\"510401555\"},\"bank\":null,\"wallet\":null,\"vpa\":null,\"email\":\"sajid@gmail.com\",\"contact\":\"+917065221377\",\"notes\":[],\"fee\":1350,\"tax\":0,\"error_code\":null,\"error_description\":null,\"error_source\":null,\"error_step\":null,\"error_reason\":null,\"acquirer_data\":{\"auth_code\":\"917550\"},\"created_at\":1769952253}', '2026-02-01 13:24:37', '2026-02-01 13:24:37'),
(48, 116, 'pay_SAtkABw8DuCYeM', 'netbanking', 'Success', 'Collected', NULL, 450.00, 'INR', 'RazorPay', '{\"razorpay_payment_id\":\"pay_SAtkABw8DuCYeM\",\"razorpay_order_id\":\"order_SAtisL3OeCs4CP\",\"razorpay_signature\":\"e03e693f3ef919feb6341c7e2a02403154939c43302e89c3971bf84e5f944f54\",\"id\":\"pay_SAtkABw8DuCYeM\",\"entity\":\"payment\",\"amount\":45000,\"currency\":\"INR\",\"status\":\"captured\",\"order_id\":\"order_SAtisL3OeCs4CP\",\"invoice_id\":null,\"international\":false,\"method\":\"netbanking\",\"amount_refunded\":0,\"refund_status\":null,\"captured\":true,\"description\":null,\"card_id\":null,\"bank\":\"CNRB\",\"wallet\":null,\"vpa\":null,\"email\":\"sajid@gmail.com\",\"contact\":\"+917065221377\",\"notes\":[],\"fee\":1062,\"tax\":162,\"error_code\":null,\"error_description\":null,\"error_source\":null,\"error_step\":null,\"error_reason\":null,\"acquirer_data\":{\"bank_transaction_id\":\"2417788\"},\"created_at\":1769952535}', '2026-02-01 13:29:11', '2026-02-01 13:29:11'),
(49, 119, 'pay_SAuCfWEd90CYQy', 'upi', 'Success', 'Collected', NULL, 450.00, 'INR', 'RazorPay', '{\"razorpay_payment_id\":\"pay_SAuCfWEd90CYQy\",\"razorpay_order_id\":\"order_SAuCSpm7x7ap8c\",\"razorpay_signature\":\"9fb6cd055e628e3d17ef1c6f50bbbad24a693fda9b57179db7627461d42d673c\",\"id\":\"pay_SAuCfWEd90CYQy\",\"entity\":\"payment\",\"amount\":45000,\"currency\":\"INR\",\"status\":\"captured\",\"order_id\":\"order_SAuCSpm7x7ap8c\",\"invoice_id\":null,\"international\":false,\"method\":\"upi\",\"amount_refunded\":0,\"refund_status\":null,\"captured\":true,\"description\":null,\"card_id\":null,\"bank\":null,\"wallet\":null,\"vpa\":\"7065221377@pthdfc\",\"email\":\"void@razorpay.com\",\"contact\":\"+917065221377\",\"notes\":[],\"fee\":1062,\"tax\":162,\"error_code\":null,\"error_description\":null,\"error_source\":null,\"error_step\":null,\"error_reason\":null,\"acquirer_data\":{\"rrn\":\"652425709558\",\"upi_transaction_id\":\"4D29C69F8D6265486CFB546576E54044\"},\"created_at\":1769954154,\"upi\":{\"vpa\":\"7065221377@pthdfc\",\"flow\":\"collect\"}}', '2026-02-01 13:56:11', '2026-02-01 13:56:11'),
(50, 120, 'pay_SAukFXXbSLjTVC', 'upi', 'Success', 'Collected', NULL, 900.00, 'INR', 'RazorPay', '{\"razorpay_payment_id\":\"pay_SAukFXXbSLjTVC\",\"razorpay_order_id\":\"order_SAuk6qq76fH6oC\",\"razorpay_signature\":\"ac956d98ab0abf3e6192131198bf0a26c82448f25ffaf84caeb45b0bf02875ca\",\"id\":\"pay_SAukFXXbSLjTVC\",\"entity\":\"payment\",\"amount\":90000,\"currency\":\"INR\",\"status\":\"captured\",\"order_id\":\"order_SAuk6qq76fH6oC\",\"invoice_id\":null,\"international\":false,\"method\":\"upi\",\"amount_refunded\":0,\"refund_status\":null,\"captured\":true,\"description\":null,\"card_id\":null,\"bank\":null,\"wallet\":null,\"vpa\":\"success@razorpay\",\"email\":\"void@razorpay.com\",\"contact\":\"+917065221377\",\"notes\":[],\"fee\":2124,\"tax\":324,\"error_code\":null,\"error_description\":null,\"error_source\":null,\"error_step\":null,\"error_reason\":null,\"acquirer_data\":{\"rrn\":\"986692552228\",\"upi_transaction_id\":\"FD7A3EB4AB18057EB67D57DD1CA63AD5\"},\"created_at\":1769956062,\"upi\":{\"vpa\":\"success@razorpay\",\"flow\":\"intent\"}}', '2026-02-01 14:28:01', '2026-02-01 14:28:01'),
(51, 121, 'pay_SAuonzxU7iOr55', 'netbanking', 'Success', 'Collected', NULL, 450.00, 'INR', 'RazorPay', '{\"razorpay_payment_id\":\"pay_SAuonzxU7iOr55\",\"razorpay_order_id\":\"order_SAuoiUya15qaBJ\",\"razorpay_signature\":\"eeb108706a6c2b66458a4d51dfc9c02c51e069b5db46badedee63a8bcd38ad7b\",\"id\":\"pay_SAuonzxU7iOr55\",\"entity\":\"payment\",\"amount\":45000,\"currency\":\"INR\",\"status\":\"captured\",\"order_id\":\"order_SAuoiUya15qaBJ\",\"invoice_id\":null,\"international\":false,\"method\":\"netbanking\",\"amount_refunded\":0,\"refund_status\":null,\"captured\":true,\"description\":null,\"card_id\":null,\"bank\":\"BARB_R\",\"wallet\":null,\"vpa\":null,\"email\":\"void@razorpay.com\",\"contact\":\"+917065221377\",\"notes\":[],\"fee\":1062,\"tax\":162,\"error_code\":null,\"error_description\":null,\"error_source\":null,\"error_step\":null,\"error_reason\":null,\"acquirer_data\":{\"bank_transaction_id\":\"6118948\"},\"created_at\":1769956320}', '2026-02-01 14:32:20', '2026-02-01 14:32:20'),
(54, 125, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-02-01 17:26:57', '2026-02-01 17:26:57'),
(56, 127, 'pay_SEWYX90saaNZT6', 'upi', 'Success', 'Collected', NULL, 450.00, 'INR', 'RazorPay', '{\"razorpay_payment_id\":\"pay_SEWYX90saaNZT6\",\"razorpay_order_id\":\"order_SEWYKZOm8SB5Mm\",\"razorpay_signature\":\"46bbff977f873a370ad163f0e36dea4e75911b5f97dae73ca0814e0decfee04f\",\"id\":\"pay_SEWYX90saaNZT6\",\"entity\":\"payment\",\"amount\":45000,\"currency\":\"INR\",\"status\":\"captured\",\"order_id\":\"order_SEWYKZOm8SB5Mm\",\"invoice_id\":null,\"international\":false,\"method\":\"upi\",\"amount_refunded\":0,\"refund_status\":null,\"captured\":true,\"description\":null,\"card_id\":null,\"bank\":null,\"wallet\":null,\"vpa\":\"success@razorpay\",\"email\":\"sajid@gmail.com\",\"contact\":\"+917065221377\",\"notes\":[],\"fee\":1062,\"tax\":162,\"error_code\":null,\"error_description\":null,\"error_source\":null,\"error_step\":null,\"error_reason\":null,\"acquirer_data\":{\"rrn\":\"704776325213\",\"upi_transaction_id\":\"342784E8098AD54FEC9679BA75A937C3\"},\"created_at\":1770744238,\"upi\":{\"vpa\":\"success@razorpay\",\"flow\":\"intent\"}}', '2026-02-10 17:24:15', '2026-02-10 17:24:15'),
(57, 128, 'pay_SEjy1J3dp4ZYtL', 'upi', 'Success', 'Collected', NULL, 450.00, 'INR', 'RazorPay', '{\"razorpay_payment_id\":\"pay_SEjy1J3dp4ZYtL\",\"razorpay_order_id\":\"order_SEjxpBjSTMBorc\",\"razorpay_signature\":\"a431536e17dcf122e554ef1f7e69e22dff2d7d2c7d293bf5518d3bb96f7bca69\",\"id\":\"pay_SEjy1J3dp4ZYtL\",\"entity\":\"payment\",\"amount\":45000,\"currency\":\"INR\",\"status\":\"captured\",\"order_id\":\"order_SEjxpBjSTMBorc\",\"invoice_id\":null,\"international\":false,\"method\":\"upi\",\"amount_refunded\":0,\"refund_status\":null,\"captured\":true,\"description\":null,\"card_id\":null,\"bank\":null,\"wallet\":null,\"vpa\":\"success@razorpay\",\"email\":\"void@razorpay.com\",\"contact\":\"+917065221377\",\"notes\":[],\"fee\":1062,\"tax\":162,\"error_code\":null,\"error_description\":null,\"error_source\":null,\"error_step\":null,\"error_reason\":null,\"acquirer_data\":{\"rrn\":\"186401446929\",\"upi_transaction_id\":\"063C2FCDE3F31F861D017AA13F12683E\"},\"created_at\":1770791467,\"upi\":{\"vpa\":\"success@razorpay\",\"flow\":\"intent\"}}', '2026-02-11 06:31:26', '2026-02-11 06:31:26'),
(58, 129, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-02-11 14:34:59', '2026-02-11 14:34:59'),
(59, 130, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-02-11 14:39:27', '2026-02-11 14:39:27'),
(60, 130, 'pay_SEsKIv5OMBFzL3', 'upi', 'Success', 'Collected', NULL, 450.00, 'INR', 'RazorPay', '{\"razorpay_payment_id\":\"pay_SEsKIv5OMBFzL3\",\"razorpay_order_id\":\"order_SEsJvbqly7bOPO\",\"razorpay_signature\":\"a25fed02276ac69e6a4793177c629a4485b2128042bfc55ab59b02f3ceda59d6\",\"id\":\"pay_SEsKIv5OMBFzL3\",\"entity\":\"payment\",\"amount\":45000,\"currency\":\"INR\",\"status\":\"captured\",\"order_id\":\"order_SEsJvbqly7bOPO\",\"invoice_id\":null,\"international\":false,\"method\":\"upi\",\"amount_refunded\":0,\"refund_status\":null,\"captured\":true,\"description\":null,\"card_id\":null,\"bank\":null,\"wallet\":null,\"vpa\":\"sajid.phpmaster@gmailcom\",\"email\":\"sajid@gmail.com\",\"contact\":\"+917065221377\",\"notes\":[],\"fee\":1062,\"tax\":162,\"error_code\":null,\"error_description\":null,\"error_source\":null,\"error_step\":null,\"error_reason\":null,\"acquirer_data\":{\"rrn\":\"463211655521\",\"upi_transaction_id\":\"2AAA2579D05F9DA489E0CDD3A9DAF105\"},\"created_at\":1770820905,\"upi\":{\"vpa\":\"sajid.phpmaster@gmailcom\",\"flow\":\"collect\"}}', '2026-02-11 14:42:01', '2026-02-11 14:42:01'),
(61, 131, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-02-13 03:58:15', '2026-02-13 03:58:15'),
(62, 133, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-02-13 04:05:10', '2026-02-13 04:05:10'),
(63, 134, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-02-13 04:10:50', '2026-02-13 04:10:50'),
(64, 135, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-02-13 04:32:27', '2026-02-13 04:32:27'),
(65, 136, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-02-13 04:33:27', '2026-02-13 04:33:27'),
(66, 137, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-02-13 04:35:22', '2026-02-13 04:35:22'),
(67, 138, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-02-13 04:37:19', '2026-02-13 04:37:19'),
(68, 139, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-02-13 04:42:36', '2026-02-13 04:42:36'),
(69, 140, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-02-13 04:45:44', '2026-02-13 04:45:44'),
(70, 141, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-02-14 13:04:27', '2026-02-14 13:04:27'),
(71, 141, 'pay_SG2HaWTP2Vbz2M', 'upi', 'Success', 'Collected', NULL, 450.00, 'INR', 'RazorPay', '{\"razorpay_payment_id\":\"pay_SG2HaWTP2Vbz2M\",\"razorpay_order_id\":\"order_SG2HE7jv9cTiTP\",\"razorpay_signature\":\"11d52973e3bbd706818125baabaff09f72bdc9948edb25c2661a1c8309cae9b3\",\"id\":\"pay_SG2HaWTP2Vbz2M\",\"entity\":\"payment\",\"amount\":45000,\"currency\":\"INR\",\"status\":\"captured\",\"order_id\":\"order_SG2HE7jv9cTiTP\",\"invoice_id\":null,\"international\":false,\"method\":\"upi\",\"amount_refunded\":0,\"refund_status\":null,\"captured\":true,\"description\":null,\"card_id\":null,\"bank\":null,\"wallet\":null,\"vpa\":\"7065221377@pthdfc\",\"email\":\"sajid@gmail.com\",\"contact\":\"+917065221377\",\"notes\":[],\"fee\":1062,\"tax\":162,\"error_code\":null,\"error_description\":null,\"error_source\":null,\"error_step\":null,\"error_reason\":null,\"acquirer_data\":{\"rrn\":\"301945409097\",\"upi_transaction_id\":\"E9088FB0B89A64C6502DAF6044729C14\"},\"created_at\":1771074307,\"upi\":{\"vpa\":\"7065221377@pthdfc\",\"flow\":\"collect\"}}', '2026-02-14 13:05:26', '2026-02-14 13:05:26'),
(72, 142, NULL, 'COD', 'Success', 'Pending', NULL, NULL, 'INR', NULL, NULL, '2026-04-05 14:40:03', '2026-04-05 14:40:03');

-- --------------------------------------------------------

--
-- Table structure for table `order_tracking`
--

CREATE TABLE `order_tracking` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `message` varchar(500) DEFAULT NULL,
  `status` varchar(50) NOT NULL,
  `datetime` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_tracking`
--

INSERT INTO `order_tracking` (`id`, `order_id`, `message`, `status`, `datetime`, `created_at`, `updated_at`) VALUES
(47, 65, 'Order placed and awaiting confirmation.', 'Pending', '2026-01-20 15:11:52', '2026-01-20 15:11:52', '2026-01-20 15:11:52'),
(49, 67, 'Order placed and awaiting confirmation.', 'Pending', '2026-01-20 15:26:35', '2026-01-20 15:26:35', '2026-01-20 15:26:35'),
(50, 69, 'Order placed and awaiting confirmation.', 'Pending', '2026-01-20 21:17:56', '2026-01-20 15:47:57', '2026-01-20 15:47:57'),
(51, 70, 'Order placed and awaiting confirmation.', 'Pending', '2026-01-21 09:13:16', '2026-01-21 03:43:17', '2026-01-21 03:43:17'),
(52, 71, 'Order placed and awaiting confirmation.', 'Pending', '2026-01-21 11:57:26', '2026-01-21 06:27:26', '2026-01-21 06:27:26'),
(53, 72, 'Order placed and awaiting confirmation.', 'Pending', '2026-01-21 12:01:40', '2026-01-21 06:31:40', '2026-01-21 06:31:40'),
(54, 81, 'Order placed and awaiting confirmation.', 'Pending', '2026-01-21 12:28:11', '2026-01-21 06:58:12', '2026-01-21 06:58:12'),
(55, 81, 'Order confirmed and being prepared.', 'Confirmed', '2026-01-21 12:28:14', '2026-01-21 06:58:15', '2026-01-21 06:58:15'),
(56, 82, 'Order placed and awaiting confirmation.', 'Pending', '2026-01-21 12:35:30', '2026-01-21 07:05:31', '2026-01-21 07:05:31'),
(57, 82, 'Order confirmed and being prepared.', 'Confirmed', '2026-01-21 13:45:44', '2026-01-21 08:15:45', '2026-01-21 08:15:45'),
(58, 83, 'Order placed and awaiting confirmation.', 'Pending', '2026-01-21 13:47:44', '2026-01-21 08:17:44', '2026-01-21 08:17:44'),
(59, 95, 'Order placed and awaiting confirmation.', 'Pending', '2026-01-21 13:49:17', '2026-01-21 08:19:18', '2026-01-21 08:19:18'),
(60, 95, 'Order confirmed and being prepared.', 'Confirmed', '2026-01-21 13:49:35', '2026-01-21 08:19:36', '2026-01-21 08:19:36'),
(61, 96, 'Order placed and awaiting confirmation.', 'Pending', '2026-01-21 13:50:06', '2026-01-21 08:20:07', '2026-01-21 08:20:07'),
(62, 96, 'Order confirmed and being prepared.', 'Confirmed', '2026-01-21 13:50:10', '2026-01-21 08:20:11', '2026-01-21 08:20:11'),
(63, 97, 'Order placed and awaiting confirmation.', 'Pending', '2026-01-24 15:29:00', '2026-01-24 15:29:00', '2026-01-24 15:29:00'),
(64, 98, 'Order placed and awaiting confirmation.', 'Pending', '2026-01-24 15:31:26', '2026-01-24 15:31:26', '2026-01-24 15:31:26'),
(65, 99, 'Order placed and awaiting confirmation.', 'Pending', '2026-01-26 09:52:08', '2026-01-26 04:22:08', '2026-01-26 04:22:08'),
(66, 99, 'Order confirmed and being prepared.', 'Confirmed', '2026-01-26 09:52:12', '2026-01-26 04:22:12', '2026-01-26 04:22:12'),
(67, 100, 'Order placed and awaiting confirmation.', 'Pending', '2026-01-26 09:52:56', '2026-01-26 04:22:56', '2026-01-26 04:22:56'),
(68, 100, 'Order confirmed and being prepared.', 'Confirmed', '2026-01-26 09:53:20', '2026-01-26 04:23:20', '2026-01-26 04:23:20'),
(69, 101, 'Order placed and awaiting confirmation.', 'Pending', '2026-01-26 06:05:53', '2026-01-26 06:05:53', '2026-01-26 06:05:53'),
(70, 102, 'Order placed and awaiting confirmation.', 'Pending', '2026-01-26 06:05:55', '2026-01-26 06:05:55', '2026-01-26 06:05:55'),
(71, 103, 'Order placed and awaiting confirmation.', 'Pending', '2026-01-30 10:46:33', '2026-01-30 05:16:34', '2026-01-30 05:16:34'),
(72, 103, 'Order confirmed and being prepared.', 'Confirmed', '2026-01-30 10:46:45', '2026-01-30 05:16:46', '2026-01-30 05:16:46'),
(73, 104, 'Order placed and awaiting confirmation.', 'Pending', '2026-01-30 12:34:41', '2026-01-30 07:04:42', '2026-01-30 07:04:42'),
(74, 104, 'Order confirmed and being prepared.', 'Confirmed', '2026-01-30 12:34:45', '2026-01-30 07:04:46', '2026-01-30 07:04:46'),
(75, 105, 'Order placed and awaiting confirmation.', 'Pending', '2026-01-30 12:35:27', '2026-01-30 07:05:28', '2026-01-30 07:05:28'),
(76, 105, 'Order confirmed and being prepared.', 'Confirmed', '2026-01-30 12:35:30', '2026-01-30 07:05:31', '2026-01-30 07:05:31'),
(77, 106, 'Order placed and awaiting confirmation.', 'Pending', '2026-01-30 13:19:29', '2026-01-30 07:49:30', '2026-01-30 07:49:30'),
(78, 106, 'Order confirmed and being prepared.', 'Confirmed', '2026-01-30 13:19:36', '2026-01-30 07:49:37', '2026-01-30 07:49:37'),
(79, 107, 'Order placed and awaiting confirmation.', 'Pending', '2026-01-30 14:56:55', '2026-01-30 09:26:56', '2026-01-30 09:26:56'),
(80, 107, 'Order confirmed and being prepared.', 'Confirmed', '2026-01-30 14:57:00', '2026-01-30 09:27:00', '2026-01-30 09:27:00'),
(81, 108, 'Order placed and awaiting confirmation.', 'Pending', '2026-01-30 15:09:17', '2026-01-30 09:39:18', '2026-01-30 09:39:18'),
(82, 108, 'Order confirmed and being prepared.', 'Confirmed', '2026-01-30 15:09:21', '2026-01-30 09:39:22', '2026-01-30 09:39:22'),
(83, 109, 'Order placed and awaiting confirmation.', 'Pending', '2026-01-30 15:12:03', '2026-01-30 09:42:03', '2026-01-30 09:42:03'),
(84, 109, 'Order confirmed and being prepared.', 'Confirmed', '2026-01-30 15:12:09', '2026-01-30 09:42:10', '2026-01-30 09:42:10'),
(85, 110, 'Order placed and awaiting confirmation.', 'Pending', '2026-01-30 14:38:09', '2026-01-30 14:38:10', '2026-01-30 14:38:10'),
(86, 110, 'Order confirmed and being prepared.', 'Confirmed', '2026-01-30 14:38:24', '2026-01-30 14:38:25', '2026-01-30 14:38:25'),
(87, 111, 'Order placed and awaiting confirmation.', 'Pending', '2026-01-30 16:08:26', '2026-01-30 16:08:27', '2026-01-30 16:08:27'),
(88, 112, 'Order placed and awaiting confirmation.', 'Pending', '2026-02-01 11:07:47', '2026-02-01 05:37:47', '2026-02-01 05:37:47'),
(89, 112, 'Order confirmed and being prepared.', 'Confirmed', '2026-02-01 11:12:23', '2026-02-01 05:42:23', '2026-02-01 05:42:23'),
(90, 113, 'Order placed and awaiting confirmation.', 'Pending', '2026-02-01 11:42:32', '2026-02-01 06:12:32', '2026-02-01 06:12:32'),
(91, 113, 'Order confirmed and being prepared.', 'Confirmed', '2026-02-01 16:30:23', '2026-02-01 11:00:24', '2026-02-01 11:00:24'),
(94, 115, 'Order placed and awaiting confirmation.', 'Pending', '2026-02-01 18:52:48', '2026-02-01 13:22:49', '2026-02-01 13:22:49'),
(95, 115, 'Order confirmed and being prepared.', 'Confirmed', '2026-02-01 18:54:37', '2026-02-01 13:24:38', '2026-02-01 13:24:38'),
(96, 116, 'Order placed and awaiting confirmation.', 'Pending', '2026-02-01 18:55:23', '2026-02-01 13:25:23', '2026-02-01 13:25:23'),
(97, 116, 'Order confirmed and being prepared.', 'Confirmed', '2026-02-01 18:59:11', '2026-02-01 13:29:12', '2026-02-01 13:29:12'),
(98, 119, 'Order placed and awaiting confirmation.', 'Pending', '2026-02-01 19:24:01', '2026-02-01 13:54:02', '2026-02-01 13:54:02'),
(99, 119, 'Order confirmed and being prepared.', 'Confirmed', '2026-02-01 19:26:10', '2026-02-01 13:56:11', '2026-02-01 13:56:11'),
(100, 120, 'Order placed and awaiting confirmation.', 'Pending', '2026-02-01 14:27:19', '2026-02-01 14:27:20', '2026-02-01 14:27:20'),
(101, 120, 'Order confirmed and being prepared.', 'Confirmed', '2026-02-01 14:28:02', '2026-02-01 14:28:02', '2026-02-01 14:28:02'),
(102, 121, 'Order placed and awaiting confirmation.', 'Pending', '2026-02-01 14:31:49', '2026-02-01 14:31:49', '2026-02-01 14:31:49'),
(103, 121, 'Order confirmed and being prepared.', 'Confirmed', '2026-02-01 14:32:21', '2026-02-01 14:32:21', '2026-02-01 14:32:21'),
(109, 125, 'Order placed and awaiting confirmation.', 'Pending', '2026-02-01 17:26:28', '2026-02-01 17:26:29', '2026-02-01 17:26:29'),
(110, 125, 'Order confirmed and being prepared.', 'Confirmed', '2026-02-01 17:26:58', '2026-02-01 17:26:58', '2026-02-01 17:26:58'),
(113, 127, 'Order placed and awaiting confirmation.', 'Pending', '2026-02-10 22:53:41', '2026-02-10 17:23:41', '2026-02-10 17:23:41'),
(114, 127, 'Order confirmed and being prepared.', 'Confirmed', '2026-02-10 22:54:16', '2026-02-10 17:24:16', '2026-02-10 17:24:16'),
(115, 128, 'Order placed and awaiting confirmation.', 'Pending', '2026-02-11 06:30:41', '2026-02-11 06:30:42', '2026-02-11 06:30:42'),
(116, 128, 'Order confirmed and being prepared.', 'Confirmed', '2026-02-11 06:31:27', '2026-02-11 06:31:27', '2026-02-11 06:31:27'),
(117, 129, 'Order placed and awaiting confirmation.', 'Pending', '2026-02-11 20:04:47', '2026-02-11 14:34:47', '2026-02-11 14:34:47'),
(118, 129, 'Order confirmed and being prepared.', 'Confirmed', '2026-02-11 20:04:59', '2026-02-11 14:34:59', '2026-02-11 14:34:59'),
(119, 130, 'Order placed and awaiting confirmation.', 'Pending', '2026-02-11 20:08:51', '2026-02-11 14:38:51', '2026-02-11 14:38:51'),
(120, 130, 'Order confirmed and being prepared.', 'Confirmed', '2026-02-11 20:09:27', '2026-02-11 14:39:28', '2026-02-11 14:39:28'),
(121, 131, 'Order placed and awaiting confirmation.', 'Pending', '2026-02-13 09:27:50', '2026-02-13 03:57:49', '2026-02-13 03:57:49'),
(122, 131, 'Order confirmed and being prepared.', 'Confirmed', '2026-02-13 09:28:16', '2026-02-13 03:58:15', '2026-02-13 03:58:15'),
(123, 133, 'Order placed and awaiting confirmation.', 'Pending', '2026-02-13 09:34:57', '2026-02-13 04:04:56', '2026-02-13 04:04:56'),
(124, 133, 'Order confirmed and being prepared.', 'Confirmed', '2026-02-13 09:35:11', '2026-02-13 04:05:10', '2026-02-13 04:05:10'),
(125, 134, 'Order placed and awaiting confirmation.', 'Pending', '2026-02-13 09:36:23', '2026-02-13 04:06:22', '2026-02-13 04:06:22'),
(126, 134, 'Order confirmed and being prepared.', 'Confirmed', '2026-02-13 09:40:51', '2026-02-13 04:10:50', '2026-02-13 04:10:50'),
(127, 135, 'Order placed and awaiting confirmation.', 'Pending', '2026-02-13 10:01:28', '2026-02-13 04:31:27', '2026-02-13 04:31:27'),
(128, 135, 'Order confirmed and being prepared.', 'Confirmed', '2026-02-13 10:02:28', '2026-02-13 04:32:27', '2026-02-13 04:32:27'),
(129, 136, 'Order placed and awaiting confirmation.', 'Pending', '2026-02-13 10:03:25', '2026-02-13 04:33:25', '2026-02-13 04:33:25'),
(130, 136, 'Order confirmed and being prepared.', 'Confirmed', '2026-02-13 10:03:28', '2026-02-13 04:33:28', '2026-02-13 04:33:28'),
(131, 137, 'Order placed and awaiting confirmation.', 'Pending', '2026-02-13 10:05:20', '2026-02-13 04:35:19', '2026-02-13 04:35:19'),
(132, 137, 'Order confirmed and being prepared.', 'Confirmed', '2026-02-13 10:05:23', '2026-02-13 04:35:22', '2026-02-13 04:35:22'),
(133, 138, 'Order placed and awaiting confirmation.', 'Pending', '2026-02-13 10:07:15', '2026-02-13 04:37:15', '2026-02-13 04:37:15'),
(134, 138, 'Order confirmed and being prepared.', 'Confirmed', '2026-02-13 10:07:20', '2026-02-13 04:37:19', '2026-02-13 04:37:19'),
(135, 139, 'Order placed and awaiting confirmation.', 'Pending', '2026-02-13 10:11:37', '2026-02-13 04:41:37', '2026-02-13 04:41:37'),
(136, 139, 'Order confirmed and being prepared.', 'Confirmed', '2026-02-13 10:12:37', '2026-02-13 04:42:37', '2026-02-13 04:42:37'),
(137, 140, 'Order placed and awaiting confirmation.', 'Pending', '2026-02-13 10:15:33', '2026-02-13 04:45:33', '2026-02-13 04:45:33'),
(138, 140, 'Order confirmed and being prepared.', 'Confirmed', '2026-02-13 10:15:45', '2026-02-13 04:45:44', '2026-02-13 04:45:44'),
(139, 141, 'Order placed and awaiting confirmation.', 'Pending', '2026-02-14 13:04:16', '2026-02-14 13:04:17', '2026-02-14 13:04:17'),
(140, 141, 'Order confirmed and being prepared.', 'Confirmed', '2026-02-14 13:04:28', '2026-02-14 13:04:29', '2026-02-14 13:04:29'),
(141, 142, 'Order placed and awaiting confirmation.', 'Pending', '2026-04-05 14:39:44', '2026-04-05 14:39:44', '2026-04-05 14:39:44'),
(142, 142, 'Order confirmed and being prepared.', 'Confirmed', '2026-04-05 14:40:03', '2026-04-05 14:40:04', '2026-04-05 14:40:04');

-- --------------------------------------------------------

--
-- Table structure for table `otp_services`
--

CREATE TABLE `otp_services` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `purpose` varchar(100) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `value` varchar(100) DEFAULT NULL,
  `otp_hash` varchar(191) NOT NULL,
  `attempts` int(11) DEFAULT NULL,
  `max_attempts` int(11) DEFAULT NULL,
  `expires_at` varchar(255) DEFAULT NULL,
  `is_used` tinyint(1) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `otp_services`
--

INSERT INTO `otp_services` (`id`, `purpose`, `name`, `value`, `otp_hash`, `attempts`, `max_attempts`, `expires_at`, `is_used`, `created_at`, `updated_at`) VALUES
(1, 'login', 'email', 'sajid.phpmaster@gmail.com', 'd85e52a9407c72c4f36689e2.1324ab995181e95bddea5c6c7923887f.ab0328560280', 1, 5, '2026-01-20T15:17:16.117Z', 1, '2026-01-20 15:02:17', '2026-01-20 15:02:45'),
(2, 'login', 'email', 'sajid.phpmaster@gmail.com', 'a7f18489fe5a1d280196241e.b807505e73c6b15a49f83797f6ea338c.78fbc7142f29', 2, 5, '2026-01-20T15:20:56.637Z', 1, '2026-01-20 15:05:57', '2026-01-20 15:06:12'),
(3, 'login', 'email', 'sajid.phpmaster@gmail.com', 'd2efcc41e5659fc7ef541dac.42bbb35e463ad45b2c0ed295114651bb.e8790a763c05', 0, 5, '2026-01-20T15:40:33.105Z', 0, '2026-01-20 15:25:34', '2026-01-20 15:25:34'),
(4, 'login', 'email', 'sajid.phpmaster@gmail.com', 'e1f552f37d93904c0055f321.1c8241370238c03fdf1dff258e8f98bb.162a242fc081', 0, 5, '2026-01-20T15:40:36.183Z', 0, '2026-01-20 15:25:36', '2026-01-20 15:25:36'),
(5, 'login', 'email', 'sajid.phpmaster@gmail.com', 'f6c227da5cc42496f3febcbd.4f5e59a0f6d186e8bdc466abf2ce9f7a.948e28d692cb', 1, 5, '2026-01-24T15:43:34.913Z', 1, '2026-01-24 15:28:35', '2026-01-24 15:28:51'),
(6, 'login', 'email', 'sajid.phpmaster@gmail.com', 'e8ed86efc6baaed5bb9fa4f9.b81ce42a9b5a271565dd299fdc0df1cc.026abe08c0b8', 1, 5, '2026-01-24T15:45:23.618Z', 1, '2026-01-24 15:30:24', '2026-01-24 15:31:14'),
(7, 'login', 'email', 'sajid.phpmaster@gmail.com', '91ac32240949c01e39f3e816.f6c5fc4e8f9c787285a1aeb78a02706f.49e61b12568c', 1, 5, '2026-01-30T05:28:52.228Z', 1, '2026-01-30 05:13:53', '2026-01-30 05:14:30'),
(8, 'login', 'email', 'sajid.phpmaster@gmail.com', '262f25dcf752c5373e3cbf3c.d08f69618f49e81125bbb3a05e5737a5.d2a68d5d9aba', 1, 5, '2026-01-30T07:19:18.099Z', 1, '2026-01-30 07:04:19', '2026-01-30 07:04:36'),
(9, 'login', 'email', 'krisha@gmail.com', 'a36e83f0e0f170533ca7f1af.3ee20ad1740be6e7fc700820ac36b66b.d82031457cae', 0, 5, '2026-02-01T14:08:41.877Z', 0, '2026-02-01 13:53:42', '2026-02-01 13:53:42'),
(10, 'login', 'email', 'Upstoxsalman@gmail.com', '17647c4de9341eb9a540f824.b656e4d6c5fd44fe1b1a0ef605bfaf1c.158da7642899', 1, 5, '2026-02-01T14:48:50.051Z', 1, '2026-02-01 14:33:51', '2026-02-01 14:34:04'),
(11, 'login', 'email', 'sajid.sa@gmail.com', '44c9fe9c7a5af41854a0eafa.9d2eeba7dbc441a743090558cbefd939.e555e3982d86', 0, 5, '2026-02-01T17:18:27.199Z', 0, '2026-02-01 17:03:28', '2026-02-01 17:03:28'),
(12, 'login', 'email', 'admin@miriluxe.com', '9fdb5e83dbcd9975676a6aff.d8f290ee9266e692c1cfbe40575dd1f9.783ef8d1a790', 0, 5, '2026-02-10T17:49:22.262Z', 0, '2026-02-10 17:34:22', '2026-02-10 17:34:22'),
(13, 'login', 'email', 'sajid.phpm6aster@gmail.com', 'fb7798bfae9a0b26ba7a601e.14a1443b6024ae1ff4f5a6877500e77f.560e41228994', 0, 5, '2026-02-11T06:45:11.081Z', 0, '2026-02-11 06:30:12', '2026-02-11 06:30:12');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `email` varchar(191) NOT NULL,
  `phone_no` varchar(15) DEFAULT NULL,
  `is_email_verified` tinyint(1) DEFAULT 0,
  `is_phone_verified` tinyint(1) DEFAULT 0,
  `account_status` enum('enabled','disabled') DEFAULT 'enabled',
  `password` varchar(255) DEFAULT NULL,
  `user_role` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `full_name`, `email`, `phone_no`, `is_email_verified`, `is_phone_verified`, `account_status`, `password`, `user_role`, `created_at`, `updated_at`) VALUES
(49, 'Sajid Ali', 'sajid.phpmaster@gmail.com', '7065221377', 0, 0, 'enabled', NULL, 'User', '2026-01-17 09:11:12', '2026-02-10 10:55:03'),
(50, 'Krishan', 'mark.phpmaster@gmail.com', '7065221371', 0, 0, 'enabled', NULL, 'User', '2026-01-17 14:00:36', '2026-02-10 10:55:03'),
(51, 'Aman', 'sajid.rapidexworldwide@gmail.com', '8527637845', 0, 0, 'enabled', NULL, 'User', '2026-01-20 15:26:27', '2026-02-10 10:55:03'),
(52, 'Aman', 'aman@gmail.com', '7126454545', 0, 0, 'enabled', NULL, 'User', '2026-01-20 15:47:43', '2026-02-10 10:55:03'),
(53, 'Krishan', 'sajid.globalheight@gmail.com', '6205881326', 0, 0, 'enabled', NULL, 'User', '2026-01-30 09:26:47', '2026-02-10 10:55:03'),
(54, 'Krishan', 'krishan@gmail.com', '7054646546', 0, 0, 'enabled', NULL, 'User', '2026-01-30 09:39:01', '2026-02-10 10:55:03'),
(55, 'Krishan', 'sajid.globalheight1@gmail.com', '6205881322', 0, 0, 'enabled', NULL, 'User', '2026-01-30 09:41:59', '2026-02-10 10:55:03'),
(56, 'Aman', 'aman1@gmail.com', '7546464455', 0, 0, 'enabled', NULL, 'User', '2026-01-30 12:43:36', '2026-02-10 10:55:03'),
(57, 'Salman ', 'CEO.sharpedge@gmail.com', '7078240271', 0, 0, 'enabled', NULL, 'User', '2026-01-30 14:37:51', '2026-02-10 10:55:03'),
(58, 'Sajid', 'krishan@gmai.com', '4065221377', 0, 0, 'enabled', NULL, 'User', '2026-01-30 16:08:16', '2026-02-10 10:55:03'),
(59, 'Sajid Ali', 'krisha1@gmail.com', '7061221377', 0, 0, 'enabled', NULL, 'User', '2026-02-01 13:53:57', '2026-02-10 10:55:03'),
(60, 'Sajid Ali', 'sajid@gmail.com', '7065021377', 0, 0, 'enabled', NULL, 'User', '2026-02-01 14:26:58', '2026-02-10 10:55:03'),
(61, 'Krishan', 'Krishaa@gmail.com', '7078888888', 0, 0, 'enabled', NULL, 'User', '2026-02-01 14:31:38', '2026-02-10 10:55:03'),
(63, 'SALMAN', 'S45GGG6@GMAIL.COM', '7078840271', 0, 0, 'enabled', NULL, 'User', '2026-02-01 15:34:35', '2026-02-10 10:55:03'),
(64, 'Sajid', 'sajid.sa@gmail.com', '7065221372', 0, 0, 'enabled', NULL, 'User', '2026-02-01 17:03:42', '2026-02-10 10:55:03'),
(65, 'Sajid', 'sad@g.xom', '3222222222', 0, 0, 'enabled', NULL, 'User', '2026-02-01 17:26:16', '2026-02-10 10:55:03'),
(67, 'MiriLuxe', 'admin@miriluxe.com', '6205844545', 0, 0, 'enabled', '$2a$12$/f5rN8DhfdJPAqTbIm31GONAVul9.QNbBSoJJ/B0.xggypjwcx1P2', 'Admin', '2026-01-17 09:11:12', '2026-02-10 11:06:11'),
(68, 'Krishan', 'krish1an@gmail.com', '7065221122', 0, 0, 'enabled', NULL, NULL, '2026-02-11 05:59:27', '2026-02-11 05:59:27'),
(69, 'Sajid', 'sajidphpm6aster@gmail.com', '7065021370', 0, 0, 'enabled', NULL, NULL, '2026-02-11 06:30:29', '2026-02-11 06:30:29'),
(70, 'Krishan', 'sajid@gma8l.fom', '7975218188', 0, 0, 'enabled', NULL, NULL, '2026-04-05 14:39:20', '2026-04-05 14:39:20');

-- --------------------------------------------------------

--
-- Table structure for table `user_addresses`
--

CREATE TABLE `user_addresses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `address_line` varchar(255) NOT NULL,
  `city` varchar(100) NOT NULL,
  `state` varchar(100) NOT NULL,
  `pincode` varchar(6) NOT NULL,
  `country` varchar(100) DEFAULT 'India',
  `address_type` enum('home','office','other') DEFAULT 'home',
  `is_default` tinyint(1) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_addresses`
--

INSERT INTO `user_addresses` (`id`, `user_id`, `address_line`, `city`, `state`, `pincode`, `country`, `address_type`, `is_default`, `created_at`, `updated_at`) VALUES
(28, 49, 'House No. 702, Gali No. 11', 'Dwarka', 'Delhi', '110011', 'India', 'home', 0, '2026-01-17 09:11:13', '2026-01-17 09:11:13'),
(29, 50, 'House No. 702, Gali No. 11', 'Dwarka', 'Delhi', '110011', 'India', 'home', 0, '2026-01-17 14:00:36', '2026-01-17 14:00:36'),
(30, 51, 'House No. 702, Gali No. 11', 'West Delhi', 'Delhi', '110058', 'India', 'home', 0, '2026-01-20 15:26:28', '2026-01-20 15:26:28'),
(31, 52, 'Flat No. 702, Gali No. 11', 'Central Delhi', 'Delhi', '110011', 'India', 'home', 0, '2026-01-20 15:47:43', '2026-01-20 15:47:43'),
(32, 53, 'House No. 702, Gali No. 11', 'North West Delhi', 'Delhi', '110056', 'India', 'home', 0, '2026-01-30 09:26:47', '2026-01-30 09:26:47'),
(33, 54, 'House No. 702, Gali No .11', 'Central Delhi', 'Delhi', '110011', 'India', 'home', 0, '2026-01-30 09:39:01', '2026-01-30 09:39:01'),
(34, 55, 'House No. 702, Gali No. 11', 'North West Delhi', 'Delhi', '110056', 'India', 'home', 0, '2026-01-30 09:41:59', '2026-01-30 09:41:59'),
(35, 56, 'House No. 702, Gali NO. 11', 'Central Delhi', 'Delhi', '110055', 'India', 'home', 0, '2026-01-30 12:43:37', '2026-01-30 12:43:37'),
(36, 57, 'Salman', 'Aligarh', 'Uttar Pradesh', '202001', 'India', 'home', 0, '2026-01-30 14:37:53', '2026-01-30 14:37:53'),
(37, 58, 'House No. 702, Gali No. 11, Near Fun Food Village', 'South West Delhi', 'Delhi', '110037', 'India', 'home', 0, '2026-01-30 16:08:17', '2026-01-30 16:08:17'),
(38, 59, 'House NO. 7022, Gali No. 11', 'South West Delhi', 'Delhi', '110022', 'India', 'home', 0, '2026-02-01 13:53:57', '2026-02-01 13:53:57'),
(39, 60, 'House No 702, Gali 11', 'North East Delhi', 'Delhi', '110032', 'India', 'home', 0, '2026-02-01 14:27:01', '2026-02-01 14:27:01'),
(40, 61, 'House No. 702 Gali ', 'North East Delhi', 'Delhi', '110032', 'India', 'home', 0, '2026-02-01 14:31:39', '2026-02-01 14:31:39'),
(42, 63, 'SALMAN', 'Aligarh', 'Uttar Pradesh', '202001', 'India', 'home', 0, '2026-02-01 15:34:36', '2026-02-01 15:34:36'),
(43, 64, 'House No. 702, Gali No. 11, Near Fun Food Village', 'South West Delhi', 'Delhi', '110037', 'India', 'home', 0, '2026-02-01 17:03:43', '2026-02-01 17:03:43'),
(44, 67, 'House No. 702, Gali No. 11, Near Fun Food Village', 'South West Delhi', 'Delhi', '110037', 'India', 'home', 0, '2026-02-01 17:26:17', '2026-02-10 16:51:31'),
(45, 68, 'House No. 702, Gali No. 11, Near Fun Food Village', 'Kapashera', 'Delhi', '110021', 'India', 'home', 0, '2026-02-11 05:59:27', '2026-02-11 05:59:27'),
(46, 69, 'House No. 702, Gali No. 11, Near Fun Food Village', 'South West Delhi', 'Delhi', '110037', 'India', 'home', 0, '2026-02-11 06:30:30', '2026-02-11 06:30:30'),
(47, 70, 'House no. 22', 'South West Delhi', 'Delhi', '110022', 'India', 'home', 0, '2026-04-05 14:39:22', '2026-04-05 14:39:22');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `coupons`
--
ALTER TABLE `coupons`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `enquiries`
--
ALTER TABLE `enquiries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_number` (`order_number`),
  ADD UNIQUE KEY `order_number_2` (`order_number`),
  ADD UNIQUE KEY `order_token` (`order_token`),
  ADD KEY `idx_orders_user_id` (`user_id`);

--
-- Indexes for table `order_addresses`
--
ALTER TABLE `order_addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_order_addresses_order_id` (`order_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_order_items_order_id` (`order_id`),
  ADD KEY `idx_order_items_product_id` (`product_id`);

--
-- Indexes for table `order_logs`
--
ALTER TABLE `order_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_order_logs_order_id` (`order_id`);

--
-- Indexes for table `order_payments`
--
ALTER TABLE `order_payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_order_payments_order_id` (`order_id`),
  ADD KEY `idx_order_payments_transaction_id` (`transaction_id`);

--
-- Indexes for table `order_tracking`
--
ALTER TABLE `order_tracking`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_order_tracking_order_id` (`order_id`);

--
-- Indexes for table `otp_services`
--
ALTER TABLE `otp_services`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `phone_no` (`phone_no`);

--
-- Indexes for table `user_addresses`
--
ALTER TABLE `user_addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_user_address_user` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `coupons`
--
ALTER TABLE `coupons`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `enquiries`
--
ALTER TABLE `enquiries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=76;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=143;

--
-- AUTO_INCREMENT for table `order_addresses`
--
ALTER TABLE `order_addresses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=166;

--
-- AUTO_INCREMENT for table `order_logs`
--
ALTER TABLE `order_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `order_payments`
--
ALTER TABLE `order_payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=73;

--
-- AUTO_INCREMENT for table `order_tracking`
--
ALTER TABLE `order_tracking`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=143;

--
-- AUTO_INCREMENT for table `otp_services`
--
ALTER TABLE `otp_services`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=71;

--
-- AUTO_INCREMENT for table `user_addresses`
--
ALTER TABLE `user_addresses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `order_addresses`
--
ALTER TABLE `order_addresses`
  ADD CONSTRAINT `order_addresses_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `order_payments`
--
ALTER TABLE `order_payments`
  ADD CONSTRAINT `order_payments_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `order_tracking`
--
ALTER TABLE `order_tracking`
  ADD CONSTRAINT `order_tracking_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `user_addresses`
--
ALTER TABLE `user_addresses`
  ADD CONSTRAINT `fk_user_address_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
