-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 22, 2025 at 07:19 PM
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
-- Database: `rasmikit`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `ip` varchar(255) NOT NULL,
  `login` enum('panel','google') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `name`, `email`, `password`, `phone`, `ip`, `login`, `created_at`, `updated_at`) VALUES
(1, 'یوسوف', 'rasmioficall@gmail.com', '$2y$12$jLgZblpdNdbkF.IIvWkYfe4sPGNSA/tQoykh0B1ZgwUTCI3XQLS2a', '09037301990', 'f17f5a53e4ad9d5b893124c5d527e81a', 'panel', NULL, '2025-06-22 13:48:57');

-- --------------------------------------------------------

--
-- Table structure for table `attr__categories`
--

CREATE TABLE `attr__categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `show` enum('0','1') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attr__categorie_sets`
--

CREATE TABLE `attr__categorie_sets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `id_categorie` bigint(20) UNSIGNED NOT NULL,
  `id_attr_categorie` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attr__categorie__vals`
--

CREATE TABLE `attr__categorie__vals` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `val` varchar(255) NOT NULL,
  `id_attr_categorie` bigint(20) UNSIGNED NOT NULL,
  `id_categorie` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `baners`
--

CREATE TABLE `baners` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `image` varchar(3000) NOT NULL,
  `title` varchar(255) NOT NULL,
  `text` varchar(1000) NOT NULL,
  `link_text` varchar(255) NOT NULL,
  `link` varchar(1000) NOT NULL,
  `show` enum('0','1') NOT NULL,
  `type` enum('up','down') NOT NULL,
  `model_size` enum('small','larg','','') NOT NULL,
  `color` enum('black','white','','') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `baners`
--

INSERT INTO `baners` (`id`, `image`, `title`, `text`, `link_text`, `link`, `show`, `type`, `model_size`, `color`, `created_at`, `updated_at`) VALUES
(1, 'http://127.0.0.1:8000/Site/assets/images/demos/demo-13/banners/banner-3.jpg', 'مبل راحتی', 'صندلی و مبل راحتی\r\n<br>\r\nتا 40% تخفیف\r\n', 'خرید', 'http://moradbarghi.ir/', '1', 'up', 'small', 'black', NULL, NULL),
(2, 'http://127.0.0.1:8000/Site/assets/images/demos/demo-13/banners/banner-1.jpg', 'مبل راحتی', 'صندلی و مبل راحتی\r\n<br>\r\nتا 55% تخفیف', 'خرید', 'http://moradbarghi.ir/', '1', 'up', 'small', 'black', NULL, NULL),
(3, 'http://127.0.0.1:8000/Site/assets/images/demos/demo-13/banners/banner-2.jpg', 'مبل راحتی', 'لباس های ویژه در\r\n<br>\r\nکالکشن بهار 1401\r\n<br>\r\nاز 12,000 تومان\r\n\r\n', 'خرید', 'http://moradbarghi.ir/', '1', 'up', 'larg', 'black', NULL, NULL),
(4, 'http://127.0.0.1:8000/Site/assets/images/demos/demo-13/banners/banner-5.png', 'پیشنهادهای فوق العاده\r\n                                    ', 'هدفون های <br>جی بی ال\r\n                                        <br><span>از 59,000 تومان</span>', 'مشاهده', 'http://moradbarghi.ir/', '1', 'down', 'larg', 'white', NULL, NULL),
(5, 'http://127.0.0.1:8000/Site/assets/images/demos/demo-13/banners/banner-4.jpg', 'فروش بهاره نزدیک است', 'تفیف ویژه <br>ساعت های هوشمند <br><span class=\"text-primary\">45% تخفیف</span>\r\n', 'مشاهده', 'http://moradbarghi.ir/', '1', 'down', 'larg', 'black', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `blogs`
--

CREATE TABLE `blogs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `image` varchar(3000) NOT NULL,
  `show` enum('0','1') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `brands__categorie_sets`
--

CREATE TABLE `brands__categorie_sets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `id_categorie` bigint(20) UNSIGNED NOT NULL,
  `id_brands_categorie` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel_cache_baner_down', 'O:39:\"Illuminate\\Database\\Eloquent\\Collection\":2:{s:8:\"\0*\0items\";a:2:{i:0;O:22:\"App\\Models\\Index\\Baner\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:6:\"baners\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:12:{s:2:\"id\";i:4;s:5:\"image\";s:75:\"http://127.0.0.1:8000/Site/assets/images/demos/demo-13/banners/banner-5.png\";s:5:\"title\";s:78:\"پیشنهادهای فوق العاده\r\n                                    \";s:4:\"text\";s:117:\"هدفون های <br>جی بی ال\r\n                                        <br><span>از 59,000 تومان</span>\";s:9:\"link_text\";s:12:\"مشاهده\";s:4:\"link\";s:22:\"http://moradbarghi.ir/\";s:4:\"show\";s:1:\"1\";s:4:\"type\";s:4:\"down\";s:10:\"model_size\";s:4:\"larg\";s:5:\"color\";s:5:\"white\";s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:11:\"\0*\0original\";a:12:{s:2:\"id\";i:4;s:5:\"image\";s:75:\"http://127.0.0.1:8000/Site/assets/images/demos/demo-13/banners/banner-5.png\";s:5:\"title\";s:78:\"پیشنهادهای فوق العاده\r\n                                    \";s:4:\"text\";s:117:\"هدفون های <br>جی بی ال\r\n                                        <br><span>از 59,000 تومان</span>\";s:9:\"link_text\";s:12:\"مشاهده\";s:4:\"link\";s:22:\"http://moradbarghi.ir/\";s:4:\"show\";s:1:\"1\";s:4:\"type\";s:4:\"down\";s:10:\"model_size\";s:4:\"larg\";s:5:\"color\";s:5:\"white\";s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:0:{}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}i:1;O:22:\"App\\Models\\Index\\Baner\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:6:\"baners\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:12:{s:2:\"id\";i:5;s:5:\"image\";s:75:\"http://127.0.0.1:8000/Site/assets/images/demos/demo-13/banners/banner-4.jpg\";s:5:\"title\";s:37:\"فروش بهاره نزدیک است\";s:4:\"text\";s:105:\"تفیف ویژه <br>ساعت های هوشمند <br><span class=\"text-primary\">45% تخفیف</span>\r\n\";s:9:\"link_text\";s:12:\"مشاهده\";s:4:\"link\";s:22:\"http://moradbarghi.ir/\";s:4:\"show\";s:1:\"1\";s:4:\"type\";s:4:\"down\";s:10:\"model_size\";s:4:\"larg\";s:5:\"color\";s:5:\"black\";s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:11:\"\0*\0original\";a:12:{s:2:\"id\";i:5;s:5:\"image\";s:75:\"http://127.0.0.1:8000/Site/assets/images/demos/demo-13/banners/banner-4.jpg\";s:5:\"title\";s:37:\"فروش بهاره نزدیک است\";s:4:\"text\";s:105:\"تفیف ویژه <br>ساعت های هوشمند <br><span class=\"text-primary\">45% تخفیف</span>\r\n\";s:9:\"link_text\";s:12:\"مشاهده\";s:4:\"link\";s:22:\"http://moradbarghi.ir/\";s:4:\"show\";s:1:\"1\";s:4:\"type\";s:4:\"down\";s:10:\"model_size\";s:4:\"larg\";s:5:\"color\";s:5:\"black\";s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:0:{}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}', 1750871923),
('laravel_cache_baner_up', 'O:39:\"Illuminate\\Database\\Eloquent\\Collection\":2:{s:8:\"\0*\0items\";a:3:{i:0;O:22:\"App\\Models\\Index\\Baner\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:6:\"baners\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:12:{s:2:\"id\";i:1;s:5:\"image\";s:75:\"http://127.0.0.1:8000/Site/assets/images/demos/demo-13/banners/banner-3.jpg\";s:5:\"title\";s:17:\"مبل راحتی\";s:4:\"text\";s:60:\"صندلی و مبل راحتی\r\n<br>\r\nتا 40% تخفیف\r\n\";s:9:\"link_text\";s:8:\"خرید\";s:4:\"link\";s:22:\"http://moradbarghi.ir/\";s:4:\"show\";s:1:\"1\";s:4:\"type\";s:2:\"up\";s:10:\"model_size\";s:5:\"small\";s:5:\"color\";s:5:\"black\";s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:11:\"\0*\0original\";a:12:{s:2:\"id\";i:1;s:5:\"image\";s:75:\"http://127.0.0.1:8000/Site/assets/images/demos/demo-13/banners/banner-3.jpg\";s:5:\"title\";s:17:\"مبل راحتی\";s:4:\"text\";s:60:\"صندلی و مبل راحتی\r\n<br>\r\nتا 40% تخفیف\r\n\";s:9:\"link_text\";s:8:\"خرید\";s:4:\"link\";s:22:\"http://moradbarghi.ir/\";s:4:\"show\";s:1:\"1\";s:4:\"type\";s:2:\"up\";s:10:\"model_size\";s:5:\"small\";s:5:\"color\";s:5:\"black\";s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:0:{}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}i:1;O:22:\"App\\Models\\Index\\Baner\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:6:\"baners\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:12:{s:2:\"id\";i:2;s:5:\"image\";s:75:\"http://127.0.0.1:8000/Site/assets/images/demos/demo-13/banners/banner-1.jpg\";s:5:\"title\";s:17:\"مبل راحتی\";s:4:\"text\";s:58:\"صندلی و مبل راحتی\r\n<br>\r\nتا 55% تخفیف\";s:9:\"link_text\";s:8:\"خرید\";s:4:\"link\";s:22:\"http://moradbarghi.ir/\";s:4:\"show\";s:1:\"1\";s:4:\"type\";s:2:\"up\";s:10:\"model_size\";s:5:\"small\";s:5:\"color\";s:5:\"black\";s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:11:\"\0*\0original\";a:12:{s:2:\"id\";i:2;s:5:\"image\";s:75:\"http://127.0.0.1:8000/Site/assets/images/demos/demo-13/banners/banner-1.jpg\";s:5:\"title\";s:17:\"مبل راحتی\";s:4:\"text\";s:58:\"صندلی و مبل راحتی\r\n<br>\r\nتا 55% تخفیف\";s:9:\"link_text\";s:8:\"خرید\";s:4:\"link\";s:22:\"http://moradbarghi.ir/\";s:4:\"show\";s:1:\"1\";s:4:\"type\";s:2:\"up\";s:10:\"model_size\";s:5:\"small\";s:5:\"color\";s:5:\"black\";s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:0:{}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}i:2;O:22:\"App\\Models\\Index\\Baner\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:6:\"baners\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:12:{s:2:\"id\";i:3;s:5:\"image\";s:75:\"http://127.0.0.1:8000/Site/assets/images/demos/demo-13/banners/banner-2.jpg\";s:5:\"title\";s:17:\"مبل راحتی\";s:4:\"text\";s:97:\"لباس های ویژه در\r\n<br>\r\nکالکشن بهار 1401\r\n<br>\r\nاز 12,000 تومان\r\n\r\n\";s:9:\"link_text\";s:8:\"خرید\";s:4:\"link\";s:22:\"http://moradbarghi.ir/\";s:4:\"show\";s:1:\"1\";s:4:\"type\";s:2:\"up\";s:10:\"model_size\";s:4:\"larg\";s:5:\"color\";s:5:\"black\";s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:11:\"\0*\0original\";a:12:{s:2:\"id\";i:3;s:5:\"image\";s:75:\"http://127.0.0.1:8000/Site/assets/images/demos/demo-13/banners/banner-2.jpg\";s:5:\"title\";s:17:\"مبل راحتی\";s:4:\"text\";s:97:\"لباس های ویژه در\r\n<br>\r\nکالکشن بهار 1401\r\n<br>\r\nاز 12,000 تومان\r\n\r\n\";s:9:\"link_text\";s:8:\"خرید\";s:4:\"link\";s:22:\"http://moradbarghi.ir/\";s:4:\"show\";s:1:\"1\";s:4:\"type\";s:2:\"up\";s:10:\"model_size\";s:4:\"larg\";s:5:\"color\";s:5:\"black\";s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:0:{}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}', 1750871923),
('laravel_cache_slider', 'O:39:\"Illuminate\\Database\\Eloquent\\Collection\":2:{s:8:\"\0*\0items\";a:3:{i:0;O:23:\"App\\Models\\Index\\Slider\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:7:\"sliders\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:9:{s:2:\"id\";i:1;s:5:\"image\";s:73:\"http://127.0.0.1:8000/Site/assets/images/demos/demo-13/slider/slide-1.png\";s:5:\"title\";s:26:\"مجموعه پر فروش\";s:4:\"text\";s:420:\"<h1 class=\"intro-title\">جدیدترین پیشنهادات <br>محصولات مک بوک\n                                        <span>\n                                            <sup class=\"font-weight-light\">از</sup>\n                                            <span class=\"text-primary\">999,000<sup>تومان</sup></span>\n                                        </span>\n                                    </h1>\";s:9:\"link_text\";s:8:\"خرید\";s:4:\"link\";s:6:\"test\r\n\";s:4:\"show\";s:1:\"1\";s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:11:\"\0*\0original\";a:9:{s:2:\"id\";i:1;s:5:\"image\";s:73:\"http://127.0.0.1:8000/Site/assets/images/demos/demo-13/slider/slide-1.png\";s:5:\"title\";s:26:\"مجموعه پر فروش\";s:4:\"text\";s:420:\"<h1 class=\"intro-title\">جدیدترین پیشنهادات <br>محصولات مک بوک\n                                        <span>\n                                            <sup class=\"font-weight-light\">از</sup>\n                                            <span class=\"text-primary\">999,000<sup>تومان</sup></span>\n                                        </span>\n                                    </h1>\";s:9:\"link_text\";s:8:\"خرید\";s:4:\"link\";s:6:\"test\r\n\";s:4:\"show\";s:1:\"1\";s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:0:{}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}i:1;O:23:\"App\\Models\\Index\\Slider\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:7:\"sliders\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:9:{s:2:\"id\";i:2;s:5:\"image\";s:73:\"http://127.0.0.1:8000/Site/assets/images/demos/demo-13/slider/slide-3.jpg\";s:5:\"title\";s:26:\"مجموعه پر فروش\";s:4:\"text\";s:425:\"<h1 class=\"intro-title\">جدیدترین محصولات <br>انواع ژاکت\n                                        <span>\n                                            <sup class=\"font-weight-light line-through\">240,000</sup>\n                                            <span class=\"text-primary\">180,000<sup>تومان</sup></span>\n                                        </span>\n                                    </h1>\";s:9:\"link_text\";s:12:\"مشاهده\";s:4:\"link\";s:6:\"test\r\n\";s:4:\"show\";s:1:\"1\";s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:11:\"\0*\0original\";a:9:{s:2:\"id\";i:2;s:5:\"image\";s:73:\"http://127.0.0.1:8000/Site/assets/images/demos/demo-13/slider/slide-3.jpg\";s:5:\"title\";s:26:\"مجموعه پر فروش\";s:4:\"text\";s:425:\"<h1 class=\"intro-title\">جدیدترین محصولات <br>انواع ژاکت\n                                        <span>\n                                            <sup class=\"font-weight-light line-through\">240,000</sup>\n                                            <span class=\"text-primary\">180,000<sup>تومان</sup></span>\n                                        </span>\n                                    </h1>\";s:9:\"link_text\";s:12:\"مشاهده\";s:4:\"link\";s:6:\"test\r\n\";s:4:\"show\";s:1:\"1\";s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:0:{}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}i:2;O:23:\"App\\Models\\Index\\Slider\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:7:\"sliders\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:9:{s:2:\"id\";i:3;s:5:\"image\";s:73:\"http://127.0.0.1:8000/Site/assets/images/demos/demo-13/slider/slide-2.jpg\";s:5:\"title\";s:6:\"تست\";s:4:\"text\";s:441:\"<h1 class=\"intro-title\">جدیدترین پیشنهادات <br>لوازم خارج از منزل\n                                        <span>\n                                            <sup class=\"font-weight-light line-through\">89,000</sup>\n                                            <span class=\"text-primary\">29,000<sup>تومان</sup></span>\n                                        </span>\n                                    </h1>\";s:9:\"link_text\";s:8:\"خرید\";s:4:\"link\";s:6:\"test\r\n\";s:4:\"show\";s:1:\"1\";s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:11:\"\0*\0original\";a:9:{s:2:\"id\";i:3;s:5:\"image\";s:73:\"http://127.0.0.1:8000/Site/assets/images/demos/demo-13/slider/slide-2.jpg\";s:5:\"title\";s:6:\"تست\";s:4:\"text\";s:441:\"<h1 class=\"intro-title\">جدیدترین پیشنهادات <br>لوازم خارج از منزل\n                                        <span>\n                                            <sup class=\"font-weight-light line-through\">89,000</sup>\n                                            <span class=\"text-primary\">29,000<sup>تومان</sup></span>\n                                        </span>\n                                    </h1>\";s:9:\"link_text\";s:8:\"خرید\";s:4:\"link\";s:6:\"test\r\n\";s:4:\"show\";s:1:\"1\";s:10:\"created_at\";N;s:10:\"updated_at\";N;}s:10:\"\0*\0changes\";a:0:{}s:11:\"\0*\0previous\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:27:\"\0*\0relationAutoloadCallback\";N;s:26:\"\0*\0relationAutoloadContext\";N;s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:0:{}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}', 1750871923);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `parent` bigint(20) UNSIGNED DEFAULT NULL,
  `description` varchar(250) NOT NULL,
  `image` varchar(3000) NOT NULL,
  `icon` varchar(255) NOT NULL,
  `show` enum('0','1') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `title`, `parent`, `description`, `image`, `icon`, `show`, `created_at`, `updated_at`) VALUES
(5, 'لباس', NULL, 'http://127.0.0.1:8000/Site/assets/images/demos/demo-13/cats/1.jpg', 'http://127.0.0.1:8000/Site/assets/images/demos/demo-13/cats/1.jpg', 'test', '1', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ip_users`
--

CREATE TABLE `ip_users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `session_id` varchar(255) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `verification_code` varchar(255) DEFAULT NULL,
  `code_expires_at` timestamp NULL DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `last_activity` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_06_08_130126_create_sliders_table', 1),
(5, '2025_06_08_130151_create_baners_table', 1),
(6, '2025_06_08_130204_create_products_table', 1),
(7, '2025_06_08_130249_create_categories_table', 1),
(8, '2025_06_08_130310_create_attr__categories_table', 1),
(9, '2025_06_08_130321_create_attr__categorie_sets_table', 1),
(10, '2025_06_08_130335_create_attr__categorie__vals_table', 1),
(11, '2025_06_08_130442_create_brands_table', 1),
(12, '2025_06_08_130451_create_brands__categorie_sets_table', 1),
(13, '2025_06_08_130515_create_blogs_table', 1),
(14, '2025_06_22_135334_create_admins_table', 2);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `title_seo` varchar(255) NOT NULL,
  `album` text NOT NULL,
  `price` text NOT NULL,
  `date` varchar(255) NOT NULL,
  `off` int(11) NOT NULL,
  `property` varchar(2000) NOT NULL,
  `amazing_date` varchar(255) NOT NULL,
  `amazing` enum('0','1') NOT NULL,
  `description` longtext NOT NULL,
  `description_seo` varchar(255) NOT NULL,
  `description_small` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('OgK7VjWMujRUXwRbrzzpED0xQgHeCUUC6uHzg6na', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36', 'ZXlKcGRpSTZJamRQTmtoS1NGUmhaVk5YVkV3dlFrVlFSbWhXZVVFOVBTSXNJblpoYkhWbElqb2lWbUZKUzI1NVNqSXdZa05MUld4T056QTRRWFpOYVhOblJVOVZaM05DYnl0aVdVcFVjMFEwWkVkM01rTmpZa0VyY2xReVEzWmlTbVJ0VFdaaVZtdEVWakpJTkZkMWN6a3JabmwwTTNOM2VqSTJlRzl2UkdaU2IxZzNkalY1YlRSTkwyUlRTM1ZOTUVGWlpGbG1OSGxxV0ROWFpuZG1OVnBLZUVreFkzWm1jbmcwWW04MVExRlBjR2QxVDFCdGMweDZTVlpGUkM5MmNUWnNNSEZKU0daMUwwbG5TV2x3VTFwSlZYTnlkemRpWVU5aWNtRlZjWEp2SzBWYWIyNVVSaTkzTDJ4TlQxRnZRMWRyUVVNeWNXaDNSRmgzU3pKcVdVRjFlSGhuTnpKSVUwRkJaMWhzVlhjNGMxRkxObEkxUVVsUlEzTmlhMmRNVkdWWlN6bGFjVkEwVUhkMU5FNHdPSGxhZUVSRVVHMU9VbkZIVm5CNlNtRlpkelIyWWxOWFVUY3hNbTV2VlhnNWRUVnphMlZIU1VkSVNrOUpWWGwyUW5nd0swYzRWa014TTNObWN6ZE1WRTFqVnpWTVp6ZGhVVWRUUlVKTVZreG1NaTlJZFVvMlIyTkJVbkpFT0VjeE1taHFSVE5UYm1vNVQxUlpjQzgwYkhWTWR6a3hUR1pOY1RWaVZFRldkeXRCVkZwR2FITjVhVmR4VUVVeFNYRmpUUzgxTlhWbFpWWmFUWFZDWW10RGFXVTFMM00yUVQwaUxDSnRZV01pT2lJeFlXWXlNekE0T0dFMU56azJaV1kyWXpCa09EazVOREUxWkRsaVpERXpZVGhsWXpNMU56QXpOalUyWkdRMk9UTTFZemhpWm1FMlpUazJaakF3TURObUlpd2lkR0ZuSWpvaUluMD0=', 1750612737);

-- --------------------------------------------------------

--
-- Table structure for table `sliders`
--

CREATE TABLE `sliders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `image` varchar(3000) NOT NULL,
  `title` varchar(255) NOT NULL,
  `text` varchar(3000) NOT NULL,
  `link_text` varchar(255) NOT NULL,
  `link` varchar(1000) NOT NULL,
  `show` enum('0','1') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sliders`
--

INSERT INTO `sliders` (`id`, `image`, `title`, `text`, `link_text`, `link`, `show`, `created_at`, `updated_at`) VALUES
(1, 'http://127.0.0.1:8000/Site/assets/images/demos/demo-13/slider/slide-1.png', 'مجموعه پر فروش', '<h1 class=\"intro-title\">جدیدترین پیشنهادات <br>محصولات مک بوک\n                                        <span>\n                                            <sup class=\"font-weight-light\">از</sup>\n                                            <span class=\"text-primary\">999,000<sup>تومان</sup></span>\n                                        </span>\n                                    </h1>', 'خرید', 'test\r\n', '1', NULL, NULL),
(2, 'http://127.0.0.1:8000/Site/assets/images/demos/demo-13/slider/slide-3.jpg', 'مجموعه پر فروش', '<h1 class=\"intro-title\">جدیدترین محصولات <br>انواع ژاکت\n                                        <span>\n                                            <sup class=\"font-weight-light line-through\">240,000</sup>\n                                            <span class=\"text-primary\">180,000<sup>تومان</sup></span>\n                                        </span>\n                                    </h1>', 'مشاهده', 'test\r\n', '1', NULL, NULL),
(3, 'http://127.0.0.1:8000/Site/assets/images/demos/demo-13/slider/slide-2.jpg', 'تست', '<h1 class=\"intro-title\">جدیدترین پیشنهادات <br>لوازم خارج از منزل\n                                        <span>\n                                            <sup class=\"font-weight-light line-through\">89,000</sup>\n                                            <span class=\"text-primary\">29,000<sup>تومان</sup></span>\n                                        </span>\n                                    </h1>', 'خرید', 'test\r\n', '1', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `phone` int(11) NOT NULL,
  `level` varchar(255) NOT NULL DEFAULT '1',
  `password` varchar(255) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admins_email_unique` (`email`);

--
-- Indexes for table `attr__categories`
--
ALTER TABLE `attr__categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `attr__categorie_sets`
--
ALTER TABLE `attr__categorie_sets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `attr__categorie_sets_id_categorie_foreign` (`id_categorie`),
  ADD KEY `attr__categorie_sets_id_attr_categorie_foreign` (`id_attr_categorie`);

--
-- Indexes for table `attr__categorie__vals`
--
ALTER TABLE `attr__categorie__vals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `attr__categorie__vals_id_attr_categorie_foreign` (`id_attr_categorie`),
  ADD KEY `attr__categorie__vals_id_categorie_foreign` (`id_categorie`);

--
-- Indexes for table `baners`
--
ALTER TABLE `baners`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `blogs`
--
ALTER TABLE `blogs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `brands__categorie_sets`
--
ALTER TABLE `brands__categorie_sets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `brands__categorie_sets_id_categorie_foreign` (`id_categorie`),
  ADD KEY `brands__categorie_sets_id_brands_categorie_foreign` (`id_brands_categorie`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_title_unique` (`title`),
  ADD KEY `categories_parent_foreign` (`parent`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `ip_users`
--
ALTER TABLE `ip_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ip_users_session_id_unique` (`session_id`),
  ADD KEY `ip_users_user_id_foreign` (`user_id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `sliders`
--
ALTER TABLE `sliders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_phone_unique` (`phone`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `attr__categories`
--
ALTER TABLE `attr__categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `attr__categorie_sets`
--
ALTER TABLE `attr__categorie_sets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `attr__categorie__vals`
--
ALTER TABLE `attr__categorie__vals`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `baners`
--
ALTER TABLE `baners`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `blogs`
--
ALTER TABLE `blogs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `brands__categorie_sets`
--
ALTER TABLE `brands__categorie_sets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ip_users`
--
ALTER TABLE `ip_users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sliders`
--
ALTER TABLE `sliders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `attr__categorie_sets`
--
ALTER TABLE `attr__categorie_sets`
  ADD CONSTRAINT `attr__categorie_sets_id_attr_categorie_foreign` FOREIGN KEY (`id_attr_categorie`) REFERENCES `attr__categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `attr__categorie_sets_id_categorie_foreign` FOREIGN KEY (`id_categorie`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `attr__categorie__vals`
--
ALTER TABLE `attr__categorie__vals`
  ADD CONSTRAINT `attr__categorie__vals_id_attr_categorie_foreign` FOREIGN KEY (`id_attr_categorie`) REFERENCES `attr__categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `attr__categorie__vals_id_categorie_foreign` FOREIGN KEY (`id_categorie`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `brands__categorie_sets`
--
ALTER TABLE `brands__categorie_sets`
  ADD CONSTRAINT `brands__categorie_sets_id_brands_categorie_foreign` FOREIGN KEY (`id_brands_categorie`) REFERENCES `brands` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `brands__categorie_sets_id_categorie_foreign` FOREIGN KEY (`id_categorie`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `categories`
--
ALTER TABLE `categories`
  ADD CONSTRAINT `categories_parent_foreign` FOREIGN KEY (`parent`) REFERENCES `categories` (`id`);

--
-- Constraints for table `ip_users`
--
ALTER TABLE `ip_users`
  ADD CONSTRAINT `ip_users_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
