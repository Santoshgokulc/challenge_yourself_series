create table attendees(
    id serial primary key,
    full_name varchar(100) not null,
    email varchar(255) not null unique,
    created_at timestamp default now()
);

create table events(
    id serial primary key,
    title varchar(150) not null,
    ticket_price float default 0.00,
    event_date timestamp default now() 
);

create table registrations (
    id serial primary key,
    attendee_id int references attendees(id) on delete cascade,
    event_id int references events(id) on delete cascade ,
    status varchar(50) default 'confirmed'
);

insert into attendees (full_name,email)values('John Doe','john@example.com') returning *;

update events set ticket_price = 49.99 where id =2 returning *;

delete from registrations where id = 5 returning *;

select attendees.full_name , events.title , registrations.status from registrations inner join attendees on registrations.attendee_id = attendees.id inner join events on registrations.event_id = events.id;

select event_id, count(*) as total_registrations from registrations group by event_id;

select * from events where ticket_price > 20.00 order by event_date asc limit 10 offset 0;

select * from events where title ilike '%tech%';