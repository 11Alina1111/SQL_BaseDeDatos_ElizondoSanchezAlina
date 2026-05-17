---Taller #1_Alina

CREATE DATABASE TALLER1_ALINA
GO

USE TALLER1_ALINA;
GO

--Ejercio 1.
--Tabla paciente
Create table Paciente(
id_paciente int identity primary key,
Nombre varchar (100) not null,
Fecha_nacimiento date not null,
Sexo char(1) not null constraint ck_paciente_sexo check(Sexo in ('F', 'M')),
Provincia varchar (100),
Activo bit default 1
 
);

--Ejercicio 2. 
Alter table Paciente
ADD CONSTRAINT CK_Paciente_Provincia
Check (Provincia IN('San José', 'Alajuela', 'Cartago', 'Heredia', 'Guanacaste', 'Puntarenas', 'Limón')); 

INSERT INTO Paciente(Nombre, Fecha_nacimiento, Sexo, Provincia)
VALUES('Andrea', '12/12/2020', 'F', 'Limón'),
('Fabián', '13/09/98', 'M', 'Guanacaste'),
('Luis', '13/10/98', 'M', 'Puntarenas'),
('Adriana', '17/09/90', 'F', 'Guanacaste');

--- Formato Jessica
INSERT INTO Paciente(Nombre, Fecha_nacimiento, Sexo, Provincia)
VALUES('Andrea', '2020/09/08', 'F', 'Limón');

select * from Paciente

--Ejercicio 3. 
Create table Cita(
Id_cita int identity primary key,
Fecha_Hora Datetime Not Null,
Id_Paciente Int Not null,
Id_Profesional int Not null,
Motivo varchar (100),
Activo  bit default 1,
Constraint Fk_Cita_Paciente Foreign key (Id_Paciente)
References Paciente(Id_Paciente),
);

---Ejercicio 4. 
-- Tabla Profesional
CREATE TABLE Profesional (
idProfesional INT IDENTITY PRIMARY KEY,
nombre VARCHAR(100) NOT NULL,
especialidad VARCHAR(100) NOT NULL
);
 
INSERT INTO Profesional (nombre,especialidad) VALUES ('Pedro','Odontólogo')

ALTER TABLE Cita ADD FOREIGN KEY (Id_Profesional) REFERENCES Profesional (idProfesional)

---Ejercicio 5.
CREATE VIEW vm_Paciente_Provincia
AS SELECT Nombre, Sexo, Provincia
FROM Paciente
WHERE Provincia = 'Guanacaste'

Select * from vm_Paciente_Provincia