-- Carga Masiva a la tabla temporal

---- Carga tanda de 2026
--BULK INSERT Tabla_Temporal_Mov
--FROM 'C:\Users\Matip\OneDrive\Escritorio\UNMDP\Bases de Datos\Clase 12\Datasets\Dataset ANAC\ANAC 2026.csv'
--WITH (
    
--    FORMATFILE = 'C:\Users\Matip\OneDrive\Escritorio\UNMDP\Bases de Datos\TP Final\formato_anac.fmt',
--    CODEPAGE = '65001',      -- Asegura que se lean bien los acentos y las ñ (UTF-8)
--    FIELDTERMINATOR = ';',   -- Cambiar a ',' si el archivo usa comas
--    ROWTERMINATOR = '\n',    -- Salto de línea
--    FIRSTROW = 2,            -- Salta la fila de los encabezados
--    TABLOCK                  -- Bloquea la tabla temporalmente para maximizar la velocidad
--);

-- Carga tanda de 2025
BULK INSERT Tabla_Temporal_Mov
FROM 'C:\Users\Matip\OneDrive\Escritorio\UNMDP\Bases de Datos\Clase 12\Datasets\Dataset ANAC\ANAC 2025.csv'
WITH (
    
    CODEPAGE = '65001',      -- Asegura que se lean bien los acentos y las ñ (UTF-8)
    FIELDTERMINATOR = ';',   -- Cambiar a ',' si el archivo usa comas
    ROWTERMINATOR = '\n',    -- Salto de línea
    FIRSTROW = 2            -- Salta la fila de los encabezados
);

-- Carga tanda de 2024
BULK INSERT Tabla_Temporal_Mov
FROM 'C:\Users\Matip\OneDrive\Escritorio\UNMDP\Bases de Datos\Clase 12\Datasets\Dataset ANAC\ANAC 2024.csv'
WITH (
    
    CODEPAGE = '65001',      -- Asegura que se lean bien los acentos y las ñ (UTF-8)
    FIELDTERMINATOR = ';',   -- Cambiar a ',' si el archivo usa comas
    ROWTERMINATOR = '\n',    -- Salto de línea
    FIRSTROW = 2            -- Salta la fila de los encabezados
);

-- Carga detalles de aeropuertos a una tabla temporal
BULK INSERT Tabla_Temporal_Aer
FROM 'C:\Users\Matip\OneDrive\Escritorio\UNMDP\Bases de Datos\Clase 12\Datasets\Dataset ANAC\aeropuertos_detalle.csv'
WITH (

    FORMATFILE = 'C:\Users\Matip\OneDrive\Escritorio\UNMDP\Bases de Datos\TP Final\formato_aeropuertos.fmt',
    CODEPAGE = '65001',      -- Asegura que se lean bien los acentos y las ñ (UTF-8)
    FIELDTERMINATOR = ';',   -- Cambiar a ',' si el archivo usa comas
    ROWTERMINATOR = '\n',    -- Salto de línea
    FIRSTROW = 2,            -- Salta la fila de los encabezados
    TABLOCK                  -- Bloquea la tabla temporalmente para maximizar la velocidad
);

-- Devuelve y carga los movimientos REGULARES - DEFINITIVOS, y castea los datos en el tipo correspondiente
INSERT INTO Tabla_Transcripta 
        (fecha_hora, clasificacion, tipo_movimiento, aeropuerto, origen_destino, aerolinea, aeronave, pasajeros, pax)
SELECT			CONVERT(DATETIME, REPLACE(fechautc, '/', '-') + ' ' + horautc, 103) AS fecha_hora,
                clasificacion,
				tipo_movimiento,
				aeropuerto,
                origen_destino,
                aerolinea,
                aeronave,
				CAST(CAST(REPLACE(pasajeros, ',', '.') AS DECIMAL(10,2)) AS INT),
				CAST(CAST(REPLACE(pax, ',', '.') AS DECIMAL(10,2)) AS INT)
FROM			Tabla_Temporal_Mov
WHERE		    aeronave <> '0'
            AND aerolinea <> '0'
            AND pasajeros <> '0'
            AND pax <> '0'
            AND	clase_vuelo = 'Regular'
			AND	REPLACE(calidad_dato, CHAR(13), '') = 'DEFINITIVO'

DELETE Tabla_Temporal_Mov
DROP TABLE Tabla_Temporal_Mov