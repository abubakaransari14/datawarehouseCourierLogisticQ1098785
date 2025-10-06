CREATE VIEW abubakarXDB.v_total_bookings AS
SELECT 
    c.customer_id, 
    c.company_name, 
    COUNT(b.booking_id) AS total_bookings
FROM abubakarXDB.customers c
LEFT JOIN abubakarXDB.bookings b 
    ON c.customer_id = b.customer_id
GROUP BY c.customer_id, c.company_name;

CREATE VIEW abubakarXDB.v_monthly_shipments AS
SELECT 
    DATE_FORMAT(created_at,'%Y-%m') AS month, 
    COUNT(booking_id) AS total_bookings
FROM abubakarXDB.bookings
GROUP BY month;

select * from abubakarXDB.v_total_bookings;
select * from abubakarXDB.v_monthly_shipments;
