USE  session08_DB;
CREATE TABLE employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    salary INT CHECK (salary BETWEEN 800000 AND 15000000),
    department VARCHAR(50)
);
INSERT INTO employees (full_name, salary, department) VALUES
('Nguyễn Văn A', 800000, 'Kế toán'),
('Trần Thị B', 5000000, 'Nhân sự'),
('Lê Văn C', 15000000, 'IT');

DELIMITER $$
CREATE PROCEDURE sp_check_employee_income( 
                                          IN fullname_in varchar(100),
										  IN salary_in INT
                                          )
		BEGIN 
                DECLARE salary_check VARCHAR(100);
                IF salary_in >= 15000000 THEN
                   SET salary_check = 'Thu nhập cao';
				ELSEIF salary_in > 8000000 THEN
				  SET salary_check = 'Thu nhập trung bình';
				ELSE
                SET salary_check = 'Thu nhập thấp';
		END IF;
        SELECT salary_check AS 'Mức thu nhập',
               fullname_in AS 'Tên nhân viên';
        END $$
DELIMITER ;

DROP PROCEDURE IF EXISTS sp_check_employee_income;

CALL sp_check_employee_income('Phạm Đức Hiếu',30000000);
                


