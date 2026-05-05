-- Input:
-- p_total_cost (DECIMAL): Tổng chi phí
-- p_patient_type (VARCHAR): Loại bệnh nhân ('BHYT', 'VIP', 'THUONG')
-- Output:
-- p_amount_due (DECIMAL - OUT): Số tiền phải thu
-- p_message (VARCHAR - OUT): Thông báo kết quả
-- IN: nhận dữ liệu đầu vào
-- OUT: trả về kết quả tính toán và thông báo
DROP PROCEDURE IF EXISTS CalculatePayment;
DELIMITER //
CREATE PROCEDURE CalculatePayment(
    IN p_total_cost DECIMAL(12,2),
    IN p_patient_type VARCHAR(20),
    OUT p_amount_due DECIMAL(12,2),
    OUT p_message VARCHAR(255)
)
BEGIN

    IF p_total_cost < 0 THEN
        SET p_amount_due = 0;
        SET p_message = 'Lỗi: Chi phí không hợp lệ';

    ELSE
        CASE p_patient_type
            WHEN 'BHYT' THEN
                SET p_amount_due = p_total_cost * 0.2;

            WHEN 'VIP' THEN
                SET p_amount_due = p_total_cost * 0.9;

            WHEN 'THUONG' THEN
                SET p_amount_due = p_total_cost;

            ELSE
                SET p_amount_due = 0;
                SET p_message = 'Lỗi: Loại bệnh nhân không hợp lệ';
        END CASE;

      
        IF p_message IS NULL THEN
            SET p_message = 'Đã tính toán xong';
        END IF;
    END IF;

END //
DELIMITER ;


CALL CalculatePayment(1000000, 'BHYT', @amount, @msg);
SELECT @amount, @msg;