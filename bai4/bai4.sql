create table users (
	user_id int primary key,
	user_name varchar(100) not null,
    phone int unique
);
-- Cách 1: thêm cột mới rồi xóa cột cũ
alter table users add column phone_new varchar(50);
alter table users drop column phone;

-- Cách 2: dùng modify đè lên 
alter table users 
modify column phone varchar(50);