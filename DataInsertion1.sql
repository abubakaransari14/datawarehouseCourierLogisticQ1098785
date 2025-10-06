-- Insert Data (Roles, Departments, Countries, Cities, Parcel Types, Statuses)
INSERT INTO abubakarXDB.roles (role_name) VALUES
('Admin'),('Staff'),('Rider'),('Customer');

INSERT INTO abubakarXDB.departments (department_name) VALUES
('Operations'),('Support'),('Delivery');

INSERT INTO abubakarXDB.countries (country_code, country_name) VALUES
('PK','Pakistan'),('DE','Germany'),('SA','Saudi Arabia'),('IQ','Iraq'),('BD','Bangladesh'),
('TR','Turkey'),('US','USA'),('AU','Australia'),('NZ','New Zealand'),('IN','India'),
('GB','United Kingdom');

INSERT INTO abubakarXDB.cities (city_code, city_name, country_id) VALUES
('KHI','Karachi', 1),('LHE','Lahore', 1),('ISB','Islamabad', 1),
('BER','Berlin', 2),('MUN','Munich', 2),('HAM','Hamburg', 2),
('WAS','Washington', 7),('NYC','New York',7),
('DHA','Dhaka',5),('DEL','Delhi',10),('BLR','Bangalore',10),
('IST','Istanbul',6),('RIY','Riyadh',3),
('SYD','Sydney',8),('PER','Perth',8),
('LON','London',11),('MAN','Manchester',11),
('AKL','Auckland',9),('DAM','Dammam',3),('BAG','Baghdad',4),('PEW','Peshawar',1);

INSERT INTO abubakarXDB.parcel_types (type_name) VALUES
('Documents'),('Electronics'),('Clothing'),('Food'),('Others');

INSERT INTO abubakarXDB.statuses (status_key, display_name) VALUES
('BOK','Booked'),('PIC','Picked Up'),('ASN','Assigned'),('TRN','In Transit'),
('DEL','Delivered'),('ISS','Issue'),('MAN','Manifest Created'),('DMN','De-Manifested'),
('ARR','Arrived'),('DAR','De-Arrival');














-- Users records
INSERT INTO abubakarXDB.users (role_id, department_id, username, full_name, email, password_hash, phone)
VALUES
(1,NULL,'muhammadabubakar','Muhammad Abu Bakar Ansari','q1098785@students.berlinsbi.com','pass123','+491234567890'),
(2,1,'uzairansari','Uzair Ansari','uzairansari@gmail.com','pass123','+923001112233'),
(2,1,'umairansari','Umair Ansari','umairansari@hotmail.com','pass123','+923001112234'),
(2,2,'muhammadbilal','Muhammad Bilal','muhammadbilal@yahoo.com','pass123','+923001112235'),
(2,2,'ubaidansari','Ubaid Ansari','ubaidansari@gmail.com','pass123','+923001112236'),
(2,1,'muhammadhassan','Muhammad Hassan','muhammadhassan@hotmail.com','pass123','+923001112237'),
(3,3,'muhammadmehmood','Muhammad Mehmood','muhammadmehmood@gmail.com','pass123','+923001112238'),
(3,3,'muhammadmairaj','Muhammad Mairaj','muhammadmairaj@gmail.com','pass123','+966501112233'),
(3,3,'muhammadfauzan','Muhammad Fauzan','muhammadfauzan@gmail.com','pass123','+923001112239'),
(3,3,'alex','Alex','alex@gmail.com','pass123','+491511223344'),
(3,3,'bara','Bara','bara@gmail.com','pass123','+964701112233'),
(4,NULL,'memo','Memo','memo@gmail.com','pass123','+491523334455'),
(4,NULL,'marvin','Marvin','marvin@gmail.com','pass123','+49401234567'),
(4,NULL,'saqlainbasharat','Saqlain Basharat','saqlainbasharat@gmail.com','pass123','+923331112244'),
(4,NULL,'zaynmalik','Zayn Malik','zaynmalik@gmail.com','pass123','+12015551234'),
(4,NULL,'fatima','Fatima','fatima@gmail.com','pass123','+923001113333'),
(4,NULL,'asma','Asma Khan','asma@gmail.com','pass123','+923001113334'),
(4,NULL,'roman','Roman Bhuiyan','roman@gmail.com','pass123','+8801712345678'),
(4,NULL,'bushra','Bushra','bushra@gmail.com','pass123','+905551112233'),
(4,NULL,'shahidafridi','Shahid Afridi','shahidafridi@gmail.com','pass123','+923001113335'),
(4,NULL,'muhammadamir','Muhammad Amir','muhammadamir@gmail.com','pass123','+923001113336');

-- Customers
INSERT INTO abubakarXDB.customers (user_id, company_name, contact_name, contact_phone, contact_email, billing_address)
VALUES
(12,'Memo GmbH','Memo','+491523334455','memo@gmail.com','Brandenburg, Germany'),
(13,'Marvin Co.','Marvin','+49401234567','marvin@gmail.com','Hamburg, Germany'),
(14,'Saqlain Enterprises','Saqlain Basharat','+923331112244','saqlainbasharat@gmail.com','Sialkot, Pakistan'),
(15,'Zayn Malik LLC','Zayn Malik','+12015551234','zaynmalik@gmail.com','Washington, USA'),
(16,'Fatima Traders','Fatima','+923001113333','fatima@gmail.com','Lahore, Pakistan'),
(17,'Asma Khan Ltd','Asma Khan','+923001113334','asma@gmail.com','Peshawar, Pakistan'),
(18,'Roman Bhuiyan Co.','Roman Bhuiyan','+8801712345678','roman@gmail.com','Dhaka, Bangladesh'),
(19,'Bushra Corp','Bushra','+905551112233','bushra@gmail.com','Istanbul, Turkey'),
(20,'Shahid Afridi Co.','Shahid Afridi','+923001113335','shahidafridi@gmail.com','Peshawar, Pakistan'),
(21,'Muhammad Amir Ltd','Muhammad Amir','+923001113336','muhammadamir@gmail.com','Gujranwala, Pakistan');

-- Bookings 
INSERT INTO abubakarXDB.bookings (cn_no, customer_id, booked_by, parcel_type_id, weight_kg, price, origin_city_id, dest_city_id, current_status_id, comments)
VALUES
('CN001',2,2,1,2.5,50,1,2,1,'Documents shipment'),
('CN002',3,3,2,1.0,30,2,3,2,'Electronics order'),
('CN003',4,2,3,5.2,100,3,4,3,'Clothing delivery'),
('CN004',5,2,4,0.8,25,4,5,4,'Food parcel'),
('CN005',6,3,5,3.0,75,5,6,5,'Misc items'),
('CN006',7,2,1,4.1,60,6,7,6,'Books delivery'),
('CN007',8,3,2,2.7,55,7,8,7,'Cosmetics shipment'),
('CN008',9,2,3,6.0,120,8,9,8,'Furniture order'),
('CN009',10,2,4,0.5,20,9,10,9,'Medicines'),
('CN010',2,3,5,1.2,35,10,11,10,'Toys delivery'),
('CN011',1,2,1,3.5,70,11,12,1,'Appliances shipment'),
('CN012',3,3,2,2.0,40,12,13,2,'Stationery order'),
('CN013',4,2,3,1.8,45,13,14,3,'Jewelry delivery'),
('CN014',5,2,4,7.0,150,14,15,4,'Sports equipment'),
('CN015',6,3,5,2.2,50,15,16,5,'Beverages parcel'),
('CN016',7,2,1,5.5,110,16,17,6,'Tools shipment'),
('CN017',8,3,2,1.1,25,17,18,7,'Accessories order'),
('CN018',9,2,3,2.8,60,18,19,8,'Shoes delivery'),
('CN019',10,3,4,3.3,75,19,20,9,'Art parcel'),
('CN020',1,2,5,0.9,30,20,1,10,'Gadgets shipment');


-- Pickups 
INSERT INTO abubakarXDB.pickups (booking_id, rider_id, picked_by_staff, pickup_status_id, pickup_type, comments)
VALUES
(21,7,NULL,2,'by_rider','Picked by rider 7'),
(22,8,NULL,2,'by_rider','Picked by rider 8'),
(23,7,NULL,2,'by_rider','Picked by rider 7'),
(24,9,NULL,2,'by_rider','Picked by rider 9'),
(25,8,NULL,2,'by_rider','Picked by rider 8'),
(26,7,NULL,2,'by_rider','Picked by rider 7'),
(27,9,NULL,2,'by_rider','Picked by rider 9'),
(28,8,NULL,2,'by_rider','Picked by rider 8'),
(29,7,NULL,2,'by_rider','Picked by rider 7'),
(30,9,NULL,2,'by_rider','Picked by rider 9'),
(31,7,NULL,2,'by_rider','Picked by rider 7'),
(32,8,NULL,2,'by_rider','Picked by rider 8'),
(33,9,NULL,2,'by_rider','Picked by rider 9'),
(34,7,NULL,2,'by_rider','Picked by rider 7'),
(35,8,NULL,2,'by_rider','Picked by rider 8'),
(36,9,NULL,2,'by_rider','Picked by rider 9'),
(37,7,NULL,2,'by_rider','Picked by rider 7'),
(38,8,NULL,2,'by_rider','Picked by rider 8'),
(39,9,NULL,2,'by_rider','Picked by rider 9'),
(40,7,NULL,2,'by_rider','Picked by rider 7');