-- SOAL NO 1
SELECT
    u.nama_users,
    u.email_users,
    r.nama_roles
FROM users u
JOIN roles r ON u.id_user = r.id_user;

-- 1b
SELECT 
    s.id_seller,
    u.nama_users AS nama_seller,
    p.id_produk,
    p.nama_produk,
    s.kategori,
    p.harga_produk,
    p.stok
FROM produk p
JOIN seller s ON p.id_seller = s.id_seller
JOIN users u ON s.id_user = u.id_user; 


-- SOAL NO 2
--untuk nomer 2 a dan b
CREATE OR REPLACE VIEW detail_transaksi_admin AS
SELECT
    t.id_transaksi,
    t.id_customer,
    t.id_produk,
    t.jumlah_beli, COUNT(*) AS banyak,
    p.stok AS sisa_stok
FROM transaksi t
JOIN produk p ON t.id_produk = p.id_produk
GROUP BY jumlah_beli
HAVING COUNT(*) > 1;

SELECT * FROM detail_transaksi_admin;


UPDATE produk p
JOIN (
  SELECT id_produk, SUM(jumlah_beli) AS total_terjual
  FROM transaksi
  GROUP BY id_produk
) tr ON p.id_produk = tr.id_produk
SET p.stok = GREATEST(p.stok - tr.total_terjual, 0);

--untuk nomer 2 C
CREATE VIEW detail_transaksi_customer AS
SELECT
    nama_users AS nama_customer,
    nama_produk AS produk_dibeli,
    harga_produk AS produk_harga,
    jumlah_beli,
    total_belanja,
    metode_pembayaran,
    tanggal_belanja
FROM transaksi
JOIN users ON transaksi.id_customer = users.id_user
JOIN produk ON transaksi.id_produk = produk.id_produk
JOIN pembayaran ON transaksi.id_transaksi = pembayaran.id_transaksi;

SELECT * FROM detail_transaksi_customer;

-- SOAL NO 3

--3a
SELECT id_produk, nama_produk, harga_produk, stok
FROM produk
WHERE nama_produk LIKE '%laptop%';

--3b
SELECT id_produk, nama_produk, harga_produk, stok
FROM produk
WHERE harga_produk BETWEEN 100000 AND 500000
ORDER BY harga_produk ASC;

--3 digabung
CREATE VIEW view_cek_produk_laptop AS
SELECT id_produk, nama_produk, harga_produk, stok
FROM produk
WHERE nama_produk LIKE ('%laptop%')
  AND harga_produk BETWEEN 5000000 AND 15000000
  AND stok > 0
ORDER BY harga_produk ASC;

SELECT * FROM view_cek_produk_laptop

-- SOAL NO 4

--4a
CREATE VIEW view_produk_terlaris AS
SELECT p.id_produk,
       p.nama_produk,
       SUM(t.jumlah_beli) AS total_item_terjual,
       COUNT(t.id_transaksi) AS jumlah_transaksi,
       SUM(t.total_belanja) AS total_pendapatan
FROM transaksi t
JOIN produk p ON t.id_produk = p.id_produk
GROUP BY p.id_produk, p.nama_produk
ORDER BY total_item_terjual DESC
LIMIT 5;

SELECT * FROM view_produk_terlaris;

--4b
CREATE VIEW view_peforma_seller AS
SELECT s.id_seller,
       u.nama_users AS seller_name,
       s.kategori,
       SUM(t.total_belanja) AS total_penjualan,
       SUM(t.jumlah_beli) AS total_item_terjual,
       COUNT(t.id_transaksi) AS jumlah_transaksi,
       s.rating AS rating_seller
FROM seller s
LEFT JOIN users u ON s.id_user = u.id_user
LEFT JOIN produk p ON p.id_seller = s.id_seller
LEFT JOIN transaksi t ON t.id_produk = p.id_produk
GROUP BY s.id_seller, u.nama_users, s.kategori, s.rating
ORDER BY total_penjualan DESC;

SELECT * FROM view_peforma_seller;

--4c
CREATE VIEW view_revenue_report AS
SELECT s.id_seller,
       u.nama_users AS nama_seller,
       SUM(t.total_belanja) AS pendapatan
FROM seller s
LEFT JOIN users u ON s.id_user = u.id_user
LEFT JOIN produk p ON p.id_seller = s.id_seller
LEFT JOIN transaksi t ON t.id_produk = p.id_produk
GROUP BY s.id_seller, u.nama_users
ORDER BY pendapatan DESC;

SELECT * FROM view_revenue_report;