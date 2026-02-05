create database Proyecto

create table Departamento(
	Id_Departamento int identity(1,1) primary key,
	Nombre varchar(25) not null
)

create table Empleado(
	Id_Empleado int identity(1,1) primary key,
	Nombre varchar(25) not null,
	Salario decimal(10,2) not null check(Salario > 0),
	Id_Departamento int not null,
	Fecha_Inicio date not null check(Fecha_Inicio <= getdate())
	constraint fk_Empleado_Departamento foreign key (Id_Departamento) references Departamento(Id_Departamento)
)

create table evaluacion(
	Id_Evaluacion int identity(1,1) primary key,
	Id_Empleado int not null,
	Fecha_Evaluacion date not null,
	puntaje int not null check( puntaje between 1 and 10)
	constraint fk_Evaluacion_Empleado foreign key (Id_Empleado) references Empleado(Id_Empleado)
)
insert into Departamento (Nombre) 
values 
('Finanzas'),
('Sistemas'),
('Marketing'),
('Recursos Humanos'),
('Ventas');

insert into Empleado (Nombre, Salario, Id_Departamento,Fecha_Inicio)
values
('Ana', 3200, 1, '2022-01-10'),
('Juan', 4500, 2, '2021-05-03'),
('Pedro', 5000, 3, '2020-03-15'),
('Laura', 3800, 2, '2023-02-20'),
('Carlos', 2900, 5, '2022-11-05'),
('Sofia', 4100, 4, '2021-09-18'),
('Andres', 4700, 1, '2019-07-12'),
('Camila', 3600, 3, '2023-06-01'),
('Mateo', 5200, 2, '2020-10-25'),
('Valentina', 3300, 5, '2022-04-14'),
('Diego', 2800, 4, '2023-08-09'),
('Mariana', 3900, 1, '2021-12-30'),
('Felipe', 6100, 2, '2018-05-17'),
('Daniela', 3400, 3, '2022-07-21'),
('Ricardo', 4300, 5, '2020-09-11');

insert into evaluacion (Id_Empleado, Fecha_Evaluacion,puntaje)
values
(1, '2023-01-15', 8),
(1, '2023-06-15', 9),
(1, '2024-01-10', 9),

-- Juan (ID 2)
(2, '2023-01-15', 7),
(2, '2023-06-15', 8),
(2, '2024-01-10', 8),

-- Pedro (ID 3)
(3, '2023-01-15', 6),
(3, '2023-06-15', 7),
(3, '2024-01-10', 7),

-- Laura (ID 4)
(4, '2023-06-15', 8),
(4, '2024-01-10', 9),

-- Carlos (ID 5)
(5, '2023-01-15', 7),
(5, '2023-06-15', 7),
(5, '2024-01-10', 8),

-- Sofia (ID 6)
(6, '2023-01-15', 9),
(6, '2023-06-15', 9),
(6, '2024-01-10', 10),

-- Andres (ID 7)
(7, '2023-01-15', 8),
(7, '2023-06-15', 8),
(7, '2024-01-10', 9),

-- Camila (ID 8)
(8, '2023-06-15', 7),
(8, '2024-01-10', 8),

-- Mateo (ID 9)
(9, '2023-01-15', 9),
(9, '2023-06-15', 9),
(9, '2024-01-10', 10),

-- Valentina (ID 10)
(10, '2023-01-15', 6),
(10, '2023-06-15', 7),
(10, '2024-01-10', 7),

-- Diego (ID 11)
(11, '2023-06-15', 5),
(11, '2024-01-10', 6),

-- Mariana (ID 12)
(12, '2023-01-15', 8),
(12, '2023-06-15', 8),
(12, '2024-01-10', 9),

-- Felipe (ID 13)
(13, '2023-01-15', 9),
(13, '2023-06-15', 10),
(13, '2024-01-10', 10),

-- Daniela (ID 14)
(14, '2023-01-15', 7),
(14, '2023-06-15', 8),
(14, '2024-01-10', 8),

-- Ricardo (ID 15)
(15, '2023-01-15', 8),
(15, '2023-06-15', 8),
(15, '2024-01-10', 9);

select E.Nombre, D.Nombre as Departamento, E.Salario
from Empleado E
join Departamento D on E.Id_Departamento = D.Id_Departamento;

select E.Nombre, V.Fecha_Evaluacion, V.puntaje
from evaluacion as V
join Empleado as E on V.Id_Empleado = E.Id_Empleado
order by V.Fecha_Evaluacion

/*¿Cuál es el promedio de desempeño de toda la empresa?*/
select  avg(puntaje) as promedio_empresa
from evaluacion

/*¿Cuál es el promedio de desempeño por departamento?*/
select D.Nombre as Nombre_Departamento, avg(V.puntaje) as Promedio_Desempeño
from evaluacion as V
join Empleado as E on V.Id_Empleado = E.Id_Empleado
join Departamento as D on E.Id_Departamento = D.Id_Departamento
group by D.Nombre
order by Promedio_Desempeño desc

/*¿Quién es el mejor empleado de toda la empresa según su puntaje promedio?*/
select top 1
		E.Nombre as Empleado,
		avg(V.puntaje) as Promedio_puntaje
from evaluacion as V
join Empleado as E on V.Id_Empleado = E.Id_Empleado
group by E.Nombre
order by Promedio_puntaje desc /*Felipe es el mejor empleado con un puntaje de 9*/

/*¿Cuál es el mejor empleado de cada departamento?*/
select E.Nombre as Empleado, D.Nombre as Departamento, avg(V.puntaje) as promedio_puntaje
from Empleado as E
join evaluacion as V on E.Id_Empleado = V.Id_Empleado
join Departamento as D on E.Id_Departamento = D.Id_Departamento
group by E.Nombre, D.Nombre
order by promedio_puntaje desc

/*Aumentar salario 10% a empleados con promedio de puntaje ≥ 9*/
update E
set E.Salario = E.Salario * 1.10
from Empleado as E
where E.Id_Empleado in (
			select V.Id_Empleado
			from evaluacion as V
			group by V.Id_Empleado
			having avg(V.puntaje) >= 9
			)

/*empleados que tienen más de 2 evaluaciones.*/
select E.Nombre as Empleado, count(*) as Cantidad_Evaluaciones
from evaluacion as V
join Empleado as E on V.Id_Empleado = E.Id_Empleado
group by E.Nombre
having count(*) > 2
select * from evaluacion
/*Mostrar los departamentos cuyo promedio de desempeño es ≥ 8.*/
select D.Nombre as Departamento, avg(V.puntaje)
from evaluacion as V
join Empleado as E on V.Id_Empleado = E.Id_Empleado
join Departamento as D on E.Id_Departamento = D.Id_Departamento
group by D.Nombre
having avg(V.puntaje) >= 8;

/*Mostrar empleados cuyo salario promedio en su departamento sea mayor a 4000.*/
select E.Nombre as Empleado, D.Nombre as Departamento, E.Salario
from Empleado as E
join Departamento as D on E.Id_Departamento = D.Id_Departamento
where E.Id_Departamento in (
		select Id_Departamento
		from Empleado
		group by Id_Departamento
		having avg(Salario) > 4000
		);
