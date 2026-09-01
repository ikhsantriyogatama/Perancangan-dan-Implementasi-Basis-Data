-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 07, 2024 at 06:38 AM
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
-- Database: `biodiversity`
--

-- --------------------------------------------------------

--
-- Table structure for table `animalia`
--

CREATE TABLE `animalia` (
  `ID_Spesies` int(11) NOT NULL,
  `Jenis_makanan` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `animalia`
--

INSERT INTO `animalia` (`ID_Spesies`, `Jenis_makanan`) VALUES
(1, 'Karnivora'),
(2, 'Herbivora'),
(2, 'Insektivora'),
(3, 'Omnivora');

-- --------------------------------------------------------

--
-- Table structure for table `ekosistem`
--

CREATE TABLE `ekosistem` (
  `ID_Ekosistem` int(11) NOT NULL,
  `Ekosistem` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ekosistem`
--

INSERT INTO `ekosistem` (`ID_Ekosistem`, `Ekosistem`) VALUES
(1, 'Hutan hujan tropis'),
(2, 'Hutan hujan subtropis'),
(3, 'Padang rumput'),
(4, 'Ekosistem air tawar'),
(5, 'Lahan basah'),
(6, 'Ekosistem terrestrial');

-- --------------------------------------------------------

--
-- Table structure for table `ekosistem_habitat`
--

CREATE TABLE `ekosistem_habitat` (
  `ID_Ekosistem` int(11) NOT NULL,
  `ID_Habitat` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ekosistem_habitat`
--

INSERT INTO `ekosistem_habitat` (`ID_Ekosistem`, `ID_Habitat`) VALUES
(1, 2),
(1, 4),
(1, 13),
(2, 1),
(2, 3),
(3, 5),
(4, 6),
(4, 7),
(4, 8),
(5, 9),
(5, 11),
(6, 10),
(6, 14);

-- --------------------------------------------------------

--
-- Table structure for table `famili`
--

CREATE TABLE `famili` (
  `ID_Famili` int(11) NOT NULL,
  `Famili_nama` varchar(100) DEFAULT NULL,
  `ID_Ordo` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `famili`
--

INSERT INTO `famili` (`ID_Famili`, `Famili_nama`, `ID_Ordo`) VALUES
(1, 'Accipitridae', 1),
(2, 'Phasianidae', 2),
(3, 'Clariidae', 3),
(4, 'Lamiaceae', 4),
(5, 'Poaceae', 5),
(6, 'Orchidaceae', 6),
(7, 'Araceae', 7),
(8, 'Rhinocerotidae', 8),
(9, 'Cichlidae', 9),
(10, 'Polyporaceae', 10);

-- --------------------------------------------------------

--
-- Table structure for table `filum`
--

CREATE TABLE `filum` (
  `ID_Filum` int(11) NOT NULL,
  `Filum_nama` varchar(100) DEFAULT NULL,
  `ID_Kingdom` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `filum`
--

INSERT INTO `filum` (`ID_Filum`, `Filum_nama`, `ID_Kingdom`) VALUES
(1, 'Chordata', 1),
(2, 'Tracheophyta', 2),
(3, 'Basidiomycota', 3);

-- --------------------------------------------------------

--
-- Table structure for table `genus`
--

CREATE TABLE `genus` (
  `ID_Genus` int(11) NOT NULL,
  `Genus_nama` varchar(100) DEFAULT NULL,
  `ID_Famili` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `genus`
--

INSERT INTO `genus` (`ID_Genus`, `Genus_nama`, `ID_Famili`) VALUES
(1, 'Accipiter', 1),
(2, 'Pavo', 2),
(3, 'Clarias', 3),
(4, 'Tectona', 4),
(5, 'Oryza', 5),
(6, 'Phalaenopsis', 6),
(7, 'Amorphophallus', 7),
(8, 'Rhinoceros', 8),
(9, 'Oreochromis', 9),
(10, 'Cherioporus', 10);

-- --------------------------------------------------------

--
-- Table structure for table `habitat`
--

CREATE TABLE `habitat` (
  `ID_Habitat` int(11) NOT NULL,
  `Nama` varchar(100) DEFAULT NULL,
  `Deskripsi` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `habitat`
--

INSERT INTO `habitat` (`ID_Habitat`, `Nama`, `Deskripsi`) VALUES
(1, 'Hutan dataran rendah lembab subtropis', 'Juga dikenal sebagai hutan basah tropis, adalah salah satu tipe hutan yang terdapat di wilayah tropis dan subtropis.'),
(2, 'Hutan dataran rendah lembab tropis', 'Hutan dataran rendah lembab tropis adalah salah satu tipe hutan yang terdapat di wilayah tropis, curah hujan yang tinggi.'),
(3, 'Hutan pegunungan lembab subtropis', 'Juga dikenal sebagai hutan basah subtropis, merupakan salah satu tipe hutan yang terdapat di wilayah subtropis dengan kondisi iklim yang lembab dan curah hujan yang merata sepanjang tahun.'),
(4, 'Hutan pegunungan lembab tropis', 'Salah satu tipe hutan yang terdapat di wilayah tropis, diguyur hujan terus menerus, suhu udara relatif tinggi dan sinar matahari yang cukup.'),
(5, 'Hutan terbuka dengan padang rumput', 'Hutan terbuka dengan padang rumput, yang juga dikenal sebagai hutan sabana, merupakan salah satu tipe hutan yang menarik dan unik.'),
(6, 'Sungai', 'Sungai adalah aliran air di permukaan yang berbentuk memanjang dan mengalir secara terus-menerus dari hulu (sumber) menuju hilir (muara).'),
(7, 'Danau air tawar', 'Danau adalah daerah perairan yang terbentuk secara alami, berupa basin air yang sangat luas, cekungan danau ini dikelilingi oleh daratan dan dapat berisi air tawar.'),
(8, 'Waduk', 'Waduk adalah danau buatan atau danau alam yang diperbesar yang terbentuk dari pembendungan sungai dengan tujuan utama untuk menyimpan air.'),
(9, 'Rawa', 'Rawa adalah dataran bertanah basah yang selalu digenangi air secara alami, genangan ini disebabkan oleh sistem drainase yang sangat buruk dan letaknya lebih rendah dari daerah di sekelilingnya, rawa biasanya berada di sekitar sungai atau muara sungai yang cukup besar.'),
(10, 'Dataran beriklim tropis', 'Dataran beriklim tropis mengacu pada wilayah yang berada di sekitar khatulistiwa dan memiliki iklim tropis.'),
(11, 'Lahan basah dengan curah hujan tinggi dan hawa panas', 'Lahan basah adalah area yang secara periodik atau konstan tergenang air, baik air tawar maupun air asin, ekosistem ini memiliki keanekaragaman hayati yang tinggi dan berperan penting dalam menjaga keseimbangan ekologi global.'),
(12, 'Hutan tropis', 'Hutan tropis adalah ekosistem yang terdapat di wilayah tropis, dekat dengan garis khatulistiwa.'),
(13, 'Hutan hujan tropis', 'Hutan hujan tropis adalah hutan yang selalu diguyur hujan sepanjang tahun, ia tumbuh baik pada wilayah dengan curah hujan tinggi dan memiliki kelelbaban udara tinggi.'),
(14, 'Tempat lembab', 'Tempat lembab adalah area yang memiliki kelembaban tinggi dan seringkali tergenang air, lingkungan lembab ini mendukung pertumbuhan berbagai jenis tumbuhan dan organisme.'),
(15, 'Daratan', 'Daratan adalah bagian permukaan bumi yang secara tetap (permanen) tidak tertutupi oleh air laut.');

-- --------------------------------------------------------

--
-- Table structure for table `habitat_spesies`
--

CREATE TABLE `habitat_spesies` (
  `ID_Spesies` int(11) NOT NULL,
  `ID_Habitat` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `habitat_spesies`
--

INSERT INTO `habitat_spesies` (`ID_Spesies`, `ID_Habitat`) VALUES
(1, 1),
(1, 2),
(1, 3),
(1, 4),
(2, 5),
(3, 6),
(3, 7),
(3, 8),
(3, 9),
(4, 10),
(5, 11),
(6, 12),
(7, 13),
(8, 6),
(8, 9),
(8, 13),
(9, 6),
(9, 7),
(9, 8),
(9, 9),
(10, 14),
(10, 15);

-- --------------------------------------------------------

--
-- Table structure for table `kelas`
--

CREATE TABLE `kelas` (
  `ID_Kelas` int(11) NOT NULL,
  `Kelas_nama` varchar(100) DEFAULT NULL,
  `ID_Filum` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kelas`
--

INSERT INTO `kelas` (`ID_Kelas`, `Kelas_nama`, `ID_Filum`) VALUES
(1, 'Aves', 1),
(2, 'Actinopterygii', 1),
(3, 'Magnoliopsida', 2),
(4, 'Liliopsida', 2),
(5, 'Mammalia', 1),
(6, 'Osteichthyes', 1),
(7, 'Agaricomycetes', 3);

-- --------------------------------------------------------

--
-- Table structure for table `kingdom`
--

CREATE TABLE `kingdom` (
  `ID_Kingdom` int(11) NOT NULL,
  `Kingdom_nama` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kingdom`
--

INSERT INTO `kingdom` (`ID_Kingdom`, `Kingdom_nama`) VALUES
(1, 'Animalia'),
(2, 'Plantae'),
(3, 'Fungi');

-- --------------------------------------------------------

--
-- Table structure for table `konservasi`
--

CREATE TABLE `konservasi` (
  `ID_Konservasi` int(11) NOT NULL,
  `Alamat` varchar(255) DEFAULT NULL,
  `Nama` varchar(100) DEFAULT NULL,
  `ID_Wilayah` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `konservasi`
--

INSERT INTO `konservasi` (`ID_Konservasi`, `Alamat`, `Nama`, `ID_Wilayah`) VALUES
(1, 'Jl. Perintis Kemerdekaan No.51 Labuan 42264 Pandeglang Banten', 'Taman Nasional Ujung Kulon', 2),
(2, 'Tegaldlimo, Jawa Timur', 'Taman Nasional Alas Purwo', 3),
(3, 'Desa Darupono, Kecamatan Kaliwungu, Kabupaten Kendal', 'Cagar Alam Pagerwunung Darupono', 4),
(4, 'Sibolangit, Kec. Sibolangit, Kabupaten Deli Serdang, Sumatera Utara', 'Cagar Alam dan Taman Wisata Alam Sibolangit', 5),
(5, 'Desa Fatumnasi, Kecamatan Mollo Utara, Kabupaten Timor Tengah Selatan', 'Cagar Alam Gunung Mutis', 6);

-- --------------------------------------------------------

--
-- Table structure for table `ordo`
--

CREATE TABLE `ordo` (
  `ID_Ordo` int(11) NOT NULL,
  `Ordo_nama` varchar(100) DEFAULT NULL,
  `ID_Kelas` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ordo`
--

INSERT INTO `ordo` (`ID_Ordo`, `Ordo_nama`, `ID_Kelas`) VALUES
(1, 'Acipitriformes', 1),
(2, 'Galliformes', 1),
(3, 'Siluriformes', 2),
(4, 'Lamiales', 3),
(5, 'Poales', 4),
(6, 'Asparagles', 4),
(7, 'Alismatales', 4),
(8, 'Perissodactyla', 5),
(9, 'Perciformes', 6),
(10, 'Polyporales', 7);

-- --------------------------------------------------------

--
-- Table structure for table `plantae`
--

CREATE TABLE `plantae` (
  `ID_Spesies` int(11) NOT NULL,
  `Sifat` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `plantae`
--

INSERT INTO `plantae` (`ID_Spesies`, `Sifat`) VALUES
(4, 'Autotrof'),
(5, 'Autotrof'),
(6, 'Epifit'),
(7, 'Autotrof');

-- --------------------------------------------------------

--
-- Table structure for table `spesies`
--

CREATE TABLE `spesies` (
  `ID_Spesies` int(11) NOT NULL,
  `Spesies_nama` varchar(100) DEFAULT NULL,
  `Nama_umum` varchar(100) DEFAULT NULL,
  `Deskripsi` text DEFAULT NULL,
  `ID_Genus` int(11) DEFAULT NULL,
  `Kode_status` varchar(50) DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `spesies`
--

INSERT INTO `spesies` (`ID_Spesies`, `Spesies_nama`, `Nama_umum`, `Deskripsi`, `ID_Genus`, `Kode_status`, `foto`) VALUES
(1, 'Accipiter henicogrammus', 'Elang Elap Halmahera', 'Burung pemangsa dari famili Accipitridae yang merupakan endemik Maluku Utara', 1, 'NT', '\"C:\\xampp\\htdocs\\BIODIVERSITY.COM\\biodiversity\\images\\alapalaphalmahera.jpeg\"'),
(2, 'Pavo muticus', 'Merak Hijau', 'Salah satu dari tiga jenis merak, ditemukan di suku Phasianidae, bulu mereka mencapai 300 cm', 2, 'EN', NULL),
(3, 'Clarias batrachus', 'Lele Jawa', 'Sejenis ikan lele anggota suku Clariidae, kepala terlihat rata serta memiliki 4 pasang kumis', 3, 'LC', NULL),
(4, 'Tectona grandis', 'Jati', 'Termasuk ke dalam famili Lamiaceae dengan nama latin Tectona grandis Linn. f. Tanaman ini berasal dari India', 4, 'VU', '\"C:\\xampp\\htdocs\\BIODIVERSITY.COM\\biodiversity\\images\\jati.jpg\"'),
(5, 'Oryza sativa', 'Padi', 'Oryza adalah genus tanaman dalam famili rumput. Termasuk tanaman pangan utama beras', 5, 'LC', '\"C:\\xampp\\htdocs\\BIODIVERSITY.COM\\biodiversity\\images\\padi2.jpeg\"'),
(6, 'Phalaenopsis amabilis', 'Anggrek Bulan', 'Salah satu bunga nasional Indonesia. Pertama kali ditemukan oleh seorang ahli botani Belanda', 6, 'LC', '\"C:\\xampp\\htdocs\\BIODIVERSITY.COM\\biodiversity\\images\\angrrek bulan.jpeg\"'),
(7, 'Amorphophallus titanum', 'Bunga Bangkai Raksasa', 'Salah satu spesies dari genus Amorphophallus yang berukuran paling besar. Bunga bangkai ini tumbuh alami di hutan Sumatera dan menjadi tanaman endemik pulau Sumatra', 7, 'EN', '\"C:\\xampp\\htdocs\\BIODIVERSITY.COM\\biodiversity\\images\\bungbangkau.jpeg\"'),
(8, 'Rhinoceros sondaicus', 'Badak Jawa', 'Merupakan salah satu jenis satwa liar yang menjadi prioritas konservasi spesies', 8, 'CR', NULL),
(9, 'Oreochromis niloticus', 'Nila', 'Ikan air tawar cichlid asli bagian utara Afrika dan timur tengah barat daya, tetapi diperkenalkan secara luas di tempat lain.', 9, 'LC', NULL),
(10, 'Cerioporus squamosus', 'Jamur Gada', 'Jamur yang tumbuh di pohon dan batang kayu mati di Amerika Utara, Asia, Australia, dan Eropa.', 10, 'VU', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `spesies_terancam`
--

CREATE TABLE `spesies_terancam` (
  `ID_Spesies` int(11) NOT NULL,
  `Ancaman` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `spesies_terancam`
--

INSERT INTO `spesies_terancam` (`ID_Spesies`, `Ancaman`) VALUES
(1, 'Perburuan illegal'),
(2, 'Diburu bulunya oleh pemburu  dan hilangnya habitat asal akibat pembukaan lahan'),
(4, 'Deforestasi dan eksploitasi berlebihan'),
(7, 'Habitat mengalami alih fungsi lahan'),
(8, 'Perburuan Ilegal Untuk Keperluan Tanduk Badak'),
(10, 'Perubahan iklim dan kerusakan habitat');

-- --------------------------------------------------------

--
-- Table structure for table `spesies_terancam_konservasi`
--

CREATE TABLE `spesies_terancam_konservasi` (
  `ID_Spesies` int(11) NOT NULL,
  `ID_Konservasi` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `spesies_terancam_konservasi`
--

INSERT INTO `spesies_terancam_konservasi` (`ID_Spesies`, `ID_Konservasi`) VALUES
(2, 1),
(2, 2),
(4, 3),
(7, 4),
(8, 1),
(10, 5);

-- --------------------------------------------------------

--
-- Table structure for table `status`
--

CREATE TABLE `status` (
  `Kode_status` varchar(50) NOT NULL,
  `Nama_status` varchar(100) DEFAULT NULL,
  `S_Deskripsi` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `status`
--

INSERT INTO `status` (`Kode_status`, `Nama_status`, `S_Deskripsi`) VALUES
('CR', 'Kritis', 'Dalam risiko tertinggi terhadap kepunahan di alam liar dalam waktu dekat.'),
('EN', 'Terancam', 'Memiliki risiko tinggi kepunahan di alam liar.'),
('EW', 'Punah di alam liar', 'Spesies ini hanya bisa ditemukan dalam penangkaran atau di luar habitat aslinya.'),
('EX', 'Punah', 'Tidak ada lagi individu yang ditemukan hidup di alam.'),
('LC', 'Resiko rendah', 'Risiko sangat rendah; tidak memenuhi kriteria risiko yang lebih tinggi dan tidak mungkin terancam dalam waktu dekat. Takson yang luas dan berlimpah masuk dalam kategori ini.'),
('NT', 'Hampir terancam', 'Kemungkinan akan memenuhi kategori terancam punah dalam waktu dekat.'),
('VU', 'Rentan', 'Risiko punah di alam liar.');

-- --------------------------------------------------------

--
-- Table structure for table `wilayah`
--

CREATE TABLE `wilayah` (
  `ID_Wilayah` int(11) NOT NULL,
  `Wilayah` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `wilayah`
--

INSERT INTO `wilayah` (`ID_Wilayah`, `Wilayah`) VALUES
(1, 'Seluruh Indonesia'),
(2, 'Jawa Barat'),
(3, 'Jawa Timur'),
(4, 'Jawa Tengah'),
(5, 'Sumatera Utara'),
(6, 'Nusa Tenggara Timur'),
(7, 'Maluku Utara'),
(8, 'Pulau Kalimantan'),
(9, 'Pulau Sumatera'),
(10, 'Pulau Jawa'),
(11, 'Bali'),
(12, 'Pulau Sulawesi'),
(13, 'Riau');

-- --------------------------------------------------------

--
-- Table structure for table `wilayah_habitat`
--

CREATE TABLE `wilayah_habitat` (
  `ID_Wilayah` int(11) NOT NULL,
  `ID_Habitat` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `wilayah_habitat`
--

INSERT INTO `wilayah_habitat` (`ID_Wilayah`, `ID_Habitat`) VALUES
(1, 6),
(1, 7),
(1, 8),
(1, 9),
(1, 10),
(1, 11),
(1, 12),
(1, 13),
(1, 14),
(1, 15),
(7, 2),
(7, 4),
(8, 5),
(8, 13),
(9, 5),
(9, 13),
(10, 5),
(11, 5),
(12, 13),
(13, 13);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `animalia`
--
ALTER TABLE `animalia`
  ADD PRIMARY KEY (`ID_Spesies`,`Jenis_makanan`);

--
-- Indexes for table `ekosistem`
--
ALTER TABLE `ekosistem`
  ADD PRIMARY KEY (`ID_Ekosistem`);

--
-- Indexes for table `ekosistem_habitat`
--
ALTER TABLE `ekosistem_habitat`
  ADD PRIMARY KEY (`ID_Ekosistem`,`ID_Habitat`),
  ADD KEY `ID_Habitat` (`ID_Habitat`);

--
-- Indexes for table `famili`
--
ALTER TABLE `famili`
  ADD PRIMARY KEY (`ID_Famili`),
  ADD KEY `ID_Ordo` (`ID_Ordo`);

--
-- Indexes for table `filum`
--
ALTER TABLE `filum`
  ADD PRIMARY KEY (`ID_Filum`),
  ADD KEY `ID_Kingdom` (`ID_Kingdom`);

--
-- Indexes for table `genus`
--
ALTER TABLE `genus`
  ADD PRIMARY KEY (`ID_Genus`),
  ADD KEY `ID_Famili` (`ID_Famili`);

--
-- Indexes for table `habitat`
--
ALTER TABLE `habitat`
  ADD PRIMARY KEY (`ID_Habitat`);

--
-- Indexes for table `habitat_spesies`
--
ALTER TABLE `habitat_spesies`
  ADD PRIMARY KEY (`ID_Spesies`,`ID_Habitat`),
  ADD KEY `ID_Habitat` (`ID_Habitat`);

--
-- Indexes for table `kelas`
--
ALTER TABLE `kelas`
  ADD PRIMARY KEY (`ID_Kelas`),
  ADD KEY `ID_Filum` (`ID_Filum`);

--
-- Indexes for table `kingdom`
--
ALTER TABLE `kingdom`
  ADD PRIMARY KEY (`ID_Kingdom`);

--
-- Indexes for table `konservasi`
--
ALTER TABLE `konservasi`
  ADD PRIMARY KEY (`ID_Konservasi`),
  ADD KEY `ID_Wilayah` (`ID_Wilayah`);

--
-- Indexes for table `ordo`
--
ALTER TABLE `ordo`
  ADD PRIMARY KEY (`ID_Ordo`),
  ADD KEY `ID_Kelas` (`ID_Kelas`);

--
-- Indexes for table `plantae`
--
ALTER TABLE `plantae`
  ADD PRIMARY KEY (`ID_Spesies`);

--
-- Indexes for table `spesies`
--
ALTER TABLE `spesies`
  ADD PRIMARY KEY (`ID_Spesies`),
  ADD KEY `ID_Genus` (`ID_Genus`),
  ADD KEY `Kode_status` (`Kode_status`);

--
-- Indexes for table `spesies_terancam`
--
ALTER TABLE `spesies_terancam`
  ADD PRIMARY KEY (`ID_Spesies`);

--
-- Indexes for table `spesies_terancam_konservasi`
--
ALTER TABLE `spesies_terancam_konservasi`
  ADD PRIMARY KEY (`ID_Spesies`,`ID_Konservasi`),
  ADD KEY `ID_Konservasi` (`ID_Konservasi`);

--
-- Indexes for table `status`
--
ALTER TABLE `status`
  ADD PRIMARY KEY (`Kode_status`);

--
-- Indexes for table `wilayah`
--
ALTER TABLE `wilayah`
  ADD PRIMARY KEY (`ID_Wilayah`);

--
-- Indexes for table `wilayah_habitat`
--
ALTER TABLE `wilayah_habitat`
  ADD PRIMARY KEY (`ID_Wilayah`,`ID_Habitat`),
  ADD KEY `ID_Habitat` (`ID_Habitat`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `animalia`
--
ALTER TABLE `animalia`
  ADD CONSTRAINT `animalia_ibfk_1` FOREIGN KEY (`ID_Spesies`) REFERENCES `spesies` (`ID_Spesies`);

--
-- Constraints for table `ekosistem_habitat`
--
ALTER TABLE `ekosistem_habitat`
  ADD CONSTRAINT `ekosistem_habitat_ibfk_1` FOREIGN KEY (`ID_Ekosistem`) REFERENCES `ekosistem` (`ID_Ekosistem`),
  ADD CONSTRAINT `ekosistem_habitat_ibfk_2` FOREIGN KEY (`ID_Habitat`) REFERENCES `habitat` (`ID_Habitat`);

--
-- Constraints for table `famili`
--
ALTER TABLE `famili`
  ADD CONSTRAINT `famili_ibfk_1` FOREIGN KEY (`ID_Ordo`) REFERENCES `ordo` (`ID_Ordo`);

--
-- Constraints for table `filum`
--
ALTER TABLE `filum`
  ADD CONSTRAINT `filum_ibfk_1` FOREIGN KEY (`ID_Kingdom`) REFERENCES `kingdom` (`ID_Kingdom`);

--
-- Constraints for table `genus`
--
ALTER TABLE `genus`
  ADD CONSTRAINT `genus_ibfk_1` FOREIGN KEY (`ID_Famili`) REFERENCES `famili` (`ID_Famili`);

--
-- Constraints for table `habitat_spesies`
--
ALTER TABLE `habitat_spesies`
  ADD CONSTRAINT `habitat_spesies_ibfk_1` FOREIGN KEY (`ID_Spesies`) REFERENCES `spesies` (`ID_Spesies`),
  ADD CONSTRAINT `habitat_spesies_ibfk_2` FOREIGN KEY (`ID_Habitat`) REFERENCES `habitat` (`ID_Habitat`);

--
-- Constraints for table `kelas`
--
ALTER TABLE `kelas`
  ADD CONSTRAINT `kelas_ibfk_1` FOREIGN KEY (`ID_Filum`) REFERENCES `filum` (`ID_Filum`);

--
-- Constraints for table `konservasi`
--
ALTER TABLE `konservasi`
  ADD CONSTRAINT `konservasi_ibfk_1` FOREIGN KEY (`ID_Wilayah`) REFERENCES `wilayah` (`ID_Wilayah`);

--
-- Constraints for table `ordo`
--
ALTER TABLE `ordo`
  ADD CONSTRAINT `ordo_ibfk_1` FOREIGN KEY (`ID_Kelas`) REFERENCES `kelas` (`ID_Kelas`);

--
-- Constraints for table `plantae`
--
ALTER TABLE `plantae`
  ADD CONSTRAINT `plantae_ibfk_1` FOREIGN KEY (`ID_Spesies`) REFERENCES `spesies` (`ID_Spesies`);

--
-- Constraints for table `spesies`
--
ALTER TABLE `spesies`
  ADD CONSTRAINT `spesies_ibfk_1` FOREIGN KEY (`ID_Genus`) REFERENCES `genus` (`ID_Genus`),
  ADD CONSTRAINT `spesies_ibfk_2` FOREIGN KEY (`Kode_status`) REFERENCES `status` (`Kode_status`);

--
-- Constraints for table `spesies_terancam`
--
ALTER TABLE `spesies_terancam`
  ADD CONSTRAINT `spesies_terancam_ibfk_1` FOREIGN KEY (`ID_Spesies`) REFERENCES `spesies` (`ID_Spesies`);

--
-- Constraints for table `spesies_terancam_konservasi`
--
ALTER TABLE `spesies_terancam_konservasi`
  ADD CONSTRAINT `spesies_terancam_konservasi_ibfk_1` FOREIGN KEY (`ID_Spesies`) REFERENCES `spesies_terancam` (`ID_Spesies`),
  ADD CONSTRAINT `spesies_terancam_konservasi_ibfk_2` FOREIGN KEY (`ID_Konservasi`) REFERENCES `konservasi` (`ID_Konservasi`);

--
-- Constraints for table `wilayah_habitat`
--
ALTER TABLE `wilayah_habitat`
  ADD CONSTRAINT `wilayah_habitat_ibfk_1` FOREIGN KEY (`ID_Wilayah`) REFERENCES `wilayah` (`ID_Wilayah`),
  ADD CONSTRAINT `wilayah_habitat_ibfk_2` FOREIGN KEY (`ID_Habitat`) REFERENCES `habitat` (`ID_Habitat`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
