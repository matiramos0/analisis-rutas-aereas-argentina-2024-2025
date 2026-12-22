# Medidas DAX

Documentación de las 21 medidas almacenadas en la tabla `_Medidas` del modelo semántico (`reporte/rutas_aereas_2024_2025.pbix`), utilizadas sobre los registros abiertos de ANAC (2024–2025).

**Tablas referenciadas:** `Movimientos` (hechos), `Aeropuertos` (dimensión), `Calendario` (tabla de fechas) y `_Medidas` (contenedor de medidas).

## Índice de columnas

| Columna | Donde | Descripción |
| :--- | :--- | :--- |
| `Ruta Comercial` | Expresiones DAX | Permite identificar cada ruta de vuelo para su análisis; con el ordenamiento alfabético aseguramos que las rutas que tengan la misma conexión de aeropuertos sean la misma, independientemente del sentido del movimiento. |
| `Fecha` | Power Query | Separamos de fecha_hora creando una columna nueva para relacionar con la tabla Calendario, para su posterior uso en el análisis anual. |
| `Hora` | Power Query | Separamos de fecha_hora como la columna anterior, la diferencia está en su uso para analizar horarios. |
| `Solo Hora` | Power Query | Separamos la hora específica de cada registro como entero para analizar el volumen de pasajeros en cada horario del día. |

---

### Ruta Comercial
```dax
Ruta Comercial = 
VAR Origen = IF(Movimientos[tipo_mov] = "Despegue", Movimientos[codigo_local], Movimientos[codigo_remoto])
VAR Destino = IF(Movimientos[tipo_mov] = "Despegue", Movimientos[codigo_remoto], Movimientos[codigo_local])
RETURN

-- Ordena alfabéticamente para que A-B y B-A sean idénticos
IF( Origen < Destino, Origen & "-" & Destino, Destino & "-" & Origen )
```

### Fecha
```dax
Fecha = Table.AddColumn(#”Cambia nombre de las columnas traidas”, “Fecha”, each DateTime.Date([fecha_hora]), type nullable)
```

### Hora
```dax
Hora = Table.AddColumn(#”Fecha insertada”, “Tiempo”, each DateTime.Time([fecha_hora]), type nullable time)
```

### Solo Hora
```dax
Solo Hora = HOUR( Movimientos[Hora] )
```

## Índice de medidas

| Grupo | Medida | Formato | Descripción |
| :--- | :--- | :--- | :--- |
| Base y conteos | `Total Movimientos` | `0` | Cantidad total de registros/operaciones (`id_movimiento`). |
| Base y conteos | `PAX Total` | `0` | Suma total de pasajeros transportados (`pax`). |
| Base y conteos | `Cantidad Rutas Comerciales` | `0` | Cantidad de rutas comerciales únicas. |
| Base y conteos | `Cantidad Aeropuertos` | `0` | Cantidad de aeropuertos únicos en la dimensión. |
| Segmentación | `PAX Domestico` | `0` | Pasajeros en vuelos clasificados como domésticos. |
| Segmentación | `PAX Internacional` | `0` | Pasajeros en vuelos clasificados como internacionales. |
| Segmentación | `% PAX Domestico` | `0.0 %` | Participación porcentual del mercado doméstico. |
| Segmentación | `% PAX Internacional` | `0.0 %` | Participación porcentual del mercado internacional. |
| Segmentación | `PAX Total Despegues` | `0` | Pasajeros en despegues activando relación inactiva con `Aeropuertos`. |
| Segmentación | `PAX Total Aterrizajes` | `0` | Pasajeros en movimientos clasificados como aterrizajes. |
| Participación | `% PAX del Total` | `0.0 %` | Participación de cada ruta sobre el total de pasajeros. |
| Participación | `% PAX del 2025` | `0.0 %` | Participación de cada ruta sobre el total de pasajeros de 2025. |
| Participación | `% TOP 5 Rutas` | `0.0 %` | Cuota combinada de las 5 rutas con mayor volumen de pasajeros. |
| Tiempo y variación | `PAX Total 2025` | `0` | Pasajeros correspondientes exclusivamente al año 2025. |
| Tiempo y variación | `Pasajeros Por Año` | `0` | Acumulado anual (`YTD`) de pasajeros. |
| Tiempo y variación | `Pasajeros Anio Anterior` | `0` | Acumulado anual (`YTD`) del mismo período del año anterior. |
| Tiempo y variación | `Diferencia PAX Anual` | `0` | Diferencia absoluta de pasajeros entre 2025 y 2024. |
| Tiempo y variación | `Variación % Anual` | `0.0 %` | Variación porcentual de 2025 frente al acumulado del año anterior. |
| Tiempo y variación | `Variacion % Anual Mes a Mes` | `0.0 %` | Variación porcentual mensual de 2025 vs. el mismo mes del año anterior. |
| Tiempo y variación | `% Aporte a la Variacion del Mercado` | `0.0 %` | Peso de la variación de cada ruta sobre la variación total del mercado. |
| Tiempo y variación | `Variacion % Mensual` | `0.0 %` | Variación porcentual mes contra mes (`MoM`). |

---

## 1. Métricas base y conteos

### Total Movimientos
```dax
Total Movimientos = COUNT( Movimientos[id_movimiento] )
```

### PAX Total
```dax
PAX Total = SUM( Movimientos[pax] )
```

### Cantidad Rutas Comerciales
```dax
Cantidad Rutas Comerciales = DISTINCTCOUNT( Movimientos[Ruta Comercial] )
```

### Cantidad Aeropuertos
```dax
Cantidad Aeropuertos = DISTINCTCOUNT( Aeropuertos[id_aeropuerto] )
```

---

## 2. Segmentación por clasificación y tipo de movimiento

### PAX Domestico
```dax
PAX Domestico = CALCULATE( [PAX Total], Movimientos[clasificacion] = "Doméstico" )
```

### PAX Internacional
```dax
PAX Internacional = CALCULATE( [PAX Total], Movimientos[clasificacion] = "Internacional" )
```

### % PAX Domestico
```dax
% PAX Domestico =
DIVIDE(
    [PAX Domestico],
    [PAX Total],
    0
)
```

### % PAX Internacional
```dax
% PAX Internacional =
DIVIDE(
    [PAX Internacional],
    [PAX Total],
    0
)
```

### PAX Total Despegues
Utiliza `USERELATIONSHIP` para activar puntualmente la relación secundaria entre `Aeropuertos[id_aeropuerto]` y `Movimientos[id_aeropuerto_remoto]`.
```dax
PAX Total Despegues =
CALCULATE(
    [PAX Total], Movimientos[tipo_mov] = "Despegue",
    USERELATIONSHIP(
        Aeropuertos[id_aeropuerto],
        Movimientos[id_aeropuerto_remoto]
    )
)
```

### PAX Total Aterrizajes
```dax
PAX Total Aterrizajes =
CALCULATE(
    [PAX Total],
    Movimientos[tipo_mov] = "Aterrizaje"
)
```

---

## 3. Participación y concentración de rutas

### % PAX del Total
```dax
% PAX del Total =
DIVIDE(
    [PAX Total],
    CALCULATE( [PAX Total], ALL( Movimientos[Ruta Comercial] ) )
)
```

### % PAX del 2025
```dax
% PAX del 2025 =
DIVIDE(
    [PAX Total 2025],
    CALCULATE( [PAX Total 2025], ALL( Movimientos[Ruta Comercial] ) )
)
```

### % TOP 5 Rutas
```dax
% TOP 5 Rutas =
VAR Top5Rutas = TOPN( 5, ALL( Movimientos[Ruta Comercial] ), [PAX Total], DESC )
VAR PasajerosTop5 =
    CALCULATE (
        [PAX Total],
        Top5Rutas
    )
RETURN
    DIVIDE ( PasajerosTop5, [PAX Total], 0 )
```

---

## 4. Inteligencia de tiempo y variaciones

### PAX Total 2025
```dax
PAX Total 2025 = CALCULATE( [PAX Total], Calendario[Anio] = 2025 )
```

### Pasajeros Por Año
```dax
Pasajeros Por Año = TOTALYTD( [PAX Total], Calendario[Date] )
```

### Pasajeros Anio Anterior
```dax
Pasajeros Anio Anterior = TOTALYTD( [PAX Total], SAMEPERIODLASTYEAR( Calendario[Date] ) )
```

### Diferencia PAX Anual
```dax
Diferencia PAX Anual =
VAR Pax2025 = CALCULATE ( [PAX Total], Calendario[Anio] = 2025 )
VAR Pax2024 = CALCULATE ( [PAX Total], Calendario[Anio] = 2024 )
RETURN
    Pax2025 - Pax2024
```

### Variación % Anual
```dax
Variación % Anual =
DIVIDE(
    [PAX Total 2025] - [Pasajeros Anio Anterior],
    [Pasajeros Anio Anterior]
)
```

### Variacion % Anual Mes a Mes
```dax
Variacion % Anual Mes a Mes =
VAR PAXActual = [PAX Total 2025]
VAR PAXAnterior =
    CALCULATE(
        [PAX Total],
        SAMEPERIODLASTYEAR( Calendario[Date] )
    )
RETURN
    DIVIDE( PAXActual - PAXAnterior, PAXAnterior, 0 )
```

### % Aporte a la Variacion del Mercado
```dax
% Aporte a la Variacion del Mercado =
VAR DifRuta = [Diferencia PAX Anual]
VAR DifMercado =
    CALCULATE (
        [Diferencia PAX Anual],
        ALL ( Movimientos[Ruta Comercial] )
    )
RETURN
    DIVIDE ( DifRuta, DifMercado )
```

### Variacion % Mensual
```dax
Variacion % Mensual =
VAR PAX_Actual = [PAX Total]
VAR PAX_Anterior =
    CALCULATE(
        [PAX Total],
        PREVIOUSMONTH( Calendario[Date] )
    )
RETURN
    IF(
        ISBLANK( PAX_Actual ) || ISBLANK( PAX_Anterior ),
        BLANK(),
        DIVIDE( PAX_Actual - PAX_Anterior, PAX_Anterior )
    )
```
