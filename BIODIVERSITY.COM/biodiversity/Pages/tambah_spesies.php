<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tambah Spesies</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="../css/species.css">
</head>

<body>
    <div class="header">
        <img src="../images/4-removebg-preview (1).png" alt="Logo" class="logo">
        <h1>Biodiversity Pedia</h1>
    </div>
    <div class="container">
        <main>
            <h2>Tambah Spesies Baru</h2>
            <form action="proses_tambah_spesies.php" method="post">
                <label for="kingdom">Kingdom:</label>
                <select id="kingdom" name="kingdom" required>
                    <?php
                    // Include your database connection file
                    include '../includes/koneksi.php';

                    $query_kingdom = "SELECT * FROM KINGDOM";
                    $result_kingdom = mysqli_query($koneksi, $query_kingdom);

                    while ($row = mysqli_fetch_assoc($result_kingdom)) {
                        echo "<option value='" . $row['ID_Kingdom'] . "'>" . $row['Kingdom_nama'] . "</option>";
                    }
                    ?>
                </select>

                <!-- Tambahkan dropdown untuk filum, kelas, ordo, famili, genus -->
                <label for="filum">Filum:</label>
                <select id="filum" name="filum" required>
    <?php
    // Query untuk mendapatkan daftar filum
    $query_filum = "SELECT * FROM FILUM";
    $result_filum = mysqli_query($koneksi, $query_filum);

    // Iterasi dan menampilkan setiap filum sebagai opsi
    while ($row = mysqli_fetch_assoc($result_filum)) {
        echo "<option value='" . $row['ID_Filum'] . "'>" . $row['Filum_nama'] . "</option>";
    }
    ?>
</select>

<label for="kelas">Kelas:</label>
<select id="kelas" name="kelas" required>
    <?php
    // Query untuk mendapatkan daftar kelas
    $query_kelas = "SELECT * FROM KELAS";
    $result_kelas = mysqli_query($koneksi, $query_kelas);

    // Iterasi dan menampilkan setiap kelas sebagai opsi
    while ($row = mysqli_fetch_assoc($result_kelas)) {
        echo "<option value='" . $row['ID_Kelas'] . "'>" . $row['Kelas_nama'] . "</option>";
    }
    ?>
</select>

<!-- Dropdown untuk Ordo -->
<label for="ordo">Ordo:</label>
<select id="ordo" name="ordo" required>
    <?php
    // Query untuk mendapatkan daftar ordo
    $query_ordo = "SELECT * FROM ORDO";
    $result_ordo = mysqli_query($koneksi, $query_ordo);

    // Iterasi dan menampilkan setiap ordo sebagai opsi
    while ($row = mysqli_fetch_assoc($result_ordo)) {
        echo "<option value='" . $row['ID_Ordo'] . "'>" . $row['Ordo_nama'] . "</option>";
    }
    ?>
</select>

<!-- Dropdown untuk Famili -->
<label for="famili">Famili:</label>
<select id="famili" name="famili" required>
    <?php
    // Query untuk mendapatkan daftar famili
    $query_famili = "SELECT * FROM FAMILI";
    $result_famili = mysqli_query($koneksi, $query_famili);

    // Iterasi dan menampilkan setiap famili sebagai opsi
    while ($row = mysqli_fetch_assoc($result_famili)) {
        echo "<option value='" . $row['ID_Famili'] . "'>" . $row['Famili_nama'] . "</option>";
    }
    ?>
</select>

<label for="genus">Genus:</label>
<select id="genus" name="genus" required>
    <?php
    // Query untuk mendapatkan daftar genus
    $query_genus = "SELECT * FROM GENUS";
    $result_genus = mysqli_query($koneksi, $query_genus);

    // Iterasi dan menampilkan setiap genus sebagai opsi
    while ($row = mysqli_fetch_assoc($result_genus)) {
        echo "<option value='" . $row['ID_Genus'] . "'>" . $row['Genus_nama'] . "</option>";
    }
    ?>
</select>

                <label for="nama_spesies">Nama Spesies:</label>
                <input type="text" id="nama_spesies" name="nama_spesies" required>

                <label for="nama_umum">Nama Umum:</label>
                <input type="text" id="nama_umum" name="nama_umum">

                <label for="deskripsi">Deskripsi:</label>
                <textarea id="deskripsi" name="deskripsi"></textarea>

                <label for="kode_status">Kode Status:</label>
                <input type="text" id="kode_status" name="kode_status" required>

                <label for="jenis_makanan">Jenis Makanan (untuk Animalia):</label>
                <input type="text" id="jenis_makanan" name="jenis_makanan">

                <label for="sifat">Sifat (untuk Plantae):</label>
                <input type="text" id="sifat" name="sifat">

                <label for="wilayah">Wilayah:</label>
                <input type="text" id="wilayah" name="wilayah" required>

                <label for="ancaman">Ancaman:</label>
                <textarea id="ancaman" name="ancaman"></textarea>

                <label for="alamat_konservasi">Alamat Konservasi:</label>
                <input type="text" id="alamat_konservasi" name="alamat_konservasi">

                <label for="nama_konservasi">Nama Konservasi:</label>
                <input type="text" id="nama_konservasi" name="nama_konservasi">

                <label for="ekosistem">Ekosistem:</label>
                <input type="text" id="ekosistem" name="ekosistem" required>

                <button type="submit">Tambah Spesies</button>
            </form>
        </main>
    </div>
</body>

</html>

<style>
    .header {
        text-align: center;
        margin-bottom: 20px;
    }

    .container {
        width: 80%;
        margin: 0 auto;
    }

    form {
        display: flex;
        flex-direction: column;
    }

    label, input, textarea, select, button {
        margin-bottom: 10px;
    }

    input, textarea, select {
        padding: 10px;
        border: 1px solid #ccc;
        border-radius: 4px;
    }

    button {
        padding: 10px 20px;
        background-color: #4CAF50;
        color: white;
        border: none;
        border-radius: 4px;
        cursor: pointer;
    }

    button:hover {
        background-color: #45a049;
    }
</style>
