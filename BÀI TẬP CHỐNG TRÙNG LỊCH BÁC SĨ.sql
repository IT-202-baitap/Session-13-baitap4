DELIMITER //

CREATE TRIGGER trigger_prevent_double_booking_insert
BEFORE INSERT ON Appointments
FOR EACH ROW
BEGIN

    DECLARE appointment_count INT DEFAULT 0;

    SELECT COUNT(*)
    INTO appointment_count
    FROM Appointments
    WHERE doctor_id = NEW.doctor_id
    AND appointment_date = NEW.appointment_date
    AND status <> 'Cancelled';

    IF appointment_count > 0 THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Loi: Bac si da co lich hen vao khung gio nay';

    END IF;

END //

DELIMITER ;

DELIMITER //

CREATE TRIGGER trigger_prevent_double_booking_update
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN

    DECLARE appointment_count INT DEFAULT 0;

    SELECT COUNT(*)
    INTO appointment_count
    FROM Appointments
    WHERE doctor_id = NEW.doctor_id
    AND appointment_date = NEW.appointment_date
    AND status <> 'Cancelled'
    AND appointment_id <> OLD.appointment_id;

    IF appointment_count > 0 THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Loi: Bac si da co lich hen vao khung gio nay';

    END IF;

END //

DELIMITER ;
-- kich bản 1 
INSERT INTO Appointments(
    appointment_id,
    patient_id,
    doctor_id,
    appointment_date,
    status
)
VALUES(
    107,
    1,
    101,
    '2026-07-01 09:00:00',
    'Pending'
);
-- kịch bản 2
INSERT INTO Appointments(
    appointment_id,
    patient_id,
    doctor_id,
    appointment_date,
    status
)
VALUES(
    108,
    2,
    101,
    '2026-06-10 08:30:00',
    'Pending'
);
-- kịch bản 3 
INSERT INTO Appointments(
    appointment_id,
    patient_id,
    doctor_id,
    appointment_date,
    status
)
VALUES(
    109,
    1,
    101,
    '2026-05-02 10:00:00',
    'Pending'
);
-- kịch bản 4
UPDATE Appointments
SET status = 'Completed'
WHERE appointment_id = 104;