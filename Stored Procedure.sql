-- Procedures
DELIMITER $$
CREATE PROCEDURE abubakarXDB.get_customers()
BEGIN
    SELECT * FROM abubakarXDB.customers LIMIT 20;
END$$
DELIMITER ;

DELIMITER $$
CREATE PROCEDURE abubakarXDB.get_bookings_by_customer(IN cust INT)
BEGIN
    SELECT * FROM abubakarXDB.bookings WHERE customer_id = cust;
END$$
DELIMITER ;

CALL abubakarXDB.get_bookings_by_customer(9);
CALL abubakarXDB.get_customers();