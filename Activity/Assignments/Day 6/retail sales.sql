create database Retail_Sales;

use Retail_Sales;

create table customers(
customerid int primary key,
customername varchar(50),
city varchar(30),
email varchar(50),
phone varchar(15));

create table products(
productid int primary key,
productname varchar(50),
category varchar(30),
price decimal(10,2));

create table orders(
orderid int primary key,
customerid int ,
orderdate date,
foreign key (customerid) references customers(customerid));

create table orderitems(
itemid int primary key ,
orderid int,
productid int,
quantity int ,
foreign key(orderid) references orders(orderid),
foreign key (productid) references products(productid));

create table payments(
paymentid int primary key,
orderid int,
paymentdate date,
paymentstatus varchar(20),
amount decimal(10,2),
foreign key (orderid) references orders(orderid));

insert into  customers values
(01, 'Sanjay', 'Salem', 'sanjay@gmail.com', '9876543210'),
(02, 'Shalini', 'Chennai', 'shalini@gmail.com', '9876543211'),
(03, 'Naveen', 'Coimbatore', 'naveen@gmail.com', '9876543212'),
(04, 'Varsha', 'Salem', 'varsha@gmail.com', '9876543213'),
(05, 'Manoj', 'Madurai', 'manoj@gmail.com', '9876543214'),
(06, 'Deepak', 'Trichy', 'deepak@gmail.com', '9876543215'),
(07, 'Harish', 'Erode', 'harish@gmail.com', '9876543216'),
(08, 'Harini', 'Tiruppur', 'harini@gmail.com', '9876543217'),
(09, 'Gokul', 'Vellore', 'gokul@gmail.com', '9876543218'),
(10, 'Keerthi', 'Thanjavur', 'keerthi@gmail.com', '9876543219');

    
insert into products values
(01, 'Laptop', 'Electronics', 50000),
(02, 'Mobile', 'Electronics', 20000),
(03, 'Headphones', 'Electronics', 2000),
(04, 'Shoes', 'Fashion', 3000),
(05, 'Watch', 'Fashion', 5000),
(06, 'Chair', 'Furniture', 4000),
(07, 'Table', 'Furniture', 7000),
(08, 'Bag', 'Fashion', 1500);

insert into orders values
(01, 01, '2026-01-05'),
(02, 02, '2026-01-10'),
(03, 01, '2026-01-15'),
(04, 03, '2026-02-02'),
(05, 04, '2026-02-10'),
(06, 01, '2026-02-15'),
(07, 02, '2026-03-01'),
(08, 05, '2026-03-05'),
(09, 03, '2026-03-10'),
(10, 01, '2026-03-15'),
(11, 06, '2026-04-01'),
(12, 02, '2026-04-05'),
(13, 04, '2026-04-10'),
(14, 07, '2026-04-15'),
(15, 05, '2026-05-01');

insert into orderitems values
(01, 01, 01, 1),
(02, 01, 03, 2),
(03, 02, 02, 1),
(04, 02, 08, 2),
(05, 03, 04, 2),
(06, 03, 05, 1),
(07, 04, 01, 1),
(08, 04, 06, 2),
(09, 05, 02, 2),
(10, 05, 03, 1),
(11, 06, 07, 1),
(12, 06, 08, 2),
(13, 07, 01, 1),
(14, 07, 04, 1),
(15, 08, 05, 2),
(16, 08, 06, 1),
(17, 09, 02, 1),
(18, 09, 03, 3),
(19, 10, 01, 1),
(20, 10, 07, 1),
(21, 11, 08, 3),
(22, 11, 04, 1),
(23, 12, 02, 2),
(24, 12, 05, 1),
(25, 13, 06, 2),
(26, 13, 07, 1),
(27, 14, 03, 2),
(28, 14, 08, 1),
(29, 15, 01, 1),
(30, 15, 05, 2);

insert into payments values
(01, 01, '2026-01-05', 'Paid', 54000),
(02, 02, '2026-01-10', 'Paid', 23000),
(03, 03, '2026-01-15', 'Paid', 11000),
(04, 04, '2026-02-02', 'Paid', 58000),
(05, 05, '2026-02-10', 'Paid', 42000),
(06, 06, '2026-02-15', 'Paid', 10000),
(07, 07, '2026-03-01', 'Pending', 53000),
(08, 08, '2026-03-05', 'Paid', 14000),
(09, 09, '2026-03-10', 'Paid', 26000),
(10, 10, '2026-03-15', 'Paid', 57000),
(11, 11, '2026-04-01', 'Pending', 7500),
(12, 12, '2026-04-05', 'Paid', 45000),
(13, 13, '2026-04-10', 'Paid', 15000);
select * from orders;
select *from orderitems;
select * from products;
select * from payments;
select * from customers;

select p.productid ,p.productname,
sum(p.price *oi.quantity)as totalrevenue
from products p join orderitems oi on p.productid =oi.productid
group by p.productid,p.productname
order by totalrevenue desc
limit 5;

select c.customerid , c.customername,count(o.orderid) as
ordercount from customers c join orders o on o.customerid = c.customerid
group by c.customerid having ordercount >3;

select * from orders o 
left join payments p on p.orderid=o.orderid
where p.paymentid is null;

select * from customers c 
left join orders o on c.customerid = o.customerid
where o.orderid is null;

select p.category , sum(p.price * oi.quantity) as
 revenue from products p join orderitems 
 oi on oi.productid = p.productid
 group by p.category;
 
 select o.orderdate ,
 sum(p.price * oi.quantity) as totalsales 
 from orders o 
 join orderitems oi on o.orderid = oi.orderid
 join products p on oi.productid = p.productid
 group by o.orderdate
 order by totalsales desc 
 limit 1;
 
 select upper(customername) as customername,
 concat(customername,' - ',city) as customerdetails
 from customers;
 
 select orderid,orderdate, datediff(now(), orderdate) as dayspasses from orders;

 select productname, round(price,2) as productprice from products;

   
    
   