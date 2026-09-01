<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Biodiversity Pedia</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;700&display=swap" rel="stylesheet">
    <link href="../css/HOMEPAGE.css" rel="stylesheet">
</head>
<body>
    <div class="header">
        <img src="../images/4-removebg-preview (1).png" alt="Logo" class="logo">
        <h1>Biodiversity Pedia</h1>
    </div>
    <div class="content">
        <div class="main-image-container">
            <img src="../images/5-removebg-preview.png" alt="Animals" class="main-image">
            <div class="text-over-image">
                <h2>BIODIVERSITY</h2>
                <h3>PEDIA</h3>
                <div class="search-bar testing">
                    <form method="post" action="../search.php">
                        <input type="text" name="search" id="searchbar" placeholder="Search Spesies">
                        <input type="submit" value="Search" id="search_button">
                    </form>
                </div>
            </div>
        </div>
        <div class="categories">
            <div class="category">
                <a href="animalia.php">
                    <img src="../images/1-removebg-preview.png" alt="Animalia">
                    <span>Animalia</span>
                </a>
            </div>
            <div class="category">
                <a href="plantae.php">
                    <img src="../images/2-removebg-preview.png" alt="Plantae">
                    <span>Plantae</span>
                </a>
            </div>
            <div class="category">
                <a href="fungi.php">
                    <img src="../images/3-removebg-preview.png" alt="Fungi">
                    <span>Fungi</span>
                </a>
            </div>
        </div>
    </div>
</body>
</html>
