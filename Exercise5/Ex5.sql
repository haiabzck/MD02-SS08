
DELIMITER //
CREATE PROCEDURE sp_check_employee_income(IN em_name VARCHAR(150),em_salary DECIMAL(10,2))
BEGIN
	DECLARE cmt_salary VARCHAR(100);
    IF em_salary >= 15000000 THEN
		SET cmt_salary='Thu nhập cao';
    ELSEIF 8000000 < em_salary <15000000 THEN
		SET cmt_salary='Thu nhập trung bình';
	ELSE 
		SET cmt_salary='Thu nhập thấp';
	END IF;
    SELECT em_name AS "Họ Tên",cmt_salary AS "Mức thu nhập";
END //
DELIMITER ;
CALL sp_check_employee_income('NGUYEN VAN A',11000000);

