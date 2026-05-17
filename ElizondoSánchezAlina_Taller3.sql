CREATE DATABASE TALLER_3

GO
 
USE TALLER_3;
 
go
 
-- 1. LIMPIEZA DE ENTORNO (DROPS CONTROLADOS)

-- Eliminamos en orden inverso por las llaves foráneas

IF OBJECT_ID('Citas', 'U') IS NOT NULL DROP TABLE Citas;

IF OBJECT_ID('Medicos', 'U') IS NOT NULL DROP TABLE Medicos;

IF OBJECT_ID('Especialidades', 'U') IS NOT NULL DROP TABLE Especialidades;

IF OBJECT_ID('Pacientes', 'U') IS NOT NULL DROP TABLE Pacientes;

GO
 
-- 2. CREACIÓN DE ESTRUCTURA

CREATE TABLE Especialidades (

    id_especialidad    INT PRIMARY KEY,

    nombre_especialidad VARCHAR(100),

    costo_consulta      DECIMAL(10,2)

);
 
CREATE TABLE Medicos (

    id_medico          INT PRIMARY KEY,

    nombre_medico      VARCHAR(100),

    id_especialidad    INT FOREIGN KEY REFERENCES Especialidades(id_especialidad),

    anios_experiencia  INT

);
 
CREATE TABLE Pacientes (

    id_paciente        INT PRIMARY KEY,

    nombre_paciente    VARCHAR(100),

    fecha_nacimiento   DATE,

    genero             CHAR(1),

    ciudad             VARCHAR(50)

);
 
CREATE TABLE Citas (

    id_cita            INT PRIMARY KEY,

    id_paciente        INT FOREIGN KEY REFERENCES Pacientes(id_paciente),

    id_medico          INT FOREIGN KEY REFERENCES Medicos(id_medico),

    fecha_cita         DATE,

    diagnostico_principal VARCHAR(200),

    estado_pago        VARCHAR(20) -- 'Pagado', 'Pendiente'

);

GO
 
-- 3. CARGA DE DATOS (20 REGISTROS POR TABLA)
 
-- Especialidades

INSERT INTO Especialidades (id_especialidad, nombre_especialidad, costo_consulta) VALUES

(1, 'Cardiología', 85.00), (2, 'Pediatría', 50.00), (3, 'Neurología', 110.00), (4, 'Medicina General', 30.00);
 
-- Médicos (20 registros)

INSERT INTO Medicos (id_medico, nombre_medico, id_especialidad, anios_experiencia) VALUES

(1, 'Dr. Arrieta', 1, 15), (2, 'Dra. Mora', 2, 8), (3, 'Dr. Solano', 3, 20), (4, 'Dra. Chaves', 4, 5),

(5, 'Dr. Vargas', 1, 12), (6, 'Dra. Castillo', 2, 10), (7, 'Dr. Ruiz', 3, 25), (8, 'Dra. Mendez', 4, 3),

(9, 'Dr. Blanco', 1, 18), (10, 'Dra. Alfaro', 2, 7), (11, 'Dr. Campos', 3, 14), (12, 'Dra. Soto', 4, 6),

(13, 'Dr. Jimenez', 1, 9), (14, 'Dra. Rojas', 2, 11), (15, 'Dr. Gomez', 3, 16), (16, 'Dra. Herrera', 4, 4),

(17, 'Dr. Castro', 1, 22), (18, 'Dra. Vega', 2, 9), (19, 'Dr. Marin', 3, 13), (20, 'Dra. Quiros', 4, 2);
 
-- Pacientes (20 registros)

INSERT INTO Pacientes (id_paciente, nombre_paciente, fecha_nacimiento, genero, ciudad) VALUES

(101, 'Ricardo', '1985-05-12', 'M', 'San Jose'), (102, 'Maria', '1990-08-20', 'F', 'Alajuela'), (103, 'Luis', '1975-03-15', 'M', 'Heredia'),

(104, 'Ana', '2010-11-30', 'F', 'Cartago'), (105, 'Jose', '1960-01-25', 'M', 'San Jose'), (106, 'Elena', '1995-07-04', 'F', 'Alajuela'),

(107, 'Pedro', '1988-12-12', 'M', 'Puntarenas'), (108, 'Laura', '2015-06-21', 'F', 'Heredia'), (109, 'Jorge', '1972-09-09', 'M', 'Limon'),

(110, 'Sofia', '2000-02-14', 'F', 'San Jose'), (111, 'Carlos', '1982-10-31', 'M', 'Cartago'), (112, 'Marta', '1993-04-18', 'F', 'Alajuela'),

(113, 'Andres', '1968-11-22', 'M', 'San Jose'), (114, 'Carmen', '1955-05-30', 'F', 'Heredia'), (115, 'Raul', '1998-01-15', 'M', 'Guanacaste'),

(116, 'Beatriz', '2012-08-08', 'F', 'San Jose'), (117, 'Tomas', '1979-03-27', 'M', 'Alajuela'), (118, 'Irene', '1991-12-05', 'F', 'Cartago'),

(119, 'Hugo', '1984-07-19', 'M', 'San Jose'), (120, 'Valeria', '2005-10-10', 'F', 'Heredia');
 
-- Citas (20 registros)

INSERT INTO Citas (id_cita, id_paciente, id_medico, fecha_cita, diagnostico_principal, estado_pago) VALUES

(1001, 101, 1, '2024-03-01', 'Arritmia leve', 'Pagado'), (1002, 102, 2, '2024-03-02', 'Control anual', 'Pagado'),

(1003, 103, 3, '2024-03-03', 'Migraña cronica', 'Pendiente'), (1004, 104, 2, '2024-03-04', 'Gripe fuerte', 'Pagado'),

(1005, 105, 5, '2024-03-05', 'Hipertension', 'Pagado'), (1006, 106, 6, '2024-03-06', 'Fiebre', 'Pendiente'),

(1007, 107, 7, '2024-03-07', 'Neuralgia', 'Pagado'), (1008, 108, 10, '2024-03-08', 'Control sano', 'Pagado'),

(1009, 109, 9, '2024-03-09', 'Soplo cardiaco', 'Pendiente'), (1010, 110, 4, '2024-03-10', 'Dolor muscular', 'Pagado'),

(1011, 111, 1, '2024-03-11', 'Chequeo cardiaco', 'Pagado'), (1012, 112, 2, '2024-03-12', 'Alergia', 'Pagado'),

(1013, 113, 11, '2024-03-13', 'Vertigo', 'Pendiente'), (1014, 114, 15, '2024-03-14', 'Parkinson etapa 1', 'Pagado'),

(1015, 115, 13, '2024-03-15', 'Taquicardia', 'Pagado'), (1016, 116, 18, '2024-03-16', 'Bronquitis', 'Pendiente'),

(1017, 117, 19, '2024-03-17', 'Cefalea', 'Pagado'), (1018, 118, 12, '2024-03-18', 'Consulta general', 'Pagado'),

(1019, 119, 17, '2024-03-19', 'Post-operatorio', 'Pagado'), (1020, 120, 14, '2024-03-20', 'Vacunacion', 'Pagado');

GO
 
 

--- Jerlyn 
---Reporte Financiero de Citas Pendientes 
--Enunciado: Obtén el total de ingresos en deuda" 
---desglosado por el nombre de la especialidad
 
SELECT e.nombre_especialidad, SUM(e.costo_consulta)as Total_Deuda
from Citas c
INNER JOIN  Medicos m on c.id_medico= m.id_medico 
INNER JOIN Especialidades e on m.id_especialidad=e.id_especialidad
WHERE c.estado_pago='Pendiente'
GROUP BY e.nombre_especialidad

--Alina
/* EJERCICIO 5: Identificación de "Pacientes Fantasma"
 Enunciado: Encuentra pacientes registrados que nunca han agendado una cita.
nombre_paciente y cuidad
 */

SELECT P.nombre_paciente AS 'Nombre paciente' , P.ciudad AS 'Ciudad'
FROM Pacientes P
LEFT JOIN Citas C
ON P.id_paciente = C.id_paciente
WHERE id_cita IS NULL

---Jessica
/*EJERCICIO 4: Pacientes de Riesgo (Tercera Edad)
Enunciado: Nombre del paciente y diagnóstico para pacientes mayores de 60 años.
nombre_paciente y diagnostico_principal, edad*/
SELECT 
p.nombre_paciente,
c.diagnostico_principal,
DATEDIFF(YEAR, p.fecha_nacimiento, GETDATE()) AS Edad
FROM Pacientes p
INNER JOIN Citas c
ON p.id_paciente = c.id_paciente
WHERE DATEDIFF(YEAR, p.fecha_nacimiento, GETDATE()) >60;

---Kristhel
/*EJERCICIO 1: Ruta Clínica Completa
Enunciado: Muestra el nombre del paciente, el médico que lo atendió, 
la especialidad y la fecha de la cita
Ordena por fecha de cita de la más reciente a la más antigua.
 */
SELECT P.nombre_paciente,M.nombre_medico,E.nombre_especialidad,C.fecha_cita
FROM Pacientes P
INNER JOIN Citas C ON P.id_paciente=C.id_paciente
INNER JOIN Medicos M ON C.id_medico=M.id_medico
INNER JOIN Especialidades E ON M.id_especialidad=E.id_especialidad
ORDER BY C.fecha_cita DESC

---Ericka
/*EJERCICIO 3: Análisis de Pacientes por Ciudad y Médico
Enunciado: Lista los médicos y cuántos pacientes distintos
de 'San Jose' han atendido.
nombre_medico y los paciente de San José
*/
SELECT M.nombre_medico, COUNT(DISTINCT P.id_paciente) AS PacientesSJ
FROM Medicos M
INNER JOIN Citas C ON M.id_medico = C.id_medico
INNER JOIN Pacientes P ON C.id_paciente = P.id_paciente
WHERE P.ciudad = 'San Jose'
GROUP BY M.nombre_medico