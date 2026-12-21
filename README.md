# Análisis de Rutas Aéreas Comerciales en Argentina (2024–2025)

Proyecto integral de análisis de datos y Business Intelligence sobre el mercado aerocomercial argentino a partir de registros abiertos de la **Administración Nacional de Aviación Civil (ANAC)** publicados en `data.gob.ar`. El informe recorre el proceso completo de punta a punta: modelado relacional, carga y limpieza en SQL, transformación en Power Query, medidas DAX, visualización interactiva en Power BI y recomendaciones estratégicas.

## Objetivo

Identificar las rutas comerciales con mayor impacto en el volumen de pasajeros y operaciones entre 2024 y 2025, diagnosticar la caída interanual registrada en dos corredores clave (**AER-BAR** y **AER-DOZ**) y proponer medidas concretas para optimizar la oferta y la eficiencia operativa.

## Herramientas y flujo de trabajo

* **Fuente de datos:** Registros oficiales de vuelos comerciales de ANAC (`data.gob.ar`), período 2024–2025.
* **Modelado y SQL:** Diseño de Diagrama Entidad-Relación (DER), normalización, carga masiva y limpieza en **SQL Server**.
* **ETL:** Transformación y construcción de campos analíticos en **Power Query** (como la columna `Ruta Comercial`).
* **Modelado analítico (DAX):** Creación de tabla `Calendario` (incluyendo mes abreviado en español `MesAbrev` para evitar dependencias regionales), cálculo de variación interanual y medida dinámica `% TOP 5 Rutas`.
* **Visualización:** Informe interactivo de 3 páginas en **Power BI Desktop** (`.pbix`), acompañado de exportación en PDF y documento ejecutivo.

## Páginas del informe

1. **TOP 5 Rutas Comerciales con Mayor Impacto** — Panorama general 2024–2025, distribución doméstico vs. internacional, cuota de pasajeros y operaciones por ruta.
   ![TOP 5 Rutas Comerciales](img/01_top5_rutas.png)
2. **Caída de AER-BAR y AER-DOZ vs. Mercado** — Comparativa mensual del volumen acumulado (2024 vs. 2025) y variación porcentual interanual por ruta seleccionada.
   ![Caída de AER-BAR](img/02a_caida_aer_bar.png)
   ![Caída de AER-DOZ](img/02b_caida_aer_doz.png)
3. **Detalles por Registros Individuales** — Tabla filtrable por aerolínea, ruta y año, junto con la curva horaria de demanda (24 h).
   ![Detalles por Registros Individuales](img/03_detalles_registros.png)

## Hallazgos clave

* **Concentración del mercado:** Entre 2024 y 2025 se registraron **401 mil** operaciones aéreas y **29 mill.** de pasajeros transportados (**14 mill.** en despegues), con un **86,2 %** correspondiente al segmento doméstico y **13,8 %** al internacional.
* **Peso del Top 5:** Las cinco rutas principales concentran el **34,6 %** de los pasajeros y **143 mil** operaciones:
  * **AER-CBA:** `8,1 %` de PAX (`36 mil` operaciones)
  * **AER-BAR:** `7,9 %` de PAX (`29 mil` operaciones)
  * **AER-DOZ:** `7,2 %` de PAX (`32 mil` operaciones)
  * **AER-IGU:** `6,3 %` de PAX (`25 mil` operaciones)
  * **AER-NEU:** `5,1 %` de PAX (`21 mil` operaciones)
* **Dinámica de la caída en 2025:** Tanto **AER-BAR (-14,7 %)** como **AER-DOZ (-14,6 %)** cerraron con contracciones interanuales casi idénticas —y **9 de los 10 vuelos con mayor carga de pasajeros** en ambas rutas pertenecen a 2024 (solo 1 a 2025, `03/12/2025` con `180` PAX)—, pero con perfiles distintos:
  * **AER-BAR** combinó repuntes en abril (`17,3 %`) y mayo (`5,3 %`) con fuertes bajas en marzo (`-24,3 %`), septiembre (`-24,1 %`) y noviembre (`-25,1 %`), manteniendo picos mensuales por encima de `100 mil` pasajeros en enero, julio y agosto.
  * **AER-DOZ** cerró los 12 meses en negativo, agravándose en el último trimestre: octubre (`-25,6 %`), noviembre (`-22,9 %`) y diciembre (`-21,7 %`).
* **Eficiencia y perfil horario:** `AER-BAR` mueve una mayor cuota de pasajeros (`7,9 %`) con menos vuelos (`29 mil`) que `AER-DOZ` (`7,2 %` con `32 mil`). Además, la demanda combinada se concentra entre las **10 h (`0,20 mill.`) y las 22–23 h (`0,23 mill.`)**, con pico a las **14 h (`0,27 mill.`)** y mínimo a las **6 h (`0,02 mill.`)**.

## Propuesta de solución

Dado el peso del segmento doméstico (`86,2 %`) y del Top 5 (`34,6 %`), la caída de `AER-BAR` (`-14,7 %`) y `AER-DOZ` (`-14,6 %`) requiere estrategias diferenciadas en lugar de un recorte parejo. En **AER-BAR**, conviene sostener capacidad en los picos de enero, julio y agosto, y focalizar promociones y ajustes de oferta en los meses valle más afectados (marzo, septiembre y noviembre). En **AER-DOZ**, el deterioro sostenido durante todo 2025 —especialmente en el último trimestre— exige una revisión estructural de precios, oferta y competitividad por aerolínea.

En paralelo, se recomienda revisar el tamaño de aeronave y la ocupación media en `AER-DOZ` antes de incrementar frecuencias, concentrar recursos y slots en la franja alta (10 h a 22 h) y evitar sobrecapacidad en la madrugada (2 h a 6 h). Para confirmar la causa raíz y monitorear la evolución mensual, se propone incorporar la comparativa de operaciones 2024 vs. 2025, el indicador `PAX / operación` por aerolínea y la auditoría continua de registros atípicos.

## Cómo visualizar el informe

GitHub no renderiza archivos `.pbix` de forma interactiva. Podés recorrer el análisis mediante cualquiera de estas opciones:

* **Vista rápida sin instalar software:** Abrí la versión estática en [`reporte/rutas_aereas_2024_2025.pdf`](reporte/rutas_aereas_2024_2025.pdf) o revisá las capturas de la carpeta [`img/`](img/).
* **Interacción completa en Power BI Desktop:** Descargá [`reporte/rutas_aereas_2024_2025.pbix`](reporte/rutas_aereas_2024_2025.pbix) y abrilo en Power BI Desktop.
* **Vista previa en navegador:** También es posible cargar el `.pbix` descargado de forma local en OpenPBIX o inspeccionar su modelo de datos y medidas DAX desde `pbix.info`.

## Contacto

* **GitHub:** [github.com/matiramos0](https://github.com/matiramos0)
* **LinkedIn:** [linkedin.com/in/matias-ramos](https://www.linkedin.com/in/matias-ramos)