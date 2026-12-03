-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 12, 2026 at 02:39 PM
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
-- Database: `hoco`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `nama_lengkap` varchar(100) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `role` varchar(30) NOT NULL DEFAULT 'administrator',
  `status` varchar(12) NOT NULL DEFAULT 'aktif',
  `last_login_at` datetime DEFAULT NULL,
  `failed_logins` int(11) NOT NULL DEFAULT 0,
  `locked_until` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `username`, `password`, `created_at`, `nama_lengkap`, `email`, `role`, `status`, `last_login_at`, `failed_logins`, `locked_until`, `updated_at`) VALUES
(1, 'AdminRakha', '$2y$10$KNSH8/Hy07p1UCgk8a0h0.LyesijOsOmmOpjafCS3afHsxg4YxOqK', '2026-05-31 12:58:11', 'Admin Rakha', NULL, 'super_admin', 'aktif', '2026-11-12 20:29:33', 0, NULL, '2026-11-10 07:32:46'),
(2, 'Admin2', '$2y$10$JqKOru1vhgwxI3WwKhZH9.V/r3GnciSNip/6Ofr6bKF6u4SzJZc4i', '2026-05-31 15:51:29', 'Testing', 'febrifebri5204@gmail.com', 'super_admin', 'aktif', '2026-11-11 09:20:47', 0, NULL, '2026-11-11 09:20:13');

-- --------------------------------------------------------

--
-- Table structure for table `admin_activity_logs`
--

CREATE TABLE `admin_activity_logs` (
  `id` int(11) NOT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `username` varchar(50) NOT NULL DEFAULT '',
  `modul` varchar(30) NOT NULL DEFAULT '',
  `aksi` varchar(60) NOT NULL,
  `detail` text DEFAULT NULL,
  `ip` varchar(45) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_activity_logs`
--

INSERT INTO `admin_activity_logs` (`id`, `admin_id`, `username`, `modul`, `aksi`, `detail`, `ip`, `created_at`) VALUES
(1, 1, 'AdminRakha', 'auth', 'login', 'Login berhasil', '::1', '2026-11-10 15:05:44'),
(2, 1, 'AdminRakha', 'auth', 'login', 'Login berhasil', '::1', '2026-11-11 05:27:55'),
(3, 1, 'AdminRakha', 'auth', 'login', 'Login berhasil', '::1', '2026-11-11 06:26:17'),
(4, 1, 'AdminRakha', 'auth', 'login', 'Login berhasil', '::1', '2026-11-11 07:58:05'),
(5, 1, 'AdminRakha', 'auth', 'login', 'Login berhasil', '::1', '2026-11-11 09:18:22'),
(6, 1, 'AdminRakha', 'pengguna', 'reset_password', 'admin #2', '::1', '2026-11-11 09:20:13'),
(7, 1, 'AdminRakha', 'pengguna', 'ubah_admin', 'admin #2 role=super_admin status=aktif', '::1', '2026-11-11 09:20:13'),
(8, 2, 'Admin2', 'auth', 'login', 'Login berhasil', '::1', '2026-11-11 09:20:47'),
(9, 1, 'AdminRakha', 'auth', 'login', 'Login berhasil', '::1', '2026-11-12 19:02:38'),
(10, 1, 'AdminRakha', 'auth', 'login', 'Login berhasil', '::1', '2026-11-12 20:18:41'),
(11, 1, 'AdminRakha', 'auth', 'login', 'Login berhasil', '::1', '2026-11-12 20:28:52'),
(12, 1, 'AdminRakha', 'auth', 'login', 'Login berhasil', '::1', '2026-11-12 20:29:33');

-- --------------------------------------------------------

--
-- Table structure for table `admin_login_history`
--

CREATE TABLE `admin_login_history` (
  `id` int(11) NOT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `username` varchar(50) NOT NULL,
  `sukses` tinyint(1) NOT NULL DEFAULT 0,
  `ip` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_login_history`
--

INSERT INTO `admin_login_history` (`id`, `admin_id`, `username`, `sukses`, `ip`, `user_agent`, `created_at`) VALUES
(1, 1, 'AdminRakha', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '2026-11-10 15:05:44'),
(2, 1, 'AdminRakha', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '2026-11-11 05:27:55'),
(3, 1, 'AdminRakha', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '2026-11-11 06:26:17'),
(4, NULL, 'AdminCafe', 0, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '2026-11-11 07:56:25'),
(5, 1, 'AdminRakha', 0, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '2026-11-11 07:56:39'),
(6, 1, 'AdminRakha', 0, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '2026-11-11 07:57:05'),
(7, NULL, 'FebriRakha', 0, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '2026-11-11 07:57:15'),
(8, 1, 'AdminRakha', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '2026-11-11 07:58:05'),
(9, 1, 'AdminRakha', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-11 09:18:22'),
(10, 2, 'Admin2', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-11 09:20:47'),
(11, 1, 'AdminRakha', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-12 19:02:38'),
(12, 1, 'AdminRakha', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-12 20:18:41'),
(13, 1, 'AdminRakha', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-12 20:28:52'),
(14, 1, 'AdminRakha', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-12 20:29:33');

-- --------------------------------------------------------

--
-- Table structure for table `admin_notifications`
--

CREATE TABLE `admin_notifications` (
  `id` int(11) NOT NULL,
  `id_order` int(11) DEFAULT NULL,
  `jenis` varchar(40) NOT NULL,
  `judul` varchar(150) NOT NULL,
  `pesan` varchar(500) NOT NULL,
  `link` varchar(255) DEFAULT NULL,
  `dibaca` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_notifications`
--

INSERT INTO `admin_notifications` (`id`, `id_order`, `jenis`, `judul`, `pesan`, `link`, `dibaca`, `created_at`) VALUES
(1, 26, 'pesanan', 'Pesanan baru masuk', 'Febri Rakha memesan INV26111181233E senilai Rp 111.000. Segera proses pesanannya.', 'pesanan_detail.php?id=26', 0, '2026-11-11 06:55:04');

-- --------------------------------------------------------

--
-- Table structure for table `admin_roles`
--

CREATE TABLE `admin_roles` (
  `role_key` varchar(30) NOT NULL,
  `nama` varchar(60) NOT NULL,
  `deskripsi` varchar(255) NOT NULL DEFAULT '',
  `is_system` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_roles`
--

INSERT INTO `admin_roles` (`role_key`, `nama`, `deskripsi`, `is_system`) VALUES
('administrator', 'Administrator', 'Mengelola seluruh modul operasional; tidak dapat mengubah role/hak akses.', 1),
('staff_pelanggan', 'Staff Pelanggan', 'Pelanggan, CRM, dan testimoni.', 1),
('staff_pembayaran', 'Staff Pembayaran', 'Pembayaran, pengeluaran, dan laporan keuangan.', 1),
('staff_pesanan', 'Staff Pesanan/Operasional', 'Pesanan, pengiriman, pengembalian, dan testimoni.', 1),
('staff_produk', 'Staff Produk', 'Produk, kategori, stok, dan promo.', 1),
('super_admin', 'Super Admin', 'Hak akses penuh, termasuk mengelola role dan administrator.', 1);

-- --------------------------------------------------------

--
-- Table structure for table `announcements`
--

CREATE TABLE `announcements` (
  `id` int(11) NOT NULL,
  `kunci` varchar(60) DEFAULT NULL,
  `kategori` varchar(12) NOT NULL DEFAULT 'toko',
  `judul` varchar(150) NOT NULL,
  `isi` varchar(500) NOT NULL,
  `link` varchar(255) DEFAULT NULL,
  `status` varchar(10) NOT NULL DEFAULT 'draft',
  `konten_hash` char(32) DEFAULT NULL,
  `jumlah_terkirim` int(11) NOT NULL DEFAULT 0,
  `terbit_at` datetime DEFAULT NULL,
  `dikirim_at` datetime DEFAULT NULL,
  `dibuat_oleh` int(11) DEFAULT NULL,
  `diubah_oleh` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `app_settings`
--

CREATE TABLE `app_settings` (
  `k` varchar(60) NOT NULL,
  `v` text DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `app_settings_draft`
--

CREATE TABLE `app_settings_draft` (
  `k` varchar(60) NOT NULL,
  `v` text DEFAULT NULL,
  `updated_by` varchar(60) DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `gambar` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `urutan` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `nama`, `created_at`, `gambar`, `is_active`, `urutan`) VALUES
(1, 'Coffe', '2026-05-31 12:58:11', NULL, 1, 0),
(2, 'Non-Coffe', '2026-05-31 12:58:11', NULL, 1, 0),
(3, 'Desert', '2026-05-31 12:58:11', NULL, 1, 0),
(4, 'Food', '2026-05-31 12:58:11', NULL, 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `crm_interactions`
--

CREATE TABLE `crm_interactions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `lead_id` int(11) DEFAULT NULL,
  `jenis` varchar(16) NOT NULL DEFAULT 'Catatan',
  `ringkasan` varchar(500) NOT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `crm_leads`
--

CREATE TABLE `crm_leads` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(120) DEFAULT NULL,
  `telepon` varchar(25) DEFAULT NULL,
  `sumber` varchar(40) NOT NULL DEFAULT 'Lainnya',
  `status` varchar(16) NOT NULL DEFAULT 'Baru',
  `catatan` text DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `dibuat_oleh` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `expenses`
--

CREATE TABLE `expenses` (
  `id` int(11) NOT NULL,
  `tanggal` date NOT NULL,
  `kategori` varchar(40) NOT NULL DEFAULT 'Lainnya',
  `keterangan` varchar(200) NOT NULL,
  `jumlah` decimal(12,2) NOT NULL DEFAULT 0.00,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `dibuat_oleh` int(11) DEFAULT NULL,
  `is_void` tinyint(1) NOT NULL DEFAULT 0,
  `void_reason` varchar(255) DEFAULT NULL,
  `bukti` varchar(120) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `void_at` datetime DEFAULT NULL,
  `void_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `expense_history`
--

CREATE TABLE `expense_history` (
  `id` int(11) NOT NULL,
  `expense_id` int(11) NOT NULL,
  `aksi` varchar(12) NOT NULL,
  `sebelum` text DEFAULT NULL,
  `sesudah` text DEFAULT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `oleh` varchar(60) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Triggers `expense_history`
--
DELIMITER $$
CREATE TRIGGER `trg_expense_history_bd` BEFORE DELETE ON `expense_history` FOR EACH ROW BEGIN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'expense_history bersifat audit trail: tidak boleh dihapus'; END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_expense_history_bu` BEFORE UPDATE ON `expense_history` FOR EACH ROW BEGIN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'expense_history bersifat audit trail: tidak boleh diubah'; END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `frequent_items`
--

CREATE TABLE `frequent_items` (
  `id` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `id_produk` int(11) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `loyalty_audit_logs`
--

CREATE TABLE `loyalty_audit_logs` (
  `id` int(11) NOT NULL,
  `actor_type` varchar(10) NOT NULL,
  `actor_id` int(11) DEFAULT NULL,
  `member_id` int(11) DEFAULT NULL,
  `action` varchar(50) NOT NULL,
  `ref_type` varchar(30) NOT NULL DEFAULT '',
  `ref_id` int(11) DEFAULT NULL,
  `detail` text DEFAULT NULL,
  `ip` varchar(45) DEFAULT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `loyalty_card_orders`
--

CREATE TABLE `loyalty_card_orders` (
  `id` int(11) NOT NULL,
  `order_no` varchar(24) NOT NULL,
  `member_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `type` varchar(10) NOT NULL DEFAULT 'new',
  `status` varchar(24) NOT NULL DEFAULT 'Pending Confirmation',
  `delivery` varchar(10) NOT NULL DEFAULT 'pickup',
  `address` text DEFAULT NULL,
  `card_price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `shipping_fee` decimal(12,2) NOT NULL DEFAULT 0.00,
  `total` decimal(12,2) NOT NULL DEFAULT 0.00,
  `payment_status` varchar(12) NOT NULL DEFAULT 'Unpaid',
  `payment_channel` varchar(40) DEFAULT NULL,
  `payment_proof` varchar(120) DEFAULT NULL,
  `payment_proof_at` datetime DEFAULT NULL,
  `paid_at` datetime DEFAULT NULL,
  `reject_reason` varchar(255) DEFAULT NULL,
  `admin_note` varchar(255) DEFAULT NULL,
  `tracking` varchar(100) DEFAULT NULL,
  `confirmed_at` datetime DEFAULT NULL,
  `ready_at` datetime DEFAULT NULL,
  `shipped_at` datetime DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `loyalty_cycles`
--

CREATE TABLE `loyalty_cycles` (
  `id` int(11) NOT NULL,
  `member_id` int(11) NOT NULL,
  `cycle_no` int(11) NOT NULL,
  `status` varchar(12) NOT NULL DEFAULT 'Active',
  `stamps` int(11) NOT NULL DEFAULT 0,
  `started_at` datetime NOT NULL,
  `completed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `loyalty_members`
--

CREATE TABLE `loyalty_members` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `member_id` varchar(20) NOT NULL,
  `loyalty_code` varchar(20) NOT NULL,
  `qr_token` varchar(64) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Active',
  `joined_at` datetime NOT NULL,
  `qualified_period` varchar(7) DEFAULT NULL,
  `birth_date` date DEFAULT NULL,
  `last_seen_stamp_id` int(11) NOT NULL DEFAULT 0,
  `code_rotated_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `point_balance` int(11) NOT NULL DEFAULT 0,
  `lifetime_points` int(11) NOT NULL DEFAULT 0,
  `level` varchar(10) NOT NULL DEFAULT 'Bronze',
  `legacy_converted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `loyalty_point_ledger`
--

CREATE TABLE `loyalty_point_ledger` (
  `id` int(11) NOT NULL,
  `member_id` int(11) NOT NULL,
  `type` varchar(16) NOT NULL,
  `points` int(11) NOT NULL,
  `lifetime_delta` int(11) NOT NULL DEFAULT 0,
  `balance_after` int(11) NOT NULL,
  `lifetime_after` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `reward_id` int(11) DEFAULT NULL,
  `base_points` int(11) DEFAULT NULL,
  `multiplier` decimal(5,2) DEFAULT NULL,
  `uniq_key` varchar(40) DEFAULT NULL,
  `note` varchar(255) DEFAULT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `loyalty_promos`
--

CREATE TABLE `loyalty_promos` (
  `id` int(11) NOT NULL,
  `title` varchar(120) NOT NULL,
  `description` varchar(300) NOT NULL DEFAULT '',
  `code` varchar(30) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `min_level` varchar(10) NOT NULL DEFAULT 'Bronze'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `loyalty_redemptions`
--

CREATE TABLE `loyalty_redemptions` (
  `id` int(11) NOT NULL,
  `reward_id` int(11) NOT NULL,
  `member_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `product_name` varchar(200) NOT NULL,
  `normal_price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `paid_price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `loyalty_rewards`
--

CREATE TABLE `loyalty_rewards` (
  `id` int(11) NOT NULL,
  `member_id` int(11) NOT NULL,
  `cycle_id` int(11) DEFAULT NULL,
  `reward_code` varchar(24) NOT NULL,
  `type` varchar(20) NOT NULL DEFAULT 'free_coffee',
  `status` varchar(12) NOT NULL DEFAULT 'Available',
  `birthday_year` int(11) DEFAULT NULL,
  `earned_at` datetime NOT NULL,
  `expires_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `used_order_id` int(11) DEFAULT NULL,
  `note` varchar(255) DEFAULT NULL,
  `catalog_id` int(11) DEFAULT NULL,
  `points_spent` int(11) NOT NULL DEFAULT 0,
  `discount_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `title` varchar(120) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `loyalty_reward_catalog`
--

CREATE TABLE `loyalty_reward_catalog` (
  `id` int(11) NOT NULL,
  `name` varchar(120) NOT NULL,
  `description` varchar(300) NOT NULL DEFAULT '',
  `kind` varchar(12) NOT NULL DEFAULT 'discount',
  `points_cost` int(11) NOT NULL,
  `discount_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `valid_days` int(11) NOT NULL DEFAULT 30,
  `image` varchar(120) DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `loyalty_reward_products`
--

CREATE TABLE `loyalty_reward_products` (
  `product_id` int(11) NOT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `loyalty_settings`
--

CREATE TABLE `loyalty_settings` (
  `k` varchar(60) NOT NULL,
  `v` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `loyalty_settings`
--

INSERT INTO `loyalty_settings` (`k`, `v`) VALUES
('program_active', '0');

-- --------------------------------------------------------

--
-- Table structure for table `loyalty_transactions`
--

CREATE TABLE `loyalty_transactions` (
  `id` int(11) NOT NULL,
  `member_id` int(11) NOT NULL,
  `cycle_id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `type` varchar(12) NOT NULL DEFAULT 'earn',
  `stamps` int(11) NOT NULL,
  `bonus_stamps` int(11) NOT NULL DEFAULT 0,
  `order_amount` decimal(12,2) DEFAULT NULL,
  `note` varchar(255) DEFAULT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `id_order` int(11) DEFAULT NULL,
  `jenis` varchar(40) NOT NULL,
  `judul` varchar(150) NOT NULL,
  `pesan` varchar(500) NOT NULL,
  `link` varchar(255) DEFAULT NULL,
  `dibaca` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `id_pengumuman` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `id_user`, `id_order`, `jenis`, `judul`, `pesan`, `link`, `dibaca`, `created_at`, `id_pengumuman`) VALUES
(1, 11, 26, 'dibuat', 'Pesanan berhasil dibuat', 'Pesanan INV26111181233E sudah kami terima dan menunggu konfirmasi toko.', 'user/riwayat_pesanan.php#order-26', 0, '2026-11-11 06:55:04', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id_order` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `kode_pesanan` varchar(20) NOT NULL,
  `nama_penerima` varchar(150) NOT NULL,
  `no_hp` varchar(25) NOT NULL,
  `alamat_pengiriman` text NOT NULL,
  `metode_pengiriman` varchar(30) NOT NULL,
  `label_pengiriman` varchar(100) NOT NULL,
  `ongkir` decimal(12,2) NOT NULL DEFAULT 0.00,
  `metode_pembayaran` varchar(40) NOT NULL DEFAULT 'COD',
  `catatan` text DEFAULT NULL,
  `subtotal_produk` decimal(12,2) NOT NULL DEFAULT 0.00,
  `total_bayar` decimal(12,2) NOT NULL DEFAULT 0.00,
  `status` varchar(40) NOT NULL DEFAULT 'Menunggu',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `tipe_pesanan` varchar(10) NOT NULL DEFAULT 'delivery',
  `stok_dikurangi` tinyint(1) NOT NULL DEFAULT 1,
  `updated_at` datetime DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL,
  `cancelled_at` datetime DEFAULT NULL,
  `cancel_reason` varchar(255) DEFAULT NULL,
  `loyalty_value` decimal(12,2) NOT NULL DEFAULT 0.00,
  `loyalty_reward_id` int(11) DEFAULT NULL,
  `loyalty_member_id` varchar(20) DEFAULT NULL,
  `loyalty_discount` decimal(12,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id_order`, `id_user`, `kode_pesanan`, `nama_penerima`, `no_hp`, `alamat_pengiriman`, `metode_pengiriman`, `label_pengiriman`, `ongkir`, `metode_pembayaran`, `catatan`, `subtotal_produk`, `total_bayar`, `status`, `created_at`, `tipe_pesanan`, `stok_dikurangi`, `updated_at`, `completed_at`, `cancelled_at`, `cancel_reason`, `loyalty_value`, `loyalty_reward_id`, `loyalty_member_id`, `loyalty_discount`) VALUES
(1, 8, 'INV261008267B50', 'triya', '087872727272', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', 15000.00, 'COD', '', 64000.00, 79000.00, 'Menunggu', '2026-10-08 15:51:14', 'delivery', 1, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00),
(2, 8, 'INV261008B49893', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', 15000.00, 'COD', '', 32000.00, 47000.00, 'Menunggu', '2026-10-08 18:06:19', 'delivery', 1, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00),
(3, 8, 'INV26100820376C', 'triya', '0838348738', 'pepeufoihgdf', 'instan', 'Instan / Same Day', 25000.00, 'COD', '', 20000.00, 45000.00, 'Menunggu', '2026-10-08 18:38:26', 'delivery', 1, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00),
(4, 9, 'INV261009C5F920', 'farpih', '0838348738', 'afjgfkgj', 'kargo', 'Kargo', 12000.00, 'COD', '', 70000.00, 82000.00, 'Menunggu', '2026-10-09 22:11:40', 'delivery', 1, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00),
(5, 10, 'INV2610106DAC00', 'farhansayangtriya', '08571234567', 'pondokkribok', 'instan', 'Instan / Same Day', 25000.00, 'Transfer BCA', 'ponbhammmm', 84000.00, 109000.00, 'Menunggu', '2026-10-10 09:41:58', 'delivery', 1, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00),
(6, 10, 'INV26101316F3B1', 'farhansayangtriya', '087689780987', 'pondokkribok', 'kargo', 'Kargo', 12000.00, 'Transfer BNI', '', 20000.00, 32000.00, 'Menunggu', '2026-10-13 13:22:57', 'delivery', 1, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00),
(7, 8, 'INV2610145390C4', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', 15000.00, 'QRIS', '', 60000.00, 75000.00, 'Menunggu', '2026-10-14 22:41:41', 'delivery', 1, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00),
(8, 8, 'INV261019322D38', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', 15000.00, 'Transfer BNI', '', 57000.00, 72000.00, 'Menunggu', '2026-10-19 22:54:27', 'delivery', 1, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00),
(9, 8, 'INV2610193B3970', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', 15000.00, 'Transfer BCA', '', 50000.00, 65000.00, 'Menunggu', '2026-10-19 23:24:03', 'delivery', 1, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00),
(10, 8, 'INV261019289161', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', 15000.00, 'Transfer BRI', '', 50000.00, 65000.00, 'Menunggu', '2026-10-19 23:39:46', 'delivery', 1, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00),
(11, 8, 'INV261019684FA4', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', 15000.00, 'COD', '', 50000.00, 65000.00, 'Menunggu', '2026-10-19 23:39:50', 'delivery', 1, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00),
(12, 8, 'INV2610196F237B', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', 15000.00, 'Transfer BCA', '', 50000.00, 65000.00, 'Menunggu', '2026-10-19 23:40:22', 'delivery', 1, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00),
(13, 8, 'INV261019EDD86B', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', 15000.00, 'Transfer BCA', '', 50000.00, 65000.00, 'Menunggu', '2026-10-19 23:42:22', 'delivery', 1, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00),
(14, 8, 'INV261019555882', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', 15000.00, 'Transfer BCA', '', 50000.00, 65000.00, 'Menunggu', '2026-10-19 23:42:29', 'delivery', 1, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00),
(15, 8, 'INV26101973A99C', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', 15000.00, 'Transfer BCA', '', 50000.00, 65000.00, 'Menunggu', '2026-10-19 23:42:31', 'delivery', 1, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00),
(16, 8, 'INV261019C55312', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', 15000.00, 'Transfer BCA', '', 50000.00, 65000.00, 'Menunggu', '2026-10-19 23:52:44', 'delivery', 1, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00),
(17, 8, 'INV26101956A871', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', 15000.00, 'Transfer BCA', '', 57000.00, 72000.00, 'Menunggu', '2026-10-19 23:53:25', 'delivery', 1, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00),
(18, 8, 'INV261019ECB75C', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', 15000.00, 'Transfer BRI', '', 57000.00, 72000.00, 'Menunggu', '2026-10-19 23:57:02', 'delivery', 1, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00),
(19, 8, 'INV261019C78B86', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', 15000.00, 'Transfer BCA', '', 20000.00, 35000.00, 'Menunggu', '2026-10-20 00:03:56', 'delivery', 1, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00),
(20, 8, 'INV261019E4F8B0', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', 15000.00, 'Transfer BRI', '', 57000.00, 72000.00, 'Menunggu', '2026-10-20 00:04:46', 'delivery', 1, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00),
(21, 8, 'INV26101914302D', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', 15000.00, 'Transfer Mandiri', '', 57000.00, 72000.00, 'Menunggu', '2026-10-20 00:05:21', 'delivery', 1, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00),
(22, 8, 'INV261019432B21', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', 15000.00, 'QRIS', '', 57000.00, 72000.00, 'Menunggu', '2026-10-20 00:05:40', 'delivery', 1, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00),
(23, 8, 'INV2610203753D1', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', 15000.00, 'Transfer BCA', '', 46000.00, 61000.00, 'Menunggu', '2026-10-20 09:58:43', 'delivery', 1, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00),
(24, 8, 'INV261105A77F5F', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', 15000.00, 'COD', '', 46000.00, 61000.00, 'Menunggu', '2026-11-05 08:59:06', 'delivery', 1, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00),
(25, 8, 'INV261107C12F62', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', 15000.00, 'COD', '', 103000.00, 118000.00, 'Menunggu', '2026-11-07 16:26:36', 'delivery', 1, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00),
(26, 11, 'INV26111181233E', 'Febri Rakha', '08867577578', 'Jalan Haji Moong, RW 10, Baru, Pasar Rebo, Jakarta Timur, Daerah Khusus Ibukota Jakarta, 13790, Indonesia', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', 15000.00, 'COD', '', 96000.00, 111000.00, 'Menunggu', '2026-11-11 06:55:04', 'delivery', 1, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00);

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id_item` int(11) NOT NULL,
  `id_order` int(11) NOT NULL,
  `id_produk` int(11) NOT NULL,
  `nama_produk` varchar(200) NOT NULL,
  `harga_satuan` decimal(12,2) NOT NULL,
  `qty` int(11) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL,
  `is_loyalty_reward` tinyint(1) NOT NULL DEFAULT 0,
  `harga_normal` decimal(12,2) DEFAULT NULL,
  `loyalty_reward_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id_item`, `id_order`, `id_produk`, `nama_produk`, `harga_satuan`, `qty`, `subtotal`, `is_loyalty_reward`, `harga_normal`, `loyalty_reward_id`) VALUES
(1, 1, 5, 'Croisant', 32000.00, 2, 64000.00, 0, NULL, NULL),
(2, 2, 9, 'Salted-Coffe', 32000.00, 1, 32000.00, 0, NULL, NULL),
(3, 3, 7, 'Americano', 20000.00, 1, 20000.00, 0, NULL, NULL),
(4, 4, 3, 'Matcha', 35000.00, 2, 70000.00, 0, NULL, NULL),
(5, 5, 7, 'Americano', 20000.00, 1, 20000.00, 0, NULL, NULL),
(6, 5, 9, 'Salted-Coffe', 32000.00, 2, 64000.00, 0, NULL, NULL),
(7, 6, 13, 'Donut', 20000.00, 1, 20000.00, 0, NULL, NULL),
(8, 7, 7, 'Americano', 20000.00, 3, 60000.00, 0, NULL, NULL),
(9, 8, 15, 'Cordon-Bleu', 57000.00, 1, 57000.00, 0, NULL, NULL),
(10, 9, 12, 'Waffle', 50000.00, 1, 50000.00, 0, NULL, NULL),
(11, 10, 12, 'Waffle', 50000.00, 1, 50000.00, 0, NULL, NULL),
(12, 11, 12, 'Waffle', 50000.00, 1, 50000.00, 0, NULL, NULL),
(13, 12, 12, 'Waffle', 50000.00, 1, 50000.00, 0, NULL, NULL),
(14, 13, 12, 'Waffle', 50000.00, 1, 50000.00, 0, NULL, NULL),
(15, 14, 12, 'Waffle', 50000.00, 1, 50000.00, 0, NULL, NULL),
(16, 15, 12, 'Waffle', 50000.00, 1, 50000.00, 0, NULL, NULL),
(17, 16, 12, 'Waffle', 50000.00, 1, 50000.00, 0, NULL, NULL),
(18, 17, 15, 'Cordon-Bleu', 57000.00, 1, 57000.00, 0, NULL, NULL),
(19, 18, 15, 'Cordon-Bleu', 57000.00, 1, 57000.00, 0, NULL, NULL),
(20, 19, 7, 'Americano', 20000.00, 1, 20000.00, 0, NULL, NULL),
(21, 20, 15, 'Cordon-Bleu', 57000.00, 1, 57000.00, 0, NULL, NULL),
(22, 21, 15, 'Cordon-Bleu', 57000.00, 1, 57000.00, 0, NULL, NULL),
(23, 22, 15, 'Cordon-Bleu', 57000.00, 1, 57000.00, 0, NULL, NULL),
(24, 23, 16, 'Spaghetti-Bolognese', 46000.00, 1, 46000.00, 0, NULL, NULL),
(25, 24, 16, 'Spaghetti-Bolognese', 46000.00, 1, 46000.00, 0, NULL, NULL),
(26, 25, 15, 'Cordon-Bleu', 57000.00, 1, 57000.00, 0, NULL, NULL),
(27, 25, 16, 'Spaghetti-Bolognese', 46000.00, 1, 46000.00, 0, NULL, NULL),
(28, 26, 12, 'Waffle', 50000.00, 1, 50000.00, 0, NULL, NULL),
(29, 26, 16, 'Spaghetti-Bolognese', 46000.00, 1, 46000.00, 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `order_status_history`
--

CREATE TABLE `order_status_history` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `status_lama` varchar(40) DEFAULT NULL,
  `status_baru` varchar(40) NOT NULL,
  `oleh` varchar(60) DEFAULT NULL,
  `catatan` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_status_history`
--

INSERT INTO `order_status_history` (`id`, `order_id`, `status_lama`, `status_baru`, `oleh`, `catatan`, `created_at`) VALUES
(1, 1, NULL, 'Menunggu', 'Sistem', 'Riwayat awal (migrasi ERP)', '2026-10-08 15:51:14'),
(2, 2, NULL, 'Menunggu', 'Sistem', 'Riwayat awal (migrasi ERP)', '2026-10-08 18:06:19'),
(3, 3, NULL, 'Menunggu', 'Sistem', 'Riwayat awal (migrasi ERP)', '2026-10-08 18:38:26'),
(4, 4, NULL, 'Menunggu', 'Sistem', 'Riwayat awal (migrasi ERP)', '2026-10-09 22:11:40'),
(5, 5, NULL, 'Menunggu', 'Sistem', 'Riwayat awal (migrasi ERP)', '2026-10-10 09:41:58'),
(6, 6, NULL, 'Menunggu', 'Sistem', 'Riwayat awal (migrasi ERP)', '2026-10-13 13:22:57'),
(7, 7, NULL, 'Menunggu', 'Sistem', 'Riwayat awal (migrasi ERP)', '2026-10-14 22:41:41'),
(8, 8, NULL, 'Menunggu', 'Sistem', 'Riwayat awal (migrasi ERP)', '2026-10-19 22:54:27'),
(9, 9, NULL, 'Menunggu', 'Sistem', 'Riwayat awal (migrasi ERP)', '2026-10-19 23:24:03'),
(10, 10, NULL, 'Menunggu', 'Sistem', 'Riwayat awal (migrasi ERP)', '2026-10-19 23:39:46'),
(11, 11, NULL, 'Menunggu', 'Sistem', 'Riwayat awal (migrasi ERP)', '2026-10-19 23:39:50'),
(12, 12, NULL, 'Menunggu', 'Sistem', 'Riwayat awal (migrasi ERP)', '2026-10-19 23:40:22'),
(13, 13, NULL, 'Menunggu', 'Sistem', 'Riwayat awal (migrasi ERP)', '2026-10-19 23:42:22'),
(14, 14, NULL, 'Menunggu', 'Sistem', 'Riwayat awal (migrasi ERP)', '2026-10-19 23:42:29'),
(15, 15, NULL, 'Menunggu', 'Sistem', 'Riwayat awal (migrasi ERP)', '2026-10-19 23:42:31'),
(16, 16, NULL, 'Menunggu', 'Sistem', 'Riwayat awal (migrasi ERP)', '2026-10-19 23:52:44'),
(17, 17, NULL, 'Menunggu', 'Sistem', 'Riwayat awal (migrasi ERP)', '2026-10-19 23:53:25'),
(18, 18, NULL, 'Menunggu', 'Sistem', 'Riwayat awal (migrasi ERP)', '2026-10-19 23:57:02'),
(19, 19, NULL, 'Menunggu', 'Sistem', 'Riwayat awal (migrasi ERP)', '2026-10-20 00:03:56'),
(20, 20, NULL, 'Menunggu', 'Sistem', 'Riwayat awal (migrasi ERP)', '2026-10-20 00:04:46'),
(21, 21, NULL, 'Menunggu', 'Sistem', 'Riwayat awal (migrasi ERP)', '2026-10-20 00:05:21'),
(22, 22, NULL, 'Menunggu', 'Sistem', 'Riwayat awal (migrasi ERP)', '2026-10-20 00:05:40'),
(23, 23, NULL, 'Menunggu', 'Sistem', 'Riwayat awal (migrasi ERP)', '2026-10-20 09:58:43'),
(24, 24, NULL, 'Menunggu', 'Sistem', 'Riwayat awal (migrasi ERP)', '2026-11-05 08:59:06'),
(25, 25, NULL, 'Menunggu', 'Sistem', 'Riwayat awal (migrasi ERP)', '2026-11-07 16:26:36'),
(26, 26, NULL, 'Menunggu', 'pelanggan', 'Pesanan dibuat', '2026-11-11 06:55:04');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `kode_pesanan` varchar(40) NOT NULL,
  `nama_pembayar` varchar(120) NOT NULL,
  `metode` varchar(40) NOT NULL,
  `jumlah` decimal(12,2) NOT NULL DEFAULT 0.00,
  `status` varchar(20) NOT NULL DEFAULT 'Menunggu',
  `catatan` varchar(255) DEFAULT NULL,
  `paid_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `channel` varchar(30) DEFAULT NULL,
  `bukti` varchar(120) DEFAULT NULL,
  `bukti_at` datetime DEFAULT NULL,
  `verified_by` int(11) DEFAULT NULL,
  `verified_at` datetime DEFAULT NULL,
  `refund_total` decimal(12,2) NOT NULL DEFAULT 0.00,
  `is_void` tinyint(1) NOT NULL DEFAULT 0,
  `jumlah_dibayar` decimal(12,2) DEFAULT NULL,
  `referensi` varchar(80) DEFAULT NULL,
  `metode_kode` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `order_id`, `kode_pesanan`, `nama_pembayar`, `metode`, `jumlah`, `status`, `catatan`, `paid_at`, `created_at`, `channel`, `bukti`, `bukti_at`, `verified_by`, `verified_at`, `refund_total`, `is_void`, `jumlah_dibayar`, `referensi`, `metode_kode`) VALUES
(1, 1, 'INV261008267B50', 'triya', 'COD', 79000.00, 'Menunggu', 'Pesanan dari toko online', NULL, '2026-10-08 15:51:14', NULL, NULL, NULL, NULL, NULL, 0.00, 0, NULL, NULL, NULL),
(2, 2, 'INV261008B49893', 'triya', 'COD', 47000.00, 'Menunggu', 'Pesanan dari toko online', NULL, '2026-10-08 18:06:19', NULL, NULL, NULL, NULL, NULL, 0.00, 0, NULL, NULL, NULL),
(3, 3, 'INV26100820376C', 'triya', 'COD', 45000.00, 'Menunggu', 'Pesanan dari toko online', NULL, '2026-10-08 18:38:26', NULL, NULL, NULL, NULL, NULL, 0.00, 0, NULL, NULL, NULL),
(4, 4, 'INV261009C5F920', 'farpih', 'COD', 82000.00, 'Menunggu', 'Pesanan dari toko online', NULL, '2026-10-09 22:11:40', NULL, NULL, NULL, NULL, NULL, 0.00, 0, NULL, NULL, NULL),
(5, 5, 'INV2610106DAC00', 'raka', 'Transfer Bank', 109000.00, 'Menunggu', 'Menunggu pembayaran BCA dari pelanggan', NULL, '2026-10-19 22:48:53', 'BCA', NULL, NULL, NULL, NULL, 0.00, 0, NULL, NULL, NULL),
(6, 6, 'INV26101316F3B1', 'raka', 'Transfer Bank', 32000.00, 'Menunggu', 'Bukti pembayaran BNI dikirim pelanggan, menunggu konfirmasi admin', NULL, '2026-10-19 22:50:13', 'BNI', 'bk_6_e081659dd9e817a0.png', '2026-10-19 22:51:17', NULL, NULL, 0.00, 0, NULL, NULL, NULL),
(7, 7, 'INV2610145390C4', 'raka', 'QRIS', 75000.00, 'Menunggu', 'Bukti pembayaran QRIS dikirim pelanggan, menunggu konfirmasi admin', NULL, '2026-10-19 22:52:49', 'QRIS', 'bk_7_de9dcfe6555ddd3d.png', '2026-10-19 22:53:09', NULL, NULL, 0.00, 0, NULL, NULL, NULL),
(8, 8, 'INV261019322D38', 'triya', 'Transfer Bank', 72000.00, 'Menunggu', 'Menunggu pembayaran BNI dari pelanggan', NULL, '2026-10-19 22:57:08', 'BNI', NULL, NULL, NULL, NULL, 0.00, 0, NULL, NULL, NULL),
(9, 9, 'INV2610193B3970', 'triya', 'Transfer Bank', 65000.00, 'Menunggu', 'Menunggu pembayaran BCA dari pelanggan', NULL, '2026-10-19 22:58:32', 'BCA', NULL, NULL, NULL, NULL, 0.00, 0, NULL, NULL, NULL),
(10, 10, 'INV261019289161', 'triya', 'Transfer Bank', 65000.00, 'Menunggu', 'Menunggu pembayaran BRI dari pelanggan', NULL, '2026-10-19 22:59:55', 'BRI', NULL, NULL, NULL, NULL, 0.00, 0, NULL, NULL, NULL),
(11, 11, 'INV261019684FA4', 'triya', 'COD', 65000.00, 'Menunggu', 'Pesanan dari toko online (bayar di tempat)', NULL, '2026-10-19 23:12:08', NULL, NULL, NULL, NULL, NULL, 0.00, 0, NULL, NULL, NULL),
(12, 19, 'INV261019C78B86', 'triya', 'Transfer Bank', 35000.00, 'Menunggu', 'Bukti pembayaran BCA dikirim pelanggan, menunggu konfirmasi admin', NULL, '2026-10-20 00:03:56', 'BCA', 'bk_19_11e1b413e7c67402.png', '2026-10-20 00:04:14', NULL, NULL, 0.00, 0, NULL, NULL, NULL),
(13, 20, 'INV261019E4F8B0', 'triya', 'Transfer Bank', 72000.00, 'Menunggu', 'Menunggu pembayaran BRI dari pelanggan', NULL, '2026-10-20 00:04:46', 'BRI', NULL, NULL, NULL, NULL, 0.00, 0, NULL, NULL, NULL),
(14, 21, 'INV26101914302D', 'triya', 'Transfer Bank', 72000.00, 'Menunggu', 'Menunggu pembayaran Mandiri dari pelanggan', NULL, '2026-10-20 00:05:21', 'Mandiri', NULL, NULL, NULL, NULL, 0.00, 0, NULL, NULL, NULL),
(15, 22, 'INV261019432B21', 'triya', 'QRIS', 72000.00, 'Menunggu', 'Menunggu pembayaran QRIS dari pelanggan', NULL, '2026-10-20 00:05:40', 'QRIS', NULL, NULL, NULL, NULL, 0.00, 0, NULL, NULL, NULL),
(16, 23, 'INV2610203753D1', 'triya', 'Transfer Bank', 61000.00, 'Menunggu', 'Bukti pembayaran BCA dikirim pelanggan, menunggu konfirmasi admin', NULL, '2026-10-20 09:58:43', 'BCA', 'bk_23_7cbf400b1f88f170.png', '2026-10-20 09:59:01', NULL, NULL, 0.00, 0, NULL, NULL, NULL),
(17, 24, 'INV261105A77F5F', 'triya', 'COD', 61000.00, 'Menunggu', 'Pesanan dari toko online (bayar di tempat)', NULL, '2026-11-05 08:59:06', NULL, NULL, NULL, NULL, NULL, 0.00, 0, NULL, NULL, NULL),
(18, 25, 'INV261107C12F62', 'triya', 'COD', 118000.00, 'Menunggu', 'Pesanan dari toko online (bayar di tempat)', NULL, '2026-11-07 16:26:36', NULL, NULL, NULL, NULL, NULL, 0.00, 0, NULL, NULL, NULL),
(19, 26, 'INV26111181233E', 'Febri Rakha', 'COD', 111000.00, 'Menunggu', 'Pesanan dari toko online (bayar di tempat)', NULL, '2026-11-11 06:55:04', NULL, NULL, NULL, NULL, NULL, 0.00, 0, NULL, NULL, NULL);

--
-- Triggers `payments`
--
DELIMITER $$
CREATE TRIGGER `trg_payments_bd` BEFORE DELETE ON `payments` FOR EACH ROW BEGIN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Transaksi pembayaran tidak boleh dihapus permanen (gunakan void/status)'; END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `payment_history`
--

CREATE TABLE `payment_history` (
  `id` int(11) NOT NULL,
  `payment_id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `status_lama` varchar(30) DEFAULT NULL,
  `status_baru` varchar(30) NOT NULL,
  `oleh` varchar(60) DEFAULT NULL,
  `catatan` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `admin_id` int(11) DEFAULT NULL,
  `ip` varchar(45) DEFAULT NULL,
  `aksi` varchar(30) DEFAULT NULL,
  `jumlah_dibayar` decimal(12,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Triggers `payment_history`
--
DELIMITER $$
CREATE TRIGGER `trg_payment_history_bd` BEFORE DELETE ON `payment_history` FOR EACH ROW BEGIN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'payment_history bersifat audit trail: tidak boleh dihapus'; END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_payment_history_bu` BEFORE UPDATE ON `payment_history` FOR EACH ROW BEGIN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'payment_history bersifat audit trail: tidak boleh diubah'; END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `payment_methods`
--

CREATE TABLE `payment_methods` (
  `id` int(11) NOT NULL,
  `kode` varchar(30) NOT NULL,
  `label` varchar(100) NOT NULL,
  `jenis` varchar(20) NOT NULL DEFAULT 'Transfer Bank',
  `nama_akun` varchar(100) DEFAULT NULL,
  `nomor_akun` varchar(60) DEFAULT NULL,
  `instruksi` varchar(500) NOT NULL DEFAULT '',
  `icon` varchar(40) NOT NULL DEFAULT 'bi-bank',
  `aktif` tinyint(1) NOT NULL DEFAULT 1,
  `urutan` int(11) NOT NULL DEFAULT 0,
  `is_system` tinyint(1) NOT NULL DEFAULT 0,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payment_methods`
--

INSERT INTO `payment_methods` (`id`, `kode`, `label`, `jenis`, `nama_akun`, `nomor_akun`, `instruksi`, `icon`, `aktif`, `urutan`, `is_system`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 'cod', 'Bayar di Tempat (COD)', 'COD', NULL, NULL, 'Bayar tunai saat pesanan diterima. Pembayaran dicatat lunas setelah dikonfirmasi toko.', 'bi-cash-coin', 1, 1, 1, NULL, NULL, '2026-11-12 19:02:39', NULL),
(2, 'qris', 'QRIS', 'QRIS', NULL, NULL, 'Scan barcode QRIS dengan e-wallet atau m-banking apa pun (OVO, DANA, GoPay, ShopeePay, LinkAja, BCA mobile, dll).', 'bi-qr-code-scan', 1, 2, 1, NULL, NULL, '2026-11-12 19:02:39', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `nama` varchar(150) NOT NULL,
  `harga` decimal(10,2) NOT NULL,
  `stok` int(11) DEFAULT 0,
  `gambar` varchar(255) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `tersedia` tinyint(1) NOT NULL DEFAULT 1,
  `stok_minimum` int(11) NOT NULL DEFAULT 10,
  `deleted_at` datetime DEFAULT NULL,
  `promo_aktif` tinyint(1) NOT NULL DEFAULT 0,
  `promo_persen` decimal(5,2) NOT NULL DEFAULT 0.00,
  `promo_harga` decimal(10,2) DEFAULT NULL,
  `promo_mulai` datetime DEFAULT NULL,
  `promo_berakhir` datetime DEFAULT NULL,
  `promo_syarat` varchar(500) DEFAULT NULL,
  `promo_draft` tinyint(1) NOT NULL DEFAULT 0,
  `label_menu` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `nama`, `harga`, `stok`, `gambar`, `deskripsi`, `created_at`, `is_active`, `tersedia`, `stok_minimum`, `deleted_at`, `promo_aktif`, `promo_persen`, `promo_harga`, `promo_mulai`, `promo_berakhir`, `promo_syarat`, `promo_draft`, `label_menu`) VALUES
(2, 1, 'Capuccino', 30000.00, 34, 'coffe2.jpeg', 'Perpaduan espresso yang kaya rasa, susu creamy, dan busa lembut di atasnya, menciptakan cita rasa kopi yang seimbang, nikmat, dan memanjakan setiap tegukan.', '2026-05-31 12:58:11', 1, 1, 10, NULL, 0, 0.00, NULL, NULL, NULL, NULL, 0, NULL),
(3, 2, 'Matcha', 35000.00, 48, 'non-coffe1.jpg', 'Matcha creamy dengan rasa teh hijau yang khas, sedikit pahit, dan menyegarkan.', '2026-05-31 12:58:11', 1, 1, 10, NULL, 0, 0.00, NULL, NULL, NULL, NULL, 0, NULL),
(4, 2, 'Chocolate', 25000.00, 30, 'non-coffe2.jpeg', 'Es cokelat dingin dengan rasa cokelat manis dan creamy, cocok untuk menyegarkan hari.', '2026-05-31 12:58:11', 1, 1, 10, NULL, 0, 0.00, NULL, NULL, NULL, NULL, 0, NULL),
(5, 3, 'Croisant', 32000.00, 38, 'kue1.jpeg', 'Croissant renyah di luar, lembut dan berlapis di dalam, dengan rasa buttery yang nikmat.', '2026-05-31 12:58:11', 1, 1, 10, NULL, 0, 0.00, NULL, NULL, NULL, NULL, 0, NULL),
(6, 4, 'Fettuccine', 55000.00, 60, 'makanan.jpeg', 'Fettuccine lembut dengan saus creamy gurih yang lezat, cocok untuk pencinta pasta dengan cita rasa klasik.', '2026-05-31 12:58:11', 1, 1, 10, NULL, 0, 0.00, NULL, NULL, NULL, NULL, 0, NULL),
(7, 1, 'Americano', 20000.00, 44, 'coffe1.jpeg', 'coffe americano yang sangat nikmat', '2026-05-31 14:04:43', 1, 1, 10, NULL, 0, 0.00, NULL, NULL, NULL, NULL, 0, NULL),
(9, 1, 'Salted-Coffe', 32000.00, 7, 'coffe3.jpeg', 'Salted Coffee adalah perpaduan kopi dengan rasa gurih dari sentuhan garam, manis yang seimbang, dan tekstur creamy dari susu. Menghadirkan kombinasi rasa kopi yang khas dengan sensasi gurih-manis yang lembut dalam setiap tegukan.', '2026-10-05 18:55:47', 1, 1, 10, NULL, 0, 0.00, NULL, NULL, NULL, NULL, 0, NULL),
(10, 1, 'Coffe-Latte', 34000.00, 27, 'coffe4.jpeg', 'Coffee latte adalah minuman kopi yang dibuat dari espresso dan susu steamed, dengan rasa kopi yang lembut, creamy, dan sedikit manis. Cocok untuk dinikmati kapan saja.', '2026-10-06 09:04:19', 1, 1, 10, NULL, 0, 0.00, NULL, NULL, NULL, NULL, 0, NULL),
(11, 2, 'Thai-Tea', 20000.00, 25, 'non-coffe4.jpeg', 'Thai Tea adalah minuman teh khas Thailand dengan rasa teh yang kuat, manis, dan creamy, disajikan dingin dengan es sehingga terasa segar dan nikmat.', '2026-10-06 09:04:19', 1, 1, 10, NULL, 0, 0.00, NULL, NULL, NULL, NULL, 0, NULL),
(12, 3, 'Waffle', 50000.00, 10, 'kue2.jpeg', 'Waffle adalah camilan manis dengan tekstur renyah di luar dan lembut di dalam, cocok disajikan dengan berbagai topping seperti cokelat, keju, buah, atau es krim.', '2026-10-06 09:04:19', 1, 1, 10, NULL, 0, 0.00, NULL, NULL, NULL, NULL, 0, NULL),
(13, 3, 'Donut', 20000.00, 45, 'kue3.jpeg', 'Donut adalah camilan manis dengan tekstur lembut dan empuk, tersedia dalam berbagai rasa dan topping yang menarik, cocok untuk teman ngopi atau sebagai camilan ringan', '2026-10-06 09:04:19', 1, 1, 10, NULL, 0, 0.00, NULL, NULL, NULL, NULL, 0, NULL),
(14, 3, 'Salt-Bread', 25000.00, 0, 'kue4.jpeg', 'Salt Bread adalah roti lembut dengan rasa gurih dan sedikit asin, memiliki aroma butter yang khas serta tekstur luar yang ringan dan renyah. Cocok dinikmati sebagai camilan atau teman minum kopi.', '2026-10-06 09:04:19', 1, 1, 10, NULL, 0, 0.00, NULL, NULL, NULL, NULL, 0, NULL),
(15, 4, 'Cordon-Bleu', 57000.00, 16, 'makanan2.jpeg', 'Cordon Bleu adalah hidangan ayam yang diisi dengan keju dan smoked beef, lalu dilapisi tepung hingga renyah di luar dan lembut serta gurih di dalam.', '2026-10-06 09:04:19', 1, 1, 10, NULL, 0, 0.00, NULL, NULL, NULL, NULL, 0, NULL),
(16, 4, 'Spaghetti-Bolognese', 46000.00, 32, 'makanan3.jpeg', 'Spaghetti Bolognese adalah pasta spaghetti dengan saus tomat yang gurih dan kaya rasa, dipadukan dengan daging cincang serta bumbu khas Italia. Cocok untuk menu makan yang lezat dan mengenyangkan.', '2026-10-06 09:04:19', 1, 1, 10, NULL, 0, 0.00, NULL, NULL, NULL, NULL, 0, NULL),
(17, 4, 'Nachos with cheese', 27000.00, 49, 'makanan4.jpeg', 'Nachos with Cheese adalah camilan renyah berupa nachos yang disajikan dengan saus keju creamy dan gurih. Cocok untuk teman santai atau sharing bersama.', '2026-10-06 09:04:19', 1, 1, 10, NULL, 0, 0.00, NULL, NULL, NULL, NULL, 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `product_options`
--

CREATE TABLE `product_options` (
  `product_id` int(11) NOT NULL,
  `option_group` varchar(24) NOT NULL,
  `option_value` varchar(60) NOT NULL,
  `price_delta` decimal(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_option_groups`
--

CREATE TABLE `product_option_groups` (
  `product_id` int(11) NOT NULL,
  `option_group` varchar(24) NOT NULL,
  `is_required` tinyint(1) NOT NULL DEFAULT 1,
  `is_multi` tinyint(1) NOT NULL DEFAULT 0,
  `group_order` int(11) NOT NULL DEFAULT 0,
  `label` varchar(60) NOT NULL DEFAULT '',
  `input_type` varchar(10) NOT NULL DEFAULT 'single',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `promotions`
--

CREATE TABLE `promotions` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `nama_promosi` varchar(150) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `diskon_persen` decimal(5,2) NOT NULL,
  `tanggal_mulai` datetime NOT NULL,
  `tanggal_selesai` datetime NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `is_hero` tinyint(1) NOT NULL DEFAULT 1,
  `urutan_hero` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `promotions`
--

INSERT INTO `promotions` (`id`, `product_id`, `nama_promosi`, `deskripsi`, `diskon_persen`, `tanggal_mulai`, `tanggal_selesai`, `status`, `is_hero`, `urutan_hero`, `created_at`) VALUES
(1, 2, 'Cappucino Special', 'Nikmati Cappucino favorit dengan harga spesial.', 15.00, '2026-11-01 00:00:00', '2026-12-31 23:59:59', 1, 1, 1, '2026-11-05 09:42:54'),
(2, 3, 'Matcha Delight', 'Matcha pilihan dengan diskon spesial.', 20.00, '2026-11-01 00:00:00', '2026-12-31 23:59:59', 1, 1, 2, '2026-11-05 09:42:54'),
(3, 4, 'Chocolate Treat', 'Chocolate favorit dengan harga lebih hemat.', 10.00, '2026-11-01 00:00:00', '2026-12-31 23:59:59', 1, 1, 3, '2026-11-05 09:42:54'),
(4, 5, 'Croisant Promo', 'Croisant lezat dengan potongan harga.', 15.00, '2026-11-01 00:00:00', '2026-12-31 23:59:59', 1, 1, 4, '2026-11-05 09:42:54'),
(5, 12, 'Waffle Special', 'Waffle dengan diskon spesial untuk pelanggan HomieCozie.', 20.00, '2026-11-01 00:00:00', '2026-12-31 23:59:59', 1, 1, 5, '2026-11-05 09:42:54');

-- --------------------------------------------------------

--
-- Table structure for table `refunds`
--

CREATE TABLE `refunds` (
  `id` int(11) NOT NULL,
  `return_id` int(11) DEFAULT NULL,
  `order_id` int(11) NOT NULL,
  `payment_id` int(11) DEFAULT NULL,
  `jumlah` decimal(12,2) NOT NULL,
  `metode` varchar(40) NOT NULL DEFAULT 'Manual',
  `catatan` varchar(255) DEFAULT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `kode_refund` varchar(24) DEFAULT NULL,
  `status` varchar(12) NOT NULL DEFAULT 'Menunggu',
  `sumber` varchar(12) NOT NULL DEFAULT 'retur',
  `alasan` varchar(255) DEFAULT NULL,
  `diajukan_at` datetime DEFAULT NULL,
  `disetujui_at` datetime DEFAULT NULL,
  `disetujui_oleh` int(11) DEFAULT NULL,
  `diproses_at` datetime DEFAULT NULL,
  `diproses_oleh` int(11) DEFAULT NULL,
  `selesai_at` datetime DEFAULT NULL,
  `referensi` varchar(80) DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `refund_history`
--

CREATE TABLE `refund_history` (
  `id` int(11) NOT NULL,
  `refund_id` int(11) NOT NULL,
  `status_lama` varchar(12) DEFAULT NULL,
  `status_baru` varchar(12) NOT NULL,
  `oleh` varchar(60) DEFAULT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `catatan` varchar(500) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Triggers `refund_history`
--
DELIMITER $$
CREATE TRIGGER `trg_refund_history_bd` BEFORE DELETE ON `refund_history` FOR EACH ROW BEGIN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'refund_history bersifat audit trail: tidak boleh dihapus'; END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_refund_history_bu` BEFORE UPDATE ON `refund_history` FOR EACH ROW BEGIN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'refund_history bersifat audit trail: tidak boleh diubah'; END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `returns`
--

CREATE TABLE `returns` (
  `id` int(11) NOT NULL,
  `kode_retur` varchar(24) NOT NULL,
  `order_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `jenis` varchar(12) NOT NULL DEFAULT 'refund',
  `alasan` varchar(60) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `bukti_foto` varchar(120) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Diajukan',
  `refund_status` varchar(16) NOT NULL DEFAULT 'Tidak Ada',
  `jumlah_refund` decimal(12,2) NOT NULL DEFAULT 0.00,
  `catatan_admin` varchar(500) DEFAULT NULL,
  `diproses_oleh` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL,
  `kondisi_barang` varchar(24) NOT NULL DEFAULT 'Belum Diperiksa',
  `diverifikasi_at` datetime DEFAULT NULL,
  `diverifikasi_oleh` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `return_history`
--

CREATE TABLE `return_history` (
  `id` int(11) NOT NULL,
  `return_id` int(11) NOT NULL,
  `status_lama` varchar(20) DEFAULT NULL,
  `status_baru` varchar(20) NOT NULL,
  `oleh` varchar(60) DEFAULT NULL,
  `catatan` varchar(500) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `return_items`
--

CREATE TABLE `return_items` (
  `id` int(11) NOT NULL,
  `return_id` int(11) NOT NULL,
  `order_item_id` int(11) NOT NULL,
  `product_id` int(11) DEFAULT NULL,
  `nama_produk` varchar(200) NOT NULL,
  `qty` int(11) NOT NULL,
  `harga_satuan` decimal(12,2) NOT NULL,
  `product_pengganti_id` int(11) DEFAULT NULL,
  `restocked` tinyint(1) NOT NULL DEFAULT 0,
  `pengganti_dikeluarkan` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `role_permissions`
--

CREATE TABLE `role_permissions` (
  `role_key` varchar(30) NOT NULL,
  `permission` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_permissions`
--

INSERT INTO `role_permissions` (`role_key`, `permission`) VALUES
('administrator', 'aktivitas.edit'),
('administrator', 'aktivitas.view'),
('administrator', 'analitik.edit'),
('administrator', 'analitik.view'),
('administrator', 'crm.edit'),
('administrator', 'crm.view'),
('administrator', 'dashboard.edit'),
('administrator', 'dashboard.view'),
('administrator', 'kategori.edit'),
('administrator', 'kategori.view'),
('administrator', 'laporan.edit'),
('administrator', 'laporan.view'),
('administrator', 'pelanggan.edit'),
('administrator', 'pelanggan.view'),
('administrator', 'pembayaran.edit'),
('administrator', 'pembayaran.view'),
('administrator', 'pengaturan.edit'),
('administrator', 'pengaturan.view'),
('administrator', 'pengeluaran.edit'),
('administrator', 'pengeluaran.view'),
('administrator', 'pengguna.edit'),
('administrator', 'pengguna.view'),
('administrator', 'pengiriman.edit'),
('administrator', 'pengiriman.view'),
('administrator', 'pengumuman.edit'),
('administrator', 'pengumuman.view'),
('administrator', 'pesanan.edit'),
('administrator', 'pesanan.view'),
('administrator', 'produk.edit'),
('administrator', 'produk.view'),
('administrator', 'promo.edit'),
('administrator', 'promo.view'),
('administrator', 'retur.edit'),
('administrator', 'retur.view'),
('administrator', 'stok.edit'),
('administrator', 'stok.view'),
('administrator', 'testimoni.edit'),
('administrator', 'testimoni.view'),
('staff_pelanggan', 'crm.edit'),
('staff_pelanggan', 'crm.view'),
('staff_pelanggan', 'dashboard.view'),
('staff_pelanggan', 'pelanggan.edit'),
('staff_pelanggan', 'pelanggan.view'),
('staff_pelanggan', 'pengumuman.edit'),
('staff_pelanggan', 'pengumuman.view'),
('staff_pelanggan', 'pesanan.view'),
('staff_pelanggan', 'testimoni.edit'),
('staff_pelanggan', 'testimoni.view'),
('staff_pembayaran', 'dashboard.view'),
('staff_pembayaran', 'laporan.view'),
('staff_pembayaran', 'pembayaran.edit'),
('staff_pembayaran', 'pembayaran.view'),
('staff_pembayaran', 'pengeluaran.edit'),
('staff_pembayaran', 'pengeluaran.view'),
('staff_pembayaran', 'pesanan.view'),
('staff_pembayaran', 'retur.view'),
('staff_pesanan', 'dashboard.view'),
('staff_pesanan', 'pelanggan.view'),
('staff_pesanan', 'pembayaran.view'),
('staff_pesanan', 'pengiriman.edit'),
('staff_pesanan', 'pengiriman.view'),
('staff_pesanan', 'pesanan.edit'),
('staff_pesanan', 'pesanan.view'),
('staff_pesanan', 'retur.edit'),
('staff_pesanan', 'retur.view'),
('staff_pesanan', 'testimoni.view'),
('staff_produk', 'dashboard.view'),
('staff_produk', 'kategori.edit'),
('staff_produk', 'kategori.view'),
('staff_produk', 'produk.edit'),
('staff_produk', 'produk.view'),
('staff_produk', 'promo.edit'),
('staff_produk', 'promo.view'),
('staff_produk', 'stok.edit'),
('staff_produk', 'stok.view');

-- --------------------------------------------------------

--
-- Table structure for table `shipments`
--

CREATE TABLE `shipments` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `metode_kode` varchar(30) DEFAULT NULL,
  `tipe` varchar(10) NOT NULL DEFAULT 'delivery',
  `kurir` varchar(80) DEFAULT NULL,
  `no_resi` varchar(80) DEFAULT NULL,
  `estimasi` varchar(80) DEFAULT NULL,
  `status` varchar(24) NOT NULL DEFAULT 'Menunggu',
  `catatan` varchar(255) DEFAULT NULL,
  `dikirim_at` datetime DEFAULT NULL,
  `selesai_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shipments`
--

INSERT INTO `shipments` (`id`, `order_id`, `metode_kode`, `tipe`, `kurir`, `no_resi`, `estimasi`, `status`, `catatan`, `dikirim_at`, `selesai_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'reguler', 'delivery', NULL, NULL, '2–4 hari kerja', 'Menunggu', NULL, NULL, NULL, '2026-10-08 15:51:14', NULL),
(2, 2, 'reguler', 'delivery', NULL, NULL, '2–4 hari kerja', 'Menunggu', NULL, NULL, NULL, '2026-10-08 18:06:19', NULL),
(3, 3, 'instan', 'delivery', NULL, NULL, '3–6 jam', 'Menunggu', NULL, NULL, NULL, '2026-10-08 18:38:26', NULL),
(4, 4, 'kargo', 'delivery', NULL, NULL, '5–8 hari kerja', 'Menunggu', NULL, NULL, NULL, '2026-10-09 22:11:40', NULL),
(5, 5, 'instan', 'delivery', NULL, NULL, '3–6 jam', 'Menunggu', NULL, NULL, NULL, '2026-10-10 09:41:58', NULL),
(6, 6, 'kargo', 'delivery', NULL, NULL, '5–8 hari kerja', 'Menunggu', NULL, NULL, NULL, '2026-10-13 13:22:57', NULL),
(7, 7, 'reguler', 'delivery', NULL, NULL, '2–4 hari kerja', 'Menunggu', NULL, NULL, NULL, '2026-10-14 22:41:41', NULL),
(8, 8, 'reguler', 'delivery', NULL, NULL, '2–4 hari kerja', 'Menunggu', NULL, NULL, NULL, '2026-10-19 22:54:27', NULL),
(9, 9, 'reguler', 'delivery', NULL, NULL, '2–4 hari kerja', 'Menunggu', NULL, NULL, NULL, '2026-10-19 23:24:03', NULL),
(10, 10, 'reguler', 'delivery', NULL, NULL, '2–4 hari kerja', 'Menunggu', NULL, NULL, NULL, '2026-10-19 23:39:46', NULL),
(11, 11, 'reguler', 'delivery', NULL, NULL, '2–4 hari kerja', 'Menunggu', NULL, NULL, NULL, '2026-10-19 23:39:50', NULL),
(12, 12, 'reguler', 'delivery', NULL, NULL, '2–4 hari kerja', 'Menunggu', NULL, NULL, NULL, '2026-10-19 23:40:22', NULL),
(13, 13, 'reguler', 'delivery', NULL, NULL, '2–4 hari kerja', 'Menunggu', NULL, NULL, NULL, '2026-10-19 23:42:22', NULL),
(14, 14, 'reguler', 'delivery', NULL, NULL, '2–4 hari kerja', 'Menunggu', NULL, NULL, NULL, '2026-10-19 23:42:29', NULL),
(15, 15, 'reguler', 'delivery', NULL, NULL, '2–4 hari kerja', 'Menunggu', NULL, NULL, NULL, '2026-10-19 23:42:31', NULL),
(16, 16, 'reguler', 'delivery', NULL, NULL, '2–4 hari kerja', 'Menunggu', NULL, NULL, NULL, '2026-10-19 23:52:44', NULL),
(17, 17, 'reguler', 'delivery', NULL, NULL, '2–4 hari kerja', 'Menunggu', NULL, NULL, NULL, '2026-10-19 23:53:25', NULL),
(18, 18, 'reguler', 'delivery', NULL, NULL, '2–4 hari kerja', 'Menunggu', NULL, NULL, NULL, '2026-10-19 23:57:02', NULL),
(19, 19, 'reguler', 'delivery', NULL, NULL, '2–4 hari kerja', 'Menunggu', NULL, NULL, NULL, '2026-10-20 00:03:56', NULL),
(20, 20, 'reguler', 'delivery', NULL, NULL, '2–4 hari kerja', 'Menunggu', NULL, NULL, NULL, '2026-10-20 00:04:46', NULL),
(21, 21, 'reguler', 'delivery', NULL, NULL, '2–4 hari kerja', 'Menunggu', NULL, NULL, NULL, '2026-10-20 00:05:21', NULL),
(22, 22, 'reguler', 'delivery', NULL, NULL, '2–4 hari kerja', 'Menunggu', NULL, NULL, NULL, '2026-10-20 00:05:40', NULL),
(23, 23, 'reguler', 'delivery', NULL, NULL, '2–4 hari kerja', 'Menunggu', NULL, NULL, NULL, '2026-10-20 09:58:43', NULL),
(24, 24, 'reguler', 'delivery', NULL, NULL, '2–4 hari kerja', 'Menunggu', NULL, NULL, NULL, '2026-11-05 08:59:06', NULL),
(25, 25, 'reguler', 'delivery', NULL, NULL, '2–4 hari kerja', 'Menunggu', NULL, NULL, NULL, '2026-11-07 16:26:36', NULL),
(26, 26, 'reguler', 'delivery', NULL, NULL, '2–4 hari kerja', 'Menunggu', NULL, NULL, NULL, '2026-11-11 06:55:04', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `shipment_history`
--

CREATE TABLE `shipment_history` (
  `id` int(11) NOT NULL,
  `shipment_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `status` varchar(24) NOT NULL,
  `catatan` varchar(255) DEFAULT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `shipping_methods`
--

CREATE TABLE `shipping_methods` (
  `id` int(11) NOT NULL,
  `kode` varchar(30) NOT NULL,
  `label` varchar(100) NOT NULL,
  `tipe` varchar(10) NOT NULL DEFAULT 'delivery',
  `deskripsi` varchar(255) NOT NULL DEFAULT '',
  `estimasi` varchar(60) NOT NULL DEFAULT '',
  `biaya` decimal(12,2) NOT NULL DEFAULT 0.00,
  `biaya_bulky` decimal(12,2) DEFAULT NULL,
  `min_qty_bulky` int(11) NOT NULL DEFAULT 5,
  `icon` varchar(40) NOT NULL DEFAULT 'bi-truck',
  `aktif` tinyint(1) NOT NULL DEFAULT 1,
  `urutan` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shipping_methods`
--

INSERT INTO `shipping_methods` (`id`, `kode`, `label`, `tipe`, `deskripsi`, `estimasi`, `biaya`, `biaya_bulky`, `min_qty_bulky`, `icon`, `aktif`, `urutan`, `created_at`) VALUES
(1, 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', 'delivery', 'Pengiriman standar, cocok untuk paket kecil–sedang.', '2–4 hari kerja', 15000.00, NULL, 5, 'bi-truck', 1, 1, '2026-11-10 07:32:44'),
(2, 'instan', 'Instan / Same Day', 'delivery', 'Khusus area dalam kota, dikirim di hari yang sama.', '3–6 jam', 25000.00, NULL, 5, 'bi-lightning-charge', 1, 2, '2026-11-10 07:32:44'),
(3, 'kargo', 'Kargo', 'delivery', 'Untuk pesanan dalam jumlah/berat besar. Lebih hemat, waktu tempuh lebih lama.', '5–8 hari kerja', 12000.00, 10000.00, 5, 'bi-box-seam', 1, 3, '2026-11-10 07:32:44'),
(4, 'pickup', 'Ambil di Toko (Pickup/Takeaway)', 'pickup', 'Ambil sendiri pesananmu di HomieCozie tanpa ongkir.', '15–30 menit', 0.00, NULL, 5, 'bi-bag-check', 1, 4, '2026-11-10 07:32:44');

-- --------------------------------------------------------

--
-- Table structure for table `site_visits`
--

CREATE TABLE `site_visits` (
  `id` int(11) NOT NULL,
  `visit_date` date NOT NULL,
  `session_hash` char(64) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `halaman` varchar(120) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `site_visits`
--

INSERT INTO `site_visits` (`id`, `visit_date`, `session_hash`, `user_id`, `halaman`, `created_at`) VALUES
(1, '2026-11-11', '3658339b656bfb812a1e87556c5ed16b744f30e0fe200655b59e3071ca8f3a94', NULL, '/Rekayasa-E-Bisnis-KelompokV1-main/index.php', '2026-11-11 06:03:23'),
(2, '2026-11-11', 'a64fffe2fd0b7a6c1cb97725244301cb7134a3ffff89d9714a8681203d3c17df', NULL, '/Rekayasa-E-Bisnis-Kelompok8-main/', '2026-11-11 07:56:06'),
(3, '2026-11-11', '44bbbf0a3f48c65eb9675d6bd05e4f7ed0ef2ab9983c6f94c3b9fd8c23396cc2', NULL, '/Rekayasa-E-Bisnis-Kelompok8-main/', '2026-11-11 09:18:02'),
(4, '2026-11-11', 'cd6e37fe55c877e819d5b4555fe366ccbf2b52c2c57bc12541506bea38f4c629', NULL, '/Rekayasa-E-Bisnis-Kelompok8-main/index.php', '2026-11-11 09:20:30'),
(5, '2026-11-12', 'a37a15bc765924911760d499099c0f09054c82b81703196a48b718109d12a918', NULL, '/Rekayasa-E-Bisnis-Kelompok00-main/', '2026-11-12 19:02:03'),
(6, '2026-11-12', '9798f0fe1bf739a571672dce94c8c24ea492ec9b6a2469eb759333527a7f75dc', NULL, '/Rekayasa-E-Bisnis-Kelompok00-main/index.php', '2026-11-12 20:15:14'),
(7, '2026-11-12', '5ce1af6cd49023b84012a053bb9828de307fa2472a79d376c953aadc39b86ecb', NULL, '/Rekayasa-E-Bisnis-Kelompok00-main/index.php', '2026-11-12 20:27:58'),
(8, '2026-11-12', 'ec807b644fa84f884a2186792a9367696b5889ed182afd00e39c29a88977e3c2', NULL, '/Rekayasa-E-Bisnis-Kelompok00-main/index.php', '2026-11-12 20:29:16');

-- --------------------------------------------------------

--
-- Table structure for table `stock_movements`
--

CREATE TABLE `stock_movements` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `tipe` varchar(16) NOT NULL,
  `qty` int(11) NOT NULL,
  `stok_sebelum` int(11) NOT NULL,
  `stok_sesudah` int(11) NOT NULL,
  `ref_type` varchar(20) DEFAULT NULL,
  `ref_id` int(11) DEFAULT NULL,
  `keterangan` varchar(255) DEFAULT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `stock_movements`
--

INSERT INTO `stock_movements` (`id`, `product_id`, `tipe`, `qty`, `stok_sebelum`, `stok_sesudah`, `ref_type`, `ref_id`, `keterangan`, `admin_id`, `created_at`) VALUES
(1, 2, 'saldo_awal', 34, 0, 34, 'migrasi', NULL, 'Saldo awal saat migrasi ERP', NULL, '2026-11-10 07:32:46'),
(2, 3, 'saldo_awal', 48, 0, 48, 'migrasi', NULL, 'Saldo awal saat migrasi ERP', NULL, '2026-11-10 07:32:46'),
(3, 4, 'saldo_awal', 30, 0, 30, 'migrasi', NULL, 'Saldo awal saat migrasi ERP', NULL, '2026-11-10 07:32:46'),
(4, 5, 'saldo_awal', 38, 0, 38, 'migrasi', NULL, 'Saldo awal saat migrasi ERP', NULL, '2026-11-10 07:32:46'),
(5, 6, 'saldo_awal', 60, 0, 60, 'migrasi', NULL, 'Saldo awal saat migrasi ERP', NULL, '2026-11-10 07:32:46'),
(6, 7, 'saldo_awal', 44, 0, 44, 'migrasi', NULL, 'Saldo awal saat migrasi ERP', NULL, '2026-11-10 07:32:46'),
(7, 9, 'saldo_awal', 7, 0, 7, 'migrasi', NULL, 'Saldo awal saat migrasi ERP', NULL, '2026-11-10 07:32:46'),
(8, 10, 'saldo_awal', 27, 0, 27, 'migrasi', NULL, 'Saldo awal saat migrasi ERP', NULL, '2026-11-10 07:32:46'),
(9, 11, 'saldo_awal', 25, 0, 25, 'migrasi', NULL, 'Saldo awal saat migrasi ERP', NULL, '2026-11-10 07:32:46'),
(10, 12, 'saldo_awal', 11, 0, 11, 'migrasi', NULL, 'Saldo awal saat migrasi ERP', NULL, '2026-11-10 07:32:46'),
(11, 13, 'saldo_awal', 45, 0, 45, 'migrasi', NULL, 'Saldo awal saat migrasi ERP', NULL, '2026-11-10 07:32:46'),
(12, 14, 'saldo_awal', 0, 0, 0, 'migrasi', NULL, 'Saldo awal saat migrasi ERP', NULL, '2026-11-10 07:32:46'),
(13, 15, 'saldo_awal', 16, 0, 16, 'migrasi', NULL, 'Saldo awal saat migrasi ERP', NULL, '2026-11-10 07:32:46'),
(14, 16, 'saldo_awal', 33, 0, 33, 'migrasi', NULL, 'Saldo awal saat migrasi ERP', NULL, '2026-11-10 07:32:46'),
(15, 17, 'saldo_awal', 49, 0, 49, 'migrasi', NULL, 'Saldo awal saat migrasi ERP', NULL, '2026-11-10 07:32:46'),
(16, 12, 'pesanan', -1, 11, 10, 'order', 26, 'Checkout INV26111181233E', 1, '2026-11-11 06:55:04'),
(17, 16, 'pesanan', -1, 33, 32, 'order', 26, 'Checkout INV26111181233E', 1, '2026-11-11 06:55:04');

-- --------------------------------------------------------

--
-- Table structure for table `store_breakfast_hours`
--

CREATE TABLE `store_breakfast_hours` (
  `dow` tinyint(3) UNSIGNED NOT NULL,
  `is_available` tinyint(1) NOT NULL DEFAULT 0,
  `open_time` time DEFAULT NULL,
  `close_time` time DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `store_breakfast_hours`
--

INSERT INTO `store_breakfast_hours` (`dow`, `is_available`, `open_time`, `close_time`, `updated_at`) VALUES
(1, 0, NULL, NULL, '2026-11-11 05:30:57'),
(2, 1, '08:00:00', '11:00:00', '2026-11-11 05:30:31'),
(3, 1, '08:00:00', '11:00:00', '2026-11-11 05:30:31'),
(4, 1, '08:00:00', '11:00:00', '2026-11-11 05:30:31'),
(5, 1, '08:00:00', '11:00:00', '2026-11-11 05:30:31'),
(6, 0, NULL, NULL, '2026-11-11 05:30:57'),
(7, 1, '08:00:00', '11:00:00', '2026-11-11 05:30:31');

-- --------------------------------------------------------

--
-- Table structure for table `store_hours`
--

CREATE TABLE `store_hours` (
  `dow` tinyint(3) UNSIGNED NOT NULL,
  `is_open` tinyint(1) NOT NULL DEFAULT 1,
  `open_time` time DEFAULT NULL,
  `close_time` time DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `store_hours`
--

INSERT INTO `store_hours` (`dow`, `is_open`, `open_time`, `close_time`, `updated_at`) VALUES
(1, 0, '08:00:00', '22:00:00', '2026-11-11 06:26:57'),
(2, 1, '08:00:00', '22:00:00', '2026-11-11 05:30:25'),
(3, 1, '08:00:00', '22:00:00', '2026-11-11 05:30:25'),
(4, 1, '08:00:00', '22:00:00', '2026-11-11 05:30:25'),
(5, 1, '08:00:00', '22:00:00', '2026-11-11 05:30:25'),
(6, 1, '08:00:00', '22:00:00', '2026-11-11 06:26:57'),
(7, 1, '08:00:00', '22:00:00', '2026-11-11 05:30:25');

-- --------------------------------------------------------

--
-- Table structure for table `store_settings`
--

CREATE TABLE `store_settings` (
  `k` varchar(60) NOT NULL,
  `v` text DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `store_settings`
--

INSERT INTO `store_settings` (`k`, `v`, `updated_at`) VALUES
('ops_schema_version', '3', '2026-11-11 05:45:41');

-- --------------------------------------------------------

--
-- Table structure for table `store_special_days`
--

CREATE TABLE `store_special_days` (
  `id` int(10) UNSIGNED NOT NULL,
  `date_from` date NOT NULL,
  `date_to` date NOT NULL,
  `is_open` tinyint(1) NOT NULL DEFAULT 0,
  `open_time` time DEFAULT NULL,
  `close_time` time DEFAULT NULL,
  `title` varchar(120) NOT NULL DEFAULT '',
  `message` varchar(500) NOT NULL DEFAULT '',
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `testimonials`
--

CREATE TABLE `testimonials` (
  `id` int(11) NOT NULL,
  `nama` varchar(120) NOT NULL,
  `rating` tinyint(4) NOT NULL DEFAULT 5,
  `isi` text NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Menunggu',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `product_id` int(11) DEFAULT NULL,
  `id_user` int(11) DEFAULT NULL,
  `id_order` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `testimonials`
--

INSERT INTO `testimonials` (`id`, `nama`, `rating`, `isi`, `status`, `created_at`, `product_id`, `id_user`, `id_order`) VALUES
(1, 'Aulia Putri', 5, 'Produknya enak banget, packaging-nya juga rapi. Bakal pesan lagi!', 'Tampil', '2026-11-05 10:33:15', NULL, NULL, NULL),
(2, 'Rizky Pratama', 5, 'Pengiriman cepat dan kualitas produknya memuaskan. Recommended!', 'Tampil', '2026-11-05 10:33:15', NULL, NULL, NULL),
(3, 'Nadia Safitri', 4, 'Rasanya enak, cocok banget buat teman santai di rumah.', 'Tampil', '2026-11-05 10:33:15', NULL, NULL, NULL),
(4, 'Dimas Saputra', 5, 'Pelayanan ramah, pesanan datang dengan kondisi yang baik.', 'Tampil', '2026-11-05 10:33:15', NULL, NULL, NULL),
(5, 'Salsa Maharani', 5, 'Suka banget sama produknya. Rasanya pas dan kualitasnya bagus.', 'Tampil', '2026-11-05 10:33:15', NULL, NULL, NULL),
(6, 'Fajar Ramadhan', 4, 'Pesanan sesuai, pengemasan aman, dan semuanya terasa fresh.', 'Tampil', '2026-11-05 10:33:15', NULL, NULL, NULL),
(7, 'Intan Permata', 5, 'HomieCozie jadi pilihan kalau lagi ingin menikmati makanan enak.', 'Tampil', '2026-11-05 10:33:15', NULL, NULL, NULL),
(8, 'Bagas Firmansyah', 5, 'Rasanya memuaskan, harganya juga sebanding dengan kualitasnya.', 'Tampil', '2026-11-05 10:33:15', NULL, NULL, NULL),
(9, 'Maya Anggraini', 4, 'Pelayanannya bagus dan produknya sesuai dengan yang ditampilkan.', 'Tampil', '2026-11-05 10:33:15', NULL, NULL, NULL),
(10, 'Andi Kurniawan', 5, 'Pengalaman belanja yang menyenangkan. Pasti akan order lagi!', 'Tampil', '2026-11-05 10:33:15', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id_user` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `alamat` varchar(255) NOT NULL,
  `username` varchar(25) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(120) DEFAULT NULL,
  `no_hp` varchar(25) DEFAULT NULL,
  `foto` varchar(120) DEFAULT NULL,
  `status` varchar(12) NOT NULL DEFAULT 'aktif',
  `last_login_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id_user`, `nama`, `alamat`, `username`, `password`, `email`, `no_hp`, `foto`, `status`, `last_login_at`, `created_at`) VALUES
(2, 'alien', 'Cijantung', 'Alien', '$2y$10$ZvNZ', NULL, NULL, NULL, 'aktif', NULL, '2026-11-10 07:32:46'),
(8, 'triya', 'pepeufoihgdf', 'tribon', '$2y$10$Ny7SXZlCotQUZm/KdbYAuOTUKHRYL2lhQEtLOgXPOmS/fSqR3hxla', NULL, NULL, NULL, 'aktif', NULL, '2026-11-10 07:32:46'),
(9, 'farpih', 'afjgfkgj', 'pihfar', '$2y$10$X0BIGW5N7Kt76LfdlJPpOeI4Whos0Q9TF4WqjB1omUw19H3nMSuQC', NULL, NULL, NULL, 'aktif', NULL, '2026-11-10 07:32:46'),
(10, 'farhansayangtriya', 'pondokkribok', 'farhantriya', '$2y$10$pymUJUaGYeImSfpOSQG/XO50rhESqlUN.ouTiHBeMvLzZrvHU3gTa', NULL, NULL, NULL, 'aktif', NULL, '2026-11-10 07:32:46'),
(11, 'Febri Rakha', 'jhdishi', 'Rakha1', '$2y$10$PxkUKg6/IqsF4su1y45fguRn8CsqXBrMPueJTunYMpPcYj0bW/NyG', NULL, NULL, NULL, 'aktif', '2026-11-12 20:28:11', NULL);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_orders`
-- (See below for the actual view)
--
CREATE TABLE `v_orders` (
`id` int(11)
,`user_id` int(11)
,`kode_pesanan` varchar(20)
,`nama_penerima` varchar(150)
,`telepon` varchar(25)
,`alamat` text
,`subtotal` decimal(12,2)
,`ongkir` decimal(12,2)
,`diskon` decimal(12,2)
,`total_bayar` decimal(12,2)
,`status` varchar(40)
,`catatan` text
,`created_at` datetime
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_order_items`
-- (See below for the actual view)
--
CREATE TABLE `v_order_items` (
`id` int(11)
,`order_id` int(11)
,`product_id` int(11)
,`nama_produk` varchar(200)
,`qty` int(11)
,`harga_satuan` decimal(12,2)
,`subtotal` decimal(12,2)
);

-- --------------------------------------------------------

--
-- Table structure for table `wishlist`
--

CREATE TABLE `wishlist` (
  `id_wishlist` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `id_produk` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `wishlist`
--

INSERT INTO `wishlist` (`id_wishlist`, `id_user`, `id_produk`, `created_at`) VALUES
(4, 8, 17, '2026-11-06 01:35:05'),
(7, 8, 13, '2026-11-06 01:36:32'),
(11, 8, 12, '2026-11-06 02:07:49'),
(12, 8, 16, '2026-11-06 02:10:36'),
(13, 8, 15, '2026-11-06 02:10:38'),
(14, 11, 17, '2026-11-10 08:19:20'),
(15, 11, 9, '2026-11-10 23:00:10'),
(16, 11, 16, '2026-11-10 23:00:17');

-- --------------------------------------------------------

--
-- Structure for view `v_orders`
--
DROP TABLE IF EXISTS `v_orders`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_orders`  AS SELECT `o`.`id_order` AS `id`, `o`.`id_user` AS `user_id`, `o`.`kode_pesanan` AS `kode_pesanan`, `o`.`nama_penerima` AS `nama_penerima`, `o`.`no_hp` AS `telepon`, `o`.`alamat_pengiriman` AS `alamat`, `o`.`subtotal_produk` AS `subtotal`, `o`.`ongkir` AS `ongkir`, coalesce(`o`.`loyalty_discount`,0) AS `diskon`, `o`.`total_bayar` AS `total_bayar`, CASE `o`.`status` WHEN 'Menunggu Konfirmasi' THEN 'Menunggu' WHEN 'Dibayar' THEN 'Diproses' WHEN 'Dikemas' THEN 'Diproses' ELSE `o`.`status` END AS `status`, `o`.`catatan` AS `catatan`, `o`.`created_at` AS `created_at` FROM `orders` AS `o` ;

-- --------------------------------------------------------

--
-- Structure for view `v_order_items`
--
DROP TABLE IF EXISTS `v_order_items`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_order_items`  AS SELECT `i`.`id_item` AS `id`, `i`.`id_order` AS `order_id`, `i`.`id_produk` AS `product_id`, `i`.`nama_produk` AS `nama_produk`, `i`.`qty` AS `qty`, `i`.`harga_satuan` AS `harga_satuan`, `i`.`subtotal` AS `subtotal` FROM `order_items` AS `i` ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `admin_activity_logs`
--
ALTER TABLE `admin_activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_aal_admin` (`admin_id`,`id`),
  ADD KEY `idx_aal_modul` (`modul`,`id`);

--
-- Indexes for table `admin_login_history`
--
ALTER TABLE `admin_login_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_alh_admin` (`admin_id`,`id`);

--
-- Indexes for table `admin_notifications`
--
ALTER TABLE `admin_notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_admin_notifications_read` (`dibaca`,`id`),
  ADD KEY `idx_admin_notifications_order` (`id_order`);

--
-- Indexes for table `admin_roles`
--
ALTER TABLE `admin_roles`
  ADD PRIMARY KEY (`role_key`);

--
-- Indexes for table `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_ann_kunci` (`kunci`),
  ADD KEY `idx_ann_status` (`status`,`id`);

--
-- Indexes for table `app_settings`
--
ALTER TABLE `app_settings`
  ADD PRIMARY KEY (`k`);

--
-- Indexes for table `app_settings_draft`
--
ALTER TABLE `app_settings_draft`
  ADD PRIMARY KEY (`k`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `crm_interactions`
--
ALTER TABLE `crm_interactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_ci_user` (`user_id`,`id`),
  ADD KEY `idx_ci_lead` (`lead_id`,`id`);

--
-- Indexes for table `crm_leads`
--
ALTER TABLE `crm_leads`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_leads_status` (`status`),
  ADD KEY `idx_leads_user` (`user_id`),
  ADD KEY `idx_leads_email` (`email`),
  ADD KEY `idx_leads_telepon` (`telepon`);

--
-- Indexes for table `expenses`
--
ALTER TABLE `expenses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_expenses_tanggal` (`tanggal`),
  ADD KEY `idx_expenses_kategori` (`kategori`,`tanggal`),
  ADD KEY `idx_expenses_void` (`is_void`,`tanggal`);

--
-- Indexes for table `expense_history`
--
ALTER TABLE `expense_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_exh_expense` (`expense_id`,`id`);

--
-- Indexes for table `frequent_items`
--
ALTER TABLE `frequent_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_freq` (`id_user`,`id_produk`);

--
-- Indexes for table `loyalty_audit_logs`
--
ALTER TABLE `loyalty_audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_la_member` (`member_id`,`id`),
  ADD KEY `idx_la_action` (`action`);

--
-- Indexes for table `loyalty_card_orders`
--
ALTER TABLE `loyalty_card_orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_lco_no` (`order_no`),
  ADD KEY `idx_lco_member` (`member_id`,`status`),
  ADD KEY `idx_lco_status` (`status`);

--
-- Indexes for table `loyalty_cycles`
--
ALTER TABLE `loyalty_cycles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_lc_member_cycle` (`member_id`,`cycle_no`),
  ADD KEY `idx_lc_status` (`member_id`,`status`);

--
-- Indexes for table `loyalty_members`
--
ALTER TABLE `loyalty_members`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_lm_user` (`user_id`),
  ADD UNIQUE KEY `uq_lm_member_id` (`member_id`),
  ADD UNIQUE KEY `uq_lm_code` (`loyalty_code`),
  ADD UNIQUE KEY `uq_lm_token` (`qr_token`),
  ADD KEY `idx_lm_status` (`status`);

--
-- Indexes for table `loyalty_point_ledger`
--
ALTER TABLE `loyalty_point_ledger`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_lpl_key` (`uniq_key`),
  ADD KEY `idx_lpl_member` (`member_id`,`id`),
  ADD KEY `idx_lpl_order` (`order_id`);

--
-- Indexes for table `loyalty_promos`
--
ALTER TABLE `loyalty_promos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `loyalty_redemptions`
--
ALTER TABLE `loyalty_redemptions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_lrd_reward` (`reward_id`),
  ADD KEY `idx_lrd_order` (`order_id`);

--
-- Indexes for table `loyalty_rewards`
--
ALTER TABLE `loyalty_rewards`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_lr_code` (`reward_code`),
  ADD UNIQUE KEY `uq_lr_birthday` (`member_id`,`type`,`birthday_year`),
  ADD KEY `idx_lr_member` (`member_id`,`status`),
  ADD KEY `idx_lr_expiry` (`status`,`expires_at`);

--
-- Indexes for table `loyalty_reward_catalog`
--
ALTER TABLE `loyalty_reward_catalog`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_lrc_active` (`active`,`sort_order`);

--
-- Indexes for table `loyalty_reward_products`
--
ALTER TABLE `loyalty_reward_products`
  ADD PRIMARY KEY (`product_id`);

--
-- Indexes for table `loyalty_settings`
--
ALTER TABLE `loyalty_settings`
  ADD PRIMARY KEY (`k`);

--
-- Indexes for table `loyalty_transactions`
--
ALTER TABLE `loyalty_transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_lt_order` (`order_id`),
  ADD KEY `idx_lt_member` (`member_id`,`id`),
  ADD KEY `idx_lt_cycle` (`cycle_id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_notif_user_ann` (`id_user`,`id_pengumuman`),
  ADD KEY `idx_notifications_user_read` (`id_user`,`dibaca`,`id`),
  ADD KEY `idx_notifications_order` (`id_order`),
  ADD KEY `idx_notif_user_read` (`id_user`,`dibaca`,`id`),
  ADD KEY `idx_notif_user_order` (`id_user`,`id_order`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id_order`),
  ADD UNIQUE KEY `kode_pesanan` (`kode_pesanan`),
  ADD KEY `idx_orders_status` (`status`),
  ADD KEY `idx_orders_user` (`id_user`),
  ADD KEY `idx_orders_created` (`created_at`),
  ADD KEY `idx_orders_status_created` (`status`,`created_at`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id_item`),
  ADD KEY `id_order` (`id_order`),
  ADD KEY `idx_oi_order` (`id_order`),
  ADD KEY `idx_oi_produk` (`id_produk`);

--
-- Indexes for table `order_status_history`
--
ALTER TABLE `order_status_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_osh_order` (`order_id`,`id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_payments_order` (`order_id`),
  ADD KEY `idx_payments_status` (`status`),
  ADD KEY `idx_payments_created` (`created_at`),
  ADD KEY `idx_payments_paid` (`paid_at`);

--
-- Indexes for table `payment_history`
--
ALTER TABLE `payment_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_ph_payment` (`payment_id`,`id`),
  ADD KEY `idx_ph_order` (`order_id`,`id`);

--
-- Indexes for table `payment_methods`
--
ALTER TABLE `payment_methods`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_pm_kode` (`kode`),
  ADD KEY `idx_pm_aktif` (`aktif`,`urutan`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `idx_products_active` (`is_active`,`deleted_at`);

--
-- Indexes for table `product_options`
--
ALTER TABLE `product_options`
  ADD PRIMARY KEY (`product_id`,`option_group`,`option_value`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `product_option_groups`
--
ALTER TABLE `product_option_groups`
  ADD PRIMARY KEY (`product_id`,`option_group`);

--
-- Indexes for table `promotions`
--
ALTER TABLE `promotions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_promotions_product` (`product_id`);

--
-- Indexes for table `refunds`
--
ALTER TABLE `refunds`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_refunds_return` (`return_id`),
  ADD UNIQUE KEY `uq_refunds_kode` (`kode_refund`),
  ADD KEY `idx_refunds_order` (`order_id`),
  ADD KEY `idx_refunds_created` (`created_at`),
  ADD KEY `idx_refunds_status` (`status`,`selesai_at`),
  ADD KEY `idx_refunds_payment` (`payment_id`);

--
-- Indexes for table `refund_history`
--
ALTER TABLE `refund_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_rfh_refund` (`refund_id`,`id`);

--
-- Indexes for table `returns`
--
ALTER TABLE `returns`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_returns_kode` (`kode_retur`),
  ADD KEY `idx_returns_order` (`order_id`),
  ADD KEY `idx_returns_status` (`status`),
  ADD KEY `idx_returns_user` (`user_id`);

--
-- Indexes for table `return_history`
--
ALTER TABLE `return_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_rh_return` (`return_id`,`id`);

--
-- Indexes for table `return_items`
--
ALTER TABLE `return_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_ri_return` (`return_id`);

--
-- Indexes for table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD PRIMARY KEY (`role_key`,`permission`);

--
-- Indexes for table `shipments`
--
ALTER TABLE `shipments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_shipments_order` (`order_id`),
  ADD KEY `idx_shipments_status` (`status`);

--
-- Indexes for table `shipment_history`
--
ALTER TABLE `shipment_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_sh_order` (`order_id`,`id`);

--
-- Indexes for table `shipping_methods`
--
ALTER TABLE `shipping_methods`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_ship_kode` (`kode`);

--
-- Indexes for table `site_visits`
--
ALTER TABLE `site_visits`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_visit_day_session` (`visit_date`,`session_hash`),
  ADD KEY `idx_visits_date` (`visit_date`);

--
-- Indexes for table `stock_movements`
--
ALTER TABLE `stock_movements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_sm_product` (`product_id`,`id`),
  ADD KEY `idx_sm_ref` (`ref_type`,`ref_id`),
  ADD KEY `idx_sm_created` (`created_at`);

--
-- Indexes for table `store_breakfast_hours`
--
ALTER TABLE `store_breakfast_hours`
  ADD PRIMARY KEY (`dow`);

--
-- Indexes for table `store_hours`
--
ALTER TABLE `store_hours`
  ADD PRIMARY KEY (`dow`);

--
-- Indexes for table `store_settings`
--
ALTER TABLE `store_settings`
  ADD PRIMARY KEY (`k`);

--
-- Indexes for table `store_special_days`
--
ALTER TABLE `store_special_days`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_special_range` (`date_from`,`date_to`);

--
-- Indexes for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_testi_item` (`id_order`,`product_id`,`id_user`),
  ADD KEY `idx_testimonials_status` (`status`),
  ADD KEY `idx_testi_product` (`product_id`,`status`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id_user`),
  ADD KEY `idx_user_status` (`status`);

--
-- Indexes for table `wishlist`
--
ALTER TABLE `wishlist`
  ADD PRIMARY KEY (`id_wishlist`),
  ADD UNIQUE KEY `unique_user_produk` (`id_user`,`id_produk`),
  ADD KEY `fk_wishlist_produk` (`id_produk`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `admin_activity_logs`
--
ALTER TABLE `admin_activity_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `admin_login_history`
--
ALTER TABLE `admin_login_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `admin_notifications`
--
ALTER TABLE `admin_notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `announcements`
--
ALTER TABLE `announcements`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `crm_interactions`
--
ALTER TABLE `crm_interactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `crm_leads`
--
ALTER TABLE `crm_leads`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `expenses`
--
ALTER TABLE `expenses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `expense_history`
--
ALTER TABLE `expense_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `frequent_items`
--
ALTER TABLE `frequent_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `loyalty_audit_logs`
--
ALTER TABLE `loyalty_audit_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `loyalty_card_orders`
--
ALTER TABLE `loyalty_card_orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `loyalty_cycles`
--
ALTER TABLE `loyalty_cycles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `loyalty_members`
--
ALTER TABLE `loyalty_members`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `loyalty_point_ledger`
--
ALTER TABLE `loyalty_point_ledger`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `loyalty_promos`
--
ALTER TABLE `loyalty_promos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `loyalty_redemptions`
--
ALTER TABLE `loyalty_redemptions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `loyalty_rewards`
--
ALTER TABLE `loyalty_rewards`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `loyalty_reward_catalog`
--
ALTER TABLE `loyalty_reward_catalog`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `loyalty_transactions`
--
ALTER TABLE `loyalty_transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id_order` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id_item` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `order_status_history`
--
ALTER TABLE `order_status_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `payment_history`
--
ALTER TABLE `payment_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payment_methods`
--
ALTER TABLE `payment_methods`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `promotions`
--
ALTER TABLE `promotions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `refunds`
--
ALTER TABLE `refunds`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `refund_history`
--
ALTER TABLE `refund_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `returns`
--
ALTER TABLE `returns`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `return_history`
--
ALTER TABLE `return_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `return_items`
--
ALTER TABLE `return_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `shipments`
--
ALTER TABLE `shipments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `shipment_history`
--
ALTER TABLE `shipment_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `shipping_methods`
--
ALTER TABLE `shipping_methods`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `site_visits`
--
ALTER TABLE `site_visits`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `stock_movements`
--
ALTER TABLE `stock_movements`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `store_special_days`
--
ALTER TABLE `store_special_days`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `testimonials`
--
ALTER TABLE `testimonials`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `wishlist`
--
ALTER TABLE `wishlist`
  MODIFY `id_wishlist` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`id_order`) REFERENCES `orders` (`id_order`) ON DELETE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `fk_payments_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id_order`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `promotions`
--
ALTER TABLE `promotions`
  ADD CONSTRAINT `fk_promotions_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `returns`
--
ALTER TABLE `returns`
  ADD CONSTRAINT `fk_returns_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id_order`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `return_items`
--
ALTER TABLE `return_items`
  ADD CONSTRAINT `fk_ri_return` FOREIGN KEY (`return_id`) REFERENCES `returns` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `shipments`
--
ALTER TABLE `shipments`
  ADD CONSTRAINT `fk_shipments_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id_order`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `wishlist`
--
ALTER TABLE `wishlist`
  ADD CONSTRAINT `fk_wishlist_produk` FOREIGN KEY (`id_produk`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_wishlist_user` FOREIGN KEY (`id_user`) REFERENCES `user` (`id_user`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
