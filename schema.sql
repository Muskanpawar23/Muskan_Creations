CREATE DATABASE IF NOT EXISTS muskan_creations CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE muskan_creations;

CREATE TABLE IF NOT EXISTS users (
 id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 email VARCHAR(150) NOT NULL UNIQUE,
 password VARCHAR(255) NOT NULL,
 role ENUM('customer','admin') DEFAULT 'customer',
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS products (
 id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(150) NOT NULL,
 category VARCHAR(100) NOT NULL,
 description TEXT,
 price DECIMAL(10,2) NOT NULL DEFAULT 0,
 image_url TEXT,
 featured TINYINT(1) DEFAULT 0,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS orders (
 id INT AUTO_INCREMENT PRIMARY KEY,
 user_id INT NULL,
 customer_name VARCHAR(120) NOT NULL,
 phone VARCHAR(20) NOT NULL,
 email VARCHAR(150),
 product_id INT NULL,
 product_name VARCHAR(150) NOT NULL,
 quantity INT NOT NULL DEFAULT 1,
 event_date DATE NULL,
 address TEXT,
 notes TEXT,
 status ENUM('Pending','Confirmed','In Progress','Completed','Cancelled') DEFAULT 'Pending',
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL,
 FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE SET NULL
);
CREATE TABLE IF NOT EXISTS reviews (
 id INT AUTO_INCREMENT PRIMARY KEY,
 user_id INT NULL,
 customer_name VARCHAR(120) NOT NULL,
 rating INT NOT NULL CHECK (rating BETWEEN 1 AND 5),
 comment TEXT NOT NULL,
 approved TINYINT(1) DEFAULT 1,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
);

INSERT INTO products (name,category,description,price,image_url,featured) VALUES
('Luxury Flower Bouquet','Bouquets','Handcrafted bouquet made with love. Custom colours and wrapping available.',799,'https://images.unsplash.com/photo-1520763185298-1b434c919102?w=900',1),
('Haldi Ceremony Platter','Platters','Beautifully decorated haldi platter for your special ceremony.',599,'https://images.unsplash.com/photo-1606800052052-a08af7148866?w=900',1),
('Elegant Ring Platter','Platters','A premium ring platter for engagement and wedding functions.',899,'https://images.unsplash.com/photo-1519741497674-611481863552?w=900',1),
('Personalised Gift Hamper','Gift Hampers','A thoughtful customised hamper for birthdays and celebrations.',999,'https://images.unsplash.com/photo-1513201099705-a9746e1e201f?w=900',1),
('Wedding Gift Box','Wedding Gifts','Elegant wedding gifting with personalised finishing touches.',1299,'https://images.unsplash.com/photo-1549465220-1a8b9238cd48?w=900',0),
('Chocolate Bouquet','Bouquets','A sweet surprise bouquet for someone special.',699,'https://images.unsplash.com/photo-1549465220-1a8b9238cd48?w=900',0),
('Mehendi / Shagun Platter','Platters','Traditional platter styling for your celebrations.',749,'https://images.unsplash.com/photo-1519225421980-715cb0215aed?w=900',0),
('Custom Celebration Hamper','Gift Hampers','Tell us your theme and budget; we will customise it for you.',0,'https://images.unsplash.com/photo-1513883049090-d0b7439799bf?w=900',0);
INSERT INTO reviews(customer_name,rating,comment,approved) VALUES
('Priya S.',5,'Beautiful finishing and packaging. Loved the bouquet!',1),
('Ananya',5,'The hamper was exactly as I imagined. Highly recommended.',1),
('Ritika',4,'Very pretty platter and quick communication. Thank you!',1);
