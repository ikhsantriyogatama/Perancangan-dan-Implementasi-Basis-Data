<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Biodiversity Pedia - Plantae</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="../css/animalia.css">
</head>

<body>
    <div class="header">
        <img src="../images/4-removebg-preview (1).png" alt="Logo" class="logo">
        <h1>Biodiversity Pedia</h1>
    </div>
    <div class="content">
        <div class="species-list-container">
            <div class="species-header">
                <h2>DAFTAR SPESIES</h2>
            </div>
            <div class="category-title">
                <img src="../images/1-removebg-preview.png" alt="Animalia" class="category-icon">
                <span>Animalia</span>
            </div>
            <ul class="species-list">
                <?php
                // Include your database connection file
                include '../includes/koneksi.php';

                // Query to fetch species names
                $query = "SELECT 
                    SPESIES.ID_Spesies, SPESIES.Spesies_nama
                    FROM 
                        SPESIES
                    JOIN 
                        GENUS ON SPESIES.ID_Genus = GENUS.ID_Genus
                    JOIN 
                        FAMILI ON GENUS.ID_Famili = FAMILI.ID_Famili
                    JOIN 
                        ORDO ON FAMILI.ID_Ordo = ORDO.ID_Ordo
                    JOIN 
                        KELAS ON ORDO.ID_Kelas = KELAS.ID_Kelas
                    JOIN 
                        FILUM ON KELAS.ID_Filum = FILUM.ID_Filum
                    JOIN 
                        KINGDOM ON FILUM.ID_Kingdom = KINGDOM.ID_Kingdom
                    WHERE 
                        KINGDOM.Kingdom_nama LIKE '%Animalia%';
                ";
                $result = mysqli_query($koneksi, $query);

                // Loop through results and display species names
                while ($row = mysqli_fetch_assoc($result)) {
                    echo "<li><a href='species.php?id=" . $row['ID_Spesies'] . "'>" . $row['Spesies_nama'] . "</a></li>";
                }
                ?>
            </ul>
        </div>
    </div>
</body>

</html>
