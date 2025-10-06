-- Rider Assignments
INSERT INTO abubakarXDB.rider_assignments (booking_id, rider_id, assigned_by, assigned_at, status_id)
VALUES
(21,7,2,NOW(),2),
(22,8,2,NOW(),2),
(23,7,3,NOW(),2),
(24,9,2,NOW(),2),
(25,8,3,NOW(),2),
(26,7,2,NOW(),2),
(27,9,3,NOW(),2),
(28,8,2,NOW(),2),
(29,7,2,NOW(),2),
(30,9,3,NOW(),2),
(31,7,2,NOW(),2),
(32,8,3,NOW(),2),
(33,9,2,NOW(),2),
(34,7,2,NOW(),2),
(35,8,3,NOW(),2),
(36,9,2,NOW(),2),
(37,7,3,NOW(),2),
(38,8,2,NOW(),2),
(39,9,3,NOW(),2),
(40,7,2,NOW(),2);

-- Manifests 
INSERT INTO abubakarXDB.manifests (booking_id, created_by, manifest_date, comments)
VALUES
(21,2,NOW(),'Manifest created for CN001'),
(24,2,NOW(),'Manifest created for CN004'),
(25,3,NOW(),'Manifest created for CN005'),
(29,2,NOW(),'Manifest created for CN009'),
(40,2,NOW(),'Manifest created for CN020');

-- De-Manifests
INSERT INTO abubakarXDB.demanifests (booking_id, created_by, demanifest_date, reason)
VALUES
(22,3,NOW(),'Incorrect weight'),
(23,2,NOW(),'Address change'),
(37,3,NOW(),'Weight mismatch');










-- Arrivals
INSERT INTO abubakarXDB.arrivals (booking_id, received_by, arrival_city_id, arrival_date, comments)
VALUES
(31,2,2,NOW(),'Arrived at destination city'),
(32,3,3,NOW(),'Arrived at destination city'),
(38,2,19,NOW(),'Arrived at destination city');


-- De-Arrivals
INSERT INTO abubakarXDB.dearrivals (booking_id, handled_by, dearrival_city_id, dearrival_date, reason)
VALUES
(27,2,2,NOW(),'Customer not available'),
(35,3,6,NOW(),'Routing error');








