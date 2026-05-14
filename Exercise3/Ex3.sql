
DELIMITER //
CREATE PROCEDURE sp_get_avg_salary()
BEGIN
	DECLARE avg_salary DOUBLE;
    SET avg_salary = 7000000;
	SELECT avg_salary;
END //
DELIMITER ;

CALL sp_get_avg_salary();