-- Trigger on bookings delete
DELIMITER $$
CREATE TRIGGER abubakarXDB.trg_backup_booking_delete
BEFORE DELETE ON abubakarXDB.bookings
FOR EACH ROW
BEGIN
    INSERT INTO abubakarXDB.bookings_backup
    (booking_id, cn_no, customer_id, booked_by, parcel_type_id, weight_kg, price, origin_city_id, dest_city_id, current_status_id, comments, created_at, updated_at, backup_status)
    VALUES
    (OLD.booking_id, OLD.cn_no, OLD.customer_id, OLD.booked_by, OLD.parcel_type_id, OLD.weight_kg, OLD.price, OLD.origin_city_id, OLD.dest_city_id, OLD.current_status_id, OLD.comments, OLD.created_at, OLD.updated_at, 'DEL');
END$$
DELIMITER ;

select * from abubakarXDB.bookings_backup;
DELETE FROM abubakarXDB.pickups WHERE pickup_id = 6;
DELETE FROM abubakarXDB.rider_assignments WHERE assignment_id = 6;
DELETE FROM abubakarXDB.bookings WHERE booking_id = 26;
select * from abubakarXDB.bookings_backup;