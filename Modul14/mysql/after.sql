
USE marketplace_barang_bekas;

CREATE INDEX idx_nama_produk
ON produk (Nama_Produk);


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
