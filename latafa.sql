CREATE DATABASE toko_online;

USE toko_online;

CREATE TABLE users (
    id_user INT PRIMARY KEY AUTO_INCREMENT,
    nama_users VARCHAR(30),
    no_telp VARCHAR(15),
    alamat_users TEXT,
    email_users VARCHAR(30) UNIQUE,
    password_users VARCHAR(8) UNIQUE
);

-- INSERT INTO users (nama_users, no_telp, alamat_users, email_users, password_users) VALUES
-- ('Admin Toko', '081234567890', 'Jl. Merdeka No.1', 'admin1@gmail.com', 'admin123'),
-- ('tata', '082345678901', 'Jl. Sudirman No.2', 'tata29@gmail.com', 'tata2903'),
-- ('budi', '083456789012', 'Jl. Thamrin No.3', 'budi09@gmail.com', 'budi0904'),



CREATE TABLE roles (
    id_roles INT PRIMARY KEY AUTO_INCREMENT,
    id_user INT,
    nama_roles VARCHAR(15) NOT NULL,
    FOREIGN KEY (id_user) REFERENCES users(id_user)
);

-- buat validasi login
SELECT * FROM users
JOIN roles ON users.id_user = roles.id_user
CASE 
    WHEN nama_roles = 'admin' THEN 'Access Granted'
    WHEN nama_roles = 'customer' THEN 'Access Granted'
    WHEN nama_roles = 'seller' THEN 'Access Granted'
    ELSE 'Access Denied'
END AS access_status
WHERE email_users = '' AND password_users = ''

    FOREIGN KEY (id_user) REFERENCES users(id_user),
    FOREIGN KEY (id_roles) REFERENCES roles(id_roles)
;


CREATE TABLE customer (
    id_customer INT PRIMARY KEY AUTO_INCREMENT,
    id_user INT,
    id_roles INT,

    FOREIGN KEY (id_user) REFERENCES users(id_user),
    FOREIGN KEY (id_roles) REFERENCES roles(id_roles)
);

CREATE TABLE seller (
    id_seller INT PRIMARY KEY AUTO_INCREMENT,
    id_user INT,
    id_roles INT,
    kategori ENUM ('Elektronik', 'Sembako', 'Makanan', 'Minuman'),
    rating DECIMAL(10,2),

    FOREIGN KEY (id_user) REFERENCES users(id_user),
    FOREIGN KEY (id_roles) REFERENCES roles(id_roles)
);

CREATE TABLE produk (
    id_produk INT PRIMARY KEY, 
    id_seller INT,
    nama_produk VARCHAR(20) NOT NULL,
    harga_produk DECIMAL(10,2) NOT NULL,
    stok INT,
    FOREIGN KEY (id_seller) REFERENCES seller(id_seller)
);

CREATE TABLE transaksi (
    id_transaksi INT PRIMARY KEY AUTO_INCREMENT,
    id_customer INT,
    id_produk INT,
    tanggal_belanja DATE,
    total_belanja DECIMAL(10,2),
    jumlah_beli INT,

    FOREIGN KEY (id_customer) REFERENCES customer(id_customer),
    FOREIGN KEY (id_produk) REFERENCES produk (id_produk)
);


CREATE TABLE pembayaran (
    id_bayar INT PRIMARY KEY AUTO_INCREMENT,
    id_transaksi INT,
    metode_pembayaran ENUM ('Transfer', 'Cash', 'Qriss'),

    FOREIGN KEY (id_transaksi) REFERENCES transaksi(id_transaksi)
);