

-- USERS
INSERT INTO users (id_user, nama_users, no_telp, alamat_users, email_users, password_users) VALUES
(1, 'Admin Toko', '081234567890', 'Jl. Merdeka No.1', 'admin1@gmail.com', 'admin123'),
(2, 'Tata Seller', '082345678901', 'Jl. Sudirman No.2', 'tata29@gmail.com', 'tata2903'),
(3, 'Budi Seller', '083456789012', 'Jl. Thamrin No.3', 'budi09@gmail.com', 'budi0904'),
(4, 'Cici Pembeli', '08199887766', 'Jl. Kenanga No.4', 'cici@example.com', 'cici2020'),
(5, 'Doni Pembeli', '08211223344', 'Jl. Melati No.5', 'doni@example.com', 'doni2021');

-- ROLES (note: schema uses id_user FK in roles table)
INSERT INTO roles (id_roles, id_user, nama_roles) VALUES
(1, 1, 'admin'),
(2, 2, 'seller'),
(3, 3, 'seller'),
(4, 4, 'customer'),
(5, 5, 'customer');

-- CUSTOMERS (link ke users dan roles)
INSERT INTO customer (id_customer, id_user, id_roles) VALUES
(1, 4, 4),
(2, 5, 5);

-- SELLERS (link ke users dan roles)
INSERT INTO seller (id_seller, id_user, id_roles, kategori, rating) VALUES
(1, 2, 2, 'Elektronik', 4.7),
(2, 3, 3, 'Sembako', 4.2);

-- PRODUK (link ke seller)
INSERT INTO produk (id_produk, id_seller, nama_produk, harga_produk, stok) VALUES
(1, 1, 'Laptop Ultrabook', 7500000.00, 10),
(2, 1, 'Mouse Wireless', 150000.00, 50),
(3, 2, 'Beras 5kg', 65000.00, 100),
(4, 2, 'Minyak Goreng 2L', 22000.00, 200);

-- TRANSAKSI (customer membeli produk)
INSERT INTO transaksi (id_transaksi, id_customer, id_produk, tanggal_belanja, total_belanja, jumlah_beli) VALUES
(1, 1, 1, '2026-01-05', 7500000.00, 1), 
(2, 2, 3, '2026-01-06', 130000.00, 2),   
(3, 1, 2, '2026-01-07', 300000.00, 2),   
(4, 2, 4, '2026-01-08', 44000.00, 2);    

-- PEMBAYARAN
INSERT INTO pembayaran (id_bayar, id_transaksi, metode_pembayaran) VALUES
(1, 1, 'Transfer'),
(2, 2, 'Cash'),
(3, 3, 'Qriss'),
(4, 4, 'Transfer');

