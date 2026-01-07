-- Relationships
   -- one-to-one
   -- one-to-many 
   -- many-to-many

CREATE DATABASE lc ;
drop database lc;

drop table if exists teachers ;

CREATE TABLE teachers (
   id serial primary key,
   teacher_name varchar(32) not null,
   teacher_salary varchar(64) not null
);

INSERT INTO teachers(teacher_name, teacher_salary) VALUES 
      ('eshmat', 10000000),
      ('toshmat', 10000000);


CREATE TABLE courses (
   id serial not null primary key,
   title text not null,
   price bigint not null, 
   description text 
);

INSERT INTO courses(title, price , description) VALUES 
      ('PHP', 10000, 'good course'),
      ('NEST js', 10000, 'good course');


CREATE TABLE students(
   id serial not null primary key,
   name varchar not null,
   age smallint not null,
   course_id int not null,
      foreign key (course_id)
      references courses(id)
      on delete cascade
); 

INSERT INTO students (name, age, course_id) VALUES 
      ('xoji', 12, 1),
      ('ali', 13, 1),
      ('vli', 13, 2),
      ('bob', 13, 2),
      ('jalil', 13, 1);

-- intermediate or junction table

create table teacher_courses (
   id serial not null primary key,
   course_id int references courses(id) not null,
   teacher_id int references teachers(id) not null
);

insert into teacher_courses (course_id , teacher_id ) values 
      ( 1, 1),
      ( 3, 1);

-- Joins


   -- Inner Joins
      -- inner join | faqat ikkal tableda ham mos kelganlarini chiqaradi 
      -- join 

select 
   students.name,
   courses.title
as
   group
from 
   courses
inner Join
   students 
on
   students.course_id = courses.id; 
-- where deb ozimiz filterlasagam boladi .


   -- Outer Join
      -- left join | faqat chap tomondagi yoki left join tepasida turgan turgan tablega qarab chiqazib beradi bunda hamma students chiqib qoladi course bilan reference bolamsaham
      -- right join | left joinni teskarisi 
      -- full join | bu ikkala tableni ham chiqazib beraveradi referensi yoq bolsaham .
      -- cross join
      -- self join

select
   c.title as group,
   s.name,
   s.age,
   c.price
from
   courses c
full join
   students s 
on 
   s.course_id = c.id ;

--------------------------------------------------------------------------------------------

select 
   tc.id,
   c.title,
   t.teacher_name
from 
   teacher_courses tc 
left join
   courses c
on
  c.id = tc.course_id 
left join
   teachers t
on
   tc.teacher_id = t.id ;
