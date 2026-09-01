<?php
$servername = "localhost";  // Nama server database Anda
$username = "root";  // Nama pengguna database Anda
$password = "";  // Kosongkan jika tidak ada password
$database = "biodiversity";  // Nama database Anda

// Buat koneksi
$koneksi = new mysqli($servername, $username, $password, $database);

// Periksa koneksi
if ($koneksi->connect_error) {
    die("Connection failed: " . $koneksi->connect_error);
}
?>
