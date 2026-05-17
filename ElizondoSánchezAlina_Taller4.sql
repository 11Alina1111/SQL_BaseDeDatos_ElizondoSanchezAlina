CREATE DATABASE SIS_Hospital;
GO
USE SIS_Hospital;
GO

-- Crear tabla de Atenciones Médicas (Simulación de Expediente Digital)
CREATE TABLE AtencionPaciente (
    AtencionID INT IDENTITY(1,1) PRIMARY KEY,
    PacienteID INT NOT NULL,
    FechaCita DATETIME NOT NULL,
    CodigoCIE10 VARCHAR(10), -- Diagnóstico (Ej: I10X para Hipertensión)
    NotasClinicas VARCHAR(MAX),
    EstadoFacturacion VARCHAR(20)
);

-- Inserción masiva de 100,000 registros para notar impacto en rendimiento
PRINT 'Insertando datos, por favor espere...';
INSERT INTO AtencionPaciente (PacienteID, FechaCita, CodigoCIE10, NotasClinicas, EstadoFacturacion)
SELECT TOP 1000000
    ABS(CHECKSUM(NEWID())) % 10000 + 1,
    DATEADD(DAY, -(ABS(CHECKSUM(NEWID())) % 730), GETDATE()), 
    CASE WHEN ABS(CHECKSUM(NEWID())) % 10 = 0 THEN 'I10X' ELSE 'J45X' END, -- 10% Hipertensos, 90% Asmáticos
    'Resumen de evolución clínica: El paciente presenta estabilidad en sus signos vitales...' + REPLICATE('x', 500),
    'PENDIENTE'
FROM sys.all_columns a CROSS JOIN sys.all_columns b;
GO

--Activar estadísticas
SET STATISTICS TIME ON;
SET STATISTICS IO ON;

PRINT 'Ejercicio 1. Jerlyn'
-- =============================================================================
-- EJERCICIO 1: EL REPORTE EPIDEMIOLÓGICO (Index Scan vs Seek)
-- ENUNCIADO: El Ministerio de Salud solicita un reporte de todos los pacientes 
-- con Hipertensión (CIE10: I10X). Ejecuta el query y analiza el plan de ejecución.
-- =============================================================================
-- Query "Lento" (Causará Table Scan o Clustered Index Scan)
SELECT PacienteID, FechaCita 
FROM AtencionPaciente 
WHERE CodigoCIE10 = 'I10X';

CREATE INDEX idx_Paciente_CodigoCIE10
ON AtencionPaciente (CodigoCIE10);

CREATE INDEX XI_Paciente_FechaCita2 
ON AtencionPaciente (PacienteID, FechaCita )

PRINT 'Ejercicio 2. Alina'
-- =============================================================================
-- EJERCICIO 3: VIGILANCIA CRÓNICA (SARGability - Funciones en el WHERE)
-- ENUNCIADO: Se requiere contar las atenciones del año 2025. 
-- Compara el rendimiento entre usar la función YEAR() y usar rangos de fechas.
-- =============================================================================
--SELECT COUNT(*) FROM AtencionPaciente WHERE YEAR(FechaCita) = 2025;

SELECT COUNT(*)
FROM AtencionPaciente
WHERE FechaCita >= '20250101' AND FechaCita < '20260101';

-- Creación de índice
CREATE INDEX idx_FechaCita
ON AtencionPaciente (FechaCita)


PRINT 'Ejercicio 4. Jessica'

-- =============================================================================
-- EJERCICIO 4: ÍNDICES COMPUESTOS 
-- ENUNCIADO: Investigar por qué el orden de las columnas en un índice es vital.
-- =============================================================================
SELECT AtencionID FROM AtencionPaciente 
WHERE EstadoFacturacion = 'PENDIENTE' AND PacienteID = 555;

CREATE INDEX IX_Salud_Estado_Paciente 
ON AtencionPaciente (EstadoFacturacion, PacienteID);
GO

SELECT AtencionID FROM AtencionPaciente 
WHERE PacienteID = 555;

CREATE INDEX IX_SALUD_PacienteID
ON AtencionPaciente (PacienteID)
GO

PRINT 'Ejercicio 4. Kristhel'

-- EJERCICIO 5: CENSO DE PACIENTES (Operadores de Agregación)
-- ENUNCIADO: Queremos obtener la lista de IDs de pacientes únicos que han asistido.
SELECT PacienteID 
FROM AtencionPaciente 
GROUP BY PacienteID;
GO

CREATE INDEX idx_PacienteID 
ON AtencionPaciente(PacienteID);
