---customers jadvali 
create table customers (
    id serial primary key,
    name varchar(50) not null,
    phone varchar(20) not null
);

--products jadvali
create table products (
    id serial primary key,
    name varchar(50) not null,
    price decimal(10,2) not null
);

--orders jadvali
create table orders (
    id serial primary key,
    customer_id int,
    product_id int,
    quantity int not null,
    foreign key (customer_id) references customers(id),
    foreign key (product_id) references products(id)
);

--customers jadvaliga 
insert into customers (name, phone) values
('ali', '998901112233'),
('vali', '998903334455'),
('aziz', '998905556677'),
('dilnoza', '998907778899'),
('malika', '998909990011');

--products jadvaliga 
insert into products (name, price) values
('telefon', 250.00),
('noutbuk', 700.00),
('quloqchin', 50.00),
('sichqoncha', 20.00),
('monitor', 150.00);

--orders jadvaliga
insert into orders (customer_id, product_id, quantity) values
(1, 1, 2),  -- ali 2 ta telefon oldi
(2, 2, 1),  -- vali 1 ta noutbuk oldi
(3, 3, 3),  -- aziz 3 ta quloqchin oldi
(4, 4, 1),  -- dilnoza 1 ta sichqoncha oldi
(5, 5, 2);  -- malika 2 ta monitor oldi

--mijozla
select c.name as mijoz, p.name as mahsulot, o.quantity, p.price, (o.quantity * p.price) as umumiy_summa
from orders o
join customers c on o.customer_id = c.id
join products p on o.product_id = p.id;

--
select c.name as mijoz, p.name as mahsulot
from orders o
join customers c on o.customer_id = c.id
join products p on o.product_id = p.id;

--
select p.name as mahsulot
from products p
left join orders o on p.id = o.product_id
where o.id is null;

--
select c.name as mijoz, p.name as mahsulot, o.quantity
from customers c
full join orders o on c.id = o.customer_id
full join products p on o.product_id = p.id;
