create database bank_branch;
use bank_branch;
create table branches(
branch_id int auto_increment primary key,
branch_name varchar(100) not null,
address varchar(200) not null,
unique (branch_name))ENGINE=InnoDB;

create table customers( 
customer_id int auto_increment primary key,
 customer_name varchar(100) not null, 
 address varchar(200) not null)ENGINE=InnoDB;
 
 create table managers(
 manager_id int auto_increment primary key,
 manager_name varchar(100) not null)ENGINE=InnoDB;
 
 create table accounts(
 account_id int auto_increment primary key,
 account_number varchar(20) not null unique,
 customer_id int not null,
 branch_id int not null,
 manager_id int not null,
 account_type varchar(20) not null,
 balance decimal(12,2)not null default 0.00,
 opened_date Date not null,
 constraint chk_balance check(balance >=0),
 constraint chk_account_type check (account_type IN 
 ('Savings','Current','Fixed Deposit')),
 Foreign key(customer_id) references customers(customer_id) on
 delete restrict on update cascade,
 foreign key(branch_id) references branches(branch_id) on 
 delete restrict on update cascade,
 foreign key (manager_id) references managers(manager_id) on 
 delete restrict on update cascade)ENGINE=InnoDB;
 
 INSERT INTO branches (branch_name,address) VALUES
('Central Branch','10 Main Street'),('North Branch','22 Lake Road'),('West Branch','5 Hill Avenue');

INSERT INTO customers (customer_name,address) VALUES
('Asha Kumar','12 Oak Street'),('Ben Thomas','45 Pine Road'),('Cara Lee','8 Market Street'),
('Dan Miller','91 River Road'),('Eva Brown','3 Garden Lane'),('Finn Wilson','76 Park Avenue');

INSERT INTO managers (manager_name) VALUES
('Rita Shah'),('Omar Ali'),('Nina Park');

INSERT INTO accounts (account_number,customer_id,branch_id,manager_id,account_type,balance,opened_date) VALUES
('AC10001',1,1,1,'Savings',2500.00,'2026-10-05'),
('AC10002',2,1,1,'Current',8400.50,'2026-11-12'),
('AC10003',3,2,2,'Savings',1200.00,'2026-09-20'),
('AC10004',4,2,2,'Fixed Deposit',15000.00,'2026-12-01'),
('AC10005',5,3,3,'Savings',600.75,'2026-08-14'),
('AC10006',6,3,3,'Current',3200.00,'2026-10-22');


 -- operations
 
 insert into customers(customer_name,address)values 
 ('Aishu','23 new strret');
 update accounts SET balance=2700.00 where account_number='AC10001';
 delete from accounts where account_number ='AC10006';
 
alter table accounts add kyc_status varchar(20) not null Default 'pending';
rename table managers to relationship_managers;
rename table relationship_managers to managers;

alter table accounts drop check chk_account_type;
alter table accountd add constraint chk_account_type 
CHECK(account_type IN('Savings','Current','Fixed Deposit'));

create table auto_test(id int auto_increment primary key, 
note varchar(30)) ENGINE=InnoDB;

insert into auto_test(note) values ('after delete');
Select *from auto_test;

start transaction ;
delete from auto_test;
rollback;
select * from auto_test;

Truncate table auto_test;
Insert into auto_test (note) values ('after truncate');
select * from auto_test ;
Drop table auto_test;

 