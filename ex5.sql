CREATE DATABASE HotelManagement;
USE HotelManagement;

CREATE TABLE Rooms (
    room_id INT PRIMARY KEY,
    room_name VARCHAR(100)
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    room_id INT,
    booking_date DATE
);

INSERT INTO Rooms (room_id, room_name) VALUES 
(1, 'Phòng 101 - Deluxe'),
(2, 'Phòng 102 - Suite'),
(3, 'Phòng 103 - Standard'),
(4, 'Phòng 104 - Villa');

INSERT INTO Bookings (booking_id, room_id, booking_date) VALUES 
(1, 1, '2025-01-01'),
(2, 2, '2025-02-01'),
(3, NULL, '2025-03-01');

SELECT 
    r.room_id, 
    r.room_name
FROM Rooms r
WHERE NOT EXISTS (
    SELECT 1 
    FROM Bookings b 
    WHERE b.room_id = r.room_id
);

SELECT 
    r.room_id, 
    r.room_name
FROM Rooms r
LEFT JOIN Bookings b ON r.room_id = b.room_id
WHERE b.room_id IS NULL;