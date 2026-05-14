USE md_ss06_ex1;
DELIMITER //
CREATE PROCEDURE sp_get_products_by_category(IN cat_id INT)
BEGIN
	SELECT * FROM products WHERE cate_id=cat_id;
END //
DELIMITER ;

CALL sp_get_products_by_category(2);