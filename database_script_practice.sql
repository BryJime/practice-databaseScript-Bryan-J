start transaction; 

drop table if exists customer, movie_rentals, movies;

create table customer (
id int primary key auto_increment,
username varchar(15),
password varchar(30),
email varchar(25),
created_at timestamp default current_timestamp
);

create table movies (
id int primary key auto_increment, 
name varchar(50),
director varchar(50),
genre varchar(20),
duration int,
is_available boolean
);

create table movie_rentals (
id int primary key, 
customer_id int references customer(id),
movie_id int references movies(id),
rented_at timestamp default current_timestamp, 
returned_at timestamp
);


insert into customer (username, password, email) 
values ('sunny_day21',  'HelloSunshine!45', 'emma.larson@gmail.com');

insert into customer (username, password, email) 
values ('bigskywalker', 'YodaRules!2023', 'liam.tate@yahoo.com');

insert into customer (username, password, email) 
values ('coffee_queen', 'PumpkinSpice!88', 'olivia.carter@hotmail.com');

insert into customer (username, password, email) 
values ('code_ninja',   'Python4Life!!', 'mason.jenkins@gmail.com');

insert into customer (username, password, email) 
values ('thebookworm',  'Read&Repeat21', 'ava.barnes@icloud.com');


insert into movies ( name, director, genre, duration, is_available) values 
('Interstellar', 'Christopher Nolan', 'Sci-Fi', 169, true),
('Inception', 'Christopher Nolan', 'Action/Sci-Fi', 148, true), 
('Blade Runner 2049', 'Denis Villeneuve', 'Sci-Fi', 164, true),
('John Wick', 'Chad Stahelski', 'Action', 101, true),
('The Social Network', 'David Fincher', 'Drama', 120, true);


COMMIT;

