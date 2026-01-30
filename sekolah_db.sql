-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 30, 2026 at 08:06 AM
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
-- Database: `sekolah_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `hafalan`
--

CREATE TABLE `hafalan` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `kelas` varchar(10) DEFAULT NULL,
  `jumlah_hafalan` varchar(50) DEFAULT NULL,
  `seluruh_hafalan` text DEFAULT NULL,
  `hafalan_saat_ini` text DEFAULT NULL,
  `tanggal` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hafalan`
--

INSERT INTO `hafalan` (`id`, `nama`, `kelas`, `jumlah_hafalan`, `seluruh_hafalan`, `hafalan_saat_ini`, `tanggal`) VALUES
(16, 'nafi', '7', NULL, '2 juz', 'QS.al-baqarah ayat  253-270', '2025-09-08 01:10:18'),
(17, 'althof', '11', NULL, '7 juz', 'QS. ali imran 92-105', '2025-09-08 01:13:03'),
(18, 'fikri', '11', NULL, '5 juz', 'QS.al-baqarah ayat  230-250', '2025-09-08 01:14:15'),
(19, 'hanafiz', '10', NULL, '10 juz', 'QS.al-baqarah ayat  111-135', '2025-09-08 01:15:50'),
(20, 'bani', '7', NULL, 'nazdhiro/binadzhor', 'surat surat pendek', '2025-09-08 01:16:53'),
(21, 'bilal', '11', NULL, '30 juz', 'selesai', '2025-09-08 01:17:34'),
(22, 'fahrawi', '11', NULL, '30 juz', 'selesai', '2025-09-08 01:18:02'),
(23, 'haiqal', '12', NULL, '25 juz', 'QS.  Al Ahqaf ayat 1-25', '2025-09-08 01:20:25'),
(25, 'hazim', '10', NULL, '5 juz', 'yusuf 12-24', '2025-09-08 03:52:08'),
(26, 'fikri', '11', NULL, '7 juz', 'Q.S   al an\'am 52-111', '2025-09-08 07:49:09'),
(27, 'fahrawi', '11', NULL, '30 juz', 'selesai', '2025-09-08 07:55:55');

-- --------------------------------------------------------

--
-- Table structure for table `nilai`
--

CREATE TABLE `nilai` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `kelas` varchar(20) NOT NULL,
  `mapel` varchar(50) NOT NULL,
  `nilai` int(11) NOT NULL,
  `tanggal_input` date DEFAULT curdate()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `nilai`
--

INSERT INTO `nilai` (`id`, `nama`, `kelas`, `mapel`, `nilai`, `tanggal_input`) VALUES
(2, 'rahadian fauzi', '11', 'diniyah', 95, '2025-09-08'),
(3, 'nafi', '7', 'diniyah', 97, '2025-09-08');

-- --------------------------------------------------------

--
-- Table structure for table `tabungan`
--

CREATE TABLE `tabungan` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `kelas` varchar(10) NOT NULL,
  `jenis` enum('setor','jajan') NOT NULL,
  `jumlah` int(11) NOT NULL,
  `keterangan` varchar(255) DEFAULT NULL,
  `saldo` int(11) DEFAULT NULL,
  `tanggal` date NOT NULL DEFAULT curdate()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tabungan`
--

INSERT INTO `tabungan` (`id`, `nama`, `kelas`, `jenis`, `jumlah`, `keterangan`, `saldo`, `tanggal`) VALUES
(2, 'bilal', '11', 'setor', 300, 'uang jajan ', NULL, '2025-09-08'),
(4, 'rahadian fauzi', '12', 'setor', 500, 'uang jajan ', NULL, '2025-09-08'),
(5, 'fikri', '11', 'setor', 450, 'uang jajan ', NULL, '2025-09-08'),
(6, 'naafi', '7', 'setor', 650, 'uang jajan ', NULL, '2025-09-08'),
(7, 'althof', '11', 'setor', 700, 'uang jajan ', NULL, '2025-09-08'),
(8, 'hafidz', '12', 'setor', 490, 'uang jajan ', NULL, '2025-09-08'),
(9, 'fahrawi', '11', 'setor', 300, 'uang jajan ', NULL, '2025-09-08'),
(10, 'hanafiz', '10', 'setor', 500, 'uang jajan ', NULL, '2025-09-08'),
(11, 'hazim', '10', 'setor', 450, 'uang jajan ', NULL, '2025-09-08');

-- --------------------------------------------------------

--
-- Table structure for table `transaksi`
--

CREATE TABLE `transaksi` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `kelas` varchar(20) NOT NULL,
  `jenis` enum('Setor','Jajan') NOT NULL,
  `jumlah` int(11) NOT NULL,
  `keterangan` varchar(255) DEFAULT NULL,
  `tanggal` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `role` enum('admin','guru','siswa') DEFAULT 'siswa',
  `it` int(11) DEFAULT 0,
  `b_inggris` int(11) DEFAULT 0,
  `diniyah` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `nama_lengkap`, `role`, `it`, `b_inggris`, `diniyah`) VALUES
(2, 'guru1', '9310f83135f238b04af729fec041cca8', 'Pak Budi', 'guru', 0, 0, 0),
(3, 'siswa1', '3afa0d81296a4f17d477ec823261b1ec', 'Ani', 'siswa', 0, 0, 0),
(4, 'bilal', '$2y$10$qVZYFgb4lzswOWZ9G5pvmu9n4ltLdxVm4lo3DdqNWB592XGcZ.xiy', '', '', 0, 0, 0),
(10, 'admin_baru', '$2y$10$SHpBr9CoasbR1aJeG2j9MeuN1ELKdydll90ATc7XUL6Ej0OGxGbMS', 'Administrator Baru', 'admin', 0, 0, 0),
(11, 'admin', '', '', 'admin', 0, 0, 0),
(12, 'hanafiz', '$2y$10$1Y4mpW39lkd3df/S4h77pujXaAuFRuxeDG3GCBaVPk.S5Gs90NiEG', '', 'admin', 0, 0, 0),
(14, 'unknown', '$2y$10$c3oGqhoJGiPUnYfvQBE5weZl0oQaevtOevYvXUY5aF6zDXobQC9/i', '', '', 0, 0, 0),
(15, 'user', '$2y$10$Xv8z2g3ZIGNqizUTzU5aNeaz10CZDz8muBrixZdWA/lreNTTGEjUq', '', '', 0, 0, 0),
(16, 'ini saya', '$2y$10$lavM7GLroHRgERrghCg3o.LVuRXO2MdsNzN.7r9vkIA4qphhBdaBq', '', '', 0, 0, 0),
(17, 'alvian', '$2y$10$88hUDFO/xj24NywlK5tVB.bu6NqD1pIUa70sf18ps0lxKsorcOKbC', '', '', 0, 0, 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `hafalan`
--
ALTER TABLE `hafalan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `nilai`
--
ALTER TABLE `nilai`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tabungan`
--
ALTER TABLE `tabungan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `hafalan`
--
ALTER TABLE `hafalan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `nilai`
--
ALTER TABLE `nilai`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tabungan`
--
ALTER TABLE `tabungan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
