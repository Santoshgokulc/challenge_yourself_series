create table instructors(
    id serial primary key,
    name varchar(100) not null,
    email varchar(255) not null unique,
    created_at timestamp default now()
);

create table courses(
    id serial primary key,
    instructor_id int references instructors(id) on delete cascade,
    title varchar(150) not null,
    price float default 0.00,
    created_at timestamp default now() 
);

create table enrollments(
    id serial primary key,
    student_name varchar(100) not null,
    course_id int references courses(id) on delete cascade,
    enrolled_at timestamp default now()
);


insert into instructors(name,email) values('Jane Smith','jane@school.com') returning *;

update courses set price = 99.99 where id =3 returning *;

delete from enrollments where id = 10 returning *;

select instructors.name, courses.title , enrollments.student_name from courses inner join instructors on courses.instructor_id = instructors.id inner join enrollments on courses.id = enrollments.course_id;

select course_id, count(*) as total_students from enrollments group by course_id; 

select * from courses where price >= 50.00 order by price desc limit 5 offset 0;

select * from courses where title ilike '%react%';