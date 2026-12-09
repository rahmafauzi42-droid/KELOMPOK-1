
SHOW INDEX FROM produk;


CREATE INDEX idx_nama_produk
ON produk (Nama_Produk);


SHOW INDEX FROM produk;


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


SHOW INDEX FROM produk;
