-- 1. Crear la base de datos
CREATE DATABASE Taller2;
GO
USE Taller2;
GO
 
-- 2. Tabla de Provincias (Para normalizar y facilitar las consultas)
CREATE TABLE PROVINCIA (
    id_provincia INT PRIMARY KEY IDENTITY(1,1),
    nombre_provincia VARCHAR(50) NOT NULL
);
 
-- 3. Tabla de Pacientes
CREATE TABLE PACIENTE (
    id_paciente INT PRIMARY KEY IDENTITY(1,1),
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    id_provincia INT,
    FOREIGN KEY (id_provincia) REFERENCES PROVINCIA(id_provincia)
);
 
-- 4. Tabla de Citas
CREATE TABLE CITA (
    id_cita INT PRIMARY KEY IDENTITY(1,1),
    id_paciente INT,
    fecha_cita DATE NOT NULL,
    motivo VARCHAR(255),
    diagnostico VARCHAR(255),
    es_cronico BIT DEFAULT 0,
    FOREIGN KEY (id_paciente) REFERENCES PACIENTE(id_paciente)
);
 
-- ---------------------------------------------------------
-- DATOS DE PRUEBA (Para que los ejercicios funcionen)
-- ---------------------------------------------------------
 
INSERT INTO PROVINCIA (nombre_provincia) VALUES 
('San José'), ('Alajuela'), ('Cartago'), ('Heredia'), ('Guanacaste'), ('Puntarenas'), ('Limón');
 
INSERT INTO PACIENTE (nombre, apellido, fecha_nacimiento, id_provincia) VALUES
('Ana', 'Sánchez', '1985-05-20', 1),    -- San José
('Andrés', 'Gómez', '2010-11-12', 2),   -- Alajuela (Menor de edad)
('Andrea', 'Mora', '1992-03-15', 4),    -- Heredia
('Ricardo', 'Pérez', '2008-01-01', 1),  -- San José
('Maria', 'Castro', '1975-07-30', 2);   -- Alajuela
 
INSERT INTO CITA (id_paciente, fecha_cita, motivo, diagnostico, es_cronico) VALUES
(1, '2025-01-15', 'Control General', 'Sano', 0),
(2, '2025-02-10', 'Dolor Abdominal', 'Gastritis', 0),
(3, '2025-03-05', 'Seguimiento Azúcar', 'Diabetes', 1),
(1, '2024-06-20', 'Chequeo Anual', 'Hipertensión', 1),
(4, '2024-12-10', 'Gripe', 'Influenza', 0),
(5, '2025-05-20', 'Dolor Lumbar', 'Contractura', 0);


--Ejercicio 1.
/*Buscar pacientes cuyo nombre empiece con “An”
Enunciado: El área de citas quiere identificar
rápidamente pacientes cuyo nombre inicie con
ciertas letras, por ejemplo “An” (Andrea, Andrés, Ana)*/
Select nombre from PACIENTE where nombre like 'An%';

--Ejercicio 2.
/*Enunciado: Se requiere obtener un listado
de pacientes que residan en Heredia o Alajuela.
Esto permite segmentar la población por área
geográfica de atención.*/
SELECT P.nombre, P.apellido, PROV.nombre_provincia
FROM PACIENTE AS P
INNER JOIN PROVINCIA AS PROV
ON P.id_provincia = PROV.id_provincia
WHERE PROV.nombre_provincia IN  ('Heredia', 'Alajuela');

--Ejercicio 3.
/*Mostrar la lista de pacientes ordenados primero
por provincia y luego por nombre. Este tipo de
reportes se usa en clasificaciones por área de
atención y orden alfabético.*/
SELECT id_provincia, nombre
FROM PACIENTE as P
ORDER BY id_provincia ASC,
nombre ASC;

--Ejercicio 4.
/*Enunciado: La Dirección Médica desea conocer cuáles 
son los motivos más frecuentes de consulta. 
Se debe obtener un listado de los motivos 
distintos de las citas, ordenados por los
más recientes.*/
SELECT DISTINCT motivo
FROM CITA
ORDER BY motivo DESC;

--Ejercicio 5
/*Se debe listar todas las citas realizadas entre el
01/01/2024 y el 31/12/2024 ordenadas por fecha 
ascedente, lo que ayuda a construir un reporte anual
de consultas atendidas.*/
Select *
From Cita
Where fecha_cita BETWEEN '2024-01-01' AND '2024-12-31'
Order by fecha_cita Asc;

