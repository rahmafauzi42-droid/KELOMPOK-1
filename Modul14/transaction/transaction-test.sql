START TRANSACTION;
UPDATE produk_uji
SET harga = harga + 1000
WHERE id_produk = 1;
SELECT *
FROM produk_uji
WHERE id_produk = 1;
COMMIT;
SELECT *
FROM produk_uji
WHERE id_produk = 1;

START TRANSACTION;
UPDATE produk_uji
SET harga = harga + 2000
WHERE id_produk = 1;
ROLLBACK;
SELECT *
FROM produk_uji
WHERE id_produk = 1;

START TRANSACTION;
UPDATE produk_uji
SET harga = harga + 1000
WHERE id_produk = 1;
UPDATE produk_uji
SET harga = harga + 1500
WHERE id_produk = 2;

SELECT *
FROM produk_uji
WHERE id_produk IN (1, 2);
COMMIT;

SELECT *
FROM produk_uji
WHERE id_produk IN (1, 2);

START TRANSACTION;
UPDATE produk_uji
SET harga = harga + 1000
WHERE id_produk = 1;

UPDATE tabel_tidak_ada
SET harga = 50000
WHERE id_produk = 1;

ROLLBACK;

SELECT *
FROM produk_uji
WHERE id_produk = 1;
