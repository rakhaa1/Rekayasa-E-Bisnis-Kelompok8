-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Host: sql202.infinityfree.com
-- Waktu pembuatan: 03 Des 2026 pada 03.39
-- Versi server: 11.4.14-MariaDB
-- Versi PHP: 7.2.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `if0_43536498_hoco`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `admin`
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
-- Dumping data untuk tabel `admin`
--

INSERT INTO `admin` (`id`, `username`, `password`, `created_at`, `nama_lengkap`, `email`, `role`, `status`, `last_login_at`, `failed_logins`, `locked_until`, `updated_at`) VALUES
(1, 'AdminRakha', '$2y$12$j4S1R/Sj9ZEGmaPUgleWDua.RWKSrKMyu2cYBAKcwrrnQh5map/M.', '2026-05-31 12:58:11', 'Admin Rakha', NULL, 'super_admin', 'aktif', '2026-12-02 13:32:52', 1, NULL, '2026-11-10 07:32:46'),
(2, 'Admin2', '$2y$12$RcnjdRunNg9C2GQ681dFoejlsOoFx9XVs1RlCzWoPQymmnumIJbTS', '2026-05-31 15:51:29', 'Testing', 'febrifebri5204@gmail.com', 'super_admin', 'aktif', '2026-12-02 21:12:01', 0, NULL, '2026-11-11 09:20:13');

-- --------------------------------------------------------

--
-- Struktur dari tabel `admin_activity_logs`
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
-- Dumping data untuk tabel `admin_activity_logs`
--

INSERT INTO `admin_activity_logs` (`id`, `admin_id`, `username`, `modul`, `aksi`, `detail`, `ip`, `created_at`) VALUES
(0, 1, 'AdminRakha', 'auth', 'login', 'Login berhasil', '103.26.188.19', '2026-12-02 13:32:52'),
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
(12, 1, 'AdminRakha', 'auth', 'login', 'Login berhasil', '::1', '2026-11-12 20:29:33'),
(13, 1, 'AdminRakha', 'auth', 'login', 'Login berhasil', '103.26.188.21', '2026-11-25 18:09:43'),
(14, 1, 'AdminRakha', 'produk', 'ubah', '#17 Nachos with cheese', '103.26.188.21', '2026-11-25 18:11:46'),
(15, 1, 'AdminRakha', 'auth', 'login', 'Login berhasil', '103.26.188.19', '2026-11-30 19:00:12'),
(16, 1, 'AdminRakha', 'pelanggan', 'tambah', 'Rakha', '103.26.188.19', '2026-11-30 19:03:38'),
(17, 1, 'AdminRakha', 'pembayaran', 'ubah_status', 'payment #0: Menunggu -> Lunas', '103.26.188.19', '2026-11-30 19:10:39'),
(18, 1, 'AdminRakha', 'pembayaran', 'ubah_status', 'payment #19: Menunggu -> Lunas', '103.26.188.19', '2026-11-30 19:10:43'),
(19, 1, 'AdminRakha', 'pembayaran', 'ubah_status', 'payment #18: Menunggu -> Lunas', '103.26.188.19', '2026-11-30 19:10:50'),
(20, 1, 'AdminRakha', 'pesanan', 'ubah_status', 'order #26: Diproses -> Siap Diantar', '103.26.188.19', '2026-11-30 19:10:59'),
(21, 1, 'AdminRakha', 'pesanan', 'ubah_status', 'order #26: Siap Diantar -> Dikirim', '103.26.188.19', '2026-11-30 19:11:00'),
(22, 1, 'AdminRakha', 'pesanan', 'ubah_status', 'order #26: Dikirim -> Selesai', '103.26.188.19', '2026-11-30 19:11:02');

-- --------------------------------------------------------

--
-- Struktur dari tabel `admin_login_history`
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
-- Dumping data untuk tabel `admin_login_history`
--

INSERT INTO `admin_login_history` (`id`, `admin_id`, `username`, `sukses`, `ip`, `user_agent`, `created_at`) VALUES
(0, 1, 'AdminRakha', 1, '103.26.188.19', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Mobile Safari/537.36', '2026-12-02 13:32:52'),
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
(14, 1, 'AdminRakha', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-12 20:29:33'),
(15, 1, 'AdminRakha', 1, '103.26.188.21', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-25 18:09:43'),
(16, 1, 'AdminRakha', 1, '103.26.188.19', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-30 19:00:12');

-- --------------------------------------------------------

--
-- Struktur dari tabel `admin_notifications`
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
-- Dumping data untuk tabel `admin_notifications`
--

INSERT INTO `admin_notifications` (`id`, `id_order`, `jenis`, `judul`, `pesan`, `link`, `dibaca`, `created_at`) VALUES
(0, 30, 'pesanan', 'Pesanan baru masuk', 'Febri Rakha memesan INV261202B54FAE senilai Rp 69.000. Segera proses pesanannya.', 'pesanan_detail.php?id=30', 1, '2026-12-02 14:44:45'),
(1, 26, 'pesanan', 'Pesanan baru masuk', 'Febri Rakha memesan INV26111181233E senilai Rp 111.000. Segera proses pesanannya.', 'pesanan_detail.php?id=26', 1, '2026-11-11 06:55:04'),
(2, 27, 'pesanan', 'Pesanan baru masuk', 'Febri Rakha memesan INV2611250CB25F senilai Rp 85.000 Segera proses pesanannya.', 'pesanan_detail.php?id=27', 1, '2026-11-25 18:15:13'),
(3, 28, 'pesanan', 'Pesanan baru masuk', 'Febri Rakha memesan INV261130041EF9 senilai Rp 50.500 Segera proses pesanannya.', 'pesanan_detail.php?id=28', 1, '2026-11-30 18:32:32'),
(4, 29, 'pesanan', 'Pesanan baru masuk', 'Febri Rakha memesan INV261130B59FA5 senilai Rp 69.000 Segera proses pesanannya.', 'pesanan_detail.php?id=29', 1, '2026-11-30 18:58:35');

-- --------------------------------------------------------

--
-- Struktur dari tabel `admin_roles`
--

CREATE TABLE `admin_roles` (
  `role_key` varchar(30) NOT NULL,
  `nama` varchar(60) NOT NULL,
  `deskripsi` varchar(255) NOT NULL DEFAULT '',
  `is_system` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `admin_roles`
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
-- Struktur dari tabel `announcements`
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
-- Struktur dari tabel `app_settings`
--

CREATE TABLE `app_settings` (
  `k` varchar(60) NOT NULL,
  `v` text DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `app_settings`
--

INSERT INTO `app_settings` (`k`, `v`, `updated_at`) VALUES
('qris_image', 'qris_2867a23456e62825.jpg', '2026-11-25 18:12:53'),
('qris_name', 'Homie Cozie', '2026-11-25 18:12:53'),
('qris_nmid', '', '2026-11-25 18:12:53'),
('qris_image', 'qris_dd26ae08fea46f4a.jpg', '2026-11-25 18:14:15'),
('qris_name', 'Homie Cozie', '2026-11-25 18:14:15'),
('qris_nmid', '', '2026-11-25 18:14:15'),
('qris_image', 'qris_a87113e2b5af027a.jpg', '2026-11-25 18:20:52'),
('qris_name', 'Homie Cozie', '2026-11-25 18:20:52'),
('qris_nmid', '', '2026-11-25 18:20:52'),
('qris_image', 'qris_130dbb725f3e2069.jpg', '2026-11-25 18:25:52'),
('qris_name', 'Homie Cozie', '2026-11-25 18:25:52'),
('qris_nmid', 'ID726817871', '2026-11-25 18:25:52'),
('qris_image', 'qris_6e5ebdf272b94e5b.jpg', '2026-11-25 18:32:12'),
('qris_name', 'Homie Cozie', '2026-11-25 18:32:12'),
('qris_nmid', '', '2026-11-25 18:32:12'),
('qris_image', 'qris_09ef2ca8a309b321.jpg', '2026-11-25 18:34:30'),
('qris_name', 'Homie Cozie', '2026-11-25 18:34:30'),
('qris_nmid', 'ID726817871', '2026-11-25 18:34:30'),
('feature_schema_version', '20261201-1', '2026-12-02 14:31:15'),
('qris_image', 'qris_f92f9c209ecff176.jpg', '2026-12-02 14:36:51'),
('qris_name', 'Homie Cozie', '2026-12-02 14:36:51'),
('qris_nmid', '', '2026-12-02 14:36:51');

-- --------------------------------------------------------

--
-- Struktur dari tabel `app_settings_draft`
--

CREATE TABLE `app_settings_draft` (
  `k` varchar(60) NOT NULL,
  `v` text DEFAULT NULL,
  `updated_by` varchar(60) DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `blog_categories`
--

CREATE TABLE `blog_categories` (
  `id` int(11) NOT NULL,
  `nama` varchar(60) NOT NULL,
  `slug` varchar(80) NOT NULL,
  `urutan` int(11) NOT NULL DEFAULT 0,
  `aktif` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `blog_categories`
--

INSERT INTO `blog_categories` (`id`, `nama`, `slug`, `urutan`, `aktif`, `created_at`) VALUES
(1, 'Dunia Kopi', 'dunia-kopi', 1, 1, '2026-12-02 05:29:59'),
(2, 'Kuliner', 'kuliner', 2, 1, '2026-12-02 05:29:59'),
(3, 'Tips & Trik', 'tips-trik', 3, 1, '2026-12-02 05:29:59'),
(4, 'Berita Industri', 'berita-industri', 4, 1, '2026-12-02 05:29:59');

-- --------------------------------------------------------

--
-- Struktur dari tabel `blog_posts`
--

CREATE TABLE `blog_posts` (
  `id` int(11) NOT NULL,
  `judul` varchar(200) NOT NULL,
  `slug` varchar(220) NOT NULL,
  `kategori` varchar(60) NOT NULL,
  `ringkasan` varchar(500) NOT NULL DEFAULT '',
  `isi` mediumtext NOT NULL,
  `gambar` varchar(255) DEFAULT NULL,
  `penulis` varchar(100) NOT NULL DEFAULT 'Tim HomieCozie',
  `status` varchar(12) NOT NULL DEFAULT 'draft',
  `unggulan` tinyint(1) NOT NULL DEFAULT 0,
  `waktu_baca` int(11) NOT NULL DEFAULT 1,
  `published_at` datetime DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `blog_posts`
--

INSERT INTO `blog_posts` (`id`, `judul`, `slug`, `kategori`, `ringkasan`, `isi`, `gambar`, `penulis`, `status`, `unggulan`, `waktu_baca`, `published_at`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 'Mengenal Berbagai Jenis Kopi dan Karakter Rasanya', 'mengenal-jenis-kopi', 'Dunia Kopi', 'Kenali perbedaan Arabika, Robusta, dan Liberika untuk menemukan kopi yang paling sesuai dengan selera.', 'Kopi memiliki karakter rasa yang beragam. Perbedaan jenis biji, daerah tumbuh, proses pengolahan, dan cara penyeduhan dapat menghasilkan pengalaman menikmati kopi yang berbeda.\n\nArabika dikenal memiliki aroma yang kompleks dengan rasa yang cenderung lebih lembut. Beberapa jenis Arabika memiliki karakter fruity, floral, atau sedikit asam yang menyegarkan.\n\nRobusta memiliki karakter rasa yang lebih kuat, cenderung pahit, dan kandungan kafein yang lebih tinggi. Jenis ini sering digunakan dalam espresso maupun campuran kopi susu.\n\nSementara itu, Liberika memiliki aroma khas yang unik. Karakter rasanya dapat terasa lebih kompleks dan berbeda dari Arabika maupun Robusta.\n\nTidak ada jenis kopi yang paling baik untuk semua orang. Pilihan terbaik adalah kopi yang sesuai dengan selera dan cara kamu menikmatinya.', 'https://images.unsplash.com/photo-1447933601403-0c6688de566e?auto=format&fit=crop&w=1200&q=85', 'Tim HomieCozie', 'published', 1, 5, '2026-11-01 08:00:00', NULL, NULL, '2026-12-02 05:29:59', NULL),
(2, 'Tips Menikmati Kopi Susu yang Nikmat di Rumah', 'tips-kopi-susu-rumahan', 'Tips & Trik', 'Cara sederhana menikmati kopi susu dengan rasa yang seimbang dan bahan yang mudah ditemukan.', 'Kopi susu menjadi salah satu minuman favorit karena perpaduan rasa kopi dan susu yang nyaman dinikmati kapan saja.\n\nUntuk mendapatkan rasa yang seimbang, pilih kopi dengan karakter yang cukup kuat agar aromanya tetap terasa setelah dicampur susu.\n\nKamu juga bisa menyesuaikan jumlah susu dan pemanis sesuai selera. Mulailah dengan takaran kecil, lalu sesuaikan hingga menemukan kombinasi yang pas.\n\nJika ingin menikmati kopi susu dingin, gunakan es batu secukupnya agar minuman tidak terlalu cepat menjadi encer.', 'https://images.unsplash.com/photo-1461023058943-07fcbe16d735?auto=format&fit=crop&w=1200&q=85', 'Tim HomieCozie', 'published', 0, 4, '2026-10-28 08:00:00', NULL, NULL, '2026-12-02 05:29:59', NULL),
(3, 'Pasangan Kopi dan Pastry yang Cocok untuk Waktu Santai', 'pasangan-kopi-dan-pastry', 'Kuliner', 'Temukan kombinasi minuman dan makanan yang cocok untuk menemani waktu santai.', 'Menikmati kopi akan terasa lebih menyenangkan ketika dipadukan dengan makanan yang tepat.\n\nKopi dengan karakter pahit yang kuat dapat dipadukan dengan pastry manis seperti croissant atau cinnamon roll.\n\nUntuk kopi dengan rasa yang lebih ringan, kamu bisa memilih pastry dengan rasa tidak terlalu dominan agar karakter kopinya tetap terasa.\n\nPada akhirnya, kombinasi terbaik adalah yang sesuai dengan selera masing-masing.', 'https://images.unsplash.com/photo-1555507036-ab1f4038808a?auto=format&fit=crop&w=1200&q=85', 'Tim HomieCozie', 'published', 0, 3, '2026-10-24 08:00:00', NULL, NULL, '2026-12-02 05:29:59', NULL),
(4, 'Mengenal Tren Minuman Kopi di Industri Kuliner', 'tren-minuman-kopi', 'Berita Industri', 'Mengenal perkembangan minuman kopi dan kebiasaan konsumen dalam menikmati produk kuliner.', 'Industri minuman terus berkembang mengikuti perubahan selera dan kebiasaan konsumen.\n\nKopi susu, minuman berbasis espresso, dan berbagai kreasi minuman dingin menjadi bagian dari pilihan yang banyak ditemui di kedai kopi.\n\nSelain rasa, konsumen juga memperhatikan pengalaman membeli, kemudahan pemesanan, tampilan produk, dan kualitas pelayanan.\n\nBagi pelaku usaha kuliner, memahami kebutuhan pelanggan menjadi salah satu hal penting dalam mengembangkan produk.', 'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?auto=format&fit=crop&w=1200&q=85', 'Tim HomieCozie', 'published', 0, 6, '2026-10-20 08:00:00', NULL, NULL, '2026-12-02 05:29:59', NULL),
(5, 'Cara Menyimpan Biji Kopi agar Aroma Tetap Terjaga', 'cara-menyimpan-biji-kopi', 'Tips & Trik', 'Beberapa hal sederhana yang perlu diperhatikan saat menyimpan biji kopi di rumah.', 'Aroma kopi dapat berubah seiring waktu, terutama jika biji kopi disimpan dalam kondisi yang kurang tepat.\n\nSimpan kopi dalam wadah tertutup rapat dan hindari paparan udara, kelembapan, panas, serta sinar matahari langsung.\n\nSebaiknya simpan kopi di tempat yang sejuk dan kering. Hindari memindahkan kopi ke wadah terbuka terlalu sering.\n\nDengan penyimpanan yang baik, karakter aroma kopi dapat lebih terjaga selama masa penyimpanannya.', 'https://images.unsplash.com/photo-1559525839-b184a4d698c7?auto=format&fit=crop&w=1200&q=85', 'Tim HomieCozie', 'published', 0, 4, '2026-10-16 08:00:00', NULL, NULL, '2026-12-02 05:29:59', NULL),
(6, 'Menikmati Kopi sebagai Teman Produktivitas', 'menikmati-kopi-saat-bekerja', 'Dunia Kopi', 'Menjadikan waktu minum kopi sebagai bagian dari rutinitas yang lebih nyaman.', 'Bagi sebagian orang, secangkir kopi menjadi teman ketika bekerja, belajar, atau membaca.\n\nMenikmati kopi dapat menjadi jeda singkat untuk beristirahat dari aktivitas yang padat.\n\nPilih minuman sesuai kebutuhan dan perhatikan waktu konsumsi kafein agar tidak mengganggu waktu tidur.\n\nTidak perlu terburu-buru. Terkadang, menikmati secangkir kopi dengan tenang sudah menjadi pengalaman yang menyenangkan.', 'https://images.unsplash.com/photo-1497515114629-f71d768fd07c?auto=format&fit=crop&w=1200&q=85', 'Tim HomieCozie', 'published', 0, 3, '2026-10-12 08:00:00', NULL, NULL, '2026-12-02 05:29:59', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `categories`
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
-- Dumping data untuk tabel `categories`
--

INSERT INTO `categories` (`id`, `nama`, `created_at`, `gambar`, `is_active`, `urutan`) VALUES
(1, 'Coffe', '2026-05-31 12:58:11', NULL, 1, 0),
(2, 'Non-Coffe', '2026-05-31 12:58:11', NULL, 1, 0),
(3, 'Desert', '2026-05-31 12:58:11', NULL, 1, 0),
(4, 'Food', '2026-05-31 12:58:11', NULL, 1, 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `subjek` varchar(150) NOT NULL,
  `pesan` text NOT NULL,
  `status` varchar(12) NOT NULL DEFAULT 'baru',
  `ip_hash` char(64) DEFAULT NULL,
  `catatan_admin` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `dibaca_at` datetime DEFAULT NULL,
  `dibaca_oleh` int(11) DEFAULT NULL,
  `dibalas_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `contact_replies`
--

CREATE TABLE `contact_replies` (
  `id` int(11) NOT NULL,
  `message_id` int(11) NOT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `admin_nama` varchar(60) DEFAULT NULL,
  `isi` text NOT NULL,
  `email_status` varchar(14) NOT NULL DEFAULT 'tidak_dikirim',
  `email_error` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `crm_interactions`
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
-- Struktur dari tabel `crm_leads`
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
-- Struktur dari tabel `expenses`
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
-- Struktur dari tabel `expense_history`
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
-- Trigger `expense_history`
--
DELIMITER $$
CREATE TRIGGER `trg_expense_history_bd` BEFORE DELETE ON `expense_history` FOR EACH ROW $$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_expense_history_bu` BEFORE UPDATE ON `expense_history` FOR EACH ROW $$
DELIMITER ;

-- --------------------------------------------------------

--
-- Struktur dari tabel `frequent_items`
--

CREATE TABLE `frequent_items` (
  `id` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `id_produk` int(11) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `notifications`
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
-- Dumping data untuk tabel `notifications`
--

INSERT INTO `notifications` (`id`, `id_user`, `id_order`, `jenis`, `judul`, `pesan`, `link`, `dibaca`, `created_at`, `id_pengumuman`) VALUES
(1, 11, 26, 'selesai', 'Pesanan selesai', 'Pesanan INV26111181233E telah selesai. Struk digital tersedia dan kamu bisa memberi testimoni.', 'struk.php?id=26', 0, '2026-11-30 19:11:02', NULL),
(2, 8, 25, 'selesai', 'Pesanan selesai', 'Pesanan INV26111181233E telah selesai. Struk digital tersedia dan kamu bisa memberi testimoni.', 'struk.php?id=26', 0, '2026-11-30 19:11:02', NULL),
(0, 11, 30, 'dibuat', 'Pesanan berhasil dibuat', 'Pesanan INV261202B54FAE sudah kami terima dan menunggu konfirmasi toko.', 'user/riwayat_pesanan.php#order-30', 0, '2026-12-02 14:44:45', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `orders`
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
  `loyalty_discount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `voucher_id` int(11) DEFAULT NULL,
  `voucher_code` varchar(40) DEFAULT NULL,
  `voucher_discount` decimal(12,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `orders`
--

INSERT INTO `orders` (`id_order`, `id_user`, `kode_pesanan`, `nama_penerima`, `no_hp`, `alamat_pengiriman`, `metode_pengiriman`, `label_pengiriman`, `ongkir`, `metode_pembayaran`, `catatan`, `subtotal_produk`, `total_bayar`, `status`, `created_at`, `tipe_pesanan`, `stok_dikurangi`, `updated_at`, `completed_at`, `cancelled_at`, `cancel_reason`, `loyalty_value`, `loyalty_reward_id`, `loyalty_member_id`, `loyalty_discount`, `voucher_id`, `voucher_code`, `voucher_discount`) VALUES
(1, 8, 'INV261008267B50', 'triya', '087872727272', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', '15000.00', 'COD', '', '64000.00', '79000.00', 'Menunggu', '2026-10-08 15:51:14', 'delivery', 1, NULL, NULL, NULL, NULL, '0.00', NULL, NULL, '0.00', NULL, NULL, '0.00'),
(2, 8, 'INV261008B49893', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', '15000.00', 'COD', '', '32000.00', '47000.00', 'Menunggu', '2026-10-08 18:06:19', 'delivery', 1, NULL, NULL, NULL, NULL, '0.00', NULL, NULL, '0.00', NULL, NULL, '0.00'),
(3, 8, 'INV26100820376C', 'triya', '0838348738', 'pepeufoihgdf', 'instan', 'Instan / Same Day', '25000.00', 'COD', '', '20000.00', '45000.00', 'Menunggu', '2026-10-08 18:38:26', 'delivery', 1, NULL, NULL, NULL, NULL, '0.00', NULL, NULL, '0.00', NULL, NULL, '0.00'),
(4, 9, 'INV261009C5F920', 'farpih', '0838348738', 'afjgfkgj', 'kargo', 'Kargo', '12000.00', 'COD', '', '70000.00', '82000.00', 'Menunggu', '2026-10-09 22:11:40', 'delivery', 1, NULL, NULL, NULL, NULL, '0.00', NULL, NULL, '0.00', NULL, NULL, '0.00'),
(5, 10, 'INV2610106DAC00', 'farhansayangtriya', '08571234567', 'pondokkribok', 'instan', 'Instan / Same Day', '25000.00', 'Transfer BCA', 'ponbhammmm', '84000.00', '109000.00', 'Menunggu', '2026-10-10 09:41:58', 'delivery', 1, NULL, NULL, NULL, NULL, '0.00', NULL, NULL, '0.00', NULL, NULL, '0.00'),
(6, 10, 'INV26101316F3B1', 'farhansayangtriya', '087689780987', 'pondokkribok', 'kargo', 'Kargo', '12000.00', 'Transfer BNI', '', '20000.00', '32000.00', 'Menunggu', '2026-10-13 13:22:57', 'delivery', 1, NULL, NULL, NULL, NULL, '0.00', NULL, NULL, '0.00', NULL, NULL, '0.00'),
(7, 8, 'INV2610145390C4', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', '15000.00', 'QRIS', '', '60000.00', '75000.00', 'Menunggu', '2026-10-14 22:41:41', 'delivery', 1, NULL, NULL, NULL, NULL, '0.00', NULL, NULL, '0.00', NULL, NULL, '0.00'),
(8, 8, 'INV261019322D38', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', '15000.00', 'Transfer BNI', '', '57000.00', '72000.00', 'Menunggu', '2026-10-19 22:54:27', 'delivery', 1, NULL, NULL, NULL, NULL, '0.00', NULL, NULL, '0.00', NULL, NULL, '0.00'),
(9, 8, 'INV2610193B3970', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', '15000.00', 'Transfer BCA', '', '50000.00', '65000.00', 'Menunggu', '2026-10-19 23:24:03', 'delivery', 1, NULL, NULL, NULL, NULL, '0.00', NULL, NULL, '0.00', NULL, NULL, '0.00'),
(10, 8, 'INV261019289161', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', '15000.00', 'Transfer BRI', '', '50000.00', '65000.00', 'Menunggu', '2026-10-19 23:39:46', 'delivery', 1, NULL, NULL, NULL, NULL, '0.00', NULL, NULL, '0.00', NULL, NULL, '0.00'),
(11, 8, 'INV261019684FA4', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', '15000.00', 'COD', '', '50000.00', '65000.00', 'Menunggu', '2026-10-19 23:39:50', 'delivery', 1, NULL, NULL, NULL, NULL, '0.00', NULL, NULL, '0.00', NULL, NULL, '0.00'),
(12, 8, 'INV2610196F237B', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', '15000.00', 'Transfer BCA', '', '50000.00', '65000.00', 'Menunggu', '2026-10-19 23:40:22', 'delivery', 1, NULL, NULL, NULL, NULL, '0.00', NULL, NULL, '0.00', NULL, NULL, '0.00'),
(13, 8, 'INV261019EDD86B', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', '15000.00', 'Transfer BCA', '', '50000.00', '65000.00', 'Menunggu', '2026-10-19 23:42:22', 'delivery', 1, NULL, NULL, NULL, NULL, '0.00', NULL, NULL, '0.00', NULL, NULL, '0.00'),
(14, 8, 'INV261019555882', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', '15000.00', 'Transfer BCA', '', '50000.00', '65000.00', 'Menunggu', '2026-10-19 23:42:29', 'delivery', 1, NULL, NULL, NULL, NULL, '0.00', NULL, NULL, '0.00', NULL, NULL, '0.00'),
(15, 8, 'INV26101973A99C', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', '15000.00', 'Transfer BCA', '', '50000.00', '65000.00', 'Menunggu', '2026-10-19 23:42:31', 'delivery', 1, NULL, NULL, NULL, NULL, '0.00', NULL, NULL, '0.00', NULL, NULL, '0.00'),
(16, 8, 'INV261019C55312', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', '15000.00', 'Transfer BCA', '', '50000.00', '65000.00', 'Menunggu', '2026-10-19 23:52:44', 'delivery', 1, NULL, NULL, NULL, NULL, '0.00', NULL, NULL, '0.00', NULL, NULL, '0.00'),
(17, 8, 'INV26101956A871', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', '15000.00', 'Transfer BCA', '', '57000.00', '72000.00', 'Menunggu', '2026-10-19 23:53:25', 'delivery', 1, NULL, NULL, NULL, NULL, '0.00', NULL, NULL, '0.00', NULL, NULL, '0.00'),
(18, 8, 'INV261019ECB75C', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', '15000.00', 'Transfer BRI', '', '57000.00', '72000.00', 'Menunggu', '2026-10-19 23:57:02', 'delivery', 1, NULL, NULL, NULL, NULL, '0.00', NULL, NULL, '0.00', NULL, NULL, '0.00'),
(19, 8, 'INV261019C78B86', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', '15000.00', 'Transfer BCA', '', '20000.00', '35000.00', 'Menunggu', '2026-10-20 00:03:56', 'delivery', 1, NULL, NULL, NULL, NULL, '0.00', NULL, NULL, '0.00', NULL, NULL, '0.00'),
(20, 8, 'INV261019E4F8B0', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', '15000.00', 'Transfer BRI', '', '57000.00', '72000.00', 'Menunggu', '2026-10-20 00:04:46', 'delivery', 1, NULL, NULL, NULL, NULL, '0.00', NULL, NULL, '0.00', NULL, NULL, '0.00'),
(21, 8, 'INV26101914302D', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', '15000.00', 'Transfer Mandiri', '', '57000.00', '72000.00', 'Menunggu', '2026-10-20 00:05:21', 'delivery', 1, NULL, NULL, NULL, NULL, '0.00', NULL, NULL, '0.00', NULL, NULL, '0.00'),
(22, 8, 'INV261019432B21', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', '15000.00', 'QRIS', '', '57000.00', '72000.00', 'Menunggu', '2026-10-20 00:05:40', 'delivery', 1, NULL, NULL, NULL, NULL, '0.00', NULL, NULL, '0.00', NULL, NULL, '0.00'),
(23, 8, 'INV2610203753D1', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', '15000.00', 'Transfer BCA', '', '46000.00', '61000.00', 'Menunggu', '2026-10-20 09:58:43', 'delivery', 1, NULL, NULL, NULL, NULL, '0.00', NULL, NULL, '0.00', NULL, NULL, '0.00'),
(24, 8, 'INV261105A77F5F', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', '15000.00', 'COD', '', '46000.00', '61000.00', 'Menunggu', '2026-11-05 08:59:06', 'delivery', 1, NULL, NULL, NULL, NULL, '0.00', NULL, NULL, '0.00', NULL, NULL, '0.00'),
(25, 8, 'INV261107C12F62', 'triya', '0838348738', 'pepeufoihgdf', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', '15000.00', 'COD', '', '103000.00', '118000.00', 'Diproses', '2026-11-07 16:26:36', 'delivery', 1, '2026-11-30 19:10:50', NULL, NULL, NULL, '0.00', NULL, NULL, '0.00', NULL, NULL, '0.00'),
(26, 11, 'INV26111181233E', 'Febri Rakha', '08867577578', 'Jalan Haji Moong, RW 10, Baru, Pasar Rebo, Jakarta Timur, Daerah Khusus Ibukota Jakarta, 13790, Indonesia', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', '15000.00', 'COD', '', '96000.00', '111000.00', 'Selesai', '2026-11-11 06:55:04', 'delivery', 1, '2026-11-30 19:11:02', '2026-11-30 19:11:02', NULL, NULL, '0.00', NULL, NULL, '0.00', NULL, NULL, '0.00'),
(27, 11, 'INV2611250CB25F', 'Febri Rakha', '08867577578', 'Jalan Haji Moong, RW 10, Baru, Pasar Rebo, Jakarta Timur, Daerah Khusus Ibukota Jakarta, 13790, Indonesia', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', '15000.00', 'QRIS', '', '70000.00', '85000.00', 'Menunggu', '2026-11-25 18:15:13', 'delivery', 1, NULL, NULL, NULL, NULL, '0.00', NULL, NULL, '0.00', NULL, NULL, '0.00'),
(28, 11, 'INV261130041EF9', 'Febri Rakha', '08867577578', 'Jalan Haji Moong, RW 10, Baru, Pasar Rebo, Jakarta Timur, Daerah Khusus Ibukota Jakarta, 13790, Indonesia', 'instan', 'Instan / Same Day', '25000.00', 'COD', '', '25500.00', '50500.00', 'Menunggu', '2026-11-30 18:32:32', 'delivery', 1, NULL, NULL, NULL, NULL, '0.00', NULL, NULL, '0.00', NULL, NULL, '0.00'),
(29, 11, 'INV261130B59FA5', 'Febri Rakha', '08867577578', 'jhdishi', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', '15000.00', 'COD', '', '54000.00', '69000.00', 'Menunggu', '2026-11-30 18:58:35', 'delivery', 1, NULL, NULL, NULL, NULL, '0.00', NULL, NULL, '0.00', NULL, NULL, '0.00'),
(30, 11, 'INV261202B54FAE', 'Febri Rakha', '08867577578', 'Jalan Haji Moong, RW 10, Baru, Pasar Rebo, Jakarta Timur, Daerah Khusus Ibukota Jakarta, 13790, Indonesia', 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', '15000.00', 'QRIS', '', '54000.00', '69000.00', 'Menunggu', '2026-12-02 14:44:45', 'delivery', 1, NULL, NULL, NULL, NULL, '0.00', NULL, NULL, '0.00', NULL, NULL, '0.00');

-- --------------------------------------------------------

--
-- Struktur dari tabel `order_items`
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
-- Dumping data untuk tabel `order_items`
--

INSERT INTO `order_items` (`id_item`, `id_order`, `id_produk`, `nama_produk`, `harga_satuan`, `qty`, `subtotal`, `is_loyalty_reward`, `harga_normal`, `loyalty_reward_id`) VALUES
(1, 1, 5, 'Croisant', '32000.00', 2, '64000.00', 0, NULL, NULL),
(2, 2, 9, 'Salted-Coffe', '32000.00', 1, '32000.00', 0, NULL, NULL),
(3, 3, 7, 'Americano', '20000.00', 1, '20000.00', 0, NULL, NULL),
(4, 4, 3, 'Matcha', '35000.00', 2, '70000.00', 0, NULL, NULL),
(5, 5, 7, 'Americano', '20000.00', 1, '20000.00', 0, NULL, NULL),
(6, 5, 9, 'Salted-Coffe', '32000.00', 2, '64000.00', 0, NULL, NULL),
(7, 6, 13, 'Donut', '20000.00', 1, '20000.00', 0, NULL, NULL),
(8, 7, 7, 'Americano', '20000.00', 3, '60000.00', 0, NULL, NULL),
(9, 8, 15, 'Cordon-Bleu', '57000.00', 1, '57000.00', 0, NULL, NULL),
(10, 9, 12, 'Waffle', '50000.00', 1, '50000.00', 0, NULL, NULL),
(11, 10, 12, 'Waffle', '50000.00', 1, '50000.00', 0, NULL, NULL),
(12, 11, 12, 'Waffle', '50000.00', 1, '50000.00', 0, NULL, NULL),
(13, 12, 12, 'Waffle', '50000.00', 1, '50000.00', 0, NULL, NULL),
(14, 13, 12, 'Waffle', '50000.00', 1, '50000.00', 0, NULL, NULL),
(15, 14, 12, 'Waffle', '50000.00', 1, '50000.00', 0, NULL, NULL),
(16, 15, 12, 'Waffle', '50000.00', 1, '50000.00', 0, NULL, NULL),
(17, 16, 12, 'Waffle', '50000.00', 1, '50000.00', 0, NULL, NULL),
(18, 17, 15, 'Cordon-Bleu', '57000.00', 1, '57000.00', 0, NULL, NULL),
(19, 18, 15, 'Cordon-Bleu', '57000.00', 1, '57000.00', 0, NULL, NULL),
(20, 19, 7, 'Americano', '20000.00', 1, '20000.00', 0, NULL, NULL),
(21, 20, 15, 'Cordon-Bleu', '57000.00', 1, '57000.00', 0, NULL, NULL),
(22, 21, 15, 'Cordon-Bleu', '57000.00', 1, '57000.00', 0, NULL, NULL),
(23, 22, 15, 'Cordon-Bleu', '57000.00', 1, '57000.00', 0, NULL, NULL),
(24, 23, 16, 'Spaghetti-Bolognese', '46000.00', 1, '46000.00', 0, NULL, NULL),
(25, 24, 16, 'Spaghetti-Bolognese', '46000.00', 1, '46000.00', 0, NULL, NULL),
(26, 25, 15, 'Cordon-Bleu', '57000.00', 1, '57000.00', 0, NULL, NULL),
(27, 25, 16, 'Spaghetti-Bolognese', '46000.00', 1, '46000.00', 0, NULL, NULL),
(28, 26, 12, 'Waffle', '50000.00', 1, '50000.00', 0, NULL, NULL),
(29, 26, 16, 'Spaghetti-Bolognese', '46000.00', 1, '46000.00', 0, NULL, NULL),
(30, 27, 11, 'Thai-Tea', '20000.00', 1, '20000.00', 0, NULL, NULL),
(31, 27, 12, 'Waffle', '50000.00', 1, '50000.00', 0, NULL, NULL),
(32, 28, 2, 'Capuccino', '25500.00', 1, '25500.00', 0, NULL, NULL),
(33, 29, 17, 'Nachos with cheese', '27000.00', 2, '54000.00', 0, NULL, NULL),
(34, 30, 17, 'Nachos with cheese', '27000.00', 2, '54000.00', 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `order_status_history`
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
-- Dumping data untuk tabel `order_status_history`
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
(26, 26, NULL, 'Menunggu', 'pelanggan', 'Pesanan dibuat', '2026-11-11 06:55:04'),
(27, 27, NULL, 'Menunggu', 'pelanggan', 'Pesanan dibuat', '2026-11-25 18:15:13'),
(28, 28, NULL, 'Menunggu', 'pelanggan', 'Pesanan dibuat', '2026-11-30 18:32:32'),
(29, 29, NULL, 'Menunggu', 'pelanggan', 'Pesanan dibuat', '2026-11-30 18:58:35'),
(30, 26, 'Menunggu', 'Diproses', 'AdminRakha', 'Pembayaran diverifikasi lunas', '2026-11-30 19:10:43'),
(31, 25, 'Menunggu', 'Diproses', 'AdminRakha', 'Pembayaran diverifikasi lunas', '2026-11-30 19:10:50'),
(32, 26, 'Diproses', 'Siap Diantar', 'AdminRakha', '', '2026-11-30 19:10:59'),
(33, 26, 'Siap Diantar', 'Dikirim', 'AdminRakha', '', '2026-11-30 19:11:00'),
(34, 26, 'Dikirim', 'Selesai', 'AdminRakha', '', '2026-11-30 19:11:02'),
(0, 30, NULL, 'Menunggu', 'pelanggan', 'Pesanan dibuat', '2026-12-02 14:44:45');

-- --------------------------------------------------------

--
-- Struktur dari tabel `payments`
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
-- Dumping data untuk tabel `payments`
--

INSERT INTO `payments` (`id`, `order_id`, `kode_pesanan`, `nama_pembayar`, `metode`, `jumlah`, `status`, `catatan`, `paid_at`, `created_at`, `channel`, `bukti`, `bukti_at`, `verified_by`, `verified_at`, `refund_total`, `is_void`, `jumlah_dibayar`, `referensi`, `metode_kode`) VALUES
(1, 1, 'INV261008267B50', 'triya', 'COD', '79000.00', 'Menunggu', 'Pesanan dari toko online', NULL, '2026-10-08 15:51:14', NULL, NULL, NULL, NULL, NULL, '0.00', 0, NULL, NULL, NULL),
(2, 2, 'INV261008B49893', 'triya', 'COD', '47000.00', 'Menunggu', 'Pesanan dari toko online', NULL, '2026-10-08 18:06:19', NULL, NULL, NULL, NULL, NULL, '0.00', 0, NULL, NULL, NULL),
(3, 3, 'INV26100820376C', 'triya', 'COD', '45000.00', 'Menunggu', 'Pesanan dari toko online', NULL, '2026-10-08 18:38:26', NULL, NULL, NULL, NULL, NULL, '0.00', 0, NULL, NULL, NULL),
(4, 4, 'INV261009C5F920', 'farpih', 'COD', '82000.00', 'Menunggu', 'Pesanan dari toko online', NULL, '2026-10-09 22:11:40', NULL, NULL, NULL, NULL, NULL, '0.00', 0, NULL, NULL, NULL),
(5, 5, 'INV2610106DAC00', 'raka', 'Transfer Bank', '109000.00', 'Menunggu', 'Menunggu pembayaran BCA dari pelanggan', NULL, '2026-10-19 22:48:53', 'BCA', NULL, NULL, NULL, NULL, '0.00', 0, NULL, NULL, NULL),
(6, 6, 'INV26101316F3B1', 'raka', 'Transfer Bank', '32000.00', 'Menunggu', 'Bukti pembayaran BNI dikirim pelanggan, menunggu konfirmasi admin', NULL, '2026-10-19 22:50:13', 'BNI', 'bk_6_e081659dd9e817a0.png', '2026-10-19 22:51:17', NULL, NULL, '0.00', 0, NULL, NULL, NULL),
(7, 7, 'INV2610145390C4', 'raka', 'QRIS', '75000.00', 'Menunggu', 'Bukti pembayaran QRIS dikirim pelanggan, menunggu konfirmasi admin', NULL, '2026-10-19 22:52:49', 'QRIS', 'bk_7_de9dcfe6555ddd3d.png', '2026-10-19 22:53:09', NULL, NULL, '0.00', 0, NULL, NULL, NULL),
(8, 8, 'INV261019322D38', 'triya', 'Transfer Bank', '72000.00', 'Menunggu', 'Menunggu pembayaran BNI dari pelanggan', NULL, '2026-10-19 22:57:08', 'BNI', NULL, NULL, NULL, NULL, '0.00', 0, NULL, NULL, NULL),
(9, 9, 'INV2610193B3970', 'triya', 'Transfer Bank', '65000.00', 'Menunggu', 'Menunggu pembayaran BCA dari pelanggan', NULL, '2026-10-19 22:58:32', 'BCA', NULL, NULL, NULL, NULL, '0.00', 0, NULL, NULL, NULL),
(10, 10, 'INV261019289161', 'triya', 'Transfer Bank', '65000.00', 'Menunggu', 'Menunggu pembayaran BRI dari pelanggan', NULL, '2026-10-19 22:59:55', 'BRI', NULL, NULL, NULL, NULL, '0.00', 0, NULL, NULL, NULL),
(11, 11, 'INV261019684FA4', 'triya', 'COD', '65000.00', 'Menunggu', 'Pesanan dari toko online (bayar di tempat)', NULL, '2026-10-19 23:12:08', NULL, NULL, NULL, NULL, NULL, '0.00', 0, NULL, NULL, NULL),
(12, 19, 'INV261019C78B86', 'triya', 'Transfer Bank', '35000.00', 'Menunggu', 'Bukti pembayaran BCA dikirim pelanggan, menunggu konfirmasi admin', NULL, '2026-10-20 00:03:56', 'BCA', 'bk_19_11e1b413e7c67402.png', '2026-10-20 00:04:14', NULL, NULL, '0.00', 0, NULL, NULL, NULL),
(13, 20, 'INV261019E4F8B0', 'triya', 'Transfer Bank', '72000.00', 'Menunggu', 'Menunggu pembayaran BRI dari pelanggan', NULL, '2026-10-20 00:04:46', 'BRI', NULL, NULL, NULL, NULL, '0.00', 0, NULL, NULL, NULL),
(14, 21, 'INV26101914302D', 'triya', 'Transfer Bank', '72000.00', 'Menunggu', 'Menunggu pembayaran Mandiri dari pelanggan', NULL, '2026-10-20 00:05:21', 'Mandiri', NULL, NULL, NULL, NULL, '0.00', 0, NULL, NULL, NULL),
(15, 22, 'INV261019432B21', 'triya', 'QRIS', '72000.00', 'Menunggu', 'Menunggu pembayaran QRIS dari pelanggan', NULL, '2026-10-20 00:05:40', 'QRIS', NULL, NULL, NULL, NULL, '0.00', 0, NULL, NULL, NULL),
(16, 23, 'INV2610203753D1', 'triya', 'Transfer Bank', '61000.00', 'Menunggu', 'Bukti pembayaran BCA dikirim pelanggan, menunggu konfirmasi admin', NULL, '2026-10-20 09:58:43', 'BCA', 'bk_23_7cbf400b1f88f170.png', '2026-10-20 09:59:01', NULL, NULL, '0.00', 0, NULL, NULL, NULL),
(17, 24, 'INV261105A77F5F', 'triya', 'COD', '61000.00', 'Menunggu', 'Pesanan dari toko online (bayar di tempat)', NULL, '2026-11-05 08:59:06', NULL, NULL, NULL, NULL, NULL, '0.00', 0, NULL, NULL, NULL),
(18, 25, 'INV261107C12F62', 'triya', 'COD', '118000.00', 'Lunas', 'Pesanan dari toko online (bayar di tempat)', '2026-11-30 22:10:50', '2026-11-07 16:26:36', NULL, NULL, NULL, 1, '2026-11-30 19:10:50', '0.00', 0, NULL, NULL, NULL),
(19, 26, 'INV26111181233E', 'Febri Rakha', 'COD', '111000.00', 'Lunas', 'Pesanan dari toko online (bayar di tempat)', '2026-11-30 22:10:43', '2026-11-11 06:55:04', NULL, NULL, NULL, 1, '2026-11-30 19:10:43', '0.00', 0, NULL, NULL, NULL),
(20, 27, 'INV2611250CB25F', 'Febri Rakha', 'QRIS', '85000.00', 'Lunas', 'Menunggu pembayaran QRIS dari pelanggan', '2026-11-30 22:10:39', '2026-11-25 18:15:13', 'QRIS', NULL, NULL, 1, '2026-11-30 19:10:39', '0.00', 0, NULL, NULL, NULL),
(21, 28, 'INV261130041EF9', 'Febri Rakha', 'COD', '50500.00', 'Lunas', 'Pesanan dari toko online (bayar di tempat)', '2026-11-30 22:10:39', '2026-11-30 18:32:32', NULL, NULL, NULL, 1, '2026-11-30 19:10:39', '0.00', 0, NULL, NULL, NULL),
(22, 29, 'INV261130B59FA5', 'Febri Rakha', 'COD', '69000.00', 'Lunas', 'Pesanan dari toko online (bayar di tempat)', '2026-11-30 22:10:39', '2026-11-30 18:58:35', NULL, NULL, NULL, 1, '2026-11-30 19:10:39', '0.00', 0, NULL, NULL, NULL),
(0, 30, 'INV261202B54FAE', 'Febri Rakha', 'QRIS', '69000.00', 'Menunggu', 'Menunggu pembayaran QRIS dari pelanggan', NULL, '2026-12-02 14:44:45', 'QRIS', NULL, NULL, NULL, NULL, '0.00', 0, NULL, NULL, NULL);

--
-- Trigger `payments`
--
DELIMITER $$
CREATE TRIGGER `trg_payments_bd` BEFORE DELETE ON `payments` FOR EACH ROW $$
DELIMITER ;

-- --------------------------------------------------------

--
-- Struktur dari tabel `payment_history`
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
-- Dumping data untuk tabel `payment_history`
--

INSERT INTO `payment_history` (`id`, `payment_id`, `order_id`, `status_lama`, `status_baru`, `oleh`, `catatan`, `created_at`, `admin_id`, `ip`, `aksi`, `jumlah_dibayar`) VALUES
(1, 20, 27, 'Menunggu', 'Lunas', 'AdminRakha', 'Verifikasi admin', '2026-11-30 19:10:39', NULL, NULL, NULL, NULL),
(2, 19, 26, 'Menunggu', 'Lunas', 'AdminRakha', 'Verifikasi admin', '2026-11-30 19:10:43', NULL, NULL, NULL, NULL),
(3, 18, 25, 'Menunggu', 'Lunas', 'AdminRakha', 'Verifikasi admin', '2026-11-30 19:10:50', NULL, NULL, NULL, NULL);

--
-- Trigger `payment_history`
--
DELIMITER $$
CREATE TRIGGER `trg_payment_history_bd` BEFORE DELETE ON `payment_history` FOR EACH ROW $$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_payment_history_bu` BEFORE UPDATE ON `payment_history` FOR EACH ROW $$
DELIMITER ;

-- --------------------------------------------------------

--
-- Struktur dari tabel `payment_methods`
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
-- Dumping data untuk tabel `payment_methods`
--

INSERT INTO `payment_methods` (`id`, `kode`, `label`, `jenis`, `nama_akun`, `nomor_akun`, `instruksi`, `icon`, `aktif`, `urutan`, `is_system`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 'cod', 'Bayar di Tempat (COD)', 'COD', NULL, NULL, 'Bayar tunai saat pesanan diterima. Pembayaran dicatat lunas setelah dikonfirmasi toko.', 'bi-cash-coin', 1, 1, 1, NULL, NULL, '2026-11-12 19:02:39', NULL),
(2, 'qris', 'QRIS', 'QRIS', NULL, NULL, 'Scan barcode QRIS dengan e-wallet atau m-banking apa pun (OVO, DANA, GoPay, ShopeePay, LinkAja, BCA mobile, dll).', 'bi-qr-code-scan', 1, 2, 1, NULL, NULL, '2026-11-12 19:02:39', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `products`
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
-- Dumping data untuk tabel `products`
--

INSERT INTO `products` (`id`, `category_id`, `nama`, `harga`, `stok`, `gambar`, `deskripsi`, `created_at`, `is_active`, `tersedia`, `stok_minimum`, `deleted_at`, `promo_aktif`, `promo_persen`, `promo_harga`, `promo_mulai`, `promo_berakhir`, `promo_syarat`, `promo_draft`, `label_menu`) VALUES
(2, 1, 'Capuccino', '30000.00', 33, 'coffe2.jpeg', 'Perpaduan espresso yang kaya rasa, susu creamy, dan busa lembut di atasnya, menciptakan cita rasa kopi yang seimbang, nikmat, dan memanjakan setiap tegukan.', '2026-05-31 12:58:11', 1, 1, 10, NULL, 0, '0.00', NULL, NULL, NULL, NULL, 0, NULL),
(3, 2, 'Matcha', '35000.00', 48, 'non-coffe1.jpg', 'Matcha creamy dengan rasa teh hijau yang khas, sedikit pahit, dan menyegarkan.', '2026-05-31 12:58:11', 1, 1, 10, NULL, 0, '0.00', NULL, NULL, NULL, NULL, 0, NULL),
(4, 2, 'Chocolate', '25000.00', 30, 'non-coffe2.jpeg', 'Es cokelat dingin dengan rasa cokelat manis dan creamy, cocok untuk menyegarkan hari.', '2026-05-31 12:58:11', 1, 1, 10, NULL, 0, '0.00', NULL, NULL, NULL, NULL, 0, NULL),
(5, 3, 'Croisant', '32000.00', 38, 'kue1.jpeg', 'Croissant renyah di luar, lembut dan berlapis di dalam, dengan rasa buttery yang nikmat.', '2026-05-31 12:58:11', 1, 1, 10, NULL, 0, '0.00', NULL, NULL, NULL, NULL, 0, NULL),
(6, 4, 'Fettuccine', '55000.00', 60, 'makanan.jpeg', 'Fettuccine lembut dengan saus creamy gurih yang lezat, cocok untuk pencinta pasta dengan cita rasa klasik.', '2026-05-31 12:58:11', 1, 1, 10, NULL, 0, '0.00', NULL, NULL, NULL, NULL, 0, NULL),
(7, 1, 'Americano', '20000.00', 44, 'coffe1.jpeg', 'coffe americano yang sangat nikmat', '2026-05-31 14:04:43', 1, 1, 10, NULL, 0, '0.00', NULL, NULL, NULL, NULL, 0, NULL),
(9, 1, 'Salted-Coffe', '32000.00', 7, 'coffe3.jpeg', 'Salted Coffee adalah perpaduan kopi dengan rasa gurih dari sentuhan garam, manis yang seimbang, dan tekstur creamy dari susu. Menghadirkan kombinasi rasa kopi yang khas dengan sensasi gurih-manis yang lembut dalam setiap tegukan.', '2026-10-05 18:55:47', 1, 1, 10, NULL, 0, '0.00', NULL, NULL, NULL, NULL, 0, NULL),
(10, 1, 'Coffe-Latte', '34000.00', 27, 'coffe4.jpeg', 'Coffee latte adalah minuman kopi yang dibuat dari espresso dan susu steamed, dengan rasa kopi yang lembut, creamy, dan sedikit manis. Cocok untuk dinikmati kapan saja.', '2026-10-06 09:04:19', 1, 1, 10, NULL, 0, '0.00', NULL, NULL, NULL, NULL, 0, NULL),
(11, 2, 'Thai-Tea', '20000.00', 24, 'non-coffe4.jpeg', 'Thai Tea adalah minuman teh khas Thailand dengan rasa teh yang kuat, manis, dan creamy, disajikan dingin dengan es sehingga terasa segar dan nikmat.', '2026-10-06 09:04:19', 1, 1, 10, NULL, 0, '0.00', NULL, NULL, NULL, NULL, 0, NULL),
(12, 3, 'Waffle', '50000.00', 9, 'kue2.jpeg', 'Waffle adalah camilan manis dengan tekstur renyah di luar dan lembut di dalam, cocok disajikan dengan berbagai topping seperti cokelat, keju, buah, atau es krim.', '2026-10-06 09:04:19', 1, 1, 10, NULL, 0, '0.00', NULL, NULL, NULL, NULL, 0, NULL),
(13, 3, 'Donut', '20000.00', 45, 'kue3.jpeg', 'Donut adalah camilan manis dengan tekstur lembut dan empuk, tersedia dalam berbagai rasa dan topping yang menarik, cocok untuk teman ngopi atau sebagai camilan ringan', '2026-10-06 09:04:19', 1, 1, 10, NULL, 0, '0.00', NULL, NULL, NULL, NULL, 0, NULL),
(14, 3, 'Salt-Bread', '25000.00', 0, 'kue4.jpeg', 'Salt Bread adalah roti lembut dengan rasa gurih dan sedikit asin, memiliki aroma butter yang khas serta tekstur luar yang ringan dan renyah. Cocok dinikmati sebagai camilan atau teman minum kopi.', '2026-10-06 09:04:19', 1, 1, 10, NULL, 0, '0.00', NULL, NULL, NULL, NULL, 0, NULL),
(15, 4, 'Cordon-Bleu', '57000.00', 16, 'makanan2.jpeg', 'Cordon Bleu adalah hidangan ayam yang diisi dengan keju dan smoked beef, lalu dilapisi tepung hingga renyah di luar dan lembut serta gurih di dalam.', '2026-10-06 09:04:19', 1, 1, 10, NULL, 0, '0.00', NULL, NULL, NULL, NULL, 0, NULL),
(16, 4, 'Spaghetti-Bolognese', '46000.00', 32, 'makanan3.jpeg', 'Spaghetti Bolognese adalah pasta spaghetti dengan saus tomat yang gurih dan kaya rasa, dipadukan dengan daging cincang serta bumbu khas Italia. Cocok untuk menu makan yang lezat dan mengenyangkan.', '2026-10-06 09:04:19', 1, 1, 10, NULL, 0, '0.00', NULL, NULL, NULL, NULL, 0, NULL),
(17, 4, 'Nachos with cheese', '27000.00', 45, 'produk_20261125_67af277cbd.jpg', 'Nachos with Cheese adalah camilan renyah berupa nachos yang disajikan dengan saus keju creamy dan gurih. Cocok untuk teman santai atau sharing bersama.', '2026-10-06 09:04:19', 1, 1, 10, NULL, 0, '0.00', NULL, NULL, NULL, NULL, 0, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `product_options`
--

CREATE TABLE `product_options` (
  `product_id` int(11) NOT NULL,
  `option_group` varchar(24) NOT NULL,
  `option_value` varchar(60) NOT NULL,
  `price_delta` decimal(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `product_option_groups`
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
-- Struktur dari tabel `promotions`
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
-- Dumping data untuk tabel `promotions`
--

INSERT INTO `promotions` (`id`, `product_id`, `nama_promosi`, `deskripsi`, `diskon_persen`, `tanggal_mulai`, `tanggal_selesai`, `status`, `is_hero`, `urutan_hero`, `created_at`) VALUES
(1, 2, 'Cappucino Special', 'Nikmati Cappucino favorit dengan harga spesial.', '15.00', '2026-11-01 00:00:00', '2026-12-31 23:59:59', 1, 1, 1, '2026-11-05 09:42:54'),
(2, 3, 'Matcha Delight', 'Matcha pilihan dengan diskon spesial.', '20.00', '2026-11-01 00:00:00', '2026-12-31 23:59:59', 1, 1, 2, '2026-11-05 09:42:54'),
(3, 4, 'Chocolate Treat', 'Chocolate favorit dengan harga lebih hemat.', '10.00', '2026-11-01 00:00:00', '2026-12-31 23:59:59', 1, 1, 3, '2026-11-05 09:42:54'),
(4, 5, 'Croisant Promo', 'Croisant lezat dengan potongan harga.', '15.00', '2026-11-01 00:00:00', '2026-12-31 23:59:59', 1, 1, 4, '2026-11-05 09:42:54'),
(5, 12, 'Waffle Special', 'Waffle dengan diskon spesial untuk pelanggan HomieCozie.', '20.00', '2026-11-01 00:00:00', '2026-12-31 23:59:59', 1, 1, 5, '2026-11-05 09:42:54');

-- --------------------------------------------------------

--
-- Struktur dari tabel `qris_transactions`
--

CREATE TABLE `qris_transactions` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `payment_id` int(11) DEFAULT NULL,
  `kode_pesanan` varchar(40) NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `mode` varchar(12) NOT NULL DEFAULT 'payload',
  `provider` varchar(20) DEFAULT NULL,
  `referensi` varchar(40) NOT NULL,
  `provider_ref` varchar(100) DEFAULT NULL,
  `qr_string` text NOT NULL,
  `status` varchar(12) NOT NULL DEFAULT 'aktif',
  `expires_at` datetime DEFAULT NULL,
  `paid_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `refunds`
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
-- Struktur dari tabel `refund_history`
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
-- Trigger `refund_history`
--
DELIMITER $$
CREATE TRIGGER `trg_refund_history_bd` BEFORE DELETE ON `refund_history` FOR EACH ROW $$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_refund_history_bu` BEFORE UPDATE ON `refund_history` FOR EACH ROW $$
DELIMITER ;

-- --------------------------------------------------------

--
-- Struktur dari tabel `returns`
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
-- Struktur dari tabel `return_history`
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
-- Struktur dari tabel `return_items`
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
-- Struktur dari tabel `role_permissions`
--

CREATE TABLE `role_permissions` (
  `role_key` varchar(30) NOT NULL,
  `permission` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `role_permissions`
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
('staff_produk', 'stok.view'),
('administrator', 'voucher.view'),
('administrator', 'voucher.edit'),
('administrator', 'blog.view'),
('administrator', 'blog.edit'),
('administrator', 'pesan.view'),
('administrator', 'pesan.edit'),
('staff_produk', 'voucher.view'),
('staff_produk', 'voucher.edit'),
('staff_produk', 'blog.view'),
('staff_pesanan', 'pesan.view'),
('staff_pembayaran', 'voucher.view'),
('staff_pelanggan', 'pesan.view'),
('staff_pelanggan', 'pesan.edit'),
('staff_pelanggan', 'blog.view'),
('staff_pelanggan', 'blog.edit');

-- --------------------------------------------------------

--
-- Struktur dari tabel `shipments`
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
-- Dumping data untuk tabel `shipments`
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
(25, 25, 'reguler', 'delivery', NULL, NULL, '2–4 hari kerja', 'Dikemas', NULL, NULL, NULL, '2026-11-07 16:26:36', '2026-11-30 19:10:50'),
(26, 26, 'reguler', 'delivery', NULL, NULL, '2–4 hari kerja', 'Diterima', NULL, '2026-11-30 19:11:00', '2026-11-30 19:11:02', '2026-11-11 06:55:04', '2026-11-30 19:11:02'),
(27, 27, 'reguler', 'delivery', NULL, NULL, '2–4 hari kerja', 'Menunggu', NULL, NULL, NULL, '2026-11-25 18:15:13', NULL),
(0, 30, 'reguler', 'delivery', NULL, NULL, '2–4 hari kerja', 'Menunggu', NULL, NULL, NULL, '2026-12-02 14:44:45', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `shipment_history`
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

--
-- Dumping data untuk tabel `shipment_history`
--

INSERT INTO `shipment_history` (`id`, `shipment_id`, `order_id`, `status`, `catatan`, `admin_id`, `created_at`) VALUES
(1, 26, 26, 'Dikemas', 'Mengikuti status pesanan: Diproses', 1, '2026-11-30 19:10:43'),
(2, 25, 25, 'Dikemas', 'Mengikuti status pesanan: Diproses', 1, '2026-11-30 19:10:50'),
(3, 26, 26, 'Siap Diantar', 'Mengikuti status pesanan: Siap Diantar', 1, '2026-11-30 19:10:59'),
(4, 26, 26, 'Dikirim', 'Mengikuti status pesanan: Dikirim', 1, '2026-11-30 19:11:00'),
(5, 26, 26, 'Diterima', 'Mengikuti status pesanan: Selesai', 1, '2026-11-30 19:11:02');

-- --------------------------------------------------------

--
-- Struktur dari tabel `shipping_methods`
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
-- Dumping data untuk tabel `shipping_methods`
--

INSERT INTO `shipping_methods` (`id`, `kode`, `label`, `tipe`, `deskripsi`, `estimasi`, `biaya`, `biaya_bulky`, `min_qty_bulky`, `icon`, `aktif`, `urutan`, `created_at`) VALUES
(1, 'reguler', 'Kurir Reguler (JNE / J&T / SiCepat)', 'delivery', 'Pengiriman standar, cocok untuk paket kecil–sedang.', '2–4 hari kerja', '15000.00', NULL, 5, 'bi-truck', 1, 1, '2026-11-10 07:32:44'),
(2, 'instan', 'Instan / Same Day', 'delivery', 'Khusus area dalam kota, dikirim di hari yang sama.', '3–6 jam', '25000.00', NULL, 5, 'bi-lightning-charge', 1, 2, '2026-11-10 07:32:44'),
(3, 'kargo', 'Kargo', 'delivery', 'Untuk pesanan dalam jumlah/berat besar. Lebih hemat, waktu tempuh lebih lama.', '5–8 hari kerja', '12000.00', '10000.00', 5, 'bi-box-seam', 1, 3, '2026-11-10 07:32:44'),
(4, 'pickup', 'Ambil di Toko (Pickup/Takeaway)', 'pickup', 'Ambil sendiri pesananmu di HomieCozie tanpa ongkir.', '15–30 menit', '0.00', NULL, 5, 'bi-bag-check', 1, 4, '2026-11-10 07:32:44');

-- --------------------------------------------------------

--
-- Struktur dari tabel `site_visits`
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
-- Dumping data untuk tabel `site_visits`
--

INSERT INTO `site_visits` (`id`, `visit_date`, `session_hash`, `user_id`, `halaman`, `created_at`) VALUES
(1, '2026-11-11', '3658339b656bfb812a1e87556c5ed16b744f30e0fe200655b59e3071ca8f3a94', NULL, '/Rekayasa-E-Bisnis-KelompokV1-main/index.php', '2026-11-11 06:03:23'),
(2, '2026-11-11', 'a64fffe2fd0b7a6c1cb97725244301cb7134a3ffff89d9714a8681203d3c17df', NULL, '/Rekayasa-E-Bisnis-Kelompok8-main/', '2026-11-11 07:56:06'),
(3, '2026-11-11', '44bbbf0a3f48c65eb9675d6bd05e4f7ed0ef2ab9983c6f94c3b9fd8c23396cc2', NULL, '/Rekayasa-E-Bisnis-Kelompok8-main/', '2026-11-11 09:18:02'),
(4, '2026-11-11', 'cd6e37fe55c877e819d5b4555fe366ccbf2b52c2c57bc12541506bea38f4c629', NULL, '/Rekayasa-E-Bisnis-Kelompok8-main/index.php', '2026-11-11 09:20:30'),
(5, '2026-11-12', 'a37a15bc765924911760d499099c0f09054c82b81703196a48b718109d12a918', NULL, '/Rekayasa-E-Bisnis-Kelompok00-main/', '2026-11-12 19:02:03'),
(6, '2026-11-12', '9798f0fe1bf739a571672dce94c8c24ea492ec9b6a2469eb759333527a7f75dc', NULL, '/Rekayasa-E-Bisnis-Kelompok00-main/index.php', '2026-11-12 20:15:14'),
(7, '2026-11-12', '5ce1af6cd49023b84012a053bb9828de307fa2472a79d376c953aadc39b86ecb', NULL, '/Rekayasa-E-Bisnis-Kelompok00-main/index.php', '2026-11-12 20:27:58'),
(8, '2026-11-12', 'ec807b644fa84f884a2186792a9367696b5889ed182afd00e39c29a88977e3c2', NULL, '/Rekayasa-E-Bisnis-Kelompok00-main/index.php', '2026-11-12 20:29:16'),
(9, '2026-11-25', '0622fce1c768562908d7c1edf330f600214ed3c3972caa274af21316010b6277', NULL, '/index.php', '2026-11-25 18:08:58'),
(10, '2026-11-25', '879e561a2ea50802847bcef31c8116edb6ebfabb18e6d05c532b8bb32c849856', NULL, '/', '2026-11-25 19:59:04'),
(11, '2026-11-26', '1aee2f16711352342344399e6ec97734483cf45b3d1b1abc6e99bd3a0545ff33', NULL, '/', '2026-11-26 07:45:27'),
(12, '2026-11-26', '522bcf0a69b61ad2e63e85b8994efbe4d96fa3cf25417115dfdd2222e0c0a5da', NULL, '/', '2026-11-26 19:36:23'),
(13, '2026-11-28', 'e94a883167bf8d0ee95c5a45371062f961e257a84c96f5b9940bd87bfc8a44c6', NULL, '/', '2026-11-28 00:47:09'),
(14, '2026-11-30', 'e93b5b2d4bf55c4339baed9ea41b8a9bf9469326878b587d087b004624f776dc', NULL, '/', '2026-11-30 18:29:59'),
(0, '2026-12-02', '6442ff87087d60334a23e956fa020209b3b248d69dc5e7a145043ca8013fe35b', NULL, '/', '2026-12-02 05:38:52'),
(0, '2026-12-02', 'd7bb5dcc31dc2f59f03218a187912efeafd16c9916c321a888de18cdd49aa635', NULL, '/', '2026-12-02 05:40:15'),
(0, '2026-12-02', 'c2166603f6b24d1a5c722310b4d653352b3c51c2d0c2cc98b7fdab2ef9183203', NULL, '/', '2026-12-02 08:11:43'),
(0, '2026-12-02', '5603bcbc3b7be3c09832662702beed9e0141d2661a5798a26631e1c0e709992f', NULL, '/', '2026-12-02 13:31:51'),
(0, '2026-12-02', '9b50e8017622b1af77c3d7ade271c753b9cb21747f3bb6f56ea617744758dd8e', NULL, '/', '2026-12-02 13:37:24'),
(0, '2026-12-02', '1d6f408d372e0b0d413ecd9407ac91ef7da6252fe2d62cf83d02f35554a9cce6', NULL, '/', '2026-12-02 13:39:15'),
(0, '2026-12-02', 'c56bd1d11da45f6d29a9567f3e033c1fd9b81abea42478e5f62619fc1a64801a', NULL, '/', '2026-12-02 18:16:58'),
(0, '2026-12-02', '513612d69711c097cc0bdf39b4558c71f2fafb9ec2a5727908a9fac02cccd10f', NULL, '/', '2026-12-02 18:20:17'),
(0, '2026-12-02', 'ae01a8d0499d2b83ad916e0ecfc1124213acd78bc1d21f89a0b3dd0457a814ff', NULL, '/', '2026-12-02 20:59:55'),
(0, '2026-12-02', '198706574eee7dc6c5b340de7c33925df85beb88063ce58d545f6b3a1dd7a653', 11, '/user/indexUser.php', '2026-12-02 21:00:20'),
(0, '2026-12-03', '9a9d803952061c33e9f1898f6f80d58caf36bc39dd5f864228e6a3228e3179f4', 11, '/user/riwayat_pesanan.php', '2026-12-02 21:01:38');

-- --------------------------------------------------------

--
-- Struktur dari tabel `stock_movements`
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
-- Dumping data untuk tabel `stock_movements`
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
(17, 16, 'pesanan', -1, 33, 32, 'order', 26, 'Checkout INV26111181233E', 1, '2026-11-11 06:55:04'),
(18, 11, 'pesanan', -1, 25, 24, 'order', 27, 'Checkout INV2611250CB25F', 1, '2026-11-25 18:15:13'),
(19, 12, 'pesanan', -1, 10, 9, 'order', 27, 'Checkout INV2611250CB25F', 1, '2026-11-25 18:15:13'),
(20, 2, 'pesanan', -1, 34, 33, 'order', 28, 'Checkout INV261130041EF9', NULL, '2026-11-30 18:32:32'),
(21, 17, 'pesanan', -2, 49, 47, 'order', 29, 'Checkout INV261130B59FA5', NULL, '2026-11-30 18:58:35'),
(0, 17, 'pesanan', -2, 47, 45, 'order', 30, 'Checkout INV261202B54FAE', 2, '2026-12-02 14:44:45');

-- --------------------------------------------------------

--
-- Struktur dari tabel `store_breakfast_hours`
--

CREATE TABLE `store_breakfast_hours` (
  `dow` tinyint(3) UNSIGNED NOT NULL,
  `is_available` tinyint(1) NOT NULL DEFAULT 0,
  `open_time` time DEFAULT NULL,
  `close_time` time DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `store_breakfast_hours`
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
-- Struktur dari tabel `store_hours`
--

CREATE TABLE `store_hours` (
  `dow` tinyint(3) UNSIGNED NOT NULL,
  `is_open` tinyint(1) NOT NULL DEFAULT 1,
  `open_time` time DEFAULT NULL,
  `close_time` time DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `store_hours`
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
-- Struktur dari tabel `store_settings`
--

CREATE TABLE `store_settings` (
  `k` varchar(60) NOT NULL,
  `v` text DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `store_settings`
--

INSERT INTO `store_settings` (`k`, `v`, `updated_at`) VALUES
('ops_schema_version', '3', '2026-11-11 05:45:41'),
('ops_schema_version', '3', '2026-11-25 18:08:29'),
('ops_schema_version', '3', '2026-11-25 19:59:04'),
('ops_schema_version', '3', '2026-11-26 07:45:27'),
('ops_schema_version', '3', '2026-11-26 19:36:23'),
('ops_schema_version', '3', '2026-11-28 00:47:09'),
('ops_schema_version', '3', '2026-11-30 18:29:59'),
('ops_schema_version', '3', '2026-11-30 18:30:24'),
('ops_schema_version', '3', '2026-11-30 18:59:04'),
('ops_schema_version', '3', '2026-12-02 05:38:52'),
('ops_schema_version', '3', '2026-12-02 05:40:15'),
('ops_schema_version', '3', '2026-12-02 08:11:43'),
('ops_schema_version', '3', '2026-12-02 13:31:51'),
('ops_schema_version', '3', '2026-12-02 13:37:24'),
('ops_schema_version', '3', '2026-12-02 13:39:15'),
('ops_schema_version', '3', '2026-12-02 13:39:37'),
('ops_schema_version', '3', '2026-12-02 13:39:43'),
('ops_schema_version', '3', '2026-12-02 13:39:47'),
('ops_schema_version', '3', '2026-12-02 13:39:54'),
('ops_schema_version', '3', '2026-12-02 18:16:58'),
('ops_schema_version', '3', '2026-12-02 18:20:17'),
('ops_schema_version', '3', '2026-12-02 18:43:21'),
('ops_schema_version', '3', '2026-12-02 20:59:55'),
('ops_schema_version', '3', '2026-12-02 20:59:55');

-- --------------------------------------------------------

--
-- Struktur dari tabel `store_special_days`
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
-- Struktur dari tabel `testimonials`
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
-- Dumping data untuk tabel `testimonials`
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
-- Struktur dari tabel `user`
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
-- Dumping data untuk tabel `user`
--

INSERT INTO `user` (`id_user`, `nama`, `alamat`, `username`, `password`, `email`, `no_hp`, `foto`, `status`, `last_login_at`, `created_at`) VALUES
(2, 'alien', 'Cijantung', 'Alien', '$2y$10$ZvNZ', NULL, NULL, NULL, 'aktif', NULL, '2026-11-10 07:32:46'),
(8, 'triya', 'pepeufoihgdf', 'tribon', '$2y$10$Ny7SXZlCotQUZm/KdbYAuOTUKHRYL2lhQEtLOgXPOmS/fSqR3hxla', NULL, NULL, NULL, 'aktif', NULL, '2026-11-10 07:32:46'),
(9, 'farpih', 'afjgfkgj', 'pihfar', '$2y$10$X0BIGW5N7Kt76LfdlJPpOeI4Whos0Q9TF4WqjB1omUw19H3nMSuQC', NULL, NULL, NULL, 'aktif', NULL, '2026-11-10 07:32:46'),
(10, 'farhansayangtriya', 'pondokkribok', 'farhantriya', '$2y$10$pymUJUaGYeImSfpOSQG/XO50rhESqlUN.ouTiHBeMvLzZrvHU3gTa', NULL, NULL, NULL, 'aktif', NULL, '2026-11-10 07:32:46'),
(11, 'Febri Rakha', 'jhdishi', 'Rakha1', '$2y$10$PxkUKg6/IqsF4su1y45fguRn8CsqXBrMPueJTunYMpPcYj0bW/NyG', NULL, NULL, NULL, 'aktif', '2026-12-02 21:00:19', NULL),
(12, 'Febrifebri', 'Jl.H.inah', 'Rakha', '$2y$12$gMQ3cv/s98GI17JcCnEWe.3rzvFsjwwoiuTVo2rndoa0XVU4mPiiu', 'febrifebri5204@gmail.com', '0918290801', NULL, 'aktif', NULL, '2026-11-30 19:03:38'),
(0, 'Lukas Bramantha', 'Jln. Poncol\r\nJln. Poncol', 'lukasbramanta1@gmail.com', '$2y$12$0V/9OINN4Zh6YvdGgAm/p.sEMHpyNk9aS5awl7eSz4fn21Sbc3d2S', NULL, NULL, NULL, 'aktif', '2026-12-02 08:16:33', '2026-12-02 08:16:05');

-- --------------------------------------------------------

--
-- Struktur dari tabel `vouchers`
--

CREATE TABLE `vouchers` (
  `id` int(11) NOT NULL,
  `kode` varchar(40) NOT NULL,
  `nama` varchar(120) NOT NULL,
  `deskripsi` varchar(500) DEFAULT NULL,
  `jenis` varchar(10) NOT NULL DEFAULT 'persen',
  `nilai` decimal(12,2) NOT NULL DEFAULT 0.00,
  `min_transaksi` decimal(12,2) NOT NULL DEFAULT 0.00,
  `maks_potongan` decimal(12,2) DEFAULT NULL,
  `kuota` int(11) DEFAULT NULL,
  `batas_per_user` int(11) NOT NULL DEFAULT 1,
  `terpakai` int(11) NOT NULL DEFAULT 0,
  `mulai_at` datetime DEFAULT NULL,
  `berakhir_at` datetime DEFAULT NULL,
  `aktif` tinyint(1) NOT NULL DEFAULT 1,
  `deleted_at` datetime DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `voucher_usages`
--

CREATE TABLE `voucher_usages` (
  `id` int(11) NOT NULL,
  `voucher_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `kode` varchar(40) NOT NULL,
  `potongan` decimal(12,2) NOT NULL DEFAULT 0.00,
  `status` varchar(12) NOT NULL DEFAULT 'dipakai',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `released_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `wishlist`
--

CREATE TABLE `wishlist` (
  `id_wishlist` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `id_produk` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `wishlist`
--

INSERT INTO `wishlist` (`id_wishlist`, `id_user`, `id_produk`, `created_at`) VALUES
(4, 8, 17, '2026-11-06 01:35:05'),
(7, 8, 13, '2026-11-06 01:36:32'),
(11, 8, 12, '2026-11-06 02:07:49'),
(12, 8, 16, '2026-11-06 02:10:36'),
(13, 8, 15, '2026-11-06 02:10:38'),
(14, 11, 17, '2026-11-10 08:19:20'),
(15, 11, 9, '2026-11-10 23:00:10'),
(16, 11, 16, '2026-11-10 23:00:17'),
(17, 11, 7, '2026-11-26 02:12:03'),
(0, 0, 16, '2026-12-02 16:37:57'),
(0, 0, 11, '2026-12-02 16:38:09'),
(0, 11, 2, '2026-12-03 02:17:34');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indeks untuk tabel `admin_activity_logs`
--
ALTER TABLE `admin_activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_aal_admin` (`admin_id`,`id`),
  ADD KEY `idx_aal_modul` (`modul`,`id`);

--
-- Indeks untuk tabel `admin_login_history`
--
ALTER TABLE `admin_login_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_alh_admin` (`admin_id`,`id`);

--
-- Indeks untuk tabel `admin_notifications`
--
ALTER TABLE `admin_notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_admin_notifications_read` (`dibaca`,`id`),
  ADD KEY `idx_admin_notifications_order` (`id_order`);

--
-- Indeks untuk tabel `admin_roles`
--
ALTER TABLE `admin_roles`
  ADD PRIMARY KEY (`role_key`);

--
-- Indeks untuk tabel `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_ann_kunci` (`kunci`),
  ADD KEY `idx_ann_status` (`status`,`id`);

--
-- Indeks untuk tabel `app_settings_draft`
--
ALTER TABLE `app_settings_draft`
  ADD PRIMARY KEY (`k`);

--
-- Indeks untuk tabel `blog_categories`
--
ALTER TABLE `blog_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_blogcat_nama` (`nama`),
  ADD UNIQUE KEY `uq_blogcat_slug` (`slug`);

--
-- Indeks untuk tabel `blog_posts`
--
ALTER TABLE `blog_posts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_blog_slug` (`slug`),
  ADD KEY `idx_blog_status_pub` (`status`,`published_at`),
  ADD KEY `idx_blog_kategori` (`kategori`,`status`);

--
-- Indeks untuk tabel `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_cm_status` (`status`,`created_at`),
  ADD KEY `idx_cm_email` (`email`),
  ADD KEY `idx_cm_ip` (`ip_hash`,`created_at`),
  ADD KEY `idx_cm_user` (`user_id`);

--
-- Indeks untuk tabel `contact_replies`
--
ALTER TABLE `contact_replies`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_cr_message` (`message_id`,`id`);

--
-- Indeks untuk tabel `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id_order`),
  ADD KEY `idx_orders_voucher` (`voucher_id`);

--
-- Indeks untuk tabel `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id_item`);

--
-- Indeks untuk tabel `qris_transactions`
--
ALTER TABLE `qris_transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_qt_referensi` (`referensi`),
  ADD KEY `idx_qt_order` (`order_id`,`status`,`id`),
  ADD KEY `idx_qt_provider_ref` (`provider_ref`);

--
-- Indeks untuk tabel `vouchers`
--
ALTER TABLE `vouchers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_vouchers_kode` (`kode`),
  ADD KEY `idx_vouchers_status` (`aktif`,`deleted_at`,`berakhir_at`);

--
-- Indeks untuk tabel `voucher_usages`
--
ALTER TABLE `voucher_usages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_vu_order` (`order_id`),
  ADD KEY `idx_vu_voucher` (`voucher_id`,`status`),
  ADD KEY `idx_vu_user` (`voucher_id`,`user_id`,`status`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `blog_categories`
--
ALTER TABLE `blog_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `blog_posts`
--
ALTER TABLE `blog_posts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `contact_replies`
--
ALTER TABLE `contact_replies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `orders`
--
ALTER TABLE `orders`
  MODIFY `id_order` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT untuk tabel `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id_item` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT untuk tabel `qris_transactions`
--
ALTER TABLE `qris_transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `vouchers`
--
ALTER TABLE `vouchers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `voucher_usages`
--
ALTER TABLE `voucher_usages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `contact_replies`
--
ALTER TABLE `contact_replies`
  ADD CONSTRAINT `fk_cr_message` FOREIGN KEY (`message_id`) REFERENCES `contact_messages` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `voucher_usages`
--
ALTER TABLE `voucher_usages`
  ADD CONSTRAINT `fk_vu_voucher` FOREIGN KEY (`voucher_id`) REFERENCES `vouchers` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
