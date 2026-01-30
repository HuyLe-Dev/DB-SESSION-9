CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    product_id INT,
    quantity INT NOT NULL CHECK (quantity > 0),
    total_amount DECIMAL(15, 0) NOT NULL CHECK (total_amount > 0),
    status ENUM('Pending', 'Success', 'Cancel') DEFAULT 'Pending',
    
    -- Tạo khóa ngoại liên kết với bảng customers
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    
    -- Tạo khóa ngoại liên kết với bảng products
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO orders (customer_id, product_id, quantity, total_amount, status) VALUES
(1, 1, 1, 20000000, 'Success'), 
(1, 12, 2, 3000000, 'Success'), 
(1, 13, 5, 1250000, 'Pending'), 
(2, 2, 1, 15000000, 'Success'), 
(2, 8, 1, 7000000, 'Success'),  
(2, 20, 2, 180000, 'Cancel'),   
(3, 3, 1, 12000000, 'Success'), 
(3, 4, 1, 8500000, 'Success'),  
(3, 5, 1, 9000000, 'Pending'),  
(4, 6, 1, 11000000, 'Success'), 
(4, 11, 2, 5000000, 'Success'), 
(1, 7, 1, 14000000, 'Success'), 
(2, 9, 1, 3500000, 'Success'),  
(3, 10, 2, 9000000, 'Cancel'),  
(4, 19, 1, 300000, 'Success'),  
(1, 15, 3, 150000, 'Success'),  
(2, 16, 2, 160000, 'Pending'),  
(3, 17, 5, 150000, 'Success'),  
(4, 18, 1, 120000, 'Success'),  
(1, 14, 1, 150000, 'Success');  


CREATE VIEW view_customer_spending AS
SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS "tổng số đơn hàng", SUM(total_amount) AS "tổng số tiền đã chi"
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY
  c.customer_id, c.customer_name;

  SELECT * FROM view_customer_spending;