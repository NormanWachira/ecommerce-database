-- Create the database and use it --
create database ecommerce;
use ecommerce;

-- Create customers table --
create table customers(
customer_id int primary key auto_increment,
first_name varchar(20) not null,
last_name varchar(20) not null,
email varchar(100) unique not null,
phone varchar(20)
);

-- Create products table
create table products(
product_id int primary key auto_increment,
name varchar(20) not null,
price decimal(10,2) not null,
stock int not null
);

-- Create  Orders table --
create table orders(
order_id int primary key auto_increment,
customer_id int not null,
foreign key (customer_id) references customers (customer_id),
order_date date not null,
status varchar(20) default "pending"
);

-- create a junction table
create table order_items(
order_items_id int primary key auto_increment,
product_id int not null,
order_id int not null,
quantity int not null check (quantity>0), -- atleast one item
price decimal(10,2) not null, -- price at the time of the order might have changed --
-- relationships --
foreign key(product_id) references products(product_id),
foreign key(order_id) references orders(order_id),

unique(product_id,order_id)
);

create table payments(
payments_id int primary key auto_increment,
order_id int not null,
payment_date datetime not null default current_timestamp,
amount decimal(10,2) check (amount>0),
method varchar(20),
status varchar(20) not null default "pending", 

foreign key(order_id) references orders(order_id)
);