DELIMITER //
CREATE PROCEDURE sp_classify_student(IN avgscore DECIMAL(4,2), OUT ability VARCHAR(50))
BEGIN
	DECLARE cmt_ability VARCHAR(100);
    CASE 
        WHEN avgscore >= 8.0 THEN SET cmt_ability ='Giỏi';
        WHEN 8.0 > avgscore >= 6.5 THEN SET cmt_ability ='Khá';
        WHEN 6.5 > avgscore >= 5.5 THEN SET cmt_ability ='Trung bình';
        ELSE SET cmt_ability = 'Yếu';
    END CASE;
   SET ability = cmt_ability;
END //
DELIMITER ;

CALL sp_classify_student(6.5,@hoc_luc);
SELECT @hoc_luc AS 'Xếp Loại';