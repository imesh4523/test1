-- MySQL Database Schema for Cloud Account Store
-- Generated for cpanel deployment
-- Run this SQL in your cpanel MySQL database

-- Create users table
CREATE TABLE IF NOT EXISTS users (
  id CHAR(36) PRIMARY KEY,
  username VARCHAR(100) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  password TEXT NOT NULL,
  first_name VARCHAR(100),
  last_name VARCHAR(100),
  country VARCHAR(100),
  role VARCHAR(20) NOT NULL DEFAULT 'user',
  last_login_ip VARCHAR(45),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create products table
CREATE TABLE IF NOT EXISTS products (
  id CHAR(36) PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  description TEXT NOT NULL,
  provider VARCHAR(100) NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  stock INT NOT NULL DEFAULT 0,
  status VARCHAR(20) NOT NULL DEFAULT 'active',
  credits VARCHAR(255),
  account_type VARCHAR(50) NOT NULL DEFAULT 'personal',
  features TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create orders table
CREATE TABLE IF NOT EXISTS orders (
  id CHAR(36) PRIMARY KEY,
  user_id CHAR(36),
  guest_token VARCHAR(100),
  status VARCHAR(20) NOT NULL DEFAULT 'pending',
  total_amount DECIMAL(10,2) NOT NULL,
  payment_method VARCHAR(50) NOT NULL DEFAULT 'crypto',
  payment_id VARCHAR(255),
  billing_email VARCHAR(255) NOT NULL,
  billing_first_name VARCHAR(100) NOT NULL,
  billing_last_name VARCHAR(100) NOT NULL,
  billing_country VARCHAR(100) NOT NULL,
  purchase_ip VARCHAR(45),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create order_items table
CREATE TABLE IF NOT EXISTS order_items (
  id CHAR(36) PRIMARY KEY,
  order_id CHAR(36) NOT NULL,
  product_id CHAR(36) NOT NULL,
  quantity INT NOT NULL DEFAULT 1,
  price DECIMAL(10,2) NOT NULL,
  account_details TEXT,
  delivered BOOLEAN NOT NULL DEFAULT false,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (order_id) REFERENCES orders(id),
  FOREIGN KEY (product_id) REFERENCES products(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create cart_items table
CREATE TABLE IF NOT EXISTS cart_items (
  id CHAR(36) PRIMARY KEY,
  user_id CHAR(36) NOT NULL,
  product_id CHAR(36) NOT NULL,
  quantity INT NOT NULL DEFAULT 1,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id),
  FOREIGN KEY (product_id) REFERENCES products(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create indexes for better performance
-- Removed redundant indexes - UNIQUE constraints on email/username already create indexes
CREATE INDEX idx_products_status ON products(status);
CREATE INDEX idx_orders_user_id ON orders(user_id);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_orders_payment_id ON orders(payment_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_cart_items_user_id ON cart_items(user_id);
CREATE INDEX idx_cart_items_product_id ON cart_items(product_id);

-- NOTE: Create your admin user manually after deployment for security
-- Never deploy with default credentials
-- INSERT INTO users (id, username, email, password, role) VALUES 
-- ('your-uuid-here', 'admin', 'admin@yourdomain.com', 'your-hashed-password', 'admin');

-- Insert sample products (with explicit UUIDs)
INSERT INTO products (id, name, description, provider, price, stock, credits, account_type, features) VALUES 
('550e8400-e29b-41d4-a716-446655440001', 'AWS Free Tier Account', 'Complete AWS account with 12 months free tier access', 'AWS', 29.99, 50, '$300 credits', 'personal', '["EC2", "S3", "RDS", "Lambda"]'),
('550e8400-e29b-41d4-a716-446655440002', 'Google Cloud Account', 'Google Cloud Platform account with $300 free credits', 'Google Cloud', 24.99, 30, '$300 credits', 'personal', '["Compute Engine", "Cloud Storage", "BigQuery", "App Engine"]'),
('550e8400-e29b-41d4-a716-446655440003', 'Azure Student Account', 'Microsoft Azure account with $100 free credits', 'Azure', 19.99, 25, '$100 credits', 'personal', '["Virtual Machines", "Storage", "SQL Database", "App Service"]')
ON DUPLICATE KEY UPDATE name = name;