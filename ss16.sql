create database mini_ss16;
use mini_ss16;

create table Vehicles (
	vehicle_id varchar(5) primary key,
    vehicle_name varchar(50),
    vehicle_type varchar(50),
    daily_rate decimal(10,2) check(daily_rate > 0),
    status varchar(50) default 'Available'
);

create table Clients (
	client_id varchar(5) primary key,
    full_name varchar(50),
    citizen_id int unique,
    phone_number int,
    register_date date default(current_date())
);

create table Rentals (
	rental_id varchar(5) primary key,
    client_id varchar(5),
    foreign key (client_id) references Clients(client_id),
    vehicle_id varchar(5),
    foreign key (vehicle_id) references Vehicles(vehicle_id),
    start_date date, -- ngày thuê
    expected_return_date date, -- ngày dự kiến trả
    total_amount decimal(10,2) check(total_amount >= 0),
    status varchar(50) default 'Active'
);

create table Payments (
	payment_id varchar(5) primary key,
    rental_id varchar(5),
    foreign key (rental_id) references Rentals(rental_id),
    payment_date date,
    amount decimal(10,2) check(amount > 0), 
    method varchar(50) -- phương thức
);

create table Maintenance_Logs(
	log_id int auto_increment primary key,
    vehicle_id varchar(5),
    foreign key (vehicle_id) references Vehicles(vehicle_id),
	description text,
    maintenance_date date,
    cost decimal(10,2) default 0 check(cost >= 0) 
);

insert into Vehicles(vehicle_id, vehicle_name, vehicle_type, daily_rate, status)
values	('V001', 'Toyota Vios', 'Sedan', 700000, 'Available'),
		('V002', 'Hyundai Tucson', 'SUV', 1200000, 'Rented'),
        ('V003', 'Ford Transit', 'Van', 1800000, 'Available'),
        ('V004', 'Mazda CX5', 'SUV', 1300000, 'Maintenance'),
        ('V005', 'Kia Morning', 'Hatchback', 500000, 'Available');

insert into Clients(client_id, full_name, citizen_id, phone_number,register_date)
values  ('C001', 'Nguyen Van An', '001199900001', 0901112223, '2024-01-15'),
		('C002', 'Tran Thi Bich', '001198800002', 0988877766, '2024-06-20'),
        ('C003', 'Le Hoang Nam', '001200000003', 0903334445, '2025-03-10'),
        ('C004', 'Nguyen Minh Duc', '001199500004', 0355556667, '2023-12-05'),
        ('C005', 'Pham Thu Ha', '001200100005', 0779998881, '2026-01-01');


insert into Rentals(rental_id, client_id, vehicle_id, start_date, expected_return_date, total_amountstatus)
values ('R001', 'C001', 'V002', '2025-01-10', '2025-01-15', 6000000, 'Active'),
		('R002', 'C002', 'V001', '2025-02-05', '2025-02-08', 2100000, 'Completed'),
        ('R003', 'C003', 'V003', '2025-03-12', '2025-03-15', 5400000, 'Completed'),
        ('R004', 'C004', 'V005', '2024-12-20', '2024-12-22', 1000000, 'Completed'),
        ('R005', 'C005', 'V004', '2026-01-05', '2026-01-10', 6500000, 'Cancelled');
        
insert into Payments(payment_id, rental_id, payment_date, amount, method)
values ('P001', 'R002', '2025-02-08', 2100000, 'Cash'),
		('P002', 'R003', '2025-03-15', 5400000, 'Transfer'),
        ('P003', 'R004', '2024-12-22', 1000000, 'Cash'),
        ('P004', 'R001', '2025-01-10', 3000000, 'Transfer'),
        ('P005', 'R005', '2026-01-05', 2000000, 'Cash');

insert into Maintenance_Logs(log_id, vehicle_id, description, maintenance_date, cost)
values ('1', 'V004', 'Bao duong dong co', '2025-12-01', 1500000),
		('2', 'V001', 'Thay dau may', '2023-11-15', 300000),
        ('3', 'V003', 'Kiem tra phanh', '2024-05-20', 700000),
        ('4', 'V005', 'Ve sinh noi that', '2023-10-10', 200000),
        ('5', 'V002', 'Sua dieu hoa', '2025-01-05', 900000);
        
-- Câu Update
-- Viết câu lệnh tăng giá thuê theo ngày thêm 10% cho các xe thuộc loại 'SUV'.

update Vehicles
set daily_rate = daily_rate * 1.1
where vehicle_type = 'SUV';
-- kiểm tra câu update
select * from Vehicles;

-- Câu Delete
-- Viết câu lệnh xóa các nhật ký bảo trì có chi phí dưới 500000 VNĐ và thực hiện trước ngày '2024-01-01'.

delete from Maintenance_Logs
where cost < 500000 and maintenance_date < '2024-01-01';
-- kiểm tra câu delete
select * from Maintenance_Logs;
-- Câu 1
-- Liệt kê danh sách các đơn thuê có ngày thuê trong quý 1 năm 2025.
-- Gợi ý: quý 1 năm 2025 tính từ '2025-01-01' đến '2025-03-31'.

select rental_id, start_date
from Rentals
where start_date between '2025-01-01' and '2025-03-31';

-- kiểm tra c1
select * from Rentals;

-- Câu 2
-- Lấy thông tin khách hàng gồm:
-- Họ tên
-- Số điện thoại
-- Điều kiện:
-- Tên bắt đầu bằng chữ 'Nguyen'.
-- Ngày đăng ký trước năm 2025.

select full_name, phone_number
from Clients
where full_name = '%Nguyen' and register_date < 2025;

-- kiểm tra c2
select * from Clients;

-- Câu 3
-- Tìm loại xe được khách hàng thuê nhiều nhất.
-- Kết quả gồm:
-- Loại xe
-- Số lượt thuê

select vehicle_type, count(vehicle_id)
from Vehicles;

-- PHẦN 4: INDEX VÀ VIEW — 10 ĐIỂM
-- Câu 1
-- Tạo Composite Index tên idx_rental_dates trên bảng Rentals cho hai cột:
-- start_date
-- expected_return_date

create index idx_rental_dates on Rentals (start_date, expected_return_date);
-- kiểm tra c1
show index from Rentals;

-- Tạo View tên vw_vehicle_status_summary hiển thị:
-- Tên xe
-- Loại xe
-- Tổng số lần đã được thuê
-- Tổng doanh thu mà xe đó mang lại
-- Yêu cầu: sử dụng LEFT JOIN để hiển thị cả xe chưa từng được thuê.

create view vw_vehicle_status_summary AS
select vehicles.vehicle_name, vehicles.vehicle_type, COUNT(rentals.rental_id) AS total_rentals, IFNULL(SUM(payments.amount), 0) AS total_revenue
from vehicles
left join rentals on rentals.vehicle_id = vehicles.vehicle_id
left join payments on payments.rental_id = rentals.rental_id
group by vehicles.vehicle_id, vehicles.vehicle_name, vehicles.vehicle_type; 
-- kiểm tra
select * from vw_vehicle_status_summary;
-- Viết Trigger trg_after_payment_insert.
-- Khi một bản ghi thanh toán mới được thêm vào bảng Payments, tự động:
-- Cập nhật trạng thái đơn thuê tương ứng trong bảng Rentals thành 'Completed'.
-- Cập nhật trạng thái xe tương ứng trong bảng Vehicles thành 'Available'.

delimiter $$

create trigger trg_after_payment_insert
after insert on payments
for each row
begin

update rentals
set rental_status = 'completed'
where rental_id = new.rental_id;

update vehicles
set vehicle_status = 'available'
where vehicle_id = (
select vehicle_id
from rentals
where rental_id = new.rental_id
);

end $$

delimiter ;

-- kiểm tra rentals
select * from rentals;

-- kiểm tra vehicles
select * from vehicles;

insert into payments(payment_id, rental_id, amount, payment_date)
values (1, 101, 500000, now());

select * from rentals where rental_id = 101;

select * from vehicles
where vehicle_id = (
select vehicle_id
from rentals
where rental_id = 101
);





