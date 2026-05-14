
DELIMITER //
CREATE PROCEDURE sp_check_order_value(IN total DOUBLE)
BEGIN
    IF total >= 5000000 THEN
		SELECT 'Đơn hàng giá trị cao' AS 'Thông Báo';
    ELSE
		SELECT 'Đơn hàng bình thường' AS 'Thông Báo';
	END IF;
END //
DELIMITER ;
DROP PROCEDURE sp_check_order_value;
CALL sp_check_order_value(10000000);