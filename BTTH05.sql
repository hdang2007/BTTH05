DROP DATABASE IF EXISTS cine_magic;
CREATE DATABASE cine_magic;
USE cine_magic;

CREATE TABLE movies (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    duration_minutes INT NOT NULL CHECK (duration_minutes > 0),
    age_restriction INT DEFAULT 0 CHECK (age_restriction IN (0,13,16,18))
);

CREATE TABLE rooms (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    max_seats INT NOT NULL CHECK (max_seats > 0),
    status VARCHAR(20) DEFAULT 'active' CHECK (status IN ('active','maintenance'))
);

CREATE TABLE showtimes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    movie_id INT,
    room_id INT,
    show_time DATETIME NOT NULL,
    ticket_price DECIMAL(10,0) NOT NULL CHECK (ticket_price >= 0),
    FOREIGN KEY (movie_id) REFERENCES movies(id),
    FOREIGN KEY (room_id) REFERENCES rooms(id)
);

CREATE TABLE bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    showtime_id INT,
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    booking_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (showtime_id) REFERENCES showtimes(id)
);

INSERT INTO movies (title, duration_minutes, age_restriction) VALUES
('Avengers Secret Wars', 150, 13),
('The Batman 2', 140, 16),
('Final Destination 6', 110, 18),
('Inside Out 2', 100, 0);

INSERT INTO rooms (name, max_seats, status) VALUES
('Room A', 100, 'active'),
('Room B', 80, 'active'),
('Room C', 120, 'maintenance');

INSERT INTO showtimes (movie_id, room_id, show_time, ticket_price) VALUES
(1,1,'2026-05-10 18:00:00',120000),
(2,2,'2026-05-10 20:00:00',130000),
(3,1,'2026-05-11 22:00:00',150000),
(4,2,'2026-05-11 16:00:00',100000),
(1,1,'2026-05-12 19:00:00',125000);

INSERT INTO bookings (showtime_id, customer_name, phone) VALUES
(1,'Nguyen Van A','0123456789'),
(1,'Tran Thi B','0987654321'),
(2,'Le Van C','0111111111'),
(2,'Pham Thi D','0222222222'),
(3,'Hoang Van E','0333333333'),
(3,'Nguyen Van F','0444444444'),
(4,'Tran Thi G','0555555555'),
(4,'Le Van H','0666666666'),
(5,'Pham Thi I','0777777777'),
(5,'Hoang Van K','0888888888');

SELECT * FROM movies;
SELECT * FROM rooms;
SELECT * FROM showtimes;
SELECT * FROM bookings;

SELECT s.id, r.name, r.status
FROM showtimes s
JOIN rooms r ON s.room_id = r.id
WHERE r.status = 'maintenance';