<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Spesies</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="../css/species.css">
</head>

<body>
    <div class="header">
        <img src="../images/4-removebg-preview (1).png" alt="Logo" class="logo">
        <h1>Biodiversity Pedia</h1>
    </div>
    <div class="container">
        <!-- Tambahkan Tombol Tambah Spesies di Sini -->
        <div class="add-species">
            <a href="tambah_spesies.php" class="btn-tambah">Tambah Spesies</a>
        </div>

        <main>
            <?php
            // Include your database connection file
            include '../includes/koneksi.php';

            // Get the species ID from the URL
            $id_spesies = isset($_GET['id']) ? intval($_GET['id']) : 0;

            $query = "SELECT 
            SPESIES.Spesies_nama,
            SPESIES.Nama_umum,
            SPESIES.Deskripsi,
            SPESIES.kode_status,
            ANIMALIA.Jenis_makanan AS Jenis_Makanan,
            PLANTAE.Sifat AS Sifat,
            WILAYAH.Wilayah AS Wilayah,
            HABITAT.Nama AS Habitat,
            SPESIES_TERANCAM.Ancaman AS Ancaman,
            KONSERVASI.Alamat AS Alamat_Konservasi,
            KONSERVASI.Nama AS Nama_Konservasi,
            EKOSISTEM.Ekosistem AS Ekosistem,
            GENUS.Genus_nama,
            FAMILI.Famili_nama,
            ORDO.Ordo_nama,
            KELAS.Kelas_nama,
            FILUM.Filum_nama,
            KINGDOM.Kingdom_nama
          FROM 
            SPESIES
          LEFT JOIN 
            ANIMALIA ON SPESIES.ID_Spesies = ANIMALIA.ID_Spesies
          LEFT JOIN 
            PLANTAE ON SPESIES.ID_Spesies = PLANTAE.ID_Spesies
          LEFT JOIN 
            HABITAT_SPESIES ON SPESIES.ID_Spesies = HABITAT_SPESIES.ID_Spesies
          LEFT JOIN 
            HABITAT ON HABITAT_SPESIES.ID_Habitat = HABITAT.ID_Habitat
          LEFT JOIN 
            WILAYAH_HABITAT ON HABITAT.ID_Habitat = WILAYAH_HABITAT.ID_Habitat
          LEFT JOIN 
            WILAYAH ON WILAYAH_HABITAT.ID_Wilayah = WILAYAH.ID_Wilayah
          LEFT JOIN 
            SPESIES_TERANCAM ON SPESIES.ID_Spesies = SPESIES_TERANCAM.ID_Spesies
          LEFT JOIN 
            SPESIES_TERANCAM_KONSERVASI ON SPESIES_TERANCAM.ID_Spesies = SPESIES_TERANCAM_KONSERVASI.ID_Spesies
          LEFT JOIN 
            KONSERVASI ON SPESIES_TERANCAM_KONSERVASI.ID_Konservasi = KONSERVASI.ID_Konservasi
          LEFT JOIN 
            EKOSISTEM_HABITAT ON HABITAT.ID_Habitat = EKOSISTEM_HABITAT.ID_Habitat
          LEFT JOIN 
            EKOSISTEM ON EKOSISTEM_HABITAT.ID_Ekosistem = EKOSISTEM.ID_Ekosistem
          LEFT JOIN 
            GENUS ON SPESIES.ID_Genus = GENUS.ID_Genus
          LEFT JOIN 
            FAMILI ON GENUS.ID_Famili = FAMILI.ID_Famili
          LEFT JOIN 
            ORDO ON FAMILI.ID_Ordo = ORDO.ID_Ordo
          LEFT JOIN 
            KELAS ON ORDO.ID_Kelas = KELAS.ID_Kelas
          LEFT JOIN 
            FILUM ON KELAS.ID_Filum = FILUM.ID_Filum
          LEFT JOIN 
            KINGDOM ON FILUM.ID_Kingdom = KINGDOM.ID_Kingdom
          WHERE 
            SPESIES.ID_Spesies = ?;
        ";
$stmt = $koneksi->prepare($query);
$stmt->bind_param("i", $id_spesies);
$stmt->execute();
$result = $stmt->get_result();

// Check if a result is returned
if ($row = mysqli_fetch_assoc($result)) {
    echo "<h2>" . $row['Spesies_nama'] . "</h2>";
    echo "<p style='font-size: 40px; font-family: Inter;'>" . ($row['Nama_umum'] ?? 'Not specified') . "</p>"; // Nama umum dengan ukuran 50% dari nama spesies
    echo "<div class='content'>";
    echo "<div class='column'>";
    echo "<div class='box'>";
    echo "<h3>Taxonomy</h3>";
    echo "<div class='taxonomy'>";
    echo "<p><strong>Kingdom:</strong> " . $row['Kingdom_nama'] . "</p>";
    echo "<p><strong>Phylum:</strong> " . $row['Filum_nama'] . "</p>";
    echo "<p><strong>Class:</strong> " . $row['Kelas_nama'] . "</p>";
    echo "<p><strong>Order:</strong> " . $row['Ordo_nama'] . "</p>";
    echo "<p><strong>Family:</strong> " . $row['Famili_nama'] . "</p>";
    echo "<p><strong>Genus:</strong> " . $row['Genus_nama'] . "</p>";
    echo "<p><strong>Nama Umum:</strong> " . ($row['Nama_umum'] ?? 'Not specified') . "</p>";
    
    echo "<h3>Wilayah</h3>";
    echo "<p>" . ($row['Wilayah'] ?? 'Not specified') . "</p>";

    echo "<h3>Kode Status</h3>";
    echo "<p>" . ($row['kode_status'] ?? 'Not specified') . "</p>";

    echo "<h3>Habitat</h3>";
    echo "<p>" . ($row['Habitat'] ?? 'Not specified') . "</p>";

    echo "<h3>Ekosistem</h3>";
    echo "<p>" . ($row['Ekosistem'] ?? 'Not specified') . "</p>";

    echo "<h3>Ancaman</h3>";
    echo "<p>" . ($row['Ancaman'] ?? 'Not specified') . "</p>";

    echo "<h3>Konservasi</h3>";
    echo "<p>" . ($row['Alamat_Konservasi'] ?? 'Not specified') . ", " . ($row['Nama_Konservasi'] ?? 'Not specified') . "</p>";

    echo "<h3>Additional Information</h3>";
    if (!empty($row['Sifat'])) {
        echo "<p><strong>Sifat:</strong> " . $row['Sifat'] . "</p>";
    }
    if (!empty($row['Jenis_Makanan'])) {
        echo "<p><strong>Jenis Makanan:</strong> " . $row['Jenis_Makanan'] . "</p>";
    }

    echo "</div>";
    echo "<div class='description'>";
    echo "<h3>Description</h3>";
    echo "<p>" . ($row['Deskripsi'] ?? 'Not specified') . "</p>";
    echo "</div>";
    echo "</div>";
    echo "</div>";
    echo "<div class='column'>";
    echo "<div class='box'>";
    $nama_spesies = strtolower(str_replace(' ', '_', $row['Spesies_nama']));
    $path_gambar = '../images/' . $nama_spesies . '.jpg';
    echo "<img src='" . $path_gambar . "' alt='" . $row['Spesies_nama'] . "'>";
    echo "</div>";
    echo "</div>";
    echo "</div>";
} else {
    echo "<p>No species found.</p>";
}


$koneksi->close();
?>
        </main>
    </div>
</body>

</html>
<style>
    .add-species {
        text-align: center;
        margin-bottom: 20px;
    }

    .btn-tambah {
        background-color: #4CAF50;
        color: white;
        padding: 10px 20px;
        text-align: center;
        text-decoration: none;
        display: inline-block;
        font-size: 16px;
        margin: 4px 2px;
        cursor: pointer;
        border-radius: 12px;
    }
</style>