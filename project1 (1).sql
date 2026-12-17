-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 17, 2026 at 09:58 AM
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
-- Database: `project1`
--

-- --------------------------------------------------------

--
-- Table structure for table `detail_pesanan`
--

CREATE TABLE `detail_pesanan` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `pesanan_id` bigint(20) UNSIGNED NOT NULL,
  `menu_id` bigint(20) UNSIGNED NOT NULL,
  `nama_menu` varchar(150) NOT NULL,
  `harga` decimal(12,2) NOT NULL,
  `jumlah` int(10) UNSIGNED NOT NULL,
  `subtotal` decimal(12,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `detail_pesanan`
--

INSERT INTO `detail_pesanan` (`id`, `pesanan_id`, `menu_id`, `nama_menu`, `harga`, `jumlah`, `subtotal`, `created_at`) VALUES
(1, 1, 2, 'Americano', 18000.00, 1, 18000.00, '2026-12-17 03:12:53'),
(2, 2, 6, 'French Fries', 15000.00, 2, 30000.00, '2026-12-17 04:18:26'),
(3, 2, 2, 'Americano', 18000.00, 1, 18000.00, '2026-12-17 04:18:26'),
(4, 3, 2, 'Americano', 18000.00, 1, 18000.00, '2026-12-17 04:30:06'),
(5, 3, 1, 'Cafe Latte', 22000.00, 1, 22000.00, '2026-12-17 04:30:06'),
(6, 4, 1, 'Cafe Latte', 22000.00, 1, 22000.00, '2026-12-17 04:54:00'),
(7, 4, 5, 'Chocolate', 20000.00, 1, 20000.00, '2026-12-17 04:54:00'),
(8, 5, 2, 'Americano', 18000.00, 1, 18000.00, '2026-12-17 04:55:57'),
(9, 5, 3, 'Cappuccino', 23000.00, 1, 23000.00, '2026-12-17 04:55:57'),
(10, 5, 1, 'Cafe Latte', 22000.00, 1, 22000.00, '2026-12-17 04:55:57'),
(11, 6, 6, 'French Fries', 15000.00, 23, 345000.00, '2026-12-17 06:16:04'),
(12, 6, 5, 'Chocolate', 20000.00, 17, 340000.00, '2026-12-17 06:16:04'),
(13, 6, 4, 'Matcha Latte', 25000.00, 10, 250000.00, '2026-12-17 06:16:04'),
(14, 6, 3, 'Cappuccino', 23000.00, 11, 253000.00, '2026-12-17 06:16:04'),
(15, 6, 2, 'Americano', 18000.00, 11, 198000.00, '2026-12-17 06:16:04'),
(16, 6, 1, 'Cafe Latte', 22000.00, 17, 374000.00, '2026-12-17 06:16:04'),
(17, 7, 2, 'Americano', 18000.00, 1, 18000.00, '2026-12-17 06:21:01'),
(18, 7, 1, 'Cafe Latte', 22000.00, 1, 22000.00, '2026-12-17 06:21:01');

-- --------------------------------------------------------

--
-- Table structure for table `meja`
--

CREATE TABLE `meja` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nomor_meja` varchar(20) NOT NULL,
  `area` enum('indoor','outdoor') NOT NULL,
  `kapasitas` int(10) UNSIGNED NOT NULL DEFAULT 4,
  `status` enum('kosong','terisi') NOT NULL DEFAULT 'kosong',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `meja`
--

INSERT INTO `meja` (`id`, `nomor_meja`, `area`, `kapasitas`, `status`, `created_at`, `updated_at`) VALUES
(1, 'I-01', 'indoor', 4, 'terisi', '2026-12-17 02:31:09', '2026-12-17 03:12:53'),
(2, 'I-02', 'indoor', 4, 'terisi', '2026-12-17 02:31:09', '2026-12-17 04:18:26'),
(3, 'I-03', 'indoor', 4, 'terisi', '2026-12-17 02:31:09', '2026-12-17 04:30:06'),
(4, 'I-04', 'indoor', 4, 'terisi', '2026-12-17 02:31:09', '2026-12-17 04:54:00'),
(5, 'I-05', 'indoor', 4, 'terisi', '2026-12-17 02:31:09', '2026-12-17 06:16:04'),
(6, 'O-01', 'outdoor', 4, 'kosong', '2026-12-17 02:31:09', '2026-12-17 02:31:09'),
(7, 'O-02', 'outdoor', 4, 'kosong', '2026-12-17 02:31:09', '2026-12-17 02:31:09'),
(8, 'O-03', 'outdoor', 4, 'kosong', '2026-12-17 02:31:09', '2026-12-17 02:31:09'),
(9, 'O-04', 'outdoor', 4, 'kosong', '2026-12-17 02:31:09', '2026-12-17 02:31:09'),
(10, 'O-05', 'outdoor', 4, 'kosong', '2026-12-17 02:31:09', '2026-12-17 02:31:09');

-- --------------------------------------------------------

--
-- Table structure for table `menu`
--

CREATE TABLE `menu` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_menu` varchar(150) NOT NULL,
  `kategori` enum('Coffee','Non Coffee','Makanan') NOT NULL DEFAULT 'Coffee',
  `deskripsi` text DEFAULT NULL,
  `harga` decimal(12,2) NOT NULL DEFAULT 0.00,
  `stok` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `foto` varchar(255) DEFAULT NULL,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `menu`
--

INSERT INTO `menu` (`id`, `nama_menu`, `kategori`, `deskripsi`, `harga`, `stok`, `foto`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Cafe Latte', 'Coffee', 'Perpaduan espresso dengan susu creamy yang lembut.', 22000.00, 19, NULL, 'aktif', '2026-12-17 02:20:30', '2026-12-17 06:21:01'),
(2, 'Americano', 'Coffee', 'Espresso dengan tambahan air yang menghasilkan rasa kopi khas.', 18000.00, 19, NULL, 'aktif', '2026-12-17 02:20:30', '2026-12-17 06:21:01'),
(3, 'Cappuccino', 'Coffee', 'Espresso dengan steamed milk dan foam lembut.', 23000.00, 0, NULL, 'aktif', '2026-12-17 02:20:30', '2026-12-17 06:16:04'),
(4, 'Matcha Latte', 'Non Coffee', 'Minuman matcha dengan susu creamy dan rasa khas.', 25000.00, 0, NULL, 'aktif', '2026-12-17 02:20:30', '2026-12-17 06:16:04'),
(5, 'Chocolate', 'Non Coffee', 'Minuman cokelat dengan rasa manis dan creamy.', 20000.00, 0, NULL, 'aktif', '2026-12-17 02:20:30', '2026-12-17 06:16:04'),
(6, 'French Fries', 'Makanan', 'Kentang goreng renyah dengan bumbu pilihan.', 15000.00, 0, NULL, 'aktif', '2026-12-17 02:20:30', '2026-12-17 06:16:04');

-- --------------------------------------------------------

--
-- Table structure for table `pesanan`
--

CREATE TABLE `pesanan` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kode_pesanan` varchar(40) NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `nama_pelanggan` varchar(150) NOT NULL DEFAULT '',
  `no_hp` varchar(20) NOT NULL DEFAULT '',
  `jenis_pesanan` enum('dine_in','takeaway') NOT NULL,
  `meja_id` bigint(20) UNSIGNED DEFAULT NULL,
  `total` decimal(12,2) NOT NULL DEFAULT 0.00,
  `subtotal` decimal(12,2) NOT NULL DEFAULT 0.00,
  `diskon` decimal(12,2) NOT NULL DEFAULT 0.00,
  `voucher_kode` varchar(30) DEFAULT NULL,
  `catatan` text DEFAULT NULL,
  `status` enum('menunggu','dikonfirmasi','diproses','siap','selesai','dibatalkan') NOT NULL DEFAULT 'menunggu',
  `metode_pembayaran` enum('qris','cash','transfer') NOT NULL DEFAULT 'cash',
  `tipe_split` enum('tidak','menu','harga') NOT NULL DEFAULT 'tidak',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pesanan`
--

INSERT INTO `pesanan` (`id`, `kode_pesanan`, `user_id`, `nama_pelanggan`, `no_hp`, `jenis_pesanan`, `meja_id`, `total`, `subtotal`, `diskon`, `voucher_kode`, `catatan`, `status`, `metode_pembayaran`, `tipe_split`, `created_at`, `updated_at`) VALUES
(1, 'KK-20261217-98E8CC', 1, 'admin', '083405843053', 'dine_in', 1, 18000.00, 0.00, 0.00, NULL, NULL, 'menunggu', 'cash', 'tidak', '2026-12-17 03:12:53', '2026-12-17 03:12:53'),
(2, 'KK-20261217-FB6EA8', 1, 'admin', '083405843053', 'dine_in', 2, 48000.00, 48000.00, 0.00, NULL, NULL, 'menunggu', 'qris', 'menu', '2026-12-17 04:18:26', '2026-12-17 04:18:26'),
(3, 'KK-20261217-3323A5', 1, 'admin', '083405843053', 'dine_in', 3, 40000.00, 40000.00, 0.00, NULL, NULL, 'menunggu', 'cash', 'menu', '2026-12-17 04:30:06', '2026-12-17 04:30:06'),
(4, 'KK-20261217-70328D', 1, 'admin', '083405843053', 'dine_in', 4, 42000.00, 42000.00, 0.00, NULL, NULL, 'menunggu', 'cash', 'harga', '2026-12-17 04:54:00', '2026-12-17 04:54:00'),
(5, 'KK-20261217-38481D', 1, 'admin', '083405843053', 'takeaway', NULL, 63000.00, 63000.00, 0.00, NULL, NULL, 'menunggu', 'cash', 'menu', '2026-12-17 04:55:57', '2026-12-17 04:55:57'),
(6, 'KK-20261217-417D35', 1, 'admin', '083405843053', 'dine_in', 5, 1760000.00, 1760000.00, 0.00, NULL, NULL, 'menunggu', 'qris', 'menu', '2026-12-17 06:16:04', '2026-12-17 06:16:04'),
(7, 'KK-20261217-FF290D', 1, 'admin', '083405843053', 'takeaway', NULL, 40000.00, 40000.00, 0.00, NULL, NULL, 'menunggu', 'cash', 'harga', '2026-12-17 06:21:01', '2026-12-17 06:21:01');

-- --------------------------------------------------------

--
-- Table structure for table `pesanan_split_menu`
--

CREATE TABLE `pesanan_split_menu` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `peserta_id` bigint(20) UNSIGNED NOT NULL,
  `detail_pesanan_id` bigint(20) UNSIGNED NOT NULL,
  `jumlah` int(10) UNSIGNED NOT NULL,
  `subtotal` decimal(12,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pesanan_split_menu`
--

INSERT INTO `pesanan_split_menu` (`id`, `peserta_id`, `detail_pesanan_id`, `jumlah`, `subtotal`, `created_at`) VALUES
(1, 1, 2, 2, 30000.00, '2026-12-17 04:18:26'),
(2, 2, 3, 1, 18000.00, '2026-12-17 04:18:26'),
(3, 3, 4, 1, 18000.00, '2026-12-17 04:30:06'),
(4, 4, 5, 1, 22000.00, '2026-12-17 04:30:06'),
(5, 8, 8, 1, 18000.00, '2026-12-17 04:55:57'),
(6, 8, 9, 1, 23000.00, '2026-12-17 04:55:57'),
(7, 7, 10, 1, 22000.00, '2026-12-17 04:55:57'),
(8, 10, 11, 23, 345000.00, '2026-12-17 06:16:04'),
(9, 10, 12, 17, 340000.00, '2026-12-17 06:16:04'),
(10, 10, 13, 10, 250000.00, '2026-12-17 06:16:04'),
(11, 9, 14, 11, 253000.00, '2026-12-17 06:16:04'),
(12, 9, 15, 11, 198000.00, '2026-12-17 06:16:04'),
(13, 9, 16, 17, 374000.00, '2026-12-17 06:16:04');

-- --------------------------------------------------------

--
-- Table structure for table `pesanan_split_peserta`
--

CREATE TABLE `pesanan_split_peserta` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `pesanan_id` bigint(20) UNSIGNED NOT NULL,
  `nama_peserta` varchar(100) NOT NULL,
  `nominal_tagihan` decimal(12,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pesanan_split_peserta`
--

INSERT INTO `pesanan_split_peserta` (`id`, `pesanan_id`, `nama_peserta`, `nominal_tagihan`, `created_at`) VALUES
(1, 2, 'jura', 0.00, '2026-12-17 04:18:26'),
(2, 2, 'yura', 0.00, '2026-12-17 04:18:26'),
(3, 3, 'jura', 0.00, '2026-12-17 04:30:06'),
(4, 3, 'oppp', 0.00, '2026-12-17 04:30:06'),
(5, 4, 'jura', 21000.00, '2026-12-17 04:54:00'),
(6, 4, 'oppp', 21000.00, '2026-12-17 04:54:00'),
(7, 5, 'jura', 0.00, '2026-12-17 04:55:57'),
(8, 5, 'oppp', 0.00, '2026-12-17 04:55:57'),
(9, 6, 'rizi', 0.00, '2026-12-17 06:16:04'),
(10, 6, 'azam', 0.00, '2026-12-17 06:16:04'),
(11, 7, 'jura', 20000.00, '2026-12-17 06:21:01'),
(12, 7, 'oppp', 20000.00, '2026-12-17 06:21:01');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','dapur','owner','pelanggan') NOT NULL DEFAULT 'pelanggan',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `nama`, `email`, `password`, `role`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'kopikita@gmail.com', '$2y$10$OZ3tiJXwZIk.cdHKuyadTO2M3PzQGzsb9HBoWx95R4CR9ois7oZI2', 'pelanggan', '2026-12-17 02:14:06', '2026-12-17 02:14:06');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `detail_pesanan`
--
ALTER TABLE `detail_pesanan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_detail_pesanan` (`pesanan_id`),
  ADD KEY `idx_detail_menu` (`menu_id`);

--
-- Indexes for table `meja`
--
ALTER TABLE `meja`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nomor_meja` (`nomor_meja`),
  ADD KEY `idx_meja_area_status` (`area`,`status`);

--
-- Indexes for table `menu`
--
ALTER TABLE `menu`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_menu_kategori` (`kategori`),
  ADD KEY `idx_menu_status` (`status`),
  ADD KEY `idx_menu_nama` (`nama_menu`);

--
-- Indexes for table `pesanan`
--
ALTER TABLE `pesanan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_pesanan` (`kode_pesanan`),
  ADD KEY `idx_pesanan_user` (`user_id`),
  ADD KEY `idx_pesanan_meja` (`meja_id`),
  ADD KEY `idx_pesanan_status` (`status`);

--
-- Indexes for table `pesanan_split_menu`
--
ALTER TABLE `pesanan_split_menu`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_split_menu_detail` (`detail_pesanan_id`),
  ADD KEY `idx_split_menu_peserta` (`peserta_id`);

--
-- Indexes for table `pesanan_split_peserta`
--
ALTER TABLE `pesanan_split_peserta`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_split_peserta_pesanan` (`pesanan_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_users_role` (`role`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `detail_pesanan`
--
ALTER TABLE `detail_pesanan`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `meja`
--
ALTER TABLE `meja`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `menu`
--
ALTER TABLE `menu`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `pesanan`
--
ALTER TABLE `pesanan`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `pesanan_split_menu`
--
ALTER TABLE `pesanan_split_menu`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `pesanan_split_peserta`
--
ALTER TABLE `pesanan_split_peserta`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `detail_pesanan`
--
ALTER TABLE `detail_pesanan`
  ADD CONSTRAINT `fk_detail_menu` FOREIGN KEY (`menu_id`) REFERENCES `menu` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_detail_pesanan` FOREIGN KEY (`pesanan_id`) REFERENCES `pesanan` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pesanan`
--
ALTER TABLE `pesanan`
  ADD CONSTRAINT `fk_pesanan_meja` FOREIGN KEY (`meja_id`) REFERENCES `meja` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `pesanan_split_menu`
--
ALTER TABLE `pesanan_split_menu`
  ADD CONSTRAINT `fk_split_menu_detail` FOREIGN KEY (`detail_pesanan_id`) REFERENCES `detail_pesanan` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_split_menu_peserta` FOREIGN KEY (`peserta_id`) REFERENCES `pesanan_split_peserta` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pesanan_split_peserta`
--
ALTER TABLE `pesanan_split_peserta`
  ADD CONSTRAINT `fk_split_peserta_pesanan` FOREIGN KEY (`pesanan_id`) REFERENCES `pesanan` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
