-- Total Revenue Parcel Type and City
SELECT 
    pt.type_name AS ParcelType,
    ci.city_name AS OriginCity,
    SUM(b.price) AS TotalRevenue,
    COUNT(b.booking_id) AS TotalBookings
FROM abubakarXDB.bookings b
LEFT JOIN abubakarXDB.parcel_types pt ON b.parcel_type_id = pt.parcel_type_id
LEFT JOIN abubakarXDB.cities ci ON b.origin_city_id = ci.city_id
GROUP BY pt.type_name, ci.city_name
ORDER BY TotalRevenue DESC;

-- Customer more than 2 Bookings
SELECT 
    c.customer_id,
    c.company_name,
    c.contact_name as FullName,
    COUNT(b.booking_id) AS TotalBookings
FROM abubakarXDB.customers c
JOIN abubakarXDB.bookings b ON c.customer_id = b.customer_id
GROUP BY c.customer_id, c.company_name
HAVING COUNT(b.booking_id) > 2
ORDER BY TotalBookings DESC;

-- Shipment status summary
SELECT 
    s.display_name AS Status,
    COUNT(b.booking_id) AS TotalShipments,
    CASE 
        WHEN COUNT(b.booking_id) > 5 THEN 'High Volume'
        WHEN COUNT(b.booking_id) BETWEEN 1 AND 2 THEN 'Moderate Volume'
        ELSE 'Low Volume'
    END AS VolumeCategory
FROM abubakarXDB.bookings b
JOIN abubakarXDB.statuses s ON b.current_status_id = s.status_id
GROUP BY s.display_name
ORDER BY TotalShipments DESC;


-- customer with above average shipment price
SELECT 
    c.customer_id,
    c.company_name,
    AVG(b.price) AS AvgShipmentValue
FROM abubakarXDB.customers c
JOIN abubakarXDB.bookings b ON c.customer_id = b.customer_id
GROUP BY c.customer_id, c.company_name
HAVING AVG(b.price) > (
    SELECT AVG(price) FROM abubakarXDB.bookings
)
ORDER BY AvgShipmentValue DESC;

-- Ranking Rider Performance
SELECT 
    ra.rider_id,
    u.full_name AS RiderName,
    COUNT(ra.booking_id) AS TotalDeliveries,
    RANK() OVER (ORDER BY COUNT(ra.booking_id) DESC) AS RiderRank
FROM abubakarXDB.rider_assignments ra
JOIN abubakarXDB.users u ON ra.rider_id = u.user_id
GROUP BY ra.rider_id, u.full_name;
