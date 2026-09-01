# 🌿 Biodiversity Pedia — Ensiklopedia Keanekaragaman Hayati Berbasis Web

Aplikasi web ensiklopedia keanekaragaman hayati yang dibangun menggunakan **PHP**, **MySQL**, dan **CSS**. Proyek ini merupakan **Final Project** mata kuliah **Perancangan dan Implementasi Basis Data**.

> **Kelompok 5** — Program Studi Informatika

---

## 📌 Deskripsi Proyek

**Biodiversity Pedia** adalah sistem informasi berbasis web yang menyajikan data taksonomi dan profil spesies makhluk hidup dari tiga kingdom utama: **Animalia**, **Plantae**, dan **Fungi**. Aplikasi ini memungkinkan pengguna untuk menjelajahi, mencari, dan menambahkan data spesies secara interaktif melalui antarmuka web yang terhubung langsung ke basis data relasional.

| Item | Detail |
|------|--------|
| **Database** | `biodiversity` (MySQL) |
| **Bahasa** | PHP 7+ |
| **Server** | Apache (XAMPP / Laragon) |
| **File SQL** | `Biodiversity.sql` (DDL + Data) dan `Query.sql` (Advanced Queries) |

---

## 📊 Struktur Basis Data & Entitas

Basis data menggunakan skema relasional dengan hierarki taksonomi lengkap dan relasi many-to-many untuk habitat, ekosistem, wilayah, ancaman, dan konservasi.

### Hierarki Taksonomi

```
KINGDOM → FILUM → KELAS → ORDO → FAMILI → GENUS → SPESIES
```

### Tabel Utama

| Tabel | Deskripsi |
|-------|-----------|
| `KINGDOM` | Data kingdom (Animalia, Plantae, Fungi) |
| `FILUM` | Data filum/divisi |
| `KELAS` | Data kelas taksonomi |
| `ORDO` | Data ordo taksonomi |
| `FAMILI` | Data famili taksonomi |
| `GENUS` | Data genus taksonomi |
| `SPESIES` | Data spesies (nama ilmiah, nama umum, deskripsi, kode status konservasi) |
| `ANIMALIA` | Data khusus hewan (jenis makanan) |
| `PLANTAE` | Data khusus tumbuhan (sifat) |
| `HABITAT` | Data habitat tempat tinggal spesies |
| `WILAYAH` | Data wilayah geografis |
| `EKOSISTEM` | Data ekosistem |
| `SPESIES_TERANCAM` | Data ancaman terhadap spesies |
| `KONSERVASI` | Data lembaga/lokasi konservasi |

### Tabel Relasi (Junction Tables)

| Tabel | Relasi |
|-------|--------|
| `HABITAT_SPESIES` | Spesies ↔ Habitat |
| `WILAYAH_HABITAT` | Wilayah ↔ Habitat |
| `EKOSISTEM_HABITAT` | Ekosistem ↔ Habitat |
| `SPESIES_TERANCAM_KONSERVASI` | Spesies Terancam ↔ Konservasi |

---

## 🗂️ Struktur Folder Proyek

```
projek akhir fix/
│
├── 📄 README.md                          ← Dokumentasi proyek (file ini)
│
├── 📁 A_Kelompok 5_Laporan Final Project/
│   ├── 📄 A_Kelompok 5_Laporan_Final_Project.pdf   ← Laporan lengkap
│   ├── 📄 Biodiversity.sql                          ← DDL + Insert data (full)
│   └── 📄 Query.sql                                 ← 7 Advanced Query (VIEW)
│
└── 📁 BIODIVERSITY.COM/
    ├── 📄 biodiversity.sql               ← File SQL alternatif
    └── 📁 biodiversity/
        ├── 📄 index.php                  ← Entry point (redirect ke homepage)
        ├── 📄 search.php                 ← Fitur pencarian spesies
        ├── 📁 Pages/
        │   ├── 📄 homepage.php           ← Halaman utama
        │   ├── 📄 animalia.php           ← Daftar spesies Animalia
        │   ├── 📄 plantae.php            ← Daftar spesies Plantae
        │   ├── 📄 fungi.php              ← Daftar spesies Fungi
        │   ├── 📄 species.php            ← Detail spesies (taksonomi, habitat, dll.)
        │   ├── 📄 tambah_spesies.php     ← Form tambah spesies baru
        │   └── 📄 proses_tambah_spesies.php ← Handler proses insert spesies
        ├── 📁 css/
        │   ├── 📄 HOMEPAGE.css           ← Styling halaman utama & search
        │   ├── 📄 animalia.css           ← Styling halaman Animalia
        │   ├── 📄 plantae.css            ← Styling halaman Plantae
        │   ├── 📄 fungi.css              ← Styling halaman Fungi
        │   ├── 📄 species.css            ← Styling halaman detail spesies
        │   └── 📄 tambah_spesies.css     ← Styling form tambah spesies
        ├── 📁 images/                    ← Gambar spesies & aset visual
        └── 📁 includes/
            └── 📄 koneksi.php            ← Konfigurasi koneksi database MySQL
```

---

## ⚙️ Prasyarat (Prerequisites)

Sebelum menjalankan proyek ini, pastikan sudah terinstal:

- ✅ **XAMPP** atau **Laragon** (Apache + MySQL)
- ✅ **PHP 7.0+**
- ✅ **MySQL 5.7+** / **MariaDB 10+**
- ✅ **Web Browser** (Chrome, Firefox, Edge, dll.)

---

## 🚀 Cara Instalasi & Menjalankan Proyek

### 1️⃣ Clone / Download Repository

```bash
git clone https://github.com/ikhsantriyogatama/Perancangan-dan-Implementasi-Basis-Data.git
```

Atau download ZIP dari halaman GitHub dan ekstrak.

### 2️⃣ Pindahkan Folder ke Web Server

Salin folder `BIODIVERSITY.COM/biodiversity/` ke dalam direktori root web server:

| Server | Lokasi |
|--------|--------|
| **XAMPP** | `C:\xampp\htdocs\biodiversity\` |
| **Laragon** | `C:\laragon\www\biodiversity\` |

### 3️⃣ Buat Database

1. Buka **phpMyAdmin** di browser → `http://localhost/phpmyadmin`
2. Buat database baru bernama **`biodiversity`**
3. Klik tab **Import**
4. Pilih file `A_Kelompok 5_Laporan Final Project/Biodiversity.sql`
5. Klik **Go / Kirim** untuk mengeksekusi

> 💡 File `Biodiversity.sql` sudah mencakup pembuatan tabel (DDL) dan data awal (INSERT).

### 4️⃣ Konfigurasi Koneksi Database

Pastikan pengaturan di `biodiversity/includes/koneksi.php` sesuai dengan server lokal Anda:

```php
$servername = "localhost";
$username   = "root";       // username MySQL
$password   = "";           // password MySQL (kosongkan jika default)
$database   = "biodiversity";
```

### 5️⃣ Jalankan Aplikasi

1. Pastikan **Apache** dan **MySQL** sudah berjalan di XAMPP/Laragon
2. Buka browser dan akses:

```
http://localhost/biodiversity/
```

3. Anda akan otomatis diarahkan ke halaman **Homepage**

---

## 📖 Alur Penggunaan Aplikasi

### 🏠 Homepage
- Halaman utama menampilkan logo, judul **Biodiversity Pedia**, dan search bar
- Terdapat **3 kategori kingdom** yang bisa diklik: **Animalia**, **Plantae**, **Fungi**

### 🔍 Pencarian Spesies
- Ketik nama spesies (ilmiah) pada kolom **Search** di homepage
- Klik tombol **Search**
- Hasil pencarian akan muncul berupa daftar link spesies yang sesuai
- Klik nama spesies untuk melihat detail lengkapnya

### 📋 Daftar Spesies per Kingdom
- Klik salah satu kategori (**Animalia** / **Plantae** / **Fungi**) di homepage
- Akan ditampilkan daftar seluruh spesies yang termasuk kingdom tersebut
- Klik nama spesies untuk melihat halaman detail

### 📝 Detail Spesies
Halaman detail menampilkan informasi lengkap meliputi:

| Informasi | Keterangan |
|-----------|------------|
| **Taksonomi** | Kingdom → Filum → Kelas → Ordo → Famili → Genus → Spesies |
| **Nama Umum** | Nama lokal / umum spesies |
| **Kode Status** | Status konservasi (misal: VU, EN, CR) |
| **Wilayah** | Wilayah persebaran geografis |
| **Habitat** | Tipe habitat tempat hidup |
| **Ekosistem** | Ekosistem tempat spesies berada |
| **Ancaman** | Jenis ancaman yang dihadapi |
| **Konservasi** | Nama dan alamat lembaga konservasi terkait |
| **Info Tambahan** | Jenis makanan (Animalia) atau sifat (Plantae) |
| **Deskripsi** | Penjelasan lengkap tentang spesies |
| **Gambar** | Foto/ilustrasi spesies |

### ➕ Tambah Spesies Baru
1. Pada halaman detail spesies, klik tombol **"Tambah Spesies"**
2. Isi form dengan data: Kingdom, Filum, Kelas, Ordo, Famili, Genus, Nama Spesies, Nama Umum, Deskripsi, Kode Status, dan informasi tambahan
3. Klik **"Tambah Spesies"** untuk menyimpan ke database
4. Setelah berhasil, otomatis diarahkan ke halaman detail spesies yang baru ditambahkan

---

## 💡 Advanced Queries (Views)

File `Query.sql` berisi **7 advanced query** berupa `CREATE VIEW`, antara lain:

| No | Nama View | Fungsi |
|----|-----------|--------|
| 1 | `SpesiesChordata` | Menampilkan semua spesies dalam Phylum Chordata |
| 2 | `JumlahSpesiesKingdom` | Menghitung jumlah spesies di Kingdom Animalia dan Fungi |
| 3 | `SpesiesTingkatAncamanSedang` | Menampilkan spesies dengan tingkat ancaman sedang |
| 4 | `LokasiAncamanTinggi` | Menampilkan lokasi dengan tingkat ancaman tinggi |
| 5 | `SpesiesRentanArthropoda` | Spesies rentan dalam Phylum Arthropoda |
| 6 | `JumlahSpesiesPerClassAncaman` | Jumlah spesies per kelas berdasarkan tingkat ancaman |
| 7 | `GenusRentanKritis2024` | Genus dengan spesies rentan & kritis pada tahun 2024 |

---

## 🛠️ Teknologi yang Digunakan

| Teknologi | Kegunaan |
|-----------|----------|
| **PHP** | Backend logic & dynamic page rendering |
| **MySQL** | Relational Database Management System |
| **HTML5** | Struktur halaman web |
| **CSS3** | Styling dan layout halaman |
| **Google Fonts (Inter)** | Tipografi modern |
| **Apache (XAMPP/Laragon)** | Web server lokal |

---

## 👥 Anggota Kelompok 5

> *Silakan tambahkan nama anggota kelompok di sini*

| No | Nama | NIM |
|----|------|-----|
| 1 | | |
| 2 | | |
| 3 | | |
| 4 | | |
| 5 | | |

---

## 📄 Lisensi

Proyek ini dibuat untuk keperluan akademik mata kuliah **Perancangan dan Implementasi Basis Data**.

---

<p align="center">
  <i>🌱 "Keanekaragaman hayati adalah warisan dunia yang harus kita jaga." 🌱</i>
</p>
