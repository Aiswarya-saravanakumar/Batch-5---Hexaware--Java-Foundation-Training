create database Retail_Inventory_Management;
use  Retail_Inventory_Management;

create table Products(
sku varchar(50) primary key ,
product_name varchar(100) not null unique,
category varchar(100) not null);

create table Supplier(
supplier_id varchar(50) primary key,
supplier_name varchar(100) not null unique,
supplier_phone varchar(15) not null unique);

create table Warehouse (
    Warehouse_ID varchar(50) primary key,
    Warehouse_Name  varchar(100) not null unique);
    
create table Inventory(
sku varchar(50),
supplier_id varchar(50),
Warehouse_ID varchar(50),
Quantity int not null default 0,
Reorder_level int not null default 10,

primary key(sku,supplier_id,Warehouse_ID),

constraint chk_quantity check (Quantity >= 0),

    constraint fk_inventory_product
    foreign key (sku)
    references Products(sku)
    on delete restrict
    on update cascade,

    constraint fk_inventory_supplier
    foreign key (Supplier_ID)
	references Supplier(Supplier_ID)
    on delete restrict
    on update cascade,

    constraint fk_inventory_warehouse
	foreign key (Warehouse_ID)
	references Warehouse(Warehouse_ID)
	on delete restrict
    on update cascade);
    
    INSERT INTO Products VALUES
('SKU101', 'Laptop', 'Electronics'),
('SKU102', 'Mouse', 'Electronics'),
('SKU103', 'Keyboard', 'Electronics'),
('SKU104', 'Office Chair', 'Furniture'),
('SKU105', 'Office Table', 'Furniture'),
('SKU106', 'Notebook', 'Stationery'),
('SKU107', 'Pen', 'Stationery'),
('SKU108', 'Printer', 'Electronics'),
('SKU109', 'Monitor', 'Electronics'),
('SKU110', 'Water Bottle', 'Accessories');

INSERT INTO Supplier VALUES
('S01', 'TechWorld', '9876543210'),
('S02', 'DigitalHub', '9876500001'),
('S03', 'ComfortZone', '9876501234'),
('S04', 'WoodCraft', '9876501111'),
('S05', 'PaperPlus', '9876512340'),
('S06', 'PrintTech', '9876523450'),
('S07', 'DailyNeeds', '9876534560'),
('S08', 'SmartSupply', '9876543211'),
('S09', 'GlobalTraders', '9876543212'),
('S10', 'PrimeProducts', '9876543213');

INSERT INTO Warehouse VALUES
('W01', 'Chennai'),
('W02', 'Bangalore'),
('W03', 'Hyderabad'),
('W04', 'Salem'),
('W05', 'Coimbatore'),
('W06', 'Madurai'),
('W07', 'Trichy'),
('W08', 'Erode'),
('W09', 'Vellore'),
('W10', 'Tiruppur');

INSERT INTO Inventory
(SKU, Supplier_ID, Warehouse_ID, Quantity, Reorder_Level)
VALUES
('SKU101', 'S01', 'W01', 50, 10),
('SKU101', 'S02', 'W02', 30, 10),
('SKU102', 'S01', 'W01', 120, 20),
('SKU103', 'S01', 'W02', 80, 15),
('SKU103', 'S02', 'W03', 40, 15),
('SKU104', 'S03', 'W01', 30, 5),
('SKU105', 'S03', 'W02', 25, 5),
('SKU105', 'S04', 'W01', 15, 5),
('SKU106', 'S05', 'W04', 200, 50),
('SKU107', 'S05', 'W05', 500, 100),
('SKU108', 'S06', 'W01', 15, 5),
('SKU109', 'S01', 'W03', 40, 10),
('SKU110', 'S07', 'W02', 100, 20);
    
select * from inventory;
delete from inventory where sku = 'SKU107';
select * from inventory;

select * from products;
update products set product_name = 'Moblie' where sku = 'SKU101';
select * from products;

select * from supplier;
update supplier set supplier_phone = '9876510234' where supplier_id = 'S01';
select * from supplier;    