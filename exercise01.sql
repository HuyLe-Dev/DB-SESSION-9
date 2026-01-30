CREATE TABLE customers (
customer_id INT AUTO_INCREMENT PRIMARY KEY ,
customer_name VARCHAR(50),
email VARCHAR(100) NOT NULL,
phone VARCHAR(15) NOT NULL,
address VARCHAR(255) NOT NULL
);

INSERT INTO customers (customer_name, email, phone, address) VALUES
('Nguyễn Văn A', 'nguyena@gmail.com', '0901234567', 'Hà Nội'),
('Trần Thị B', 'tranb@yahoo.com', '0912345678', 'Hồ Chí Minh'),
('Lê Văn C', 'lec@company.com', '0243999999', 'Đà Nẵng'), -- Số bàn
('Phạm Minh D', 'phamd@gmail.com', '0243999999', 'Đà Nẵng'); -- Chung số bàn với ông C

CREATE UNIQUE INDEX idx_customers_email ON customers(email);

CREATE INDEX idx_customers_phone ON customers(phone);