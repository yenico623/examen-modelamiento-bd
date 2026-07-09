-- Creacion de las tablas
Create table funcion (
  id int not null auto_increment primary key,
  fecha_funcion date,
  hora_funcion time
);

insert into funcion ( fecha_funcion, hora_funcion) Values 
('2025-07-20', '18:00'), ('2025-07-20', '16:00'), ('2025-07-20','18:00');


create table sala(
  id int not null auto_increment primary key,
  nombre_sala varchar(20) not null,
  capacidad int not null,
  funcion_id  int not null -- llave foranea
  
);
insert into sala (nombre_sala, capacidad, funcion_id) Values 
('Sala 1', 100, 1),
('Sala 2', 80, 2),
('Sala 3', 100, 3);

create table cliente(
  id int not null auto_increment primary key,
  nombre_cliente varchar(25) not null,
  telefono int not null,
  correro varchar(50)
);
insert into clientes (nombre_cliente, telefono, correro) Values
('Ana Lopez', 2120001111, 'ana.lopez@email.com'),
('Carlos Martinez', 2120001111, 'Carlos@email.com'),
('Pedro', 2120001111, 'pedro@email.com');

create table metogo_pg(
  id int not null auto_increment primary key,
  tipo varchar(20) not null
);

create table reserva (
  id int not null auto_increment primary key,
  nombre_reserva varchar(25) not null,
  id_metodo_pg int not null,
  id_cliente int not null
);

create table detalle_reserva(
  id int not null auto_increment primary key,
  monto double not null,
  id_funcion int not null,
  id_reserva int not null
);

Create table peliculas (
  id int not null auto_increment primary key,
  titulo varchar(50) not null,
  duracion time
);

create table genero (
  id int not null auto_increment primary key,
  nombre_genero varchar(50) not null,
  id_pelicula int not null
);

create table clasificacion (
  id int not null auto_increment primary key,
  nombre_clasificacion varchar(50) not null,
  id_pelicula int not null -- Llave foranea
);

desc clasificacion;
desc cliente;
desc detalle_reserva;


show tables;

