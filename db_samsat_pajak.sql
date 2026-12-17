-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 17 Des 2026 pada 05.47
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_samsat_pajak`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `jenis_kendaraan`
--

CREATE TABLE `jenis_kendaraan` (
  `ID_Jenis_Kendaraan` varchar(10) NOT NULL,
  `Nama_Jenis` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `jenis_kendaraan`
--

INSERT INTO `jenis_kendaraan` (`ID_Jenis_Kendaraan`, `Nama_Jenis`) VALUES
('JK01', 'R2 (Roda Dua - Bebek/Matic)'),
('JK02', 'R4 (Roda Empat - MPV/SUV)'),
('JK03', 'R2 (Roda Dua - Sport <250cc)'),
('JK04', 'R2 (Roda Dua - Sport >=250cc)'),
('JK05', 'R2 (Roda Dua - Listrik)'),
('JK06', 'R4 (Roda Empat - Sedan)'),
('JK07', 'R4 (Roda Empat - City Car/LCGC'),
('JK08', 'R4 (Roda Empat - Pick Up)'),
('JK09', 'R4 (Roda Empat - Minibus)'),
('JK10', 'R4 (Roda Empat - Listrik)');

-- --------------------------------------------------------

--
-- Struktur dari tabel `kendaraan`
--

CREATE TABLE `kendaraan` (
  `No_Polisi` varchar(15) NOT NULL,
  `ID_Wajib_Pajak` varchar(10) NOT NULL,
  `Nama_Kendaraan` varchar(50) NOT NULL,
  `ID_Jenis_Kendaraan` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `kendaraan`
--

INSERT INTO `kendaraan` (`No_Polisi`, `ID_Wajib_Pajak`, `Nama_Kendaraan`, `ID_Jenis_Kendaraan`) VALUES
('AB 8888 MNO', 'WP008', 'Honda Brio', 'JK07'),
('AG 5555 UIO', 'WP005', 'Suzuki Satria', 'JK03'),
('B 1234 ABC', 'WP001', 'Honda Beat', 'JK01'),
('B 5678 DEF', 'WP001', 'Toyota Avanza', 'JK02'),
('B 9999 ZXC', 'WP009', 'Kawasaki Ninja', 'JK04'),
('D 2222 XYZ', 'WP002', 'Yamaha NMAX', 'JK01'),
('D 4545 GHI', 'WP002', 'Honda Civic', 'JK06'),
('F 7777 JKL', 'WP007', 'Yamaha Mio', 'JK01'),
('G 1 TA', 'WP012', 'Kawasaki Ninja 150 SS', 'JK03'),
('H 6666 PAS', 'WP006', 'Daihatsu Sigra', 'JK07'),
('L 1010 KLM', 'WP010', 'Toyota Innova', 'JK02'),
('L 3333 QWE', 'WP003', 'Honda Vario', 'JK01'),
('N 4444 RTY', 'WP004', 'Mitsubishi Xpander', 'JK02'),
('S 1986 PN', 'WP011', 'Kawasaki Ninja ZX25 RR', 'JK04');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pembayaran_denda`
--

CREATE TABLE `pembayaran_denda` (
  `ID_Pembayaran` varchar(10) NOT NULL,
  `ID_Penetapan` varchar(10) NOT NULL,
  `Tgl_Pembayaran` date NOT NULL,
  `Jumlah_Dibayar` decimal(12,0) NOT NULL,
  `Denda` decimal(12,0) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pembayaran_denda`
--

INSERT INTO `pembayaran_denda` (`ID_Pembayaran`, `ID_Penetapan`, `Tgl_Pembayaran`, `Jumlah_Dibayar`, `Denda`) VALUES
('BY001', 'ST001', '2026-01-10', 493000, 0),
('BY002', 'ST002', '2026-02-12', 1943000, 0),
('BY003', 'ST003', '2026-06-01', 0, 45000),
('BY004', 'ST004', '2026-04-05', 533000, 0),
('BY005', 'ST005', '2026-07-15', 0, 300000),
('BY006', 'ST006', '2026-05-20', 453000, 0),
('BY007', 'ST007', '2026-08-18', 0, 180000),
('BY008', 'ST008', '2026-07-02', 423000, 0),
('BY009', 'ST009', '2026-09-10', 0, 360000),
('BY010', 'ST010', '2026-09-22', 793000, 0),
('BY011', 'ST011', '2026-10-05', 2443000, 0),
('BY012', 'ST012', '2026-11-11', 2693000, 50000),
('BY013', 'ST013', '2025-01-10', 493000, 0),
('BY014', 'ST005', '2026-11-20', 500000, 300000),
('BY015', 'ST015', '2026-12-05', 0, 150000),
('BY160', 'ST017', '2026-12-16', 733000, 0),
('BY864', 'ST018', '2026-12-16', 385000, 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `penetapan_pajak`
--

CREATE TABLE `penetapan_pajak` (
  `ID_Penetapan` varchar(10) NOT NULL,
  `No_Polisi` varchar(15) NOT NULL,
  `ID_Tarif` varchar(10) NOT NULL,
  `Tgl_Penetapan` date NOT NULL,
  `Pokok_PKB` decimal(12,0) NOT NULL,
  `SWDKLLJ` decimal(12,0) NOT NULL,
  `Denda` decimal(12,0) DEFAULT 0,
  `Total_Bayar` decimal(12,0) NOT NULL,
  `Status_Pembayaran` varchar(15) NOT NULL,
  `ID_Petugas` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `penetapan_pajak`
--

INSERT INTO `penetapan_pajak` (`ID_Penetapan`, `No_Polisi`, `ID_Tarif`, `Tgl_Penetapan`, `Pokok_PKB`, `SWDKLLJ`, `Denda`, `Total_Bayar`, `Status_Pembayaran`, `ID_Petugas`) VALUES
('ST001', 'B 1234 ABC', 'TAR01', '2026-01-10', 350000, 143000, 0, 493000, 'LUNAS', 'L01'),
('ST002', 'B 5678 DEF', 'TAR02', '2026-02-12', 1800000, 143000, 0, 1943000, 'LUNAS', 'L02'),
('ST003', 'D 2222 XYZ', 'TAR01', '2025-03-01', 420000, 143000, 45000, 608000, 'MENUNGGAK', 'L01'),
('ST004', 'L 3333 QWE', 'TAR01', '2026-04-05', 390000, 143000, 0, 533000, 'LUNAS', 'L03'),
('ST005', 'N 4444 RTY', 'TAR02', '2024-01-15', 2100000, 143000, 300000, 2543000, 'MENUNGGAK', 'L02'),
('ST006', 'AG 5555 UIO', 'TAR03', '2026-05-20', 310000, 143000, 0, 453000, 'LUNAS', 'L01'),
('ST007', 'H 6666 PAS', 'TAR07', '2025-02-18', 1500000, 143000, 180000, 1823000, 'MENUNGGAK', 'L03'),
('ST008', 'F 7777 JKL', 'TAR01', '2026-07-02', 280000, 143000, 0, 423000, 'LUNAS', 'L02'),
('ST009', 'AB 8888 MNO', 'TAR07', '2024-06-10', 1700000, 143000, 360000, 2203000, 'MENUNGGAK', 'L01'),
('ST010', 'B 9999 ZXC', 'TAR04', '2026-09-22', 650000, 143000, 0, 793000, 'LUNAS', 'L03'),
('ST011', 'L 1010 KLM', 'TAR02', '2026-10-05', 2300000, 143000, 0, 2443000, 'LUNAS', 'L04'),
('ST012', 'D 4545 GHI', 'TAR06', '2026-11-11', 2500000, 143000, 50000, 2693000, 'LUNAS', 'L05'),
('ST013', 'B 1234 ABC', 'TAR01', '2025-01-10', 350000, 143000, 0, 493000, 'LUNAS', 'L06'),
('ST014', 'L 3333 QWE', 'TAR01', '2026-12-01', 390000, 143000, 0, 533000, 'BELUM BAYAR', 'L07'),
('ST015', 'N 4444 RTY', 'TAR02', '2025-01-15', 2100000, 143000, 150000, 2393000, 'MENUNGGAK', 'L08'),
('ST017', 'S 1986 PN', 'TAR04', '2026-12-16', 650000, 83000, 0, 733000, 'LUNAS', 'L01'),
('ST018', 'G 1 TA', 'TAR01', '2026-12-16', 350000, 35000, 0, 385000, 'LUNAS', 'L01');

-- --------------------------------------------------------

--
-- Struktur dari tabel `petugas_loket`
--

CREATE TABLE `petugas_loket` (
  `ID_Petugas` varchar(10) NOT NULL,
  `Nama_Petugas` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `petugas_loket`
--

INSERT INTO `petugas_loket` (`ID_Petugas`, `Nama_Petugas`) VALUES
('L01', 'Dina'),
('L02', 'Rudi'),
('L03', 'Sari'),
('L04', 'Ahmad Fauzi'),
('L05', 'Bella Saphira'),
('L06', 'Candra Wijaya'),
('L07', 'Dewi Sartika'),
('L08', 'Eko Prasetyo'),
('L09', 'Fitriani'),
('L10', 'Gilang Ramadhan');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tarif`
--

CREATE TABLE `tarif` (
  `ID_Tarif` varchar(10) NOT NULL,
  `ID_Jenis_Kendaraan` varchar(10) NOT NULL,
  `Tarif_PKB` decimal(12,0) NOT NULL,
  `Tarif_SWDKLLJ` decimal(12,0) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tarif`
--

INSERT INTO `tarif` (`ID_Tarif`, `ID_Jenis_Kendaraan`, `Tarif_PKB`, `Tarif_SWDKLLJ`) VALUES
('TAR01', 'JK01', 350000, 35000),
('TAR02', 'JK02', 1800000, 143000),
('TAR03', 'JK03', 450000, 35000),
('TAR04', 'JK04', 650000, 83000),
('TAR05', 'JK05', 150000, 35000),
('TAR06', 'JK06', 2500000, 143000),
('TAR07', 'JK07', 1500000, 143000),
('TAR08', 'JK08', 1600000, 163000),
('TAR09', 'JK09', 2200000, 143000),
('TAR10', 'JK10', 500000, 143000);

-- --------------------------------------------------------

--
-- Struktur dari tabel `wajib_pajak`
--

CREATE TABLE `wajib_pajak` (
  `ID_Wajib_Pajak` varchar(10) NOT NULL,
  `Nama_Wajib_Pajak` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `wajib_pajak`
--

INSERT INTO `wajib_pajak` (`ID_Wajib_Pajak`, `Nama_Wajib_Pajak`) VALUES
('WP001', 'Andi Pratama'),
('WP002', 'Budi Santoso'),
('WP003', 'Citra Lestari'),
('WP004', 'Dedi Kurniawan'),
('WP005', 'Eka Wulandari'),
('WP006', 'Fajar Nugroho'),
('WP007', 'Gita Anjani'),
('WP008', 'Hendra Saputra'),
('WP009', 'Indah Permata'),
('WP010', 'Joko Widodo'),
('WP011', 'Mohammad Rafi Baihaqi'),
('WP012', 'Annisa Anggita Jati');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `jenis_kendaraan`
--
ALTER TABLE `jenis_kendaraan`
  ADD PRIMARY KEY (`ID_Jenis_Kendaraan`);

--
-- Indeks untuk tabel `kendaraan`
--
ALTER TABLE `kendaraan`
  ADD PRIMARY KEY (`No_Polisi`),
  ADD KEY `fk_kendaraan_wp` (`ID_Wajib_Pajak`),
  ADD KEY `fk_kendaraan_jenis` (`ID_Jenis_Kendaraan`);

--
-- Indeks untuk tabel `pembayaran_denda`
--
ALTER TABLE `pembayaran_denda`
  ADD PRIMARY KEY (`ID_Pembayaran`),
  ADD KEY `fk_pembayaran_penetapan` (`ID_Penetapan`);

--
-- Indeks untuk tabel `penetapan_pajak`
--
ALTER TABLE `penetapan_pajak`
  ADD PRIMARY KEY (`ID_Penetapan`),
  ADD KEY `fk_penetapan_nopol` (`No_Polisi`),
  ADD KEY `fk_penetapan_tarif` (`ID_Tarif`),
  ADD KEY `fk_penetapan_petugas` (`ID_Petugas`);

--
-- Indeks untuk tabel `petugas_loket`
--
ALTER TABLE `petugas_loket`
  ADD PRIMARY KEY (`ID_Petugas`);

--
-- Indeks untuk tabel `tarif`
--
ALTER TABLE `tarif`
  ADD PRIMARY KEY (`ID_Tarif`),
  ADD KEY `fk_tarif_jenis` (`ID_Jenis_Kendaraan`);

--
-- Indeks untuk tabel `wajib_pajak`
--
ALTER TABLE `wajib_pajak`
  ADD PRIMARY KEY (`ID_Wajib_Pajak`);

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `kendaraan`
--
ALTER TABLE `kendaraan`
  ADD CONSTRAINT `fk_kendaraan_jenis` FOREIGN KEY (`ID_Jenis_Kendaraan`) REFERENCES `jenis_kendaraan` (`ID_Jenis_Kendaraan`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_kendaraan_wp` FOREIGN KEY (`ID_Wajib_Pajak`) REFERENCES `wajib_pajak` (`ID_Wajib_Pajak`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `pembayaran_denda`
--
ALTER TABLE `pembayaran_denda`
  ADD CONSTRAINT `fk_pembayaran_penetapan` FOREIGN KEY (`ID_Penetapan`) REFERENCES `penetapan_pajak` (`ID_Penetapan`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `penetapan_pajak`
--
ALTER TABLE `penetapan_pajak`
  ADD CONSTRAINT `fk_penetapan_nopol` FOREIGN KEY (`No_Polisi`) REFERENCES `kendaraan` (`No_Polisi`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_penetapan_petugas` FOREIGN KEY (`ID_Petugas`) REFERENCES `petugas_loket` (`ID_Petugas`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_penetapan_tarif` FOREIGN KEY (`ID_Tarif`) REFERENCES `tarif` (`ID_Tarif`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tarif`
--
ALTER TABLE `tarif`
  ADD CONSTRAINT `fk_tarif_jenis` FOREIGN KEY (`ID_Jenis_Kendaraan`) REFERENCES `jenis_kendaraan` (`ID_Jenis_Kendaraan`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
