
-- 1. TABEL PENGGUNA
CREATE TABLE pengguna (
    ID_Pengguna INT AUTO_INCREMENT PRIMARY KEY,
    Nama VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    No_HP VARCHAR(20),
    Alamat TEXT,
    Tipe_Pengguna ENUM('Pembeli','Penjual','Admin') NOT NULL
);

-- 2. TABEL KATEGORI
CREATE TABLE kategori (
    ID_Kategori INT AUTO_INCREMENT PRIMARY KEY,
    Nama_Kategori VARCHAR(100) NOT NULL,
    Deskripsi_Kategori TEXT
);

-- 3. TABEL PENJUAL
CREATE TABLE penjual (
    ID_Penjual INT AUTO_INCREMENT PRIMARY KEY,
    No_Penjual VARCHAR(30),
    ID_Pengguna INT NOT NULL UNIQUE,
    FOREIGN KEY (ID_Pengguna)
        REFERENCES pengguna(ID_Pengguna)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- 4. TABEL PEMBELI
CREATE TABLE pembeli (
    ID_Pembeli INT AUTO_INCREMENT PRIMARY KEY,
    No_Pembeli VARCHAR(30),
    ID_Pengguna INT NOT NULL UNIQUE,
    FOREIGN KEY (ID_Pengguna)
        REFERENCES pengguna(ID_Pengguna)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- 5. TABEL ADMIN
CREATE TABLE admin (
    ID_Admin INT AUTO_INCREMENT PRIMARY KEY,
    No_Admin VARCHAR(30),
    ID_Pengguna INT NOT NULL UNIQUE,
    FOREIGN KEY (ID_Pengguna)
        REFERENCES pengguna(ID_Pengguna)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- 6. TABEL PRODUK
CREATE TABLE produk (
    ID_Produk INT AUTO_INCREMENT PRIMARY KEY,
    Nama_Produk VARCHAR(150) NOT NULL,
    Kondisi VARCHAR(50) NOT NULL,
    Harga DECIMAL(12,2) NOT NULL,
    Deskripsi TEXT,
    Foto VARCHAR(255),
    Lokasi VARCHAR(150),
    Berat DECIMAL(10,2),
    Atribut JSON,
    Metadata JSON,
    ID_Kategori INT NOT NULL,
    ID_Penjual INT NOT NULL,
    FOREIGN KEY (ID_Kategori)
        REFERENCES kategori(ID_Kategori),
    FOREIGN KEY (ID_Penjual)
        REFERENCES penjual(ID_Penjual)
);

-- 7. TABEL STOK
CREATE TABLE stok (
    ID_Stok INT AUTO_INCREMENT PRIMARY KEY,
    ID_Produk INT NOT NULL UNIQUE,
    Jumlah_Awal INT NOT NULL DEFAULT 0,
    Jumlah_Terjual INT NOT NULL DEFAULT 0,
    Jumlah_Tersedia INT GENERATED ALWAYS AS
        (Jumlah_Awal - Jumlah_Terjual) STORED,
    FOREIGN KEY (ID_Produk)
        REFERENCES produk(ID_Produk)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- 8. TABEL TRANSAKSI
CREATE TABLE transaksi (
    ID_Transaksi INT AUTO_INCREMENT PRIMARY KEY,
    Tanggal_Transaksi DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    Jumlah INT NOT NULL,
    Harga DECIMAL(12,2) NOT NULL,
    ID_Pembeli INT NOT NULL,
    ID_Penjual INT NOT NULL,
    ID_Produk INT NOT NULL,
    Status_Transaksi VARCHAR(30) NOT NULL DEFAULT 'Menunggu',
    Total_Pembayaran DECIMAL(14,2)
        GENERATED ALWAYS AS (Jumlah * Harga) STORED,
    FOREIGN KEY (ID_Pembeli) REFERENCES pembeli(ID_Pembeli),
    FOREIGN KEY (ID_Penjual) REFERENCES penjual(ID_Penjual),
    FOREIGN KEY (ID_Produk) REFERENCES produk(ID_Produk)
);

-- 9. TABEL DETAIL TRANSAKSI
CREATE TABLE detail_transaksi (
    ID_Detail INT AUTO_INCREMENT PRIMARY KEY,
    ID_Transaksi INT NOT NULL,
    ID_Produk INT NOT NULL,
    Jumlah INT NOT NULL,
    Status_Transaksi VARCHAR(30) NOT NULL,
    Total_Pembayaran DECIMAL(14,2) NOT NULL,
    FOREIGN KEY (ID_Transaksi)
        REFERENCES transaksi(ID_Transaksi),
    FOREIGN KEY (ID_Produk)
        REFERENCES produk(ID_Produk)
);

-- 10. TABEL PEMBAYARAN
CREATE TABLE pembayaran (
    ID_Pembayaran INT AUTO_INCREMENT PRIMARY KEY,
    Metode_Pembayaran VARCHAR(50) NOT NULL,
    Jumlah_Pembayaran DECIMAL(14,2) NOT NULL,
    Status_Pembayaran VARCHAR(30) NOT NULL DEFAULT 'Menunggu',
    Tanggal_Pembayaran DATETIME,
    ID_Transaksi INT NOT NULL UNIQUE,
    FOREIGN KEY (ID_Transaksi)
        REFERENCES transaksi(ID_Transaksi)
        ON UPDATE CASCADE
);

-- 11. TABEL PENGIRIMAN
CREATE TABLE pengiriman (
    ID_Pengiriman INT AUTO_INCREMENT PRIMARY KEY,
    Alamat_Pengiriman TEXT NOT NULL,
    Kurir VARCHAR(100),
    No_Resi VARCHAR(100) UNIQUE,
    Status_Pengiriman VARCHAR(30) NOT NULL DEFAULT 'Menunggu',
    ID_Transaksi INT NOT NULL UNIQUE,
    FOREIGN KEY (ID_Transaksi)
        REFERENCES transaksi(ID_Transaksi)
        ON UPDATE CASCADE
);

-- 12. TABEL LAPORAN
CREATE TABLE laporan (
    ID_Laporan INT AUTO_INCREMENT PRIMARY KEY,
    Jenis_Laporan VARCHAR(100) NOT NULL,
    Tanggal_Laporan DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    Keterangan TEXT,
    ID_Pengguna INT NOT NULL,
    FOREIGN KEY (ID_Pengguna)
        REFERENCES pengguna(ID_Pengguna)
        ON UPDATE CASCADE
);

-- 13. TABEL REKAP TRANSAKSI PEMBELI
CREATE TABLE rekap_transaksi_pembeli (
    ID_Pembeli INT PRIMARY KEY,
    Total_Transaksi INT DEFAULT 0,
    Total_Barang_Dibeli INT DEFAULT 0,
    Total_Pembayaran DECIMAL(14,2) DEFAULT 0.00,
    FOREIGN KEY (ID_Pembeli)
        REFERENCES pembeli(ID_Pembeli)
);
