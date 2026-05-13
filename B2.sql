DELIMITER //
CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
    UPDATE Inventory
    SET stock_quantity = stock_quantity + p_quantity
    WHERE item_id = p_item_id;
END //
DELIMITER ;

CALL AddInventory(10,-123);

-- Ở cú pháp trên khi nhập số lượng hàng < 0 sẽ ra tình trạng stock giảm xuống thay vì tăng lên lúc này có thể dẫn đến làm mất số lượng hàng dẫn đến kê khai số lượng sai
-- Viết lại
DELIMITER //
DROP PROCEDURE IF EXISTS AddInventory;
CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
	IF p_quantity < 0 THEN
		SELECT 'Không được nhập đơn hàng nhỏ hơn 0!!';
	ELSE
		UPDATE Inventory
		SET stock_quantity = stock_quantity + p_quantity
		WHERE item_id = p_item_id;
	END IF;
END //
DELIMITER ;