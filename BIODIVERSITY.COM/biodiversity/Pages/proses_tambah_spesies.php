<?php
include '../includes/koneksi.php';

// Ambil data dari form
$kingdom = $_POST['kingdom'];
$filum = $_POST['filum'];
$kelas = $_POST['kelas'];
$ordo = $_POST['ordo'];
$famili = $_POST['famili'];
$genus = $_POST['genus'];
$nama_spesies = $_POST['nama_spesies'];
$nama_umum = $_POST['nama_umum'];
$deskripsi = $_POST['deskripsi'];
$kode_status = $_POST['kode_status'];
$jenis_makanan = $_POST['jenis_makanan'];
$sifat = $_POST['sifat'];
$wilayah = $_POST['wilayah'];
$ancaman = $_POST['ancaman'];
$alamat_konservasi = $_POST['alamat_konservasi'];
$nama_konservasi = $_POST['nama_konservasi'];
$ekosistem = $_POST['ekosistem'];

// Query untuk memasukkan data ke tabel SPESIES
$query = "INSERT INTO SPESIES (ID_Genus, Spesies_nama, Nama_umum, Deskripsi, kode_status) VALUES ('$genus', '$nama_spesies', '$nama_umum', '$deskripsi', '$kode_status')";
$result = mysqli_query($koneksi, $query);

if ($result) {
    $id_spesies = mysqli_insert_id($koneksi);

    // Masukkan data tambahan ke tabel yang sesuai jika ada
    if (!empty($jenis_makanan)) {
        $query_animalia = "INSERT INTO ANIMALIA (ID_Spesies, Jenis_makanan) VALUES ('$id_spesies', '$jenis_makanan')";
        mysqli_query($koneksi, $query_animalia);
    }

    if (!empty($sifat)) {
        $query_plantae = "INSERT INTO PLANTAE (ID_Spesies, Sifat) VALUES ('$id_spesies', '$sifat')";
        mysqli_query($koneksi, $query_plantae);
    }

    // Redirect ke halaman detail spesies
    header("Location: species.php?id=$id_spesies");
    exit;
} else {
    echo "Error: " . mysqli_error($koneksi);
}

mysqli_close($koneksi);
?>
