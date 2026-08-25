
create table tasks (
    id serial primary key,
    title varchar(50) not null,
    is_done boolean default false,
    created_at timestamp default now()
);


insert into tasks(title) 
values('create a table')
returning * ;


create table users(
    id serial primary key,
    username varchar(50) not null unique,
    email varchar(255) not null unique
);

create table user_tasks(
    id serial primary key,
    user_id int references users(id) on delete cascade,
    task_id int references tasks(id) on delete cascade
);

select tasks.title, users.username, users.email from user_tasks
inner join users on user_tasks.user_id = users.id
inner join tasks on user_tasks.task_id = tasks.id;