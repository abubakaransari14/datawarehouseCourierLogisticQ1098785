SELECT c.customer_id, c.company_name,
       COUNT(b.booking_id) AS TotalShipments,
       SUM(b.price) AS TotalRevenue
FROM abubakarXDB.customers c, abubakarXDB.bookings b
WHERE c.customer_id = b.customer_id
GROUP BY c.customer_id, c.company_name;

CREATE INDEX idx_bookingsCustomer ON abubakarXDB.bookings(customer_id);

-- rewrite the query
SELECT 
    c.customer_id, 
    c.company_name,
    COUNT(b.booking_id) AS TotalShipments,
    SUM(b.price) AS TotalRevenue
FROM abubakarXDB.customers c
INNER JOIN abubakarXDB.bookings b 
    ON c.customer_id = b.customer_id
GROUP BY c.customer_id, c.company_name
ORDER BY TotalRevenue DESC;


