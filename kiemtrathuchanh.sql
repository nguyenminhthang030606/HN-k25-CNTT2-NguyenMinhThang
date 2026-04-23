-- drop database BookStoreDB;
create database BookStoreDB;
use BookStoreDB;

create table category (
	category_id int  PRIMARY KEY auto_increment NOT NULL,
    category_name VARCHAR(100) not null,
    description varchar(225)

);
create table Book (
	book_id int primary key auto_increment not null,
    title varchar(100) not null,
    status int default 1,
    publish_date date ,
    price decimal(18,2),
    category_id int,
    foreign key(category_id) references Category(category_id)
);

create table BookOrder (
    order_id int primary key auto_increment not null,
    customer_name varchar(100) not null,
    book_id int,  -- ✅ thêm cột này
    order_date date default (current_date()),
    delivery_date date,
    
    foreign key (book_id) references Book(book_id) on delete cascade,
    
    constraint chk_delivery_date
    check (delivery_date >= order_date)
);

alter table book
add column author_name varchar(100) not null;
alter table BookOrder
modify column customer_Name varchar(200);

insert into category values
(1, 'IT & Tech', 'Sách lập trình'),
(2, 'Business', 'Sách kinh doanh'),
(3, 'Novel', 'Tiểu thuyết');

insert into book values
(1, 'Clean Code', 1, '2020-05-10', 500000, 1, 'Robert C. Martin'),
(2, 'Đắc Nhân Tâm', 0, '2018-08-20', 150000, 2, 'Dale Carnegie'),
(3, 'JavaScript Nâng cao', 1, '2023-01-15', 350000, 1, 'Kyle Simpson'),
(4, 'Nhà Giả Kim', 0, '2015-11-25', 120000, 3, 'Paulo Coelho');

insert into bookorder values
(101, 'Nguyen Hai Nam', 1, '2025-01-10', '2025-01-15'),
(102, 'Tran Bao Ngoc', 3, '2025-02-05', '2025-02-10'),
(103, 'Le Hoang Yen', 4, '2025-03-12', null);

update book
set price = price + 50000
where category_id = 1;

update bookorder
set delivery_date = '2025-12-31'
where delivery_date is null;

delete from bookorder
where order_date < '2025-02-01';

select
	title ,
    author_Name ,
    case 
		when status = 1 then 'còn bảng'
		else 'hết hàng'
        end as status_name
	from book;
    
select 
    upper(title) as title_upper,
    year(curdate()) - year(publish_date) as so_nam_xuat_ban
from book;

select
	b.title,
    b.price,
    b.category_name
    from book b
inner join category c
on b.category_id = c.category_id;