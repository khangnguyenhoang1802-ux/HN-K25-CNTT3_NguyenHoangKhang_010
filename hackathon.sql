create database hackathon;
use hackathon;

-- PHẦN 1: Tạo CSDL và các bảng:
-- I. Tạo bảng
-- Mô tả cấu trúc các bảng:
-- 1. Bảng Movies (Phim)
create table movies(
	movie_id varchar(5) primary key,
    title varchar(100) not null unique,
    duration int not null, 
    category varchar(50) not null
);

-- 2. Bảng Showtimes (Suất chiếu)
create table showtimes(
	show_id varchar(5) primary key,
    movie_id varchar(5) not null,
    room_name varchar(50) not null,
    start_time datetime not null,
	ticket_price decimal(10, 2) not null,
    foreign key (movie_id) references movies(movie_id)
);

-- 3. Bảng Customers (Khách hàng)
create table customers(
	customer_id varchar(5) primary key,
    full_name varchar(100) not null,
    email varchar(100) not null unique,
    phone varchar(15) not null unique
);

-- 4. Bảng Tickets (Vé xem phim)
create table tickets(
	ticket_id int primary key auto_increment,
    show_id varchar(5) not null,
    customer_id varchar(5) not null,
    seat_number varchar(10) not null unique,
    status varchar(20) not null,
    foreign key (show_id) references showtimes(show_id),
    foreign key (customer_id) references customers(customer_id)
);

-- Chèn dữ liệu 
-- Bảng movies
insert into movies(movie_id, title, duration, category)
value 	('M01', 'Avatar 2', 190, 'Hành động'),
		('M02', 'Joker', 120, 'Tâm lý'),
        ('M03', 'Toy Story 4', 100, 'Hoạt hình'),
        ('M04', 'Interstellar', 169, 'Khoa học');

-- Bảng showtimes
insert into showtimes(show_id, movie_id, room_name, start_time, ticket_price)
value 	('S01', 'M01', 'Cinema 01', '2025-10-01 19:00:00', '120000.00'),
		('S02', 'M02', 'Cinema 02', '2025-10-01 20:00:00', '90000.00'),
        ('S03', 'M03', 'Cinema 01', '2025-10-02 09:00:00', '80000.00'),
        ('S04', 'M04', 'Cinema 03', '2025-10-02 14:00:00', '150000.00'); 
        
-- Bảng customers        
insert into customers(customer_id, full_name, email, phone)
value	('C01', 'Nguyễn Văn An', 'an.nv@gmail.com', '0911111111'),
		('C02', 'Nguyễn Thị Mai', 'mai.nt@gmail.com', '0922222222'),
        ('C03', 'Trần Quang Hải', 'hai.tq@gmail.com', '0933333333');

-- Bảng tickets        
insert into tickets(ticket_id, show_id, customer_id, seat_number, status)
value	(1, 'S01', 'C01', 'A01', 'Booked'),
		(2, 'S02', 'C02', 'B05', 'Booked'),
        (3, 'S01', 'C03', 'A02', 'Cancelled'),
        (4, 'S04', 'C01', 'C10', 'Booked'),
        (5, 'S03', 'C02', 'D01', 'Booked');

-- 3. Suất chiếu 'S01' đang rất hot, hãy tăng giá vé (ticket_price) lên 10%.
update showtimes
set ticket_price = ticket_price*1.1
where show_id = 'S01';

-- 4. Cập nhật số điện thoại của khách hàng 'Nguyễn Văn An' thành '0988888888'.
set sql_safe_updates = 0;
update customers
set phone = '0988888888'
where full_name = 'Nguyễn Văn An';

-- 5. Xóa tất cả các vé trong bảng Tickets có trạng thái là 'Cancelled'.
delete tickets 
from tickets
where status = 'Cancelled';

-- 6. Liệt kê danh sách các phim có thời lượng (duration) trên 120 phút..
select * from movies 
where duration > 120;

-- 7. Lấy thông tin full_name, email của những khách hàng có tên chứa từ khóa 'Mai'.
select full_name, email
from customers
where full_name like '%Mai%';

-- 8. Hiển thị danh sách các suất chiếu gồm show_id, room_name, start_time, sắp xếp theo start_time giảm dần
select show_id, room_name, start_time
from showtimes
order by start_time desc;

-- 9. Lấy ra 3 suất chiếu có giá vé (ticket_price) cao nhất trong rạp
select show_id, movie_id, room_name, start_time, ticket_price
from showtimes
order by ticket_price desc
limit 3;

-- 10. Hiển thị title, duration từ bảng Movies, bỏ qua 1 phim đầu tiên và lấy 2 phim tiếp theo.
select title, duration 
from movies
limit 2
offset 1;

-- 11. Hiển thị danh sách gồm: ticket_id, full_name (khách hàng), title (phim) và seat_number. Chỉ lấy các vé có trạng thái 'Booked'.
select t.ticket_id, c.full_name, m.title, t.seat_number
from tickets t
join customers c
join movies m
where status = 'Booked';

-- 12. Liệt kê tất cả các Phim (Movies) và start_time tương ứng của phim đó. Hiển thị cả những phim chưa có suất chiếu nào .
select m.movie_id, m.title, m.duration, m.category, s.start_time
from movies m
left join showtimes s 
on m.movie_id = s.movie_id;

-- 13. Tính tổng số vé đã bán theo từng trạng thái (status). Kết quả gồm: status và Total_Tickets
-- 16. Hiển thị full_name và phone của những khách hàng đã từng mua vé xem phim 'Avatar 2'.
select c.full_name, c.phone
from customers c
join movies m
where title = 'Avatar 2';