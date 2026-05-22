CREATE DATABASE HotelDB;
CREATE SCHEMA hotel;
CREATE TABLE hotel.RoomTypes(
    room_type_id SERIAL PRIMARY KEY,
    type_name VARCHAR(50) NOT NULL UNIQUE,
    price_per_night NUMERIC(10,2) CHECK ( price_per_night > 0 ),
    max_capacity int check ( max_capacity > 0 )
);

/* Bang room*/
CREATE TABLE hotel.Rooms(
    room_id SERIAL PRIMARY KEY,
    room_number VARCHAR(10) NOT NULL UNIQUE,
    room_type_id int,
    CONSTRAINT fk_r_room_type_id FOREIGN KEY (room_type_id) REFERENCES hotel.RoomTypes(room_type_id),
    status VARCHAR(20) DEFAULT 'Available' CHECK ( status IN ('Available','Occupied','Maintenance') )
);

/*Bang Customers*/
CREATE TABLE hotel.Customers(
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone varchar(15) NOT NULL
);

/*Bảng bookings*/

CREATE TABLE hotel.Bookings(
    booking_id SERIAL PRIMARY KEY,
    customer_id int,
    room_id int,
    CONSTRAINT fk_bookings_customer FOREIGN KEY (customer_id) REFERENCES hotel.Customers(customer_id),
    CONSTRAINT fk_bookings_rooms FOREIGN KEY (room_id) REFERENCES hotel.Rooms(room_id),
    check_in DATE NOT NULL ,
    check_out DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'Peding'CHECK ( status IN('Pending','Confirmed','Cancelled') )

);

/*Bảng Payments*/
CREATE TABLE hotel.Payments(
  payment_id SERIAL PRIMARY KEY,
  booking_id int,
    CONSTRAINT fk_payment_booking FOREIGN KEY (booking_id) REFERENCES hotel.Bookings(customer_id),
    amount NUMERIC(10,2) CHECK ( amount >=0 ),
    payment_date DATE NOT NULL,
    method VARCHAR(20) DEFAULT 'Credit card' CHECK ( method IN ('Credit Card','Cash','Bank Transfer') )
);