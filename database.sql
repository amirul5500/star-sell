-- Database: bintang_sell
CREATE DATABASE IF NOT EXISTS bintang_sell;
USE bintang_sell;

-- Users table
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Products table
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    original_price DECIMAL(10, 2) NULL,
    image VARCHAR(500) NOT NULL,
    category VARCHAR(100) NOT NULL,
    rating DECIMAL(2, 1) DEFAULT 0,
    reviews INT DEFAULT 0,
    in_stock BOOLEAN DEFAULT TRUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Orders table
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    order_id VARCHAR(50) UNIQUE NOT NULL,
    total DECIMAL(10, 2) NOT NULL,
    status ENUM('pending', 'processing', 'shipped', 'delivered', 'cancelled') DEFAULT 'pending',
    tracking_number VARCHAR(50) UNIQUE NOT NULL,
    shipping_info JSON,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Order items table
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

-- Insert sample products
INSERT INTO products (name, price, original_price, image, category, rating, reviews, in_stock, description) VALUES
('iPhone 15 Pro Max', 15999000.00, 17999000.00, 'https://images.unsplash.com/photo-1592750475338-74b7b21085ab?w=300&h=300&fit=crop', 'Electronics', 4.8, 1247, TRUE, 'iPhone terbaru dengan teknologi A17 Pro chip dan kamera 48MP yang revolusioner.'),
('MacBook Air M3', 18999000.00, NULL, 'https://images.unsplash.com/photo-1541807084-5c52b6b3adef?w=300&h=300&fit=crop', 'Electronics', 4.9, 892, TRUE, 'MacBook Air dengan chip M3 yang powerful untuk produktivitas maksimal.'),
('Sony WH-1000XM5', 4999000.00, 5999000.00, 'https://images.unsplash.com/photo-1583394838336-acd977736f90?w=300&h=300&fit=crop', 'Electronics', 4.7, 2156, TRUE, 'Headphone wireless premium dengan noise cancelling terdepan di industri.'),
('Nike Air Jordan 1', 2299000.00, NULL, 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=300&h=300&fit=crop', 'Fashion', 4.6, 3421, TRUE, 'Sepatu basket legendaris dengan desain iconic dan kenyamanan maksimal.'),
('Uniqlo Cotton T-Shirt', 199000.00, NULL, 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=300&h=300&fit=crop', 'Fashion', 4.4, 1876, TRUE, 'T-shirt katun premium dengan kualitas terbaik dan desain minimalis.'),
('IKEA Minimalist Desk', 1299000.00, NULL, 'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=300&h=300&fit=crop', 'Home & Garden', 4.5, 967, TRUE, 'Meja kerja minimalis dengan desain Skandinavia yang elegan dan fungsional.'),
('The Psychology of Money', 149000.00, NULL, 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=300&h=300&fit=crop', 'Books', 4.8, 4532, TRUE, 'Buku bestseller tentang psikologi keuangan dan investasi yang mengubah hidup.'),
('Yoga Mat Premium', 399000.00, NULL, 'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?w=300&h=300&fit=crop', 'Sports', 4.6, 1234, TRUE, 'Matras yoga premium dengan material eco-friendly dan grip yang sempurna.'),
('Samsung 4K Smart TV 55"', 8999000.00, 10999000.00, 'https://images.unsplash.com/photo-1593359677879-a4bb92f829d1?w=300&h=300&fit=crop', 'Electronics', 4.7, 1567, TRUE, 'Smart TV 4K dengan teknologi QLED dan fitur smart yang lengkap.'),
('Adidas Running Shoes', 1799000.00, NULL, 'https://images.unsplash.com/photo-1549298916-b41d501d3772?w=300&h=300&fit=crop', 'Sports', 4.5, 2890, FALSE, 'Sepatu lari dengan teknologi Boost untuk performa maksimal.');

-- Insert sample user
INSERT INTO users (name, email, password) VALUES
('John Doe', 'john@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi'); -- password: password

-- Insert sample order
INSERT INTO orders (user_id, order_id, total, status, tracking_number, shipping_info) VALUES
(1, 'BS1703123456789', 16024000.00, 'delivered', 'TRKAB123XYZ89', '{"fullName": "John Doe", "phone": "08123456789", "address": "Jl. Sudirman No. 123, Jakarta", "paymentMethod": "transfer"}');

-- Insert sample order items
INSERT INTO order_items (order_id, product_id, quantity, price) VALUES
(1, 1, 1, 15999000.00);

-- Create indexes for better performance
CREATE INDEX idx_products_category ON products(category);
CREATE INDEX idx_products_name ON products(name);
CREATE INDEX idx_orders_user_id ON orders(user_id);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);