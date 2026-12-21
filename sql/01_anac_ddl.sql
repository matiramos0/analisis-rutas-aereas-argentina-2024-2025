CREATE DATABASE ANAC;
GO

USE ANAC;
GO

--tablas que no tienen dependencias solo claves primarias--
--tabla de cada aerolinea y aeropuerto
CREATE TABLE Aerolineas (
	id_aerolinea			INT IDENTITY(1, 1) PRIMARY KEY,
	nombre					VARCHAR(100)
);

CREATE TABLE Aeropuertos (
	id_aeropuerto			INT IDENTITY(1, 1) PRIMARY KEY,
	codigo					VARCHAR(20) NOT NULL,
	nombre_aeropuerto		VARCHAR(100),
	referencia				VARCHAR(100)
);

-- tablas con claves foraneas que llaman a las primeras--
-- la tabla de aeronaves contiene una aerolinea por cada aeronave
-- tabla de vuelos que tiene su clasificacion y la aeronave
-- tabla de movimientos donde se juntan los datos de un vuelo
CREATE TABLE Aeronaves (
	id_aeronave				INT IDENTITY(1, 1) PRIMARY KEY,
	modelo					VARCHAR(50),
	id_aerolinea			INT REFERENCES Aerolineas (id_aerolinea)
);

CREATE TABLE Movimientos (
	id_movimiento			BIGINT IDENTITY(1, 1) PRIMARY KEY,
	tipo_mov				VARCHAR(80),
	clasificacion			VARCHAR(80),
	id_aeronave				INT NOT NULL REFERENCES Aeronaves (id_aeronave),
	id_aeropuerto_local		INT NOT NULL REFERENCES Aeropuertos (id_aeropuerto),
	id_aeropuerto_remoto	INT NOT NULL REFERENCES Aeropuertos (id_aeropuerto),
	fecha_hora				DATETIME,
	pasajeros				INT,
	pax						INT
);

-- Tabla original que trae todos los datos crudos
CREATE TABLE Tabla_Temporal_Mov (
	fechautc				VARCHAR(30),
	horautc					VARCHAR(30),
	clase_vuelo				VARCHAR(100),
	clasificacion			VARCHAR(80),
	tipo_movimiento			VARCHAR(80),
	aeropuerto				VARCHAR(20),
	origen_destino			VARCHAR(20),
	aerolinea				VARCHAR(100),
	aeronave				VARCHAR(50),
	pasajeros				VARCHAR(20),
	pax						VARCHAR(20),
	calidad_dato			VARCHAR(50)
);

CREATE TABLE Tabla_Temporal_Aer (
	aer_local				VARCHAR(20),
	denominacion			VARCHAR(100),
	referencia				VARCHAR(100)
);

-- Tabla que contiene solo los movimientos REGULARES - DEFINITIVOS, y castea los datos en el tipo correspondiente
CREATE TABLE Tabla_Transcripta (
	fecha_hora				DATETIME,
	clasificacion			VARCHAR(80),
	tipo_movimiento			VARCHAR(80),
	aeropuerto				VARCHAR(20),
	origen_destino			VARCHAR(20),
	aerolinea				VARCHAR(100),
	aeronave				VARCHAR(50),
	pasajeros				INT,
	pax						INT
);