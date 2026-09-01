<?php
// Database connection
include 'includes/koneksi.php';

// Inisialisasi variabel
$result = null;
$result_message = "";

// Cek apakah form pencarian telah disubmit
if (isset($_POST['search'])) {
    $search_term = $_POST['search'];
    // Gunakan prepared statement untuk keamanan
    $sql = "SELECT s.ID_Spesies, s.Spesies_nama
            FROM SPESIES s
            JOIN GENUS g ON s.ID_Genus = g.ID_Genus
            JOIN FAMILI f ON g.ID_Famili = f.ID_Famili
            JOIN ORDO o ON f.ID_Ordo = o.ID_Ordo
            JOIN KELAS kl ON o.ID_Kelas = kl.ID_Kelas
            JOIN FILUM fl ON kl.ID_Filum = fl.ID_Filum
            JOIN KINGDOM k ON fl.ID_Kingdom = k.ID_Kingdom
            WHERE Spesies_nama LIKE ?";
    
    $stmt = $koneksi->prepare($sql);
    $search_param = '%' . $search_term . '%';
    $stmt->bind_param("s", $search_param);
    $stmt->execute();
    $result = $stmt->get_result();

    if ($result->num_rows > 0) {
        $result_message = "Hasil pencarian:";
    } else {
        $result_message = "Tidak ditemukan hasil untuk pencarian '" . htmlspecialchars($search_term) . "'";
    }
}
?>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Biodiversity Pedia</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/HOMEPAGE.css">
</head>

<body>
    <div class="header">
    <img src="images/4-removebg-preview (1).png" alt="Logo" class="logo">
        <h1>Biodiversity Pedia</h1>
    </div>
    <div class="content">
        <div class="main-image-container">
        <img src="images/5-removebg-preview.png" alt="Animals" class="main-image">
            <div class="text-over-image">
                <h2>BIODIVERSITY</h2>
                <h3>PEDIA</h3>
                <div class="search-bar">
                    <form method="post" action="">
                        <input type="text" name="search" id="searchbar" placeholder="Search Spesies">
                        <input type="submit" value="Search" id="search_button">
                    </form>
                </div>
            </div>
        </div>
        <div class="categories">
            <?php if (isset($result) && $result->num_rows > 0) : ?>
                <div class="search-result">
                    <p><?php echo $result_message; ?></p>
                    <ul>
                        <?php while ($row = $result->fetch_assoc()) : ?>
                            <li><a href="Pages/species.php?id=<?php echo $row['ID_Spesies']; ?>"><?php echo htmlspecialchars($row['Spesies_nama']); ?></a></li>
                        <?php endwhile; ?>
                    </ul>
                </div>
            <?php elseif (isset($_POST['search'])) : ?>
                <div class="search-result">
                    <p><?php echo $result_message; ?></p>
                </div>
            <?php endif; ?>
        </div>
    </div>
</body>

</html>
