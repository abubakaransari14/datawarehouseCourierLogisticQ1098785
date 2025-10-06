CREATE INDEX idx_cnno ON abubakarXDB.bookings(cn_no);
SHOW INDEX FROM abubakarXDB.bookings;
CREATE INDEX idx_riderID ON abubakarxdb.pickups(rider_id);
SHOW INDEX FROM abubakarXDB.pickups;










SELECT * FROM abubakarxdb.bookings;
-- UPDATE abubakarxdb.bookings SET customer_id = 2 WHERE booking_id = 22;


