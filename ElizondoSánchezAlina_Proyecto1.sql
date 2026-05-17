/*PROYECTO 1: SIVAC (VACUNACIÓN Y CITAS) 
Estudiante: Alina Elizondo Sánchez*/
--**********************************--

/*Ejercicios del sistema 
Parte 1.*/

--Ejercicio 1. Creación de base de datos y esquema 

--- Creación de base
GO
IF DB_ID (N'BD_SALUD_UNED') IS NULL EXEC 
('CREATE DATABASE BD_SALUD_UNED');
GO 

USE BD_SALUD_UNED;
GO

--- Creación de esquema
IF NOT EXISTS(SELECT 1 FROM sys.schemas
WHERE name = N'SIVAC')
EXEC ('CREATE SCHEMA SIVAC AUTHORIZATION dbo');
GO

--Ejercicio 2.
-- Validaciones para conocer si las tablas
-- existen o no existen

--- Validación Tabla: SIVAC.Bitacora
IF OBJECT_ID ('SIVAC.Bitacora', 'U')
IS NOT NULL DROP TABLE SIVAC.Bitacora;

--- Validación Tabla: SIVAC_AplicaciOnVacuna
IF OBJECT_ID('SIVAC.Aplicacion_Vacuna', 'U')
IS NOT NULL DROP TABLE SIVAC.Aplicacion_Vacuna;

-- Validación Tabla: SIVAC.Cita
IF OBJECT_ID('SIVAC.Cita', 'U')
IS NOT NULL DROP TABLE SIVAC.Cita;

--- Validación Tabla: SIVAC.Inventario_Vacuna
IF OBJECT_ID('SIVAC.Inventario_Vacuna', 'U')
IS NOT NULL DROP TABLE SIVAC.Inventario_Vacuna;

--- Validación Tabla: SIVAC.Lote_Vacuna
IF OBJECT_ID('SIVAC.Lote_Vacuna', 'U')
IS NOT NULL DROP TABLE SIVAC.Lote_Vacuna;

--- Validación Tabla: SIVAC.Vacuna
IF OBJECT_ID('SIVAC.Vacuna', 'U')
IS NOT NULL DROP TABLE SIVAC.Vacuna;

--- Validación Tabla: SIVAC.Centro_Salud
IF OBJECT_ID('SIVAC.Centro_Salud', 'U')
IS NOT NULL DROP TABLE SIVAC.Centro_Salud;

--- Validación Tabla: SICAC_Profesional
IF OBJECT_ID('SIVAC.Profesional', 'U')
IS NOT NULL DROP TABLE SIVAC.Profesional;

--- Validación Tabla:SIVAC.Paciente
IF OBJECT_ID('SIVAC.Paciente', 'U')
IS NOT NULL DROP TABLE SIVAC.Paciente;

-- Creación de tablas
-- Tabla paciente
CREATE TABLE SIVAC.Paciente (
ID_Paciente INT IDENTITY (1,1) PRIMARY KEY,
cedulaPaciente VARCHAR(20) UNIQUE NOT NULL,
nombreCompleto VARCHAR (100)NOT NULL,
fechaNacimiento DATE,
sexo CHAR(1) CHECK(sexo IN('F', 'M')),
provincia VARCHAR (10) CHECK (provincia IN ('San José', 'Alajuela', 'Cartago', 'Heredia', 'Guanacaste', 'Puntarenas', 'Limón')),
activo BIT DEFAULT (1),
Expediente AS ('EXP-' + FORMAT(ID_PACIENTE, '000000'))
);

---Agregar CHECK de provincias oficiales 
---ALTER TABLE SIVAC.Paciente
---ADD CONSTRAINT CK_Paciente_Sexo
---CHECK (provincia IN ('San José', 'Alajuela', 'Cartago', 'Heredia', 'Guanacaste', 'Puntarenas', 'Limón'));

---Agregar columna calculada
---ALTER TABLE SIVAC.Paciente
---ADD Expediente AS('EXP-' + FORMAT(ID_Paciente, '000000'));

--Tabla Profesional

CREATE TABLE SIVAC.Profesional(
ID_Profesional INT IDENTITY (1,1)PRIMARY KEY,
codigoEspecialidad VARCHAR(20) UNIQUE NOT NULL,
nombreProfesional VARCHAR(100) NOT NULL, 
especialidad VARCHAR(100) NOT NULL,
activo BIT DEFAULT (1)
);

--Tabla centro_salud

CREATE TABLE SIVAC.Centro_Salud(
ID_Centro_Salud INT IDENTITY (1,1)PRIMARY KEY,
ID_Profesional INT NOT NULL,
nombreCentroSalud VARCHAR (100) NOT NULL,
direccionCentroSalud VARCHAR (500) NOT NULL,
encargadoCentroSalud VARCHAR (100) NOT NULL,
numeroTelCentroSalud VARCHAR (15) NOT NULL,
activo BIT DEFAULT (1),
);

--Tabla vacuna

CREATE TABLE SIVAC.Vacuna(
ID_Vacuna INT IDENTITY (1,1)PRIMARY KEY,
nombreVacuna VARCHAR(100) NOT NULL,
descripcionVacuna VARCHAR (300) NOT NULL,
nombreFabricante VARCHAR (100) NOT NULL,
fechaFabricacion DATE,
fechaVencimiento DATE,
activo BIT DEFAULT (1),
);

--- Tabla lote vacuna

CREATE TABLE SIVAC.Lote_Vacuna(
ID_Lote_Vacuna INT IDENTITY (1,1) PRIMARY KEY,
ID_Vacuna INT NOT NULL,
numeroLote INT NOT NULL,
nombreFabricante VARCHAR (100) NOT NULL,
cantidadUnidades INT NOT NULL, 
fechaFabricacion DATE NOT NULL,
fechaVencimiento DATE NOT NULL,
activo BIT DEFAULT (1),
CONSTRAINT FK_Vacuna_Lote FOREIGN KEY(ID_Vacuna)
REFERENCES SIVAC.VACUNA(ID_Vacuna)
);

--Tabla inventario_vacuna

CREATE TABLE SIVAC.Inventario_Vacuna(
ID_InventarioVacuna INT IDENTITY(1,1)PRIMARY KEY,
ID_Centro_Salud INT NOT NULL,
ID_Vacuna INT NOT NULL,
ID_Lote_Vacuna INT NOT NULL,
cantidadDisponible INT NOT NULL,
fecha_actualizacion DATETIME DEFAULT GETDATE(),
activo BIT DEFAULT (1),
CONSTRAINT FK_Centro_Inventario FOREIGN KEY (ID_Centro_Salud)
REFERENCES SIVAC.Centro_Salud(ID_Centro_Salud),
CONSTRAINT FK_Lote_Vacuna FOREIGN KEY (ID_Vacuna)
REFERENCES SIVAC.Vacuna(ID_Vacuna),
CONSTRAINT FK_Lote_Inventario FOREIGN KEY (ID_Lote_Vacuna)
REFERENCES SIVAC.Lote_Vacuna(ID_Lote_Vacuna)  
);

--Tabla cita

CREATE TABLE SIVAC.Cita(
ID_Cita INT IDENTITY (1,1) PRIMARY KEY,
ID_Paciente INT NOT NULL,
ID_Profesional INT NOT NULL,
ID_Centro_Salud INT NOT NULL,
fechaCita DATE NOT NULL,
estadoCita VARCHAR (10) CHECK(estadoCita IN('Rechazada','Urgente','Programada')),
activo BIT DEFAULT (1),
CONSTRAINT FK_Paciente_Cita FOREIGN KEY (ID_Paciente)
REFERENCES SIVAC.Paciente (ID_Paciente),
CONSTRAINT FK_Profesional_Cita FOREIGN KEY (ID_Profesional)
REFERENCES SIVAC.Profesional (ID_Profesional),
CONSTRAINT FK_CentroSalud_Cita FOREIGN KEY (ID_Centro_Salud)
REFERENCES SIVAC.Centro_Salud(ID_Centro_Salud)
);

--Tabla aplicación_vacuna

CREATE TABLE SIVAC.Aplicacion_Vacuna(
ID_AplicacionVacuna INT IDENTITY(1,1) PRIMARY KEY,
ID_Vacuna INT NOT NULL,
ID_Cita INT NOT NULL,
fechaAplicacion DATE NOT NULL,
encargadoAplicacion VARCHAR(100) NOT NULL,
activo BIT DEFAULT (1),
CONSTRAINT FK_Vacuna_Aplicacion FOREIGN KEY (ID_Vacuna)
REFERENCES SIVAC.Vacuna (ID_Vacuna),
CONSTRAINT FK_Cita_Aplicacion FOREIGN KEY (ID_Cita)
REFERENCES SIVAC.Cita(ID_Cita)
);

--Tabla bitacora

CREATE TABLE SIVAC.Bitacora(
ID_Bitacora INT IDENTITY (1,1) PRIMARY KEY,
tablaAfectada VARCHAR(50) NOT NULL,
campoAfectado VARCHAR(50) NOT NULL,
valorAnterior VARCHAR(100) NOT NULL,
valorNuevo VARCHAR(100) NOT NULL,
usuarioModifica VARCHAR(100) NOT NULL,
fechaModificacion DATETIME2 DEFAULT GETDATE(),
activo BIT DEFAULT (1)
);

-------------------------------------------------------------

/*Ejercicio 3. Crear 3 índices que mejoren búsquedas
por paciente/fecha e inventario/lote/vencimiento.*/

--Indice 1. Indice de Paciente por ID, cedula, nombre y fecha de nacimiento
/*Permite hacer una búsqueda del Paciente por ID, 
cedula, nombre y fecha de nacimiento*/

IF NOT EXISTS(
SELECT 1
FROM sys.indexes
WHERE name = 'idx_PacienteFecha'
AND object_id = OBJECT_ID('SIVAC.Paciente')
)
BEGIN
CREATE INDEX idx_PacienteFecha
ON SIVAC.Paciente (ID_Paciente,cedulaPaciente, nombreCompleto,fechaNacimiento)    
END
GO

----------------------------------------------------------

--- Indice 2. Permite hacer una búsqueda del Inventario
--- Por ID_Inventario_Lote Y ID_lote
IF NOT EXISTS(
SELECT 1
FROM sys.indexes
WHERE name = 'idx_InventarioPorLote'
AND object_id = OBJECT_ID('SIVAC.Inventario_Vacuna')
)
BEGIN
CREATE INDEX idx_InventarioPorLote
ON SIVAC.Inventario_Vacuna(ID_InventarioVacuna,ID_Lote_Vacuna)
END 
GO
-------------------------------------------------------
--Indice de Fecha de vencimiento de la vacuna
GO
IF NOT EXISTS(
SELECT 1
FROM sys.indexes
WHERE name = 'idx_VencimientoVacuna'
AND object_id = OBJECT_ID('SIVAC.Vacuna')
)
BEGIN
CREATE INDEX idx_VencimientoVacuna
ON SIVAC.Vacuna (ID_Vacuna, fechaVencimiento)
END
GO
---Indice 3.Indice de fecha de aplicacion de vacunas
GO
IF NOT EXISTS(
SELECT 1
FROM sys.indexes
WHERE name = 'idx_Fecha_Aplicacion_Vacuna'
AND object_id = OBJECT_ID('SIVAC.Aplicacion_Vacuna')
)
BEGIN
CREATE INDEX idx_Fecha_Aplicacion_Vacuna
ON SIVAC.Aplicacion_Vacuna (ID_Vacuna,fechaAplicacion) 
END
GO

-------------------------------------------------------------

/*Ejercicio 4. Carga de datos semilla, insertar 
al menos 4 datos en cada una de las tablas 
creadas por medio de la sentencia INSERT. */
--- Inserción de datos en tabla Pacientes
/*Nota:Configuración que permite darle formato a 
las fechas*/
SET DATEFORMAT dmy;

INSERT INTO SIVAC.Paciente(cedulaPaciente,nombreCompleto,fechaNacimiento,sexo,provincia)
VALUES
('1111111111', 'Anastacia Estrada Duarte', '26/08/1998', 'F', 'San José'),
('2222222222', 'Bruno Gómez Quesada', '10/12/2004', 'M', 'Alajuela'),
('3333333333', 'Camila Brenes Torres', '09/11/2002', 'F', 'Cartago'),
('4444444444', 'Esteban Alfaro Gutierrez','02/05/2006', 'M', 'Heredia'),
('5555555555', 'María Torres Castro', '06/06/1990', 'F', 'Guanacaste');

--- Inserción de datos en tabla Profesional 
INSERT INTO SIVAC.Profesional(codigoEspecialidad,nombreProfesional,especialidad)  
VALUES
(1, 'Dr.Martín García Jiménez', 'Cardiología'),
(2, 'Dra.Rosa Castillo Méndez', 'Pediatría'),
(3, 'Enf.Andrés Ramírez Ortíz', 'Medicina General'),
(4, 'Enf.Ana Patiño Salazar', 'Medicina General');

---Inserción de datos en tabla Centro de Salud
INSERT INTO SIVAC.Centro_Salud(ID_Profesional,nombreCentroSalud, direccionCentroSalud,encargadoCentroSalud,numeroTelCentroSalud)
VALUES
(1, 'ABC', '200 metros de la Escuela Valle Azul', 'Maritza Quesada Torres','+506-11111111'),
(2, 'DEF', '400 metros suroeste de Banco Nacional', 'Eduardo Hustado Hernández', '+506-22222222'),
(3, 'GHI', '250 metros noroeste del INS', 'Lucrecia Espinoza Contreras','+506-33333333'),
(4, 'JKL', '300 metros del Ministerio de Salud, contiguo al mercado', 'Domingo Suarez Fallas', '+506-44444444');

---Inserción de datos en tabla Vacuna
INSERT INTO SIVAC.Vacuna(nombreVacuna, descripcionVacuna,nombreFabricante,fechaFabricacion,fechaVencimiento)
VALUES 
('Agrippal S1Fluarix', 'Protege contra la influencia, dosis anual', 'GlaxoSmithKline','23/04/2025','23/04/2027'),
('BCG', 'Protege contra la tubercolosis, intramuscular','Serum Institute of India','09/10/2022','09/10/2026'),
('DPT', 'Protege contra Difteria, Tosferina y Tétanos, intramuscular','Serum Institute of India','03/01/2024','20/03/2026'),
('SRP', 'Protege contra Sarampión, Rubeola, Paperas, intramuscular','Serum Institute of India','05/09/2024','05/09/2026' );

--Inserción de datos en Tabla lote_vacuna
INSERT INTO SIVAC.Lote_Vacuna(ID_Vacuna,numeroLote, nombreFabricante,cantidadUnidades,fechaFabricacion,fechaVencimiento)
VALUES 
(1,1,'GlaxoSmithKline',6000, '23/04/2025','01/04/2027'),
(2,2,'Serum Institute of India',10000,'09/10/2022','09/10/2026'),
(3,3,'Serum Institute of India',90000,'03/01/2024','16/03/2026'),
(4,4,'Serum Institute of India',14000, '05/09/2024','05/09/2026' );

---Inserción de datos en Tabla inventario_vacuna
INSERT INTO SIVAC.Inventario_Vacuna(ID_Centro_Salud, ID_Vacuna, ID_Lote_Vacuna, cantidadDisponible, fecha_actualizacion)
VALUES
(1,1,1, 300, '08-03-2026'),
(2,2,2, 400, '09-03-2026'),
(3,3,3, 600, '10-03-2026'),
(4,4,4, 489, '11-03-2026');

--Inserción de datos en Tabla Cita
INSERT INTO SIVAC.Cita(ID_Paciente,ID_Profesional, ID_Centro_Salud,fechaCita, estadoCita)
VALUES
(1,1,1,'11/03/2026','Rechazada'),
(2,2,2,'12/03/2026','Programada'),
(3,3,3,'18/03/2026','Urgente'),
(3,4,4,'19/03/2026','Rechazada');

SELECT* FROM SIVAC.Centro_Salud

--Inserción de datos en Tabla Aplicacion_Vacuna
INSERT INTO SIVAC.Aplicacion_Vacuna (ID_Vacuna,ID_Cita,fechaAplicacion,encargadoAplicacion)
VALUES
(1,1,'02/02/2026','Enf.Ana Patiño Salazar'),
(2,2,'03/03/2026','Enf.Andrés Ramírez Ortíz'),
(3,3,'04/03/2026','Enf.Andrés Ramírez Ortíz'),
(4,4,'08/03/2026','Enf.Ana Patiño Salazar');
-----------------------------------------------------------


/*Parte 2. 
Ejercicio 1. Crear (si no existen)
rol_medico, rol_enfermeria, rol_adm_clinica.*/
-- Crear rol_medico
GO
IF NOT EXISTS(
SELECT 1
FROM sys.database_principals
WHERE name = 'rol_medico' AND type = 'R')
BEGIN
CREATE ROLE rol_medico;
END
GO
--- Crear rol_enfermeria
GO
IF NOT EXISTS(
SELECT 1
FROM sys.database_principals
WHERE name = 'rol_enfermeria' AND type = 'R')
BEGIN
CREATE ROLE rol_enfermeria;
END
GO
--- Crear rol_adm_clinica
GO
IF NOT EXISTS(
SELECT 1
FROM sys.database_principals
WHERE NAME = 'rol_adm_clinica' AND TYPE = 'R')
BEGIN
CREATE ROLE rol_adm_clinica;
END
GO

-----------------------------------------------------
-- Ejercicio 2. Creación de 4 vistas y demostrar ejecución*/ 
-- Paciente clínico activos 
/*Permitir que el personal médico visualice solo la
información esencial de los pacientes activos, 
aplicando el principio de mínimo privilegio*/ 
--Vista: Paciente clínico activos
CREATE OR ALTER VIEW SIVAC.VW_PacientesClinicosActivos
AS SELECT ID_Paciente, nombreCompleto, sexo, provincia, Expediente
FROM SIVAC.Paciente
WHERE activo = 1
GO

-- Mostrar vista
SELECT ID_Paciente, nombreCompleto, sexo, provincia, Expediente
FROM SIVAC.VW_PacientesClinicosActivos

-- Vista: Inventario centro 
/*Visualizar el inventario de vacunas disponible por
centro de salud, incluyendo los lotes, fechas de 
vencimiento y cantidad restante.*/ 
GO
CREATE OR ALTER VIEW  SIVAC.vw_InventarioCentro
AS SELECT cs.nombreCentroSalud, v.nombreVacuna, lv.numeroLote, lv.fechaVencimiento , inv.fecha_actualizacion, inv.cantidadDisponible 
FROM SIVAC.Inventario_Vacuna inv
INNER JOIN SIVAC.Centro_Salud cs
ON cs. ID_Centro_Salud = inv.ID_Centro_Salud
INNER JOIN SIVAC.Vacuna v
ON v.ID_Vacuna = inv.ID_Vacuna
INNER JOIN SIVAC.Lote_Vacuna lv
ON lv.ID_Lote_Vacuna = inv.ID_Lote_Vacuna;
GO

--Mostrar vista
SELECT * FROM SIVAC.vw_InventarioCentro;

-- Vista: Citas de hoy 
/*Mostrar la agenda diaria de citas programadas con el
detalle del paciente, profesional y 
centro donde se realizará la atención*/ 
GO
CREATE OR ALTER VIEW SIVAC.vw_CitasDeHoy
AS SELECT c.ID_Cita, c.fechaCita, c.estadoCita, pa.nombreCompleto, pr.nombreProfesional, cs.nombreCentroSalud
FROM SIVAC.Cita c
INNER JOIN SIVAC.Paciente pa
ON pa.ID_Paciente = c.ID_Paciente
INNER JOIN SIVAC.Profesional pr
ON pr.ID_Profesional = c.ID_Profesional
INNER JOIN SIVAC.Centro_Salud cs
ON cs.ID_Centro_Salud = c.ID_Centro_Salud
WHERE CONVERT (DATE, fechaCita) = CONVERT(DATE, GETDATE());
GO

--Mostrar vista
SELECT * FROM SIVAC.vw_CitasDeHoy;

-- Vista: Vacunas por vencer 
/*Permitir la supervisión preventiva de los lotes de
vacunas próximos a vencer (por ejemplo, dentro de los 
próximos 60 días).*/
--- Centro de salud 
--- Nombre de la vacuna 
--- Código y fecha de vencimiento del lote 
--- Cantidad disponible 
--- Cálculo de días restantes para vencer
GO
CREATE OR ALTER VIEW SIVAC.wv_VacunasPorVencer
AS SELECT cs.nombreCentroSalud, v.nombreVacuna, lv.numeroLote, lv.fechaVencimiento, iv.cantidadDisponible
FROM SIVAC.Inventario_Vacuna iv
INNER JOIN SIVAC.Centro_Salud cs
ON cs.ID_Centro_Salud= iv.ID_Centro_Salud
INNER JOIN SIVAC.Vacuna v
ON v.ID_Vacuna= iv.ID_Vacuna
INNER JOIN SIVAC.Lote_Vacuna lv
ON lv.ID_Lote_Vacuna = iv.ID_Lote_Vacuna
WHERE lv.fechaVencimiento
BETWEEN CAST (GETDATE() AS DATE) AND DATEADD(DAY, 60, CAST(GETDATE() AS DATE));
GO

--Mostrar vista
SELECT * FROM SIVAC.wv_VacunasPorVencer

------------------------------------------------------------

--Ejercicio 3. 
--rol_medico:  
--SELECT solo sobre vista clínica de pacientes (no tablas crudas) 
GRANT SELECT ON SIVAC.VW_PacientesClinicosActivos TO rol_medico;

-- rol_enfermeria:  
--SELECT solo sobre vista de inventario. 
GRANT SELECT ON SIVAC.vw_InventarioCentro TO rol_enfermeria;

--rol_adm_clinica:  
/*puede operar (SELECT/INSERT/UPDATE) sobre todo el esquema 
para labores administrativas, pero no puede borrar (DENY DELETE), 
protegiendo la historia clínica (política institucional)*/ 
GRANT SELECT, INSERT, UPDATE ON SIVAC.Centro_Salud TO rol_adm_clinica;
DENY DELETE ON SIVAC.Centro_Salud TO rol_adm_clinica;

-----------------------------------------------------------

/* Ejercicio 4. Crear una función para calcular
la edad según la fecha de nacimiento y 
demostrar su ejecución */
GO
CREATE OR ALTER FUNCTION SIVAC.Fun_CalcularEdad(@fechaNacimiento DATE)
RETURNS INT 
AS BEGIN
	RETURN DATEDIFF(YEAR, @fechaNacimiento, GETDATE())-
		CASE WHEN MONTH (@fechaNacimiento) > MONTH(GETDATE())
			OR (MONTH(@fechaNacimiento) = MONTH(GETDATE())AND DAY(@fechaNacimiento) > DAY(GETDATE()))
		THEN 1 ELSE 0
	END
END;
GO

--Probar
SELECT SIVAC.Fun_CalcularEdad('11-11-2000') AS Edad;

--------------------------------------------------------

/*Ejercicio 5.Crear un procedimiento almacenado que reciba
una palabra por parámetro y liste los nombres de los 
pacientes que inicien con dicha palabra y demostrar
su ejecución*/
GO
CREATE OR ALTER PROCEDURE ListadoPacientes
@Palabra VARCHAR(100)
AS BEGIN
	SELECT nombreCompleto
	FROM SIVAC.Paciente 
	WHERE nombreCompleto LIKE '%' + @Palabra + '%'
END;
GO

--Mostrar
EXEC ListadoPacientes 'A';
GO
----------------------------------------------------------
/* Ejercicio 6.Crear un procedimiento almacenado para 
listar únicamente los pacientes que tienen cita y 
demostrar su ejecución*/ 
CREATE OR ALTER PROCEDURE ListarPacientesConCitas
AS BEGIN
	SELECT DISTINCT c.ID_Cita, pa.ID_Paciente, pa.nombreCompleto
	FROM SIVAC.Paciente pa
	INNER JOIN SIVAC.Cita c 
	ON pa.ID_Paciente = c.ID_Paciente;  
END;
GO

--Mostrar
EXEC ListarPacientesConCitas
GO
-------------------------------------------------------
/* Ejercicio 7. Crear un procedimiento almacenado 
para listar los pacientes con y sin cita y demostrar
su ejecución */
GO
CREATE OR ALTER PROCEDURE ListarPacientesConOSinCitas
AS BEGIN
	SELECT DISTINCT	c.ID_Cita, pa.ID_Paciente, pa.nombreCompleto 
	FROM SIVAC.Paciente pa
	LEFT JOIN SIVAC.Cita c
	ON c.ID_Paciente = pa.ID_Paciente;
END
GO

--Mostrar procedimiento
EXEC ListarPacientesConOSinCitas

-------------------------------------------------------

/*Ejercicio 8. Crear un trigger de auditoría en la tabla
clinica.PACIENTE que permita registrar automáticamente en
la tabla clinica.BITACORA todos los cambios realizados en 
el campo PROVINCIA y demostrar su ejecución */
GO
CREATE OR ALTER TRIGGER trg_AuditoriaPacienteProvincia
ON SIVAC.Paciente
AFTER UPDATE
AS BEGIN
	INSERT INTO SIVAC.Bitacora(tablaAfectada,campoAfectado,valorAnterior,valorNuevo,usuarioModifica,fechaModificacion)
	SELECT 'SIVAC.Paciente','Provincia', anterior.provincia, nuevo.provincia,
	SYSTEM_USER, GETDATE() 
	FROM deleted anterior
	INNER JOIN inserted nuevo ON anterior.ID_Paciente = nuevo.ID_Paciente
	WHERE anterior.provincia != nuevo.provincia;
END;
GO

--Prueba: Actualizar la tabla paciente
UPDATE SIVAC.Paciente
SET provincia = 'Limón'
WHERE cedulaPaciente = '1111111111';

--Revisar bitácora
SELECT * FROM SIVAC.Bitacora
ORDER BY fechaModificacion DESC;
