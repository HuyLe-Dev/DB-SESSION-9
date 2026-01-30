DELIMITER //
CREATE PROCEDURE add_order(
  IN p_customer_id INT,
  IN p_product_id INT,
  IN p_quantity INT,
  OUT p_message VARCHAR(255)
)

BEGIN
  DECLARE v_message VARCHAR(100);
  DECLARE v_stock INT;
  DECLARE v_price DECIMAL(10, 2);

  SELECT stock, price INTO v_stock, v_price
  FROM products
  WHERE p_product_id = product_id;

  IF v_stock IS NULL THEN
        SET p_message = 'Sản phẩm không tồn tại!';
    
  ELSEIF v_stock < p_quantity THEN
        SET p_message = 'Không đủ số lượng sản phẩm để đặt hàng.';
  ELSE
    UPDATE products
    SET stock = v_stock - p_quantity
    WHERE product_id = p_product_id;

    INSERT INTO orders(customer_id, product_id, quantity, total_amount) VALUES
    (p_customer_id, p_product_id, p_quantity, p_quantity * v_price);

    SET p_message = 'Thêm đơn hàng thành công!';

  END IF;
END //

DELIMITER ;

--PASS
-- Gọi procedure và truyền biến @ket_qua vào tham số output
CALL add_order(1, 1, 2, @ket_qua); 
SELECT @ket_qua; 

--FAIL
CALL add_order(1, 1, 10000, @ket_qua);
SELECT @ket_qua;