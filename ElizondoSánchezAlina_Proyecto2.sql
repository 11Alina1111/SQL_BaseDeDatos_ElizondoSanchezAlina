--*****************************************--
-------------Proyecto 2---------------------
PRINT '*** SISALUD: Análisis de indicadores clínicos ***';
----Estudiante: Alina Elizondo Sánchez----
--*****************************************--

-- =============================================
PRINT 'Configuraciones previas ' 
-- =============================================
-- Pocisionarse en la base de datos BD_SALUD_UNED
USE BD_SALUD_UNED;
GO

-- Evita mensajes innecesarios por cada fila insertada
SET NOCOUNT ON; 
GO

-- Activación de estadísticas(profiling)
SET STATISTICS TIME ON;
SET STATISTICS IO ON;
GO

/*Ejercicios del sistema*/ 
/*Parte 1: Manipulación de Datos*/
-- =============================================
PRINT ' Ejercicio 1. Inserción de datos clínicos' 
-- =============================================
---1. Insertar 5 pacientes nuevos en clinica.PACIENTE. (1 pt)
SET DATEFORMAT dmy;

INSERT INTO SIVAC.Paciente(cedulaPaciente,nombreCompleto,fechaNacimiento,sexo,provincia)
VALUES
('6666666666', 'Camilo Estrada Torres', '22/04/1999', 'M', 'Guanacaste'),
('7777777777', 'Tamara Gónzalez Duarte', '24/04/1997', 'F', 'Puntarenas'),
('8888888888', 'Regina Estrada Ledezma', '01/03/1996', 'F', 'Limón'),
('9999999999', 'Claudio Sancho Duarte', '21/02/2000', 'M', 'San José'),
('1010101010', 'Adrián Estrada Matamoros', '15/01/2005', 'M', 'Alajuela'),
('1100110011', 'Carolina Hernández Castro', '20/10/1994', 'F', 'Limón'),
('1200120012', 'Cristina Suárez Castro', '05/09/1989', 'F', 'Limón'),
('1300130013', 'Amanda Sandi Castro', '05/09/2020', 'F', 'Cartago'), 
('1400140014', 'Mario Duarte Espinoza', '05/09/56', 'M', 'Alajuela');
---2. Insertar 5 citas en clinica.CITA asociadas a los pacientes y profesionales. (1 pt) 
INSERT INTO SIVAC.Cita(ID_Paciente,ID_Profesional, ID_Centro_Salud,fechaCita, estadoCita)
VALUES
(1, 1, 1,'29/08/2026','Urgente'),
(2, 1, 1,'20/08/2026','Urgente'),
(4, 1, 1, '20/05/26', 'Programada'),
(5, 2, 2, '25/05/26', 'Programada'),
(6, 3, 3,'20/05/2026','Programada'),
(4, 1, 1, '27/04/26', 'Rechazada'),
(5, 2, 2, '28/04/26', 'Programada'),
(6, 3, 3,'29/04/2026','Rechazada'),
(7, 4, 4,'30/04/2026','Programada'),
(8, 1, 1,'18/03/2027','Urgente'),
(7, 4, 4,'30/06/2026','Programada'),
(7, 4, 4,'31/08/2026','Programada'),
(7, 4, 4,'01/11/2026','Programada'),
(8, 1, 1,'22/08/2026','Urgente');

---3. Insertar 2 registros de vacunación en clinica.APLICACION_VACUNA. (0.5 pt) 
INSERT INTO SIVAC.Aplicacion_Vacuna (ID_Vacuna,ID_Cita,fechaAplicacion,encargadoAplicacion)
VALUES
(1,5,'11/04/2026','Enf.Ana Patiño Salazar'),
(2,6,'19/04/2026','Enf.Andrés Ramírez Ortíz'),
(3,7,'21/04/2026','Enf.Andrés Ramírez Ortíz'),
(1,8,'23/04/2026','Enf.Ana Patiño Salazar'),
(4,9,'24/04/2026','Enf.Ana Patiño Salazar');

SELECT * FROM SIVAC.Aplicacion_Vacuna;

INSERT INTO SIVAC.Profesional(codigoEspecialidad,nombreProfesional,especialidad)  
VALUES
(5, 'Dra. Cristina Azofeifa Corella', 'Nutricionista');

---4. Verificar con SELECT que todos los registros se insertaron correctamente. (0.5 pt) 
SELECT ID_Paciente, cedulaPaciente, nombreCompleto, fechaNacimiento, sexo, provincia, activo, Expediente FROM SIVAC.Paciente

SELECT ID_Cita, ID_Paciente, ID_Centro_Salud, fechaCita, estadoCita, activo FROM SIVAC.Cita

SELECT ID_AplicacionVacuna, ID_Vacuna, ID_Cita, fechaAplicacion, encargadoAplicacion, activo FROM SIVAC.Aplicacion_Vacuna
----------------------------------------------------------------------------------------
-- =============================================
--Ejercicio 2. Actualización controlada (3 pts) 
-- =============================================
---1. Actualizar provincia y estado de atención de dos pacientes. (1 pt) 
----Paciente 1
UPDATE SIVAC.Paciente
SET provincia = 'San José', activo = 0
WHERE cedulaPaciente = '1111111111';

----Paciente 2
UPDATE SIVAC.Paciente
SET provincia = 'Limón', activo = 0
WHERE cedulaPaciente = '2222222222';

SELECT * FROM SIVAC.Paciente;

---2. Modificar cantidad disponible en INVENTARIO_VACUNA. (1 pt) 
SELECT * FROM SIVAC.Inventario_Vacuna

UPDATE SIVAC.Inventario_Vacuna
SET cantidadDisponible = 450, fecha_actualizacion = '13-04-2026'
WHERE ID_Centro_Salud= 1;

UPDATE SIVAC.Inventario_Vacuna
SET cantidadDisponible = 500, fecha_actualizacion = '13-04-2026'
WHERE ID_Centro_Salud= 2;

SELECT * FROM SIVAC.Inventario_Vacuna;

---3. Mostrar resultados antes y después del cambio (SELECT). (1 pt) 
SELECT * FROM SIVAC.Inventario_Vacuna;

-- =============================================
-- Ejercicio 3. Eliminación lógica y física (3 pts)
-- =============================================

--Objetivo: distinguir entre eliminación física y lógica en salud pública. 
--Actividades: 

---1. Intentar eliminar un paciente con citas (mostrar error FK). (1 pt)
DELETE FROM SIVAC.Paciente
WHERE cedulaPaciente= '1111111111';

---2. Eliminar un registro sin dependencias (válido). (1 pt) 
DELETE FROM SIVAC.Inventario_Vacuna
WHERE ID_Vacuna= 1;

SELECT * FROM SIVAC.Inventario_Vacuna

---3. Crear eliminación lógica con campo ESTADO='INACTIVO'. (1 pt) 
UPDATE SIVAC.Paciente
SET activo = 0
WHERE ID_Paciente = 3

SELECT * FROM SIVAC.Paciente
----------------------------------------------------------------------------------------
-- =============================================
--Ejercicio 4. Funciones de agregado (3 pts) 
-- =============================================
--Objetivo: generar indicadores de salud mediante funciones agregadas. 
--Actividades: 
---1. Calcular total de pacientes (COUNT), edad promedio (AVG), y citas por provincia (GROUP BY). (1.5 pt)
SELECT  COUNT(*) AS 'Total de pacientes'
FROM SIVAC.Paciente;


--Edad promedio de los pacientes
SELECT AVG(SIVAC.Fun_CalcularEdad(fechaNacimiento)) AS 'Edad promedio de los pacientes'
FROM SIVAC.Paciente;

----Citas por provincia
SELECT P.provincia AS 'Provincia', COUNT(C.ID_Cita) AS 'Total citas por provincia'
FROM SIVAC.Cita C
INNER JOIN SIVAC.Paciente P
ON C.ID_Paciente = P.ID_Paciente
GROUP BY provincia;

---2. Determinar máximo y mínimo de vacunas disponibles (MAX, MIN). (1.5pt) 
SELECT MAX(cantidadDisponible) AS 'Máximo de vacunas disponibles',
MIN(cantidadDisponible) AS 'Mínimo de vacunas disponibles'
FROM SIVAC.Inventario_Vacuna;

SELECT * FROM SIVAC.Inventario_Vacuna;
------------------------------------------------------------------------------------------
-- =============================================
--Ejercicio 5. Agrupamiento y filtrado (3 pts)
-- =============================================
--Objetivo: aplicar GROUP BY y HAVING para análisis poblacional. 
--Actividades: 
---1. Agrupar pacientes por provincia y contar resultados. (1.5 pt)
SELECT P.provincia AS 'Provincia', COUNT(P.ID_Paciente) AS 'Total de pacientes por provincia'
FROM SIVAC.Paciente P
GROUP BY P.provincia
ORDER BY P.provincia ASC;

---2. Filtrar provincias con más de 3 pacientes (HAVING). (1.5 pt) 
SELECT P.provincia AS 'Provincia', COUNT(P.ID_Paciente) AS 'Total de pacientes por provincia'
FROM SIVAC.Paciente P
GROUP BY P.provincia
HAVING COUNT(*) >3
ORDER BY P.provincia DESC;
----------------------------------------------------------------------------------------
-- =============================================
--Ejercicio 6. Ordenamiento, TOP y DISTINCT (3 pts
-- =============================================
--Objetivo: ordenar y depurar resultados de consultas. 
--Actividades: 
---1. Mostrar los 10 pacientes con más citas (1.5 pt)
SELECT TOP (10) C.ID_Paciente AS 'ID_Paciente', COUNT(C.ID_Cita) AS 'Top 10. Pacientes con más citas'
FROM SIVAC.Cita C
GROUP BY C.ID_Paciente
ORDER BY C.ID_Paciente DESC;

SELECT * FROM SIVAC.Cita;

---2. Listar provincias sin duplicados. (1.5 pt) 
SELECT DISTINCT P.provincia, COUNT (ID_Paciente) AS 'Cantidad de consultas'
FROM SIVAC.Paciente P
GROUP BY P.provincia
ORDER BY P.provincia ASC;
----------------------------------------------------------------------------------------
-- =============================================
--Ejercicio 7. Reporte epidemiológico (3 pts)
-- =============================================
--Objetivo: generar vistas clínicas que integren múltiples tablas. 
--Actividades: 
/*1. Crear la vista VW_REPORTE_VACUNACION (1.5 pts): 
• Realizar un JOIN entre las tablas PACIENTE, CITA, 
APLICACION_VACUNA y VACUNA. 
• La vista debe mostrar: Nombre completo del paciente, provincia 
(usando el campo con el CHECK de provincias oficiales), nombre 
de la vacuna aplicada y la fecha de la aplicación*/
GO
CREATE OR ALTER VIEW VW_REPORTE_VACUNACION AS
SELECT P.nombreCompleto AS 'Nombre completo del paciente',
P.provincia AS 'Provincia', A.fechaAplicacion AS 'Fecha de aplicación',
V.nombreVacuna AS 'Nombre de vacuna'
FROM SIVAC.Paciente P
INNER JOIN SIVAC.Cita C 
ON P.ID_Paciente = C.ID_Paciente
INNER JOIN SIVAC.Aplicacion_Vacuna A
ON C.ID_Cita = A.ID_Cita 
INNER JOIN SIVAC.Vacuna V
ON A.ID_Vacuna = V.ID_Vacuna;
GO

SELECT * FROM VW_REPORTE_VACUNACION;


/*2. Análisis de frecuencia y ordenamiento (1.5 pts): 
• Ordenar los registros por fecha de aplicación de forma 
descendente. */
SELECT * FROM VW_REPORTE_VACUNACION
ORDER BY [Fecha de aplicación] DESC;

/*• Filtrar o identificar mediante una consulta las 3 vacunas más 
aplicadas en el sistema (análisis de mayor demanda 
epidemiológica). */
SELECT DISTINCT TOP(3)[Nombre de vacuna]
FROM VW_REPORTE_VACUNACION;

-- =============================================
--Ejercicio 8. Ética y seguridad en operaciones DML (2 pts) 
-- =============================================
--Objetivo: aplicar control de accesos y principios éticos. 
--Actividades: 
---1. Crear rol rol_control_datos con permisos SELECT, INSERT, UPDATE, y DENY DELETE. (2 pt) 
CREATE ROLE rol_control_datos;

GRANT SELECT, INSERT, UPDATE
ON SIVAC.Paciente TO rol_control_datos;

DENY DELETE ON SIVAC.Paciente TO rol_control_datos;
----------------------------------------------------------------------------------------
----------------------------------------------------------------------------------------
/*Parte 2: Tópicos Avanzados (22 pts) */
-- =============================================
--Ejercicio 1. Relaciones y claves foráneas (3 pts)
-- =============================================
--Objetivo: reforzar integridad referencial mediante relaciones adicionales. 
--Actividades: 
---1. Crear 3 relaciones nuevas entre tablas (FOREIGN KEY). (3 pts)
---Relación Aplicación Vacuna &  Paciente
ALTER TABLE SIVAC.Aplicacion_Vacuna
ADD ID_Paciente INT;

ALTER TABLE SIVAC.Aplicacion_Vacuna
ADD CONSTRAINT FK_Aplicacion_Paciente
FOREIGN KEY (ID_Paciente) 
REFERENCES SIVAC.Paciente(ID_Paciente)

---Relación Aplicación Vacuna & Profesional
ALTER TABLE SIVAC.Aplicacion_Vacuna
ADD ID_Profesional INT;

ALTER TABLE SIVAC.Aplicacion_Vacuna
ADD CONSTRAINT FK_Aplicacion_Profesional
FOREIGN KEY (ID_Profesional) 
REFERENCES SIVAC.Profesional(ID_Profesional)

---Relación Aplicación Vacuna & 
ALTER TABLE SIVAC.Aplicacion_Vacuna
ADD ID_Centro_Salud INT;

ALTER TABLE SIVAC.Aplicacion_Vacuna
ADD CONSTRAINT FK_Aplicacion_Centro_Salud
FOREIGN KEY (ID_Centro_Salud) 
REFERENCES SIVAC.Centro_Salud(ID_Centro_Salud)

-- =============================================
--Ejercicio 2. Creación de índices optimizados (3 pts) 
-- =============================================

--Objetivo: optimizar rendimiento de consultas clínicas. 
--Actividades: 
---1. Crear índice simple (PACIENTE.CEDULA). (1 pt) 
GO
IF NOT EXISTS(
SELECT 1
FROM sys.indexes
WHERE name = 'idx_Paciente_Cedula'
AND object_id = OBJECT_ID('SIVAC.Paciente')
)
BEGIN
CREATE INDEX idx_Paciente_Cedula
ON SIVAC.Paciente (cedulaPaciente) 
END
GO

---2. Crear índice compuesto (CITA.FECHA_CONSULTA, ID_PACIENTE). (1 pt) 
GO
IF NOT EXISTS(
SELECT 1
FROM sys.indexes
WHERE name = 'idx_FechaConsulta_IDPaciente'
AND object_id = OBJECT_ID('SIVAC.Cita')
)
BEGIN
CREATE INDEX idx_FechaConsulta_IDPaciente
ON SIVAC.Cita (fechaCita, ID_Paciente) 
END
GO
---3. Crear índice único (VACUNA.NOMBRE). (1 pt) 
GO
IF NOT EXISTS(
SELECT 1
FROM sys.indexes
WHERE name = 'idx_Vacuna_Nombre'
AND object_id = OBJECT_ID('SIVAC.Vacuna')
)
BEGIN
CREATE UNIQUE INDEX idx_Vacuna_Nombre
ON SIVAC.Vacuna (nombreVacuna)
END
GO

-- =============================================
--Ejercicio 3. JOINs avanzados (3 pts) 
-- =============================================

--Objetivo: combinar información clínica con distintos tipos de JOIN. 
--Actividades: 
---1. Select de pacientes con citas activas. (1 pt) 
SELECT P.nombreCompleto AS 'Paciente', C.fechaCita, C.estadoCita
FROM SIVAC.Paciente P
INNER JOIN SIVAC.Cita C
ON P.ID_Paciente = C.ID_Paciente

SELECT * FROM  SIVAC.Cita

---2. Select de pacientes sin citas. (1 pt) 
SELECT P.nombreCompleto AS 'Paciente', C.fechaCita, C.estadoCita
FROM SIVAC.Paciente P
LEFT JOIN SIVAC.Cita C
ON P.ID_Paciente = C.ID_Paciente
WHERE C.fechaCita IS NULL;

---3. Select de profesionales sin pacientes. (1 pt) 
SELECT Pr.nombreProfesional AS 'Profesional'
FROM SIVAC.Profesional Pr
LEFT JOIN SIVAC.Cita C
ON Pr.ID_Profesional = C.ID_Profesional
WHERE C.ID_Profesional IS NULL;

SELECT * FROM  SIVAC.Profesional
-- =============================================
--Ejercicio 4. Columnas virtuales (3 pts) 
-- =============================================
--Objetivo: generar información derivada mediante columnas calculadas. 
--Actividades: 
---1. Crear columna EDAD (usando DATEDIFF). (1 pt) 
GO
SELECT DATEDIFF(YEAR, fechaNacimiento, GETDATE())
    - CASE
    WHEN (MONTH(fechaNacimiento)> MONTH (GETDATE()))
        OR (MONTH(fechaNacimiento) = MONTH (GETDATE()) AND DAY(fechaNacimiento) > DAY (GETDATE()))
    THEN 1
    ELSE 0
    END AS Edad
FROM SIVAC.Paciente;
GO
---2. Crear columna RIESGO con clasificación según edad. (2 pts) 
--Eliminar columna Riesgo
ALTER TABLE SIVAC.Paciente
DROP COLUMN Riesgo; 

 --Crear columna Riesgo
ALTER TABLE SIVAC.Paciente
ADD Riesgo AS
    CASE 
        WHEN (DATEDIFF(YEAR, fechaNacimiento, GETDATE())
              - CASE
                  WHEN (MONTH(fechaNacimiento) > MONTH(GETDATE()))
                       OR (MONTH(fechaNacimiento) = MONTH(GETDATE()) AND DAY(fechaNacimiento) > DAY(GETDATE()))
                  THEN 1
                  ELSE 0
                END) < 11 
            THEN 'Riesgo Infantil'
        WHEN (DATEDIFF(YEAR, fechaNacimiento, GETDATE())
              - CASE
                  WHEN (MONTH(fechaNacimiento) > MONTH(GETDATE()))
                     OR (MONTH(fechaNacimiento) = MONTH(GETDATE()) AND DAY(fechaNacimiento) > DAY(GETDATE()))
              THEN 1
              ELSE 0
                END) BETWEEN 12 AND 59 
              THEN 'Riesgo Adulto'
        ELSE 'Riesgo Geriátrico'
    END;
-----------------------------------------------------------------------
SELECT nombreCompleto, fechaNacimiento, Riesgo FROM SIVAC.Paciente
-----------------------------------------------------------------------

--Ejercicio 5. Normalización y calidad de datos (3 pts)
-- =============================================
--Objetivo: aplicar principios de normalización a 3FN. 
--Actividades: 
---1. Identificar una tabla con redundancia. (1 pt)
/*CREATE TABLE SIVAC.Profesional(
ID_Profesional INT IDENTITY (1,1)PRIMARY KEY,
codigoEspecialidad VARCHAR(20) UNIQUE NOT NULL,
nombreProfesional VARCHAR(100) NOT NULL, 
especialidad VARCHAR(100) NOT NULL,
activo BIT DEFAULT (1)
);*/

---2. Rediseñar estructura normalizada. (2 pt) 
--- Validación Tabla: Especialidad
IF OBJECT_ID ('SIVAC.Especialidad', 'U')
IS NOT NULL DROP TABLE SIVAC.Especialidad;

CREATE TABLE SIVAC.Especialidad(
ID_Especialidad INT IDENTITY(1,1) PRIMARY KEY,
codigoEspecialidad VARCHAR (20) UNIQUE NOT NULL,
nombreEspecialidad VARCHAR(100) NOT NULL,
);
GO
-- =============================================
--Ejercicio 6. Trigger de auditoría extendido (3 pts) 
-- =============================================
--Objetivo: auditar operaciones en citas médicas. 
--Actividades: 
-- 1. Crear trigger AFTER INSERT, UPDATE, DELETE en CITA. (1 pt)
---2. Insertar en BITACORA usuario, fecha, tipo de operación. (1 pt)
CREATE OR ALTER TRIGGER SIVAC.trg_CitasMedicas
ON SIVAC.Cita AFTER INSERT, UPDATE, DELETE
AS BEGIN
    SET NOCOUNT ON;

--INSERT
    IF EXISTS(SELECT 1 FROM inserted) AND NOT EXISTS (SELECT 1 FROM deleted)
    BEGIN
       INSERT INTO SIVAC.Bitacora
        (tablaAfectada,campoAfectado,valorNuevo,usuarioModifica,fechaModificacion)
        SELECT 'SIVAC.Cita','estado_Cita', nuevo.estadoCita,
        SYSTEM_USER, GETDATE() 
        FROM inserted AS nuevo;
    END

--UPDATE
IF EXISTS (SELECT 1 FROM inserted) AND  EXISTS (SELECT 1 FROM deleted)
    BEGIN
       INSERT INTO SIVAC.Bitacora
        (tablaAfectada,campoAfectado,valorAnterior,valorNuevo,usuarioModifica,fechaModificacion)
        SELECT'SIVAC.Cita','ID_Cita', anterior.estadoCita, nuevo.estadoCita,
        SYSTEM_USER, GETDATE() 
        FROM deleted AS anterior
        INNER JOIN inserted AS nuevo
        ON anterior.ID_Cita = nuevo.ID_Cita
        WHERE anterior.estadoCita <> nuevo.estadoCita;
    END

--DELETE
   IF EXISTS(SELECT 1 FROM deleted) AND NOT EXISTS (SELECT 1 FROM inserted)
    BEGIN
       INSERT INTO SIVAC.Bitacora
        (tablaAfectada,campoAfectado,valorAnterior,valorNuevo,usuarioModifica,fechaModificacion)
        SELECT 'SIVAC.Cita','estadoCita', anterior.estadoCita, NULL,
        SYSTEM_USER, GETDATE() 
        FROM deleted AS anterior;
    END
END;
GO


---3. Probar con INSERT y UPDATE. (1 pt) 
SELECT * FROM SIVAC.Cita

--Prueba INSERT
ALTER TABLE SIVAC.Bitacora
ALTER COLUMN valorAnterior VARCHAR(100) NULL;

INSERT INTO SIVAC.Cita (ID_Paciente,ID_Profesional, ID_Centro_Salud,fechaCita, estadoCita)
VALUES (11, 4, 2, GETDATE(), 'Programada');

--Prueba UPDATE
UPDATE SIVAC.Cita SET estadoCita = 'Programada' WHERE ID_Cita = 1;

--Mostrar en bitácora
SELECT * FROM SIVAC.Bitacora
ORDER BY fechaModificacion DESC;



----Otra forma
ALTER TABLE SIVAC.Bitacora
ADD operacion VARCHAR(30);


GO
CREATE OR ALTER TRIGGER SIVAC.trg_CitasMédicas
ON SIVAC.Cita AFTER INSERT, UPDATE, DELETE
AS BEGIN
    SET NOCOUNT ON;

    DECLARE @operacion VARCHAR(30);

    IF EXISTS (SELECT 1 FROM inserted) AND EXISTS(SELECT 1 FROM deleted)
        SET @operacion = 'UPDATE';
    ELSE IF EXISTS (SELECT 1 FROM inserted)
        SET @operacion = 'INSERT';
    ELSE IF EXISTS (SELECT 1 FROM deleted)
        SET @operacion = 'DELETE';
IF @operacion = 'INSERT'
    BEGIN
        INSERT INTO SIVAC.Bitacora
            (tablaAfectada, campoAfectado, valorNuevo, usuarioModifica, fechaModificacion, operacion)
        SELECT 'SIVAC.Cita', 'estadoCita', i.estadoCita, SYSTEM_USER, GETDATE(), @operacion
        FROM inserted i;
    END

    IF @operacion = 'UPDATE'
    BEGIN
        INSERT INTO SIVAC.Bitacora
            (tablaAfectada, campoAfectado, valorAnterior, valorNuevo, usuarioModifica, fechaModificacion, operacion)
        SELECT 'SIVAC.Cita', 'estadoCita', d.estadoCita, i.estadoCita, SYSTEM_USER, GETDATE(), @operacion
        FROM deleted d
        INNER JOIN inserted i ON d.ID_Cita = i.ID_Cita
        WHERE d.estadoCita <> i.estadoCita;
    END

    IF @operacion = 'DELETE'
    BEGIN
        INSERT INTO SIVAC.Bitacora
            (tablaAfectada, campoAfectado, valorAnterior, usuarioModifica, fechaModificacion, operacion)
        SELECT 'SIVAC.Cita', 'estadoCita', d.estadoCita, SYSTEM_USER, GETDATE(), @operacion
        FROM deleted d;
    END
END;
GO


---3. Probar con INSERT y UPDATE. (1 pt) 
SELECT * FROM SIVAC.Cita

--Prueba INSERT
ALTER TABLE SIVAC.Bitacora
ALTER COLUMN valorAnterior VARCHAR(100) NULL;

INSERT INTO SIVAC.Cita (ID_Paciente,ID_Profesional, ID_Centro_Salud,fechaCita, estadoCita)
VALUES (11, 4, 2, GETDATE(), 'Programada');

--Prueba UPDATE
UPDATE SIVAC.Cita SET estadoCita = 'Rechazada' WHERE ID_Cita = 1;

--Mostrar en bitácora
SELECT * FROM SIVAC.Bitacora
ORDER BY fechaModificacion DESC;
-- =============================================
--Ejercicio 7. Integridad referencial (4 pts) 
-- =============================================
--Objetivo: verificar comportamiento de actualizaciones en cascada. 
--Actividades: 
-------------------------------------
----Elimino la restricción
ALTER TABLE SIVAC.Cita
DROP CONSTRAINT FK_Paciente_Cita;

---- Moficar la columna ID_Paciente para que acepte valores nulos (NULL)
ALTER TABLE SIVAC.Cita
ALTER COLUMN ID_Paciente INT NULL; 
-------------------------------------
---1. Aplicar ON UPDATE CASCADE y ON DELETE SET NULL. (2 pts) 
ALTER TABLE SIVAC.Cita
ADD CONSTRAINT FK_Paciente_Cita FOREIGN KEY(ID_Paciente)
REFERENCES SIVAC.Paciente (ID_Paciente)
ON UPDATE CASCADE
ON DELETE SET NULL;

---2. Realizar la prueba realizando un UPDATE y un DELETE y mostrar los resultados antes y después con SELECTs . (2 pt)
PRINT '---- UPDATE----'
PRINT '---- Antes----'

--UPDATE SIVAC.PacientePrueba 
--- Validación Tabla:SIVAC.PacientePrueba
IF OBJECT_ID('SIVAC.PacientePrueba', 'U')
IS NOT NULL DROP TABLE SIVAC.PacientePrueba;

CREATE TABLE SIVAC.PacientePrueba (
ID_Paciente INT PRIMARY KEY,
cedulaPaciente VARCHAR(20) UNIQUE NOT NULL,
nombreCompleto VARCHAR (100)NOT NULL,
fechaNacimiento DATE,
sexo CHAR(1) CHECK(sexo IN('F', 'M')),
provincia VARCHAR (10) CHECK (provincia IN ('San José', 'Alajuela', 'Cartago', 'Heredia', 'Guanacaste', 'Puntarenas', 'Limón')),
activo BIT DEFAULT (1),
Expediente AS ('EXP-' + FORMAT(ID_PACIENTE, '000000'))
);

--Ligarlo a SIVAC.Cita
ALTER TABLE SIVAC.Cita
ADD CONSTRAINT FK_Cita_PacientePrueba
FOREIGN KEY (ID_Paciente) REFERENCES SIVAC.Paciente (ID_Paciente);

-- Insert
INSERT INTO SIVAC.PacientePrueba(ID_Paciente,cedulaPaciente,nombreCompleto,fechaNacimiento,sexo,provincia)
VALUES
(1, '3030303030', 'Andrés Estrada Duarte', '20/08/1998', 'M', 'San José'); 

PRINT 'Antes'
SELECT * FROM SIVAC.PacientePrueba

PRINT 'Prueba UPDATE'
UPDATE SIVAC.PacientePrueba SET ID_Paciente = 10 WHERE  ID_Paciente = 1;

PRINT 'Después'
SELECT * FROM SIVAC.PacientePrueba

--------------------------------------------------------
PRINT 'Prueba DELETE'
PRINT 'Antes'
SELECT cedulaPaciente,nombreCompleto,fechaNacimiento,sexo,provincia FROM SIVAC.Paciente
SELECT ID_Paciente,ID_Profesional, ID_Centro_Salud,fechaCita, estadoCita FROM SIVAC.Cita

PRINT 'Prueba DELETE'
DELETE FROM SIVAC.Paciente WHERE ID_Paciente = 2;

PRINT ' --- Despúes----'
SELECT cedulaPaciente,nombreCompleto,fechaNacimiento,sexo,provincia FROM SIVAC.Paciente
SELECT ID_Paciente,ID_Profesional, ID_Centro_Salud,fechaCita, estadoCita FROM SIVAC.Cita