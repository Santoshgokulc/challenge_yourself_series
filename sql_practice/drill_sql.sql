create table users(
    id serial primary key,
    username varchar(100) not null unique,
    email varchar(255) not null unique
);


create table products(
    id serial primary key,
    name varchar(100) not null,
    price float default 0.00,
    created_at timestamp default now()
);

create table orders(
    id serial primary key,
    user_id int references users(id) on delete cascade,
    status varchar(100) default 'pending',
    created_at timestamp default now()
);

create table order_items(
    id serial primary key
    order_id  int references orders(id) on delete cascade,
    product_id int references products(id) on delete cascade,
    quantity int not null default 1
);

insert into products(name,price)
values('Wireless Mouse','29.99')
returning *;

select orders.id,products.name,order_items.quantity from order_items inner join products on order_items.product_id = products.id
inner join orders on order_items.order_id = orders.id 