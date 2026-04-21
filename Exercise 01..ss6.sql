/*SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED' AND SUM(total_price) > 0
GROUP BY city;
*/
-- ko thể gộp sum vào where
drop database baitapss6;
create database baiTapss6;
use baiTapss6;
create table Bookings(
    id int auto_increment primary key,
    city varchar(200) not null,
    total_price decimal (10,2) default 0,
    status varchar(50) default 'COMPLETED'
);


insert into Bookings(city, total_price, status)
values
('Đà nẵng', 5, 'COMPLETED'),
('Nha Trang', 3, 'COMPLETED'),
('Hà Nội', 0, 'CANCELLED');

SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED' 
GROUP BY city
HAVING revenue > 0;
