
USE marketplace_barang_bekas;


SELECT
    id_produk,
    nama_produk,
    id_kategori,
    harga,
    Nama_Produk
FROM produk
WHERE Nama_Produk = 'Tersedia'
LIMIT 10;

EXPLAIN
SELECT
    id_produk,
    nama_produk,
    id_kategori,
    harga,
    Nama_Produk
FROM produk
WHERE Nama_Produk = 'Tersedia'
LIMIT 10;
