-- Carga los datos sobre las distintas tablas

-- Primero carga los distintos aeropuertos en la tabla "Aeropuertos"
INSERT INTO		Aeropuertos (codigo, nombre_aeropuerto, referencia)
SELECT			aa.aeropuerto, tt.denominacion, tt.referencia
FROM			Tabla_Temporal_Aer tt	
RIGHT JOIN			(	SELECT DISTINCT	aeropuerto
					FROM			Tabla_Transcripta
					UNION
					SELECT DISTINCT origen_destino
					FROM			Tabla_Transcripta ) aa	ON aa.aeropuerto = tt.aer_local

-- Carga las distintas aerolineas en la tabla "Aerolineas"
INSERT INTO		Aerolineas	(nombre)
SELECT DISTINCT aerolinea
FROM			Tabla_Transcripta

-- Carga las distintas aeronaves y su aerolinea relacionada
INSERT INTO		Aeronaves	(modelo, id_aerolinea)
SELECT			DISTINCT(aeronave), ae.id_aerolinea
FROM			Tabla_Transcripta tt
JOIN			Aerolineas ae	ON ae.nombre = tt.aerolinea

-- Carga todos los movimientos realizados con fecha y tipo
INSERT INTO		Movimientos	(fecha_hora, tipo_mov, clasificacion, id_aeronave, id_aeropuerto_local, id_aeropuerto_remoto, pasajeros, pax)
SELECT			tt.fecha_hora,
				tt.tipo_movimiento,
				tt.clasificacion,
				ae.id_aeronave,
				lo.id_aeropuerto,
				re.id_aeropuerto,
				tt.pasajeros,
				tt.pax
FROM			Tabla_Transcripta tt
JOIN			Aerolineas al	ON al.nombre = tt.aerolinea
JOIN			Aeronaves ae	ON ae.modelo = tt.aeronave
								AND ae.id_aerolinea = al.id_aerolinea
JOIN			Aeropuertos lo	ON lo.codigo = tt.aeropuerto
JOIN			Aeropuertos re	ON re.codigo = tt.origen_destino

DELETE Tabla_Temporal_Aer
DROP TABLE Tabla_Temporal_Aer

DELETE Tabla_Transcripta
DROP TABLE Tabla_Transcripta

