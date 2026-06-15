CREATE TABLE products (
      id SERIAL PRIMARY KEY,
      name VARCHAR(255) NOT NULL,
      price NUMERIC(10, 2) NOT NULL,
      last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO products (name, price) VALUES
   ('Laptop Dell XPS 15', 1500.00),
   ('Bàn phím cơ Keychron K8', 85.00),
   ('Chuột không dây Logitech MX Master 3', 99.99);

-- Xem dữ liệu ban đầu để ghi nhận thời gian last_modified lúc mới tạo
SELECT * FROM products;
--2. Viết Function update_last_modified()
CREATE OR REPLACE FUNCTION update_last_modified()
    RETURNS TRIGGER AS $$
BEGIN
    NEW.last_modified = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;
--3. Tạo Trigger trg_update_last_modified
CREATE TRIGGER trg_update_last_modified
    BEFORE UPDATE ON products
    FOR EACH ROW
EXECUTE FUNCTION update_last_modified();




UPDATE products
SET price = 1450.00
WHERE id = 1;


UPDATE products
SET name = 'Bàn phím cơ Keychron K8 Pro'
WHERE id = 2;


SELECT * FROM products ORDER BY id;