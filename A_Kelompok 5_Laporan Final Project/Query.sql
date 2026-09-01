--Advanced Query
-- 1. Menampilkan semua spesies yang berada didalam phylum chordata
CREATE VIEW SpesiesChordata AS
SELECT S.Spesies_Id, S.Nama_Ilmiah, S.Nama_Umum, S.Status_Konservasi, S.Deskripsi
FROM SPESIES S
JOIN GENUS G ON S.Genus_Id = G.Genus_Id
JOIN FAMILY F ON G.Family_Id = F.Family_Id
JOIN ORDO O ON F.Ordo_Id = O.Ordo_Id
JOIN CLASS C ON O.Class_Id = C.Class_Id
JOIN PHYLUM P ON C.Phylum_Id = P.Phylum_Id
WHERE P.Nama_Phylum = 'Chordata';
SELECT * FROM SpesiesChordata;

-- 2. Menghitung jumlah spesies dalam kingdom animalia dan fungi 
CREATE VIEW JumlahSpesiesKingdom AS
SELECT K.Nama_Kingdom, COUNT(S.Spesies_Id) AS Jumlah_Spesies
FROM SPESIES S
JOIN GENUS G ON S.Genus_Id = G.Genus_Id
JOIN FAMILY F ON G.Family_Id = F.Family_Id
JOIN ORDO O ON F.Ordo_Id = O.Ordo_Id
JOIN CLASS C ON O.Class_Id = C.Class_Id
JOIN PHYLUM P ON C.Phylum_Id = P.Phylum_Id
JOIN KINGDOM K ON P.Kingdom_Id = K.Kingdom_Id
WHERE K.Nama_Kingdom IN ('Animalia', 'Fungi')
GROUP BY K.Nama_Kingdom;
SELECT * FROM JumlahSpesiesKingdom;

-- 3. Menampilkan spesies yang memiliki tingkat ancaman sedang 
CREATE VIEW SpesiesTingkatAncamanSedang AS
SELECT S.Nama_Ilmiah, S.Nama_Umum, S.Deskripsi
FROM SPESIES S
JOIN ANCAMAN A ON S.Ancaman_Id = A.Ancaman_Id
WHERE A.Tingkat_Ancaman = 'Sedang';
SELECT * FROM SpesiesTingkatAncamanSedang;

-- 4. Menampilkan lokasi dengan tingkat ancaman tinggi
CREATE VIEW LokasiAncamanTinggi AS
SELECT L.Nama_Pulau
FROM LOKASI_MEMPENGARUHI_ANCAMAN LMA
JOIN LOKASI L ON LMA.Lokasi_Id = L.Lokasi_Id
JOIN ANCAMAN A ON LMA.Ancaman_Id = A.Ancaman_Id
WHERE A.Tingkat_Ancaman = 'Tinggi';
SELECT * FROM LokasiAncamanTinggi;

-- 5. Menampilkan semua spesies yang status konservasinya terancam Rentan dan berada dalam phylum Arthropoda
CREATE VIEW SpesiesRentanArthropoda AS
SELECT S.Spesies_Id, S.Nama_Ilmiah, S.Nama_Umum, S.Deskripsi
FROM SPESIES S
JOIN GENUS G ON S.Genus_Id = G.Genus_Id
JOIN FAMILY F ON G.Family_Id = F.Family_Id
JOIN ORDO O ON F.Ordo_Id = O.Ordo_Id
JOIN CLASS C ON O.Class_Id = C.Class_Id
JOIN PHYLUM P ON C.Phylum_Id = P.Phylum_Id
WHERE P.Nama_Phylum = 'Arthropoda' AND S.Status_Konservasi = 'Rentan';
SELECT * FROM SpesiesRentanArthropoda;

-- 6. Menampilkan jumlah spesies yang ada dalam masing-masing kelas Class yang memiliki tingkat ancaman yang berbeda-beda
CREATE VIEW JumlahSpesiesPerClassAncaman AS
SELECT C.Nama_Class, A.Tingkat_Ancaman, COUNT(S.Spesies_Id) AS Jumlah_Spesies
FROM SPESIES S
JOIN GENUS G ON S.Genus_Id = G.Genus_Id
JOIN FAMILY F ON G.Family_Id = F.Family_Id
JOIN ORDO O ON F.Ordo_Id = O.Ordo_Id
JOIN CLASS C ON O.Class_Id = C.Class_Id
JOIN PHYLUM P ON C.Phylum_Id = P.Phylum_Id
JOIN ANCAMAN A ON S.Ancaman_Id = A.Ancaman_Id
GROUP BY C.Nama_Class, A.Tingkat_Ancaman;
SELECT * FROM JumlahSpesiesPerClassAncaman;

-- 7. Menampilkan nama genus yang memiliki lebih dari satu spesies yang status konservasinya 'Rentan' dan 'Kritis' pada tahun 2024
CREATE VIEW GenusRentanKritis2024 AS
SELECT G.Nama_Genus, S.Status_Konservasi
FROM GENUS G
JOIN SPESIES S ON G.Genus_Id = S.Genus_Id
JOIN ANCAMAN A ON S.Ancaman_Id = A.Ancaman_Id
WHERE S.Status_Konservasi IN ('Rentan', 'Kritis') AND YEAR(GETDATE()) = 2024
GROUP BY G.Nama_Genus, S.Status_Konservasi
HAVING COUNT(DISTINCT S.Spesies_Id) > 1;
SELECT * FROM GenusRentanKritis2024;