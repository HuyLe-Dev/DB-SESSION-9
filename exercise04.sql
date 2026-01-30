DELIMITER //
CREATE PROCEDURE insert_customer(
  IN in_customer_name VARCHAR(50),
  IN in_email VARCHAR(100),
  IN in_phone VARCHAR(15),
  IN in_address VARCHAR(255)
)
  BEGIN
    INSERT INTO customers(customer_name, email, phone, address) VALUES
    (in_customer_name, in_email, in_phone, in_address);

    select "Thêm mới khách hàng thành công !" as message ;
  END //
DELIMITER ;


call insert_customer('Nguyen Van Z','z@gmail.com','0988888888','HCM');