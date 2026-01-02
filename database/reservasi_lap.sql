-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jan 02, 2026 at 06:18 AM
-- Server version: 8.0.30
-- PHP Version: 8.3.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `reservasi_lap`
--

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `field_id` bigint UNSIGNED NOT NULL,
  `tanggal` date NOT NULL,
  `jam` time NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`id`, `user_id`, `field_id`, `tanggal`, `jam`, `status`, `created_at`, `updated_at`) VALUES
(1, 8, 1, '2025-06-14', '08:00:00', 'approved', '2025-06-13 21:01:41', '2025-06-15 22:40:17'),
(2, 8, 3, '2025-06-16', '08:00:00', 'approved', '2025-06-15 21:02:18', '2025-06-15 22:40:54'),
(3, 13, 1, '2025-06-16', '10:00:00', 'approved', '2025-06-15 22:45:44', '2025-06-16 08:58:17'),
(4, 14, 1, '2025-06-16', '11:00:00', 'approved', '2025-06-15 23:33:16', '2025-06-16 08:58:14'),
(5, 8, 1, '2025-06-17', '17:00:00', 'approved', '2025-06-16 09:01:23', '2025-06-16 09:03:07'),
(6, 8, 2, '2025-06-17', '20:00:00', 'rejected', '2025-06-16 09:02:11', '2025-06-16 09:03:08'),
(7, 14, 1, '2025-06-21', '08:00:00', 'rejected', '2025-06-16 19:25:53', '2025-06-16 19:26:19'),
(8, 13, 6, '2025-06-17', '19:00:00', 'approved', '2025-06-16 19:48:53', '2025-06-16 19:51:26'),
(9, 17, 1, '2025-06-17', '08:00:00', 'pending', '2025-06-16 20:38:41', '2025-06-16 20:38:41');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `harga_lapangan`
--

CREATE TABLE `harga_lapangan` (
  `id` bigint UNSIGNED NOT NULL,
  `field_id` bigint UNSIGNED NOT NULL,
  `jam_mulai` time NOT NULL,
  `jam_selesai` time NOT NULL,
  `harga` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `harga_lapangan`
--

INSERT INTO `harga_lapangan` (`id`, `field_id`, `jam_mulai`, `jam_selesai`, `harga`, `created_at`, `updated_at`) VALUES
(1, 1, '07:00:00', '16:00:00', 100000, '2025-06-12 07:31:48', '2025-06-13 17:27:16'),
(2, 1, '16:00:00', '22:00:00', 120000, '2025-06-12 07:32:07', '2025-06-12 07:32:07'),
(3, 2, '16:00:00', '22:00:00', 50000, '2025-06-13 17:19:20', '2025-06-13 17:19:20'),
(4, 3, '16:00:00', '22:00:00', 70000, '2025-06-13 17:19:32', '2025-06-13 17:19:32'),
(5, 3, '07:00:00', '16:00:00', 50000, '2025-06-13 17:19:53', '2025-06-13 17:19:53'),
(6, 2, '07:00:00', '16:00:00', 30000, '2025-06-13 17:20:03', '2025-06-13 17:20:03'),
(7, 6, '07:00:00', '16:00:00', 120000, '2025-06-16 19:15:17', '2025-06-16 19:15:17'),
(8, 6, '16:00:00', '22:00:00', 150000, '2025-06-16 19:15:34', '2025-06-16 19:15:34');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lapangan`
--

CREATE TABLE `lapangan` (
  `id` bigint UNSIGNED NOT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `lapangan`
--

INSERT INTO `lapangan` (`id`, `nama`, `jenis`, `created_at`, `updated_at`) VALUES
(1, 'Lapangan Futsal A', 'futsal', '2025-06-12 07:26:47', '2025-06-12 07:26:47'),
(2, 'Lapangan Basket A', 'basket', '2025-06-12 07:27:32', '2025-06-12 07:27:32'),
(3, 'Lapangan Voli A', 'voli', '2025-06-12 07:27:49', '2025-06-12 07:27:49'),
(6, 'Lapangan Futsal B', 'futsal', '2025-06-16 08:05:23', '2025-06-16 08:05:23'),
(7, 'Lapangan Futsal C', 'futsal', '2025-06-16 20:32:28', '2025-06-16 20:32:28');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000001_create_cache_table', 1),
(2, '0001_01_01_000002_create_jobs_table', 1),
(3, '2025_05_12_005004_create_users_table', 1),
(7, '2025_05_12_041924_create_sessions_table', 2),
(8, '2025_05_18_154040_create_personal_access_tokens_table', 3),
(12, '2025_06_08_000002_create_lapangan_table', 4),
(13, '2025_06_08_000003_create_harga_lapangan_table', 4),
(14, '2025_06_08_000004_create_bookings_table', 4),
(15, '2025_06_09_072508_add_photo_to_users_table', 5),
(16, '2025_06_09_072946_add_photo_to_users_table', 6),
(17, '2025_06_09_073148_add_photo_to_users_table', 7);

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 1, 'auth_token', '80b4e768aa0d6d99d01d31db8886b83bd84763e1f3c3f1448550e8c7214634d3', '[\"*\"]', NULL, NULL, '2025-05-18 08:46:28', '2025-05-18 08:46:28'),
(2, 'App\\Models\\User', 2, 'auth_token', '71df2d0869ffcf607efb273fe6119bcad76636ec3548585a4dd013cb990702d2', '[\"*\"]', NULL, NULL, '2025-05-18 08:47:01', '2025-05-18 08:47:01'),
(3, 'App\\Models\\User', 1, 'auth_token', 'ec005c0741cdc696c56f9f4df3d71d4e4a86dd38d9177bba567e2c0a865025a1', '[\"*\"]', NULL, NULL, '2025-05-18 08:47:47', '2025-05-18 08:47:47'),
(4, 'App\\Models\\User', 1, 'auth_token', '0a14b32fea880a65fad108881747feb475a0545dfc4bce33a102280a780fb372', '[\"*\"]', NULL, NULL, '2025-05-18 08:58:45', '2025-05-18 08:58:45'),
(5, 'App\\Models\\User', 1, 'auth_token', 'bffbb7e3a2f42d0444f56fabe78e7e6579749497cbd1ec922dd42a209742dfde', '[\"*\"]', NULL, NULL, '2025-05-18 20:37:52', '2025-05-18 20:37:52'),
(6, 'App\\Models\\User', 1, 'auth_token', '7586af39108eefaeae72a807bd089bdd4e5b9109fb875667ae3ec60e0599b95d', '[\"*\"]', NULL, NULL, '2025-05-18 20:47:31', '2025-05-18 20:47:31'),
(7, 'App\\Models\\User', 1, 'auth_token', 'ce7ba0443acb40b6db86eb53e2322eb5061c69cbb7c4fe5ec6d080c81e4b3d58', '[\"*\"]', NULL, NULL, '2025-05-18 20:50:05', '2025-05-18 20:50:05'),
(8, 'App\\Models\\User', 1, 'auth_token', 'a32e90d9a129a1e0208e0004518e91b61081892bcc345f4cd7ed464211be99be', '[\"*\"]', NULL, NULL, '2025-05-18 20:51:30', '2025-05-18 20:51:30'),
(9, 'App\\Models\\User', 1, 'auth_token', '5f30cb1c7e2b740261df7825ada0fd9d602e2954a796b7524e315b83d4aba4d5', '[\"*\"]', NULL, NULL, '2025-05-18 20:57:26', '2025-05-18 20:57:26'),
(10, 'App\\Models\\User', 3, 'auth_token', 'd1aff465e0955264f44a23cb3ed70da1ebadb37f27a0a97d010c8e44be09627e', '[\"*\"]', NULL, NULL, '2025-05-18 21:15:56', '2025-05-18 21:15:56'),
(11, 'App\\Models\\User', 4, 'auth_token', '8888ebc66614d2e69660a3c26f4e0f57164edc0ca243aa4688a20e6fc8342f45', '[\"*\"]', NULL, NULL, '2025-05-18 21:45:45', '2025-05-18 21:45:45'),
(12, 'App\\Models\\User', 3, 'auth_token', '7228f8e16e4e3aec5721d1d416ee7a002b047f85350caaa848862bea11607562', '[\"*\"]', NULL, NULL, '2025-05-18 22:11:56', '2025-05-18 22:11:56'),
(13, 'App\\Models\\User', 3, 'auth_token', '0d23ff75b28b34ca7fef07e5860c8736f64bbf84ac156840b725501c0525e46c', '[\"*\"]', NULL, NULL, '2025-05-18 22:12:47', '2025-05-18 22:12:47'),
(14, 'App\\Models\\User', 5, 'auth_token', 'b274b1315ff00881ddc392908d73823156e6772feff74019b773dbc7a6a4beb7', '[\"*\"]', NULL, NULL, '2025-05-18 22:13:28', '2025-05-18 22:13:28'),
(15, 'App\\Models\\User', 5, 'auth_token', '5f6bbc6de32ad071829fe38f800edfd52dc57ef37de508ae2199e03072f2982e', '[\"*\"]', NULL, NULL, '2025-05-18 22:18:12', '2025-05-18 22:18:12'),
(16, 'App\\Models\\User', 1, 'auth_token', 'f9ebf92a028da00a0fb68f9d8eeeb1044e8b9016eb034a4b61bd5ac6e760382c', '[\"*\"]', NULL, NULL, '2025-05-18 22:18:44', '2025-05-18 22:18:44'),
(17, 'App\\Models\\User', 1, 'auth_token', 'd9bac470a0d09e78fe2f447da4d35af5434fefca47c8709ce5b972edc1a4890c', '[\"*\"]', NULL, NULL, '2025-05-18 22:19:16', '2025-05-18 22:19:16'),
(18, 'App\\Models\\User', 1, 'auth_token', '8d5f8102e4bf5e22dda5536c1d4e9e90e778afe4d64fa4655bf0c7cd0ec9ff6e', '[\"*\"]', NULL, NULL, '2025-05-18 22:23:10', '2025-05-18 22:23:10'),
(19, 'App\\Models\\User', 5, 'auth_token', '68026e3043ed61c13c0a2686e3f7427bab82bbb0e7d6981985b4ab2e0cdd3bda', '[\"*\"]', NULL, NULL, '2025-05-18 22:23:25', '2025-05-18 22:23:25'),
(20, 'App\\Models\\User', 5, 'auth_token', 'ca496b4045af09cd9ab5c21e74949ef9d99a3a44069fcbc05bc9ea4b09df665c', '[\"*\"]', NULL, NULL, '2025-05-20 20:39:21', '2025-05-20 20:39:21'),
(21, 'App\\Models\\User', 5, 'auth_token', 'eb2b2e2a39f5f6eb27c299b8cc3db9a9cb858c9ea419c005b31e1dcc4740cf90', '[\"*\"]', NULL, NULL, '2025-05-20 22:14:23', '2025-05-20 22:14:23'),
(22, 'App\\Models\\User', 5, 'auth_token', 'b13938ba3c7ae530c70dc83a31ad81f7aac955afdfee346862e7a990cfabc133', '[\"*\"]', NULL, NULL, '2025-05-20 22:36:54', '2025-05-20 22:36:54'),
(23, 'App\\Models\\User', 5, 'auth_token', 'f21b9a30be82ae603f4abb6da3717663a99cd30af11f80a09b45f0d2a9365cf7', '[\"*\"]', NULL, NULL, '2025-05-20 22:48:36', '2025-05-20 22:48:36'),
(24, 'App\\Models\\User', 5, 'auth_token', 'bc54d76e008bbec8be81eddfdf257e171cdd439ab84791a85d95a436607bce64', '[\"*\"]', NULL, NULL, '2025-05-20 22:55:58', '2025-05-20 22:55:58'),
(25, 'App\\Models\\User', 5, 'auth_token', 'a6f7051060c4277958a1b345aab79e5c0b01c38d993cbaa531cb15da0c423c01', '[\"*\"]', NULL, NULL, '2025-05-20 22:57:40', '2025-05-20 22:57:40'),
(26, 'App\\Models\\User', 5, 'auth_token', '3044dfcae0e046d05b32d5bf3c18d62f681aad33ac2d659c19d9a9e8b2ce2db9', '[\"*\"]', NULL, NULL, '2025-05-20 23:02:08', '2025-05-20 23:02:08'),
(27, 'App\\Models\\User', 3, 'auth_token', 'eb0f9076b345a28fb204b58e177cd5cd9001fc150eff35845366b1bba82cbe09', '[\"*\"]', NULL, NULL, '2025-06-06 17:07:13', '2025-06-06 17:07:13'),
(28, 'App\\Models\\User', 3, 'auth_token', '9790aeb69916fb20a3544374ee30f55c0450b34d57b84ce12f765541eab5c52c', '[\"*\"]', NULL, NULL, '2025-06-06 17:08:31', '2025-06-06 17:08:31'),
(29, 'App\\Models\\User', 4, 'auth_token', 'c774f4fe2a2a211c21feaae45e1b568a0f961a78e2d3251acf02bfb5669de1d8', '[\"*\"]', NULL, NULL, '2025-06-06 17:13:04', '2025-06-06 17:13:04'),
(30, 'App\\Models\\User', 4, 'auth_token', 'd17d6d980c192454f4702d2386d58e55082b2728e7e3b7ffa3ecb7ecb72d1688', '[\"*\"]', NULL, NULL, '2025-06-06 17:14:23', '2025-06-06 17:14:23'),
(31, 'App\\Models\\User', 4, 'auth_token', 'caa8867489f4db922218ffa699cc17f78f0ffca23f2ef5d459ac6325289ecd4e', '[\"*\"]', NULL, NULL, '2025-06-06 17:16:22', '2025-06-06 17:16:22'),
(32, 'App\\Models\\User', 6, 'auth_token', '60aa00e297dd6a3c7e87d6dcae8919fc6f7456591cf46554c91ad479a58f76b0', '[\"*\"]', NULL, NULL, '2025-06-06 17:17:03', '2025-06-06 17:17:03'),
(33, 'App\\Models\\User', 7, 'auth_token', '41f9f06c4a521322a09e19b6b237d4631a22b963d7e1d1fdc415b305fd844853', '[\"*\"]', NULL, NULL, '2025-06-06 17:37:16', '2025-06-06 17:37:16'),
(34, 'App\\Models\\User', 4, 'auth_token', 'f665c98c1f6a1a5b6ded1ef2430d27bd723cc44b54462abb2f3035192b18d47c', '[\"*\"]', NULL, NULL, '2025-06-06 23:47:04', '2025-06-06 23:47:04'),
(35, 'App\\Models\\User', 4, 'auth_token', '5838dab5d57ce33c5716e0261562f8cdf051421a56eef25a1dfff43b9626db8b', '[\"*\"]', NULL, NULL, '2025-06-06 23:47:04', '2025-06-06 23:47:04'),
(36, 'App\\Models\\User', 6, 'auth_token', '071d6e4b4bc73096060acaf52dcf8c89b146422432456faf4000adc113f87aca', '[\"*\"]', NULL, NULL, '2025-06-06 23:47:45', '2025-06-06 23:47:45'),
(37, 'App\\Models\\User', 4, 'auth_token', '03413d40e93c07441d74fe1fd1dbfc0c0c83d917935d9b29160b9318e1fba3e9', '[\"*\"]', NULL, NULL, '2025-06-07 00:28:13', '2025-06-07 00:28:13'),
(38, 'App\\Models\\User', 4, 'auth_token', 'b29725778e0d0e825877f1d28b0754e1721f09d7ade5e85e542eda4bf86d10ff', '[\"*\"]', NULL, NULL, '2025-06-07 01:58:11', '2025-06-07 01:58:11'),
(39, 'App\\Models\\User', 4, 'auth_token', 'd7fceb8596b36c4a30260574549f38c871d4540c579bc74eeba51200ede26695', '[\"*\"]', NULL, NULL, '2025-06-07 01:58:12', '2025-06-07 01:58:12'),
(40, 'App\\Models\\User', 4, 'auth_token', 'ee8ac3843c8d584204b424c6f7c0f4f9ddd164d4966f7a5d07060d68ed36b47b', '[\"*\"]', NULL, NULL, '2025-06-07 02:01:23', '2025-06-07 02:01:23'),
(41, 'App\\Models\\User', 4, 'auth_token', '8dee4ccc7e206fcc81b11a0dbd9993981a359b3d0a45545c72d4a998cef17511', '[\"*\"]', NULL, NULL, '2025-06-07 17:49:25', '2025-06-07 17:49:25'),
(42, 'App\\Models\\User', 4, 'auth_token', 'e2f97236fe9edf2ed39cd82a45ffa6beead7808ecc45104df424db96284f3d39', '[\"*\"]', NULL, NULL, '2025-06-07 17:50:27', '2025-06-07 17:50:27'),
(43, 'App\\Models\\User', 4, 'auth_token', '8e0770534a5aeb0f7e87de522126c3e60cbb2e6c895923cc56c2dc7d6626f3b4', '[\"*\"]', NULL, NULL, '2025-06-07 17:53:39', '2025-06-07 17:53:39'),
(44, 'App\\Models\\User', 4, 'auth_token', 'fd4e0d1b7fd9b492c070564a892f73e718d3ca9081b54e655654deb31749693f', '[\"*\"]', NULL, NULL, '2025-06-07 17:55:28', '2025-06-07 17:55:28'),
(45, 'App\\Models\\User', 4, 'auth_token', '9328e28e59ee7349e7bcddb57fd6fd68ffa8d2a4f4b51268b012e85e7ea6441f', '[\"*\"]', NULL, NULL, '2025-06-07 18:03:16', '2025-06-07 18:03:16'),
(46, 'App\\Models\\User', 4, 'auth_token', '8e5afe8283bbe3b0a489f5a57eae416e7fcc69174013250f22305a9bbc16ffa6', '[\"*\"]', NULL, NULL, '2025-06-07 18:10:24', '2025-06-07 18:10:24'),
(47, 'App\\Models\\User', 4, 'auth_token', '0d50f1609e4b84bae9ae773c3d8f063ca6115641a87ca0d52b563e4ff4574726', '[\"*\"]', NULL, NULL, '2025-06-07 18:11:50', '2025-06-07 18:11:50'),
(48, 'App\\Models\\User', 8, 'auth_token', 'e53984c4ea59a9eb99ac4dba5dfcf33d47b4a0a99024a1a0ed184d73dae8ac91', '[\"*\"]', NULL, NULL, '2025-06-07 18:16:36', '2025-06-07 18:16:36'),
(49, 'App\\Models\\User', 8, 'auth_token', '796efcd5fb30ec79da2587fdc059df754a19e4a92cf12fc71b01a87364dffc85', '[\"*\"]', NULL, NULL, '2025-06-08 16:13:44', '2025-06-08 16:13:44'),
(50, 'App\\Models\\User', 8, 'auth_token', '423b564dcfc7f0ceed2f2668344840bf62059c3a6de66f47a64070b3401a9105', '[\"*\"]', NULL, NULL, '2025-06-08 16:46:02', '2025-06-08 16:46:02'),
(51, 'App\\Models\\User', 8, 'auth_token', '8998da5944a23f44183d7b3224f716c95365423cf12a703e15a9f2ee2caba6ac', '[\"*\"]', NULL, NULL, '2025-06-08 16:46:03', '2025-06-08 16:46:03'),
(52, 'App\\Models\\User', 8, 'auth_token', '1703b52d5cde9ee9cb74e45b731c27010c2fae97424aa76ee5449a95161f337c', '[\"*\"]', NULL, NULL, '2025-06-08 16:46:20', '2025-06-08 16:46:20'),
(53, 'App\\Models\\User', 8, 'auth_token', 'e03d0db0588f68ef418cb65623d854a87db6f62f88b318a0d6904704e18dcfaa', '[\"*\"]', NULL, NULL, '2025-06-08 16:51:56', '2025-06-08 16:51:56'),
(54, 'App\\Models\\User', 8, 'auth_token', '4278fc7820f0535df14f86adec5d4a152024243e6e6de54f86b8cea29cf5b0a9', '[\"*\"]', NULL, NULL, '2025-06-08 17:14:15', '2025-06-08 17:14:15'),
(55, 'App\\Models\\User', 8, 'auth_token', 'e8ddbf531fc14c2a59bbed3d5a99d5d06121c510d7caf989b262af8a45d8a221', '[\"*\"]', NULL, NULL, '2025-06-08 17:50:27', '2025-06-08 17:50:27'),
(56, 'App\\Models\\User', 10, 'auth_token', 'db65b92300ca472c76d2f038770d7ee1d5d91039ae0bebee90646f6066a722fe', '[\"*\"]', NULL, NULL, '2025-06-08 18:26:09', '2025-06-08 18:26:09'),
(57, 'App\\Models\\User', 8, 'auth_token', 'aa5c8ce440bb8b543b7b97280dd943e00d22370198dba1c0094e41cdaa15f5d1', '[\"*\"]', NULL, NULL, '2025-06-08 18:29:41', '2025-06-08 18:29:41'),
(58, 'App\\Models\\User', 8, 'auth_token', 'be7ce5bbdc24d3ad68bdf8eaecace9b6bca075453469f6521ec08920a772f443', '[\"*\"]', '2025-06-08 18:45:31', NULL, '2025-06-08 18:37:07', '2025-06-08 18:45:31'),
(59, 'App\\Models\\User', 8, 'auth_token', '8fbbe90c07c7a66bed00fc5e15de9bcd1d7aa6541a69804a08e237c883e53eae', '[\"*\"]', '2025-06-08 20:55:37', NULL, '2025-06-08 18:49:04', '2025-06-08 20:55:37'),
(60, 'App\\Models\\User', 8, 'auth_token', '5fcbca2208f8a9c615e35f62e9327b62f18be6fdb027a7cab5b584b2555c17df', '[\"*\"]', '2025-06-08 21:28:28', NULL, '2025-06-08 21:28:26', '2025-06-08 21:28:28'),
(61, 'App\\Models\\User', 8, 'auth_token', '84b8a8a566f7ad90dd2155d2a1df477c12e44e8c04af03d160c19f743a5b2a0f', '[\"*\"]', '2025-06-08 21:44:44', NULL, '2025-06-08 21:44:42', '2025-06-08 21:44:44'),
(62, 'App\\Models\\User', 8, 'auth_token', '5e794df02a10aff651827d28393542f72b890aaa2d71f58c81503e728f4579f7', '[\"*\"]', '2025-06-08 21:45:10', NULL, '2025-06-08 21:45:08', '2025-06-08 21:45:10'),
(63, 'App\\Models\\User', 8, 'auth_token', 'dab8acebdecd0de64d190b0abff7cebafbe4547646943eead58041c503685393', '[\"*\"]', '2025-06-08 22:06:32', NULL, '2025-06-08 22:06:30', '2025-06-08 22:06:32'),
(64, 'App\\Models\\User', 8, 'auth_token', '36e49bb291830ead469bdace0a3af95fe6d7a5c296429178909339b03bf0c87b', '[\"*\"]', NULL, NULL, '2025-06-08 22:15:11', '2025-06-08 22:15:11'),
(65, 'App\\Models\\User', 8, 'auth_token', '72c203afd0c0d0e0537c658e44341d7eb3d831a8653ce92c8deb3e67e67cc6dd', '[\"*\"]', '2025-06-08 22:19:00', NULL, '2025-06-08 22:18:58', '2025-06-08 22:19:00'),
(66, 'App\\Models\\User', 8, 'auth_token', '057a02463d3e2f669aba69d2117857942dccb981b421fe8353101b70cc7e2237', '[\"*\"]', '2025-06-09 00:20:31', NULL, '2025-06-09 00:20:29', '2025-06-09 00:20:31'),
(67, 'App\\Models\\User', 8, 'auth_token', '3bf54cf7b8a6823cc265b85af447a962a5b02b6d4f4452737df981eb5a4fae7c', '[\"*\"]', '2025-06-09 00:42:06', NULL, '2025-06-09 00:41:46', '2025-06-09 00:42:06'),
(68, 'App\\Models\\User', 8, 'auth_token', '712a97c007a345477230b0c5063dd8b441dea8477c7d73bb97e7e715dd31086b', '[\"*\"]', '2025-06-09 00:48:39', NULL, '2025-06-09 00:46:32', '2025-06-09 00:48:39'),
(69, 'App\\Models\\User', 8, 'auth_token', 'badc19f9447f9704188917c9e98a1d0ed7f2b42f22c98a2be311e1c197053fa2', '[\"*\"]', '2025-06-09 00:54:26', NULL, '2025-06-09 00:54:15', '2025-06-09 00:54:26'),
(70, 'App\\Models\\User', 8, 'auth_token', '1111a85fe37a4863f08f049d524a01d73d4aab9a44fad710c207af44a2158c02', '[\"*\"]', '2025-06-09 01:36:35', NULL, '2025-06-09 01:36:15', '2025-06-09 01:36:35'),
(71, 'App\\Models\\User', 8, 'auth_token', '670b2df14b6c4be7b510e17923091735d589e2322e810c92c9018b1ef938c26f', '[\"*\"]', '2025-06-09 01:37:51', NULL, '2025-06-09 01:37:50', '2025-06-09 01:37:51'),
(72, 'App\\Models\\User', 8, 'auth_token', '8aeae6cfb97fdd14630d091107229c4a5040bba4e4f386ad700df925d2f76daf', '[\"*\"]', '2025-06-09 01:49:35', NULL, '2025-06-09 01:48:47', '2025-06-09 01:49:35'),
(73, 'App\\Models\\User', 4, 'auth_token', '67b47c859f7914c47b386d99d7230df9a62c5d669da6bdb1b851fd7defbadc0a', '[\"*\"]', NULL, NULL, '2025-06-09 04:38:50', '2025-06-09 04:38:50'),
(74, 'App\\Models\\User', 4, 'auth_token', '7d464d613245bd9501ad94c9c1d4663ddd11f2ed5a477c900ae98a56676b6c7e', '[\"*\"]', NULL, NULL, '2025-06-09 04:38:52', '2025-06-09 04:38:52'),
(75, 'App\\Models\\User', 4, 'auth_token', '122b489ef073b633ddfecf1190c186c53efd5f03afd70e1071ab266a7ea36a89', '[\"*\"]', NULL, NULL, '2025-06-09 04:39:13', '2025-06-09 04:39:13'),
(76, 'App\\Models\\User', 4, 'auth_token', '73d50a2c6ec0bacb80c6dfc83fa10a3379df90adbe55413f275bbf5d92ead765', '[\"*\"]', NULL, NULL, '2025-06-09 04:45:23', '2025-06-09 04:45:23'),
(77, 'App\\Models\\User', 4, 'auth_token', '5afd8d949283d7e6b83c501907e4a6417e813dbb63e46ccddd5167267d550f4d', '[\"*\"]', NULL, NULL, '2025-06-09 04:47:55', '2025-06-09 04:47:55'),
(78, 'App\\Models\\User', 4, 'auth_token', '77599e00b2c7c5e20e8ff16818c568cad3e3606e9cb1b2dd622a503c9ce173f0', '[\"*\"]', NULL, NULL, '2025-06-09 06:04:21', '2025-06-09 06:04:21'),
(79, 'App\\Models\\User', 8, 'auth_token', '02a075dbe949dd193aa77ede6c337d4a8a0edca5b9afd784f0f734a35e238198', '[\"*\"]', '2025-06-09 06:06:48', NULL, '2025-06-09 06:06:43', '2025-06-09 06:06:48'),
(80, 'App\\Models\\User', 11, 'auth_token', '72aa16f5727f61b928e45acb13d0a44e53be171d2aa3dd542b09f0f1b465cc14', '[\"*\"]', '2025-06-09 06:20:24', NULL, '2025-06-09 06:15:09', '2025-06-09 06:20:24'),
(81, 'App\\Models\\User', 12, 'auth_token', '1153aa9980b67e41294eb27b5a751df12014c498973776888aa5cec6c40f53c6', '[\"*\"]', NULL, NULL, '2025-06-09 06:21:08', '2025-06-09 06:21:08'),
(82, 'App\\Models\\User', 8, 'auth_token', '002e6903ef34a027ad035dca41da0d08c672555f089d29e00efe82e4755c52a2', '[\"*\"]', '2025-06-12 05:39:13', NULL, '2025-06-12 05:38:57', '2025-06-12 05:39:13'),
(83, 'App\\Models\\User', 4, 'auth_token', 'e172f072724872201e6c73bfbe0641c847bfe28401752bd46a70ec93cd75aa91', '[\"*\"]', NULL, NULL, '2025-06-12 05:39:36', '2025-06-12 05:39:36'),
(84, 'App\\Models\\User', 12, 'auth_token', 'a0ab490bea41b5886deba54bb21a3a1295d1a61eeb7434f54f233c8840a21858', '[\"*\"]', NULL, NULL, '2025-06-12 05:39:57', '2025-06-12 05:39:57'),
(85, 'App\\Models\\User', 4, 'auth_token', 'cc55c17f6c17158192cdb45947dd7f9e832fbf8b981bf1d3642c0babea2325e5', '[\"*\"]', NULL, NULL, '2025-06-12 05:40:31', '2025-06-12 05:40:31'),
(86, 'App\\Models\\User', 4, 'auth_token', '9edbd6df3bef19eff1eaf2a623753765f08405ced0e635a5f4b2d98e7e9c0e6c', '[\"*\"]', NULL, NULL, '2025-06-12 18:47:48', '2025-06-12 18:47:48'),
(87, 'App\\Models\\User', 8, 'auth_token', 'f6e100ecc38b7365508c47ea9221296a8e6e815d4c944a4b6285c3da7b9bf023', '[\"*\"]', NULL, NULL, '2025-06-12 18:49:08', '2025-06-12 18:49:08'),
(88, 'App\\Models\\User', 8, 'auth_token', '03c1cca66145cb813ac99004ca7bc0d2a3d00813a106e1b6b932d4d818b98a28', '[\"*\"]', '2025-06-12 19:37:11', NULL, '2025-06-12 19:30:37', '2025-06-12 19:37:11'),
(89, 'App\\Models\\User', 8, 'auth_token', '8b6b0964fc8b3c2c31bd5c0a0c2558824bca5d8bcfb7830eff5963bccb568da9', '[\"*\"]', '2025-06-12 19:37:41', NULL, '2025-06-12 19:37:38', '2025-06-12 19:37:41'),
(90, 'App\\Models\\User', 4, 'auth_token', '4b69d0f3eb9671f36f4c2c74b1b8471e303c47169c451d97ff9f12b512eddfc8', '[\"*\"]', NULL, NULL, '2025-06-12 19:38:20', '2025-06-12 19:38:20'),
(91, 'App\\Models\\User', 4, 'auth_token', 'bbd7751ccbc248c0da8ddcbccfb5b73eb07951c42632fc63c2334f6e8240e586', '[\"*\"]', NULL, NULL, '2025-06-12 20:56:58', '2025-06-12 20:56:58'),
(92, 'App\\Models\\User', 4, 'auth_token', '0dde481c624df0629939685f408488d5d6631d973008f99f2c07f8f9bf23a888', '[\"*\"]', NULL, NULL, '2025-06-12 20:58:47', '2025-06-12 20:58:47'),
(93, 'App\\Models\\User', 8, 'auth_token', '75c2360cf8b667fbbc0a4902c42506afce2fe5e6aa53e3c9f13e2ead7bd63a4c', '[\"*\"]', '2025-06-12 21:00:49', NULL, '2025-06-12 20:59:43', '2025-06-12 21:00:49'),
(94, 'App\\Models\\User', 4, 'auth_token', 'c315bc3e81908b73385e191a9496bf061912edb2392ad461d086d65ad05b2fba', '[\"*\"]', NULL, NULL, '2025-06-12 21:03:02', '2025-06-12 21:03:02'),
(95, 'App\\Models\\User', 4, 'auth_token', '10975976e2479be2c085b0eacc30a08da848d696ae688bc2901bf81f318f3f6c', '[\"*\"]', NULL, NULL, '2025-06-13 16:36:57', '2025-06-13 16:36:57'),
(96, 'App\\Models\\User', 4, 'auth_token', '969b68d87fa0bfc039e7cbef2bf9cda6e6bfa0e43b6c61a8521ef07e8b5ccbe5', '[\"*\"]', NULL, NULL, '2025-06-13 16:36:58', '2025-06-13 16:36:58'),
(97, 'App\\Models\\User', 8, 'auth_token', '6f7cce8c02c48c0ded2c41afcd53114cf98e3b2d31568571e716ee6ecf526dc9', '[\"*\"]', '2025-06-13 16:37:34', NULL, '2025-06-13 16:37:31', '2025-06-13 16:37:34'),
(98, 'App\\Models\\User', 8, 'auth_token', 'b51bcccd50b75b5cefe12238679972437493bb1d3682bfa354b7020c453c24ba', '[\"*\"]', '2025-06-13 16:38:44', NULL, '2025-06-13 16:38:40', '2025-06-13 16:38:44'),
(99, 'App\\Models\\User', 4, 'auth_token', '536c23744b0effa481cd24d1e755b8c85b3cf795f9a3ff7bb3acee740cd76216', '[\"*\"]', NULL, NULL, '2025-06-13 16:42:15', '2025-06-13 16:42:15'),
(100, 'App\\Models\\User', 4, 'auth_token', 'e67a4f399cd4b30e09e13229469fba15ed5569e3c6c41e157774baed1c730428', '[\"*\"]', NULL, NULL, '2025-06-13 16:49:50', '2025-06-13 16:49:50'),
(101, 'App\\Models\\User', 4, 'auth_token', '4eb5030fd07d8b53688ac3854e6b8a24af2073ae15764da8c31e81067f34c880', '[\"*\"]', '2025-06-13 16:56:39', NULL, '2025-06-13 16:55:27', '2025-06-13 16:56:39'),
(102, 'App\\Models\\User', 8, 'auth_token', '1e1d78ab929ec512eae458d95d5eaea8a8f8bf4761ffe2d94ff9c7009288a08a', '[\"*\"]', NULL, NULL, '2025-06-13 16:56:54', '2025-06-13 16:56:54'),
(103, 'App\\Models\\User', 8, 'auth_token', '3ec97a7296f119b5278869fb4a5bd7f06fb70b8cd01c81a1b9a00dc0e48be8a4', '[\"*\"]', '2025-06-13 17:14:16', NULL, '2025-06-13 17:14:13', '2025-06-13 17:14:16'),
(104, 'App\\Models\\User', 8, 'auth_token', '78629f9414552d8027bc17449a514bc2dc5a3a967b6fadd5b4c3d64d651eb372', '[\"*\"]', '2025-06-13 17:21:55', NULL, '2025-06-13 17:21:01', '2025-06-13 17:21:55'),
(105, 'App\\Models\\User', 8, 'auth_token', 'bfeb7db1b37e317cf22021088199d40555cbd9c1edb69dc81d4e650da73f1b66', '[\"*\"]', '2025-06-13 17:28:25', NULL, '2025-06-13 17:22:06', '2025-06-13 17:28:25'),
(106, 'App\\Models\\User', 8, 'auth_token', 'a48ad2854aaee15543e0e48cfcce6a56e4610330b26cb63bc44e45bb1da74bd1', '[\"*\"]', '2025-06-13 17:42:27', NULL, '2025-06-13 17:39:03', '2025-06-13 17:42:27'),
(107, 'App\\Models\\User', 8, 'auth_token', '7ab0f5a5e6f37207d43dcee3cd61e406915b778a7a76c211718bbc797bd05353', '[\"*\"]', '2025-06-13 18:26:38', NULL, '2025-06-13 18:26:36', '2025-06-13 18:26:38'),
(108, 'App\\Models\\User', 8, 'auth_token', '3252622f8cfcf280a3b97f3f1638573f81bd444ddb7d77570263be26e4e99be9', '[\"*\"]', '2025-06-13 18:36:51', NULL, '2025-06-13 18:36:42', '2025-06-13 18:36:51'),
(109, 'App\\Models\\User', 8, 'auth_token', '85353e574fd5d60830fd8f4774ef41721de435b81148e8013d52d9c694caab23', '[\"*\"]', '2025-06-13 18:55:23', NULL, '2025-06-13 18:47:12', '2025-06-13 18:55:23'),
(110, 'App\\Models\\User', 8, 'auth_token', '9c0ffae559016742ee1ee71de824d8483482a106a9830ca51f7fc2fa9323c8d9', '[\"*\"]', '2025-06-13 20:58:19', NULL, '2025-06-13 20:44:41', '2025-06-13 20:58:19'),
(111, 'App\\Models\\User', 8, 'auth_token', '848ac7acc9806924e3c5e7f186daae8b7407ca1c55b44b48679218d87969cf70', '[\"*\"]', '2025-06-13 21:02:21', NULL, '2025-06-13 21:01:24', '2025-06-13 21:02:21'),
(112, 'App\\Models\\User', 8, 'auth_token', '63e4b45d0502431f840e8da9926805501fc0606f160d92ab43980eab510e7d92', '[\"*\"]', '2025-06-13 21:13:19', NULL, '2025-06-13 21:12:50', '2025-06-13 21:13:19'),
(113, 'App\\Models\\User', 8, 'auth_token', 'b67a35b0b4ca970752c67d8320f41647c8a239db1f691b57871910f4a0d1db72', '[\"*\"]', NULL, NULL, '2025-06-14 01:25:58', '2025-06-14 01:25:58'),
(114, 'App\\Models\\User', 8, 'auth_token', 'b28e8b64895626f4a4adc6e5d9b62299b2927eb367acae190651964b0e411d5b', '[\"*\"]', NULL, NULL, '2025-06-14 01:26:00', '2025-06-14 01:26:00'),
(115, 'App\\Models\\User', 8, 'auth_token', '0d84b8074f71596456b41ca982b60f710f9f508ce847a3e92277ce6f8929367c', '[\"*\"]', '2025-06-14 01:26:27', NULL, '2025-06-14 01:26:11', '2025-06-14 01:26:27'),
(116, 'App\\Models\\User', 8, 'auth_token', 'da64c2d1efd99923ef50f3d1b198d8f7a9834b4406cb218a8237e1b80f948bd7', '[\"*\"]', '2025-06-14 03:22:43', NULL, '2025-06-14 03:22:41', '2025-06-14 03:22:43'),
(117, 'App\\Models\\User', 8, 'auth_token', '93e4cc43737751e474627ae76596ed6c4e065ee79b9a9699cc8e4915c8ea9741', '[\"*\"]', '2025-06-14 03:27:16', NULL, '2025-06-14 03:27:14', '2025-06-14 03:27:16'),
(118, 'App\\Models\\User', 8, 'auth_token', 'af182778358ac5af900d521330b628bf228515fa7da651470efe4f82ed197d39', '[\"*\"]', '2025-06-14 03:31:28', NULL, '2025-06-14 03:31:26', '2025-06-14 03:31:28'),
(119, 'App\\Models\\User', 8, 'auth_token', '1a1263b2c23ca075204d035fc770cfb80ea0121baabdd1fdb5919f508f6a4ece', '[\"*\"]', '2025-06-15 21:02:38', NULL, '2025-06-15 21:01:55', '2025-06-15 21:02:38'),
(120, 'App\\Models\\User', 4, 'auth_token', 'd8a2db75474b6c3ac91ae2f50ad856e82fb63044405611364bcf50d218bac4b9', '[\"*\"]', '2025-06-15 21:21:13', NULL, '2025-06-15 21:02:48', '2025-06-15 21:21:13'),
(121, 'App\\Models\\User', 4, 'auth_token', '136dda9846a2e931d05eefe81e72585f762b70905128140490d8707ec6afd561', '[\"*\"]', NULL, NULL, '2025-06-15 21:46:06', '2025-06-15 21:46:06'),
(122, 'App\\Models\\User', 4, 'auth_token', '36d5c05d703ae5e972a1feeb9cbe40e50c50d9330239ab2547131b0be9490e25', '[\"*\"]', NULL, NULL, '2025-06-15 21:47:02', '2025-06-15 21:47:02'),
(123, 'App\\Models\\User', 4, 'auth_token', 'e306c543218e30a6cb15449dec29e101044f2e74f2c9c10e9ee56a945e33816c', '[\"*\"]', NULL, NULL, '2025-06-15 21:58:31', '2025-06-15 21:58:31'),
(124, 'App\\Models\\User', 4, 'auth_token', 'd8912d1bdb1e515ba29d3b62c9050198dda847bb5f9a57b2e2497a0886823da8', '[\"*\"]', NULL, NULL, '2025-06-15 22:02:05', '2025-06-15 22:02:05'),
(125, 'App\\Models\\User', 4, 'auth_token', '7a77b567fdedf35ba67769fcc35e5674c37a84c914278869fe9192240871987f', '[\"*\"]', NULL, NULL, '2025-06-15 22:09:58', '2025-06-15 22:09:58'),
(126, 'App\\Models\\User', 4, 'auth_token', 'fc75cd8da61856b4529c57fedb82d59a2bb185f453df6d75eb2e4607239c915d', '[\"*\"]', NULL, NULL, '2025-06-15 22:10:44', '2025-06-15 22:10:44'),
(127, 'App\\Models\\User', 4, 'auth_token', '71e2dd3ec98c53db17bd384915784ec8145e6a5a31b3dff05f6ef7f1db208ece', '[\"*\"]', NULL, NULL, '2025-06-15 22:15:22', '2025-06-15 22:15:22'),
(128, 'App\\Models\\User', 4, 'auth_token', 'd2fbc3118006bb8cd4cb5d947f1b9ad6caa65274b44973761ca387203eaf0736', '[\"*\"]', NULL, NULL, '2025-06-15 22:16:02', '2025-06-15 22:16:02'),
(129, 'App\\Models\\User', 4, 'auth_token', 'b19f26762fee3f50e4553700398a566c1e0c39beb6f0e88d8f3bbc18d4d9a336', '[\"*\"]', NULL, NULL, '2025-06-15 22:16:42', '2025-06-15 22:16:42'),
(130, 'App\\Models\\User', 4, 'auth_token', 'f6c0af1294b0ca5e94d9ffc6ee4b5d9a2c03a391fec63f4a1395c3dfdd2f2248', '[\"*\"]', NULL, NULL, '2025-06-15 22:21:31', '2025-06-15 22:21:31'),
(131, 'App\\Models\\User', 4, 'auth_token', '552929fccd0ffdff6ba6229b6b8bf908499e8fe34a9a02714bfce787ac25ec89', '[\"*\"]', NULL, NULL, '2025-06-15 22:28:52', '2025-06-15 22:28:52'),
(132, 'App\\Models\\User', 4, 'auth_token', '64dedc9812b5aa881acf9ed8ed50ca1bf30f55b2536efc72e2652f6e404e3959', '[\"*\"]', '2025-06-15 22:41:05', NULL, '2025-06-15 22:40:11', '2025-06-15 22:41:05'),
(133, 'App\\Models\\User', 8, 'auth_token', '992483e36a78761d917bb216d8b45c99eb456d0f6940078b65155cf603cf504e', '[\"*\"]', '2025-06-15 22:43:19', NULL, '2025-06-15 22:41:17', '2025-06-15 22:43:19'),
(134, 'App\\Models\\User', 4, 'auth_token', 'cc0e411e3cc218fcaf2ac52ce1cb7f38a898fc8e090027b86e689a354555cb8e', '[\"*\"]', '2025-06-15 22:45:05', NULL, '2025-06-15 22:43:47', '2025-06-15 22:45:05'),
(135, 'App\\Models\\User', 13, 'auth_token', '2764302187303f84b1931f9db0eeeddae45b14a954c7e08544f812f0c8f613fe', '[\"*\"]', '2025-06-15 22:45:50', NULL, '2025-06-15 22:45:31', '2025-06-15 22:45:50'),
(136, 'App\\Models\\User', 4, 'auth_token', 'd72afb57358fd9348d02db84e074302357a9a29e784945c7c098ad24da365296', '[\"*\"]', NULL, NULL, '2025-06-15 22:46:01', '2025-06-15 22:46:01'),
(137, 'App\\Models\\User', 4, 'auth_token', 'e044828a93130c739aa7f4f03050d3d1c84d7f54bddccb2a62cbdefa56d4586d', '[\"*\"]', '2025-06-15 23:32:31', NULL, '2025-06-15 23:13:18', '2025-06-15 23:32:31'),
(138, 'App\\Models\\User', 14, 'auth_token', 'ae4d4d9621c6d99c8e45f3c25192843f02fed99918ae520f5935ad65f5f51d74', '[\"*\"]', '2025-06-15 23:33:19', NULL, '2025-06-15 23:32:59', '2025-06-15 23:33:19'),
(139, 'App\\Models\\User', 4, 'auth_token', 'a0b8f85eb5e5a2c83d0a663fe174560d4c6c49d417f3833cabeb64cae4b0ca82', '[\"*\"]', '2025-06-15 23:33:31', NULL, '2025-06-15 23:33:30', '2025-06-15 23:33:31'),
(140, 'App\\Models\\User', 4, 'auth_token', '5f046d06679f19fc5def769211e34ac7df1ae196a85f29def40a832e2365b27a', '[\"*\"]', '2025-06-16 00:11:06', NULL, '2025-06-15 23:46:53', '2025-06-16 00:11:06'),
(141, 'App\\Models\\User', 8, 'auth_token', 'fd81bd98a204b2015c7b2839172979cdc5766e309a826c61c42a0ab832493fb3', '[\"*\"]', '2025-06-16 00:30:04', NULL, '2025-06-16 00:29:26', '2025-06-16 00:30:04'),
(142, 'App\\Models\\User', 4, 'auth_token', '010ae753a089afa789210e817aa31122f5db84be52c82fcff69db82de39a2743', '[\"*\"]', '2025-06-16 00:32:21', NULL, '2025-06-16 00:30:56', '2025-06-16 00:32:21'),
(143, 'App\\Models\\User', 4, 'auth_token', '524e5d43699c5f1261f57b12d91263da868cc8c9aacb24d42aeb8893564ac68b', '[\"*\"]', '2025-06-16 01:00:13', NULL, '2025-06-16 00:42:45', '2025-06-16 01:00:13'),
(144, 'App\\Models\\User', 15, 'auth_token', 'c7df89d043473e5c2ba6e28545a5eba282f2b1e8c236d63bbc07c3ea7e5c6d39', '[\"*\"]', '2025-06-16 01:18:24', NULL, '2025-06-16 01:01:04', '2025-06-16 01:18:24'),
(145, 'App\\Models\\User', 15, 'auth_token', '84a8ddf888fd4b466a27044bc279147737de4d319cbaa35064462aa5e2a97a31', '[\"*\"]', '2025-06-16 01:29:05', NULL, '2025-06-16 01:18:36', '2025-06-16 01:29:05'),
(146, 'App\\Models\\User', 8, 'auth_token', 'd6fd545ca2d904c188d8450f5619aba610fe142aae0d5d9e65d5486de6f3a29e', '[\"*\"]', '2025-06-16 02:19:45', NULL, '2025-06-16 01:28:54', '2025-06-16 02:19:45'),
(147, 'App\\Models\\User', 4, 'auth_token', '96840d14a8b44e155106fb1f13e22025196256423cfc0895ee2a8ef7c43686d2', '[\"*\"]', '2025-06-16 02:47:52', NULL, '2025-06-16 01:29:26', '2025-06-16 02:47:52'),
(148, 'App\\Models\\User', 16, 'auth_token', 'd60d161bd31968ebdff1af77c3754850c58875e677e5544cccae4e5a26c758fc', '[\"*\"]', '2025-06-16 03:26:35', NULL, '2025-06-16 02:20:12', '2025-06-16 03:26:35'),
(149, 'App\\Models\\User', 4, 'auth_token', 'ffc80bef288a64ce3a070c4b8e5aafeed9c3c09f51cd1b277c5997ca8c21206b', '[\"*\"]', '2025-06-16 02:48:22', NULL, '2025-06-16 02:48:07', '2025-06-16 02:48:22'),
(150, 'App\\Models\\User', 8, 'auth_token', '81bb58906a9be1180dfe92107b3a5b8f070cef59a0880490845ae0bf082caaf9', '[\"*\"]', '2025-06-16 02:49:40', NULL, '2025-06-16 02:48:35', '2025-06-16 02:49:40'),
(151, 'App\\Models\\User', 8, 'auth_token', 'b4e40ceca16e45630f8bcdd8a9b58ae45f8fcd3375b658761bae6adaa39beef1', '[\"*\"]', '2025-06-16 03:34:22', NULL, '2025-06-16 03:27:00', '2025-06-16 03:34:22'),
(152, 'App\\Models\\User', 4, 'auth_token', 'cb85ef4c6edd2c41aac012f60fbee6299dd5a222d4dc3225b534b2061d1e0a25', '[\"*\"]', '2025-06-16 04:33:04', NULL, '2025-06-16 03:32:24', '2025-06-16 04:33:04'),
(153, 'App\\Models\\User', 13, 'auth_token', 'f40d1192486bd09bc59d42c6205fe0ae8802bcbd61aaeb3438a8d08c6f674112', '[\"*\"]', '2025-06-16 03:57:37', NULL, '2025-06-16 03:34:45', '2025-06-16 03:57:37'),
(154, 'App\\Models\\User', 4, 'auth_token', '66d7a301dbda6a9de273d2cbb7ac9da66e3e7cb360cd7f77f44e18359f02e217', '[\"*\"]', '2025-06-16 04:01:28', NULL, '2025-06-16 03:58:24', '2025-06-16 04:01:28'),
(155, 'App\\Models\\User', 4, 'auth_token', 'b6162c85af4015583f0038c1554048c4d8bdbb65a6ac0c7620dd17c066fa958f', '[\"*\"]', '2025-06-16 04:02:12', NULL, '2025-06-16 04:01:49', '2025-06-16 04:02:12'),
(156, 'App\\Models\\User', 8, 'auth_token', '58d323c803753272b6ece1ea7c743179dbd5289c0bd1449919e45bb543ed23a5', '[\"*\"]', '2025-06-16 04:02:48', NULL, '2025-06-16 04:02:38', '2025-06-16 04:02:48'),
(157, 'App\\Models\\User', 8, 'auth_token', '96525f92e45716bcaa2dcac1d547e6f96aa75f90805adef48c78f19781a4a83f', '[\"*\"]', NULL, NULL, '2025-06-16 04:33:16', '2025-06-16 04:33:16'),
(158, 'App\\Models\\User', 8, 'auth_token', '956b9727343616910ad7a5a91b9f76fe73e26a4ebbb953a87ac3385f35299388', '[\"*\"]', NULL, NULL, '2025-06-16 04:56:26', '2025-06-16 04:56:26'),
(159, 'App\\Models\\User', 4, 'auth_token', '50d73dacff0ad7bcd6f8513c1e51f46a645a31c5c51e0e4d8e62d4a30725b4df', '[\"*\"]', '2025-06-16 05:08:18', NULL, '2025-06-16 05:08:13', '2025-06-16 05:08:18'),
(160, 'App\\Models\\User', 8, 'auth_token', 'ca8fc7e490bef3aa1fa81365b9358faae2895927f06a41c332e3a27c38b06853', '[\"*\"]', NULL, NULL, '2025-06-16 05:59:54', '2025-06-16 05:59:54'),
(161, 'App\\Models\\User', 8, 'auth_token', '0a328ee9d29dc9aa0c6399cb8e6343046d7328773dc32eabacff57e4a54ad331', '[\"*\"]', NULL, NULL, '2025-06-16 06:02:05', '2025-06-16 06:02:05'),
(162, 'App\\Models\\User', 8, 'auth_token', 'fd850ab40bfff9f823d56f3635666992063fef3a2ebd1ca6ead6477bf5b6f2ac', '[\"*\"]', NULL, NULL, '2025-06-16 06:14:23', '2025-06-16 06:14:23'),
(163, 'App\\Models\\User', 8, 'auth_token', 'aaf6cd3237583340693a9746a8819d0e343d33925529971655058cdfd7a8585c', '[\"*\"]', NULL, NULL, '2025-06-16 06:16:56', '2025-06-16 06:16:56'),
(164, 'App\\Models\\User', 8, 'auth_token', 'ec71dc67cc1a61abdc5f3f92d29d839a723e772c559760ffb086c987f7a5bd0a', '[\"*\"]', '2025-06-16 06:20:04', NULL, '2025-06-16 06:18:04', '2025-06-16 06:20:04'),
(165, 'App\\Models\\User', 8, 'auth_token', 'd3633fdf1ecdb22c9dc84904714a97935a07c3f8bc4fa9a58b66639f33c9141b', '[\"*\"]', '2025-06-16 06:21:29', NULL, '2025-06-16 06:20:19', '2025-06-16 06:21:29'),
(166, 'App\\Models\\User', 8, 'auth_token', 'f158d1d6a7ede9912d90f321c1bcfd807ac7d12d2e6def7911e97357eec1a9fc', '[\"*\"]', '2025-06-16 06:22:05', NULL, '2025-06-16 06:21:51', '2025-06-16 06:22:05'),
(167, 'App\\Models\\User', 4, 'auth_token', '2dc71ad6254bc4f67a734fc7cdcce07e957f3d85a68bd42f3d3d2d396c2975dc', '[\"*\"]', '2025-06-16 06:28:14', NULL, '2025-06-16 06:22:19', '2025-06-16 06:28:14'),
(168, 'App\\Models\\User', 8, 'auth_token', '592fd1853873cfa42e81cbdae5a1c49eb712a6b239e9fd898cb7238664ff38e6', '[\"*\"]', '2025-06-16 09:04:07', NULL, '2025-06-16 06:28:34', '2025-06-16 09:04:07'),
(169, 'App\\Models\\User', 8, 'auth_token', '05703b1858b11a3430d863f55ee814e0636ffa4f93f0841a45ac8f49d12ae225', '[\"*\"]', '2025-06-16 19:23:01', NULL, '2025-06-16 19:13:54', '2025-06-16 19:23:01'),
(170, 'App\\Models\\User', 4, 'auth_token', '97b7cf07b840f460b69f80af2b2dc4831ca5feb3de4414a490e74a78ea5028f2', '[\"*\"]', '2025-06-16 19:23:28', NULL, '2025-06-16 19:23:18', '2025-06-16 19:23:28'),
(171, 'App\\Models\\User', 14, 'auth_token', 'b0f47e933c22f65ab59a1efdc0414d6ea42d57ef3fe888dd23ada84a27997908', '[\"*\"]', '2025-06-16 19:50:35', NULL, '2025-06-16 19:25:31', '2025-06-16 19:50:35'),
(172, 'App\\Models\\User', 13, 'auth_token', '2c67575da3bcd57f1648a06dfc55e1f3c2d83f237f80239e688ffce4a80a08d2', '[\"*\"]', '2025-06-16 19:50:40', NULL, '2025-06-16 19:42:57', '2025-06-16 19:50:40'),
(173, 'App\\Models\\User', 4, 'auth_token', 'd44e27ee39ee74dbcdb093be6c4edf106f7987b0775e864fa1b65c6460580632', '[\"*\"]', '2025-06-16 20:01:10', NULL, '2025-06-16 19:50:55', '2025-06-16 20:01:10'),
(174, 'App\\Models\\User', 13, 'auth_token', '7a23746096af845b37f3acd2b641f82c7a86efeba657686ed92c7f1248dbee9f', '[\"*\"]', '2025-06-16 19:54:37', NULL, '2025-06-16 19:51:03', '2025-06-16 19:54:37'),
(175, 'App\\Models\\User', 8, 'auth_token', 'b2f517604a63270811a9bab5f519582684e9c674f3c03e726dead2bbd0f7a439', '[\"*\"]', '2025-06-16 20:01:24', NULL, '2025-06-16 20:01:23', '2025-06-16 20:01:24'),
(176, 'App\\Models\\User', 8, 'auth_token', 'b7f61679a7c168d668a54fa96fcef8f6e8b0e4ae05ad85a9336389b75a0015e4', '[\"*\"]', '2025-06-16 20:13:52', NULL, '2025-06-16 20:05:31', '2025-06-16 20:13:52'),
(177, 'App\\Models\\User', 4, 'auth_token', '15168db1cff5cffc865b6f1681c8161a4ec6cd731bb871b5c6a5bb7c3ba5c2e7', '[\"*\"]', '2025-06-16 20:23:54', NULL, '2025-06-16 20:23:41', '2025-06-16 20:23:54'),
(178, 'App\\Models\\User', 17, 'auth_token', '1327c4baaa442128fd1268450a3996c74bf69653ad0e6223f078a5c615746ce5', '[\"*\"]', '2025-06-16 20:41:53', NULL, '2025-06-16 20:33:30', '2025-06-16 20:41:53'),
(179, 'App\\Models\\User', 17, 'auth_token', '0413b541e2e0736278e08912d130fd0650ffe40c6da5f047b20576ddac9bbae2', '[\"*\"]', '2025-06-16 20:42:23', NULL, '2025-06-16 20:42:20', '2025-06-16 20:42:23'),
(180, 'App\\Models\\User', 17, 'auth_token', 'bc111eb1cae4f110c1839e87069901a178789d3fab7274b43a42ddd38499a351', '[\"*\"]', '2025-06-16 20:47:19', NULL, '2025-06-16 20:44:29', '2025-06-16 20:47:19'),
(181, 'App\\Models\\User', 4, 'auth_token', '834a14c115da147fb44b705a8313f4f23d2a00b8184eba7b9f6c55606392505f', '[\"*\"]', '2025-06-16 20:48:18', NULL, '2025-06-16 20:47:40', '2025-06-16 20:48:18');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('0emgWWuaybsYwVQoJATLewjoqXUzfXWKonpLUkso', 4, '192.168.111.232', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiQ3ZNOERNZ3E2aEtpMkRnMDBJVWI3S2RtcFZ6b1p4Nng2Y1RrQXJTNiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzY6Imh0dHA6Ly8xOTIuMTY4LjExMS4yMzI6ODAwMC9sYXBhbmdhbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjQ7fQ==', 1750131228),
('GyPqsgb6hBUvUj2eV5YfUbSc0TAklgAcbZTXsMEy', NULL, '192.168.111.238', 'Dalvik/2.1.0 (Linux; U; Android 15; V2231 Build/AP3A.240905.015.A2)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNmRJSkJYSnFRV2pBMGtuaW1lTnBSVHR4YWttcFJxRWkzajk5YXBMUyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly8xOTIuMTY4LjExMS4yMzI6ODAwMC9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1750130712),
('OiuW6iyayO1WRh49AaBElkDAhWRAAtv9gMSLmlUM', 18, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiamtsVWkzQjFyU1RYSVNpcUllTDNxRTNhTHdRRkxiZDNmMmFUNENoYiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9ib29raW5nL2Zvcm0iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxODt9', 1767334009);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `username` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user',
  `photo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `role`, `photo`, `created_at`, `updated_at`) VALUES
(4, 'Faizall', 'tarkam1@gmail.com', '$2y$12$CLVjjdEiItx0ehO075KjiuZOxne0zkcMXvmwgPtJLDRLtd680YBIm', 'admin', '', '2025-05-18 21:45:45', '2025-05-18 21:47:15'),
(17, 'yuris', 'yurus@gmail.com', '$2y$12$KojuAjawd9ttY74pKkp16eQD0h6zyN94r4MnQcCiMOZ3PkybOZVEG', 'user', NULL, '2025-06-16 20:33:11', '2025-06-16 20:33:11'),
(18, NULL, 'irfan@example.com', '$2y$12$Tuq3OuTNe9gsA8n4gJbRhOxgFXie5qoBheulp1YChiz0M8shuh45W', 'user', NULL, '2026-01-01 23:06:23', '2026-01-01 23:06:23');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bookings_field_id_foreign` (`field_id`);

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
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `harga_lapangan`
--
ALTER TABLE `harga_lapangan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `harga_lapangan_field_id_foreign` (`field_id`);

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
-- Indexes for table `lapangan`
--
ALTER TABLE `lapangan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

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
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `harga_lapangan`
--
ALTER TABLE `harga_lapangan`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `lapangan`
--
ALTER TABLE `lapangan`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=182;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_field_id_foreign` FOREIGN KEY (`field_id`) REFERENCES `lapangan` (`id`);

--
-- Constraints for table `harga_lapangan`
--
ALTER TABLE `harga_lapangan`
  ADD CONSTRAINT `harga_lapangan_field_id_foreign` FOREIGN KEY (`field_id`) REFERENCES `lapangan` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
