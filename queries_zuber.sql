-- ============================================================
-- PROYECTO ZUBER - Chicago, Nov 2017
-- Pregunta: ¿El mal clima afecta la duración Loop (50) -> O'Hare (63)?
-- Autora: Mariel R. | SQL + Python (pandas, BeautifulSoup, scipy)
-- Tablas: cabs, trips, neighborhoods, weather_records (web scraping)
-- ============================================================

-- ------------------------------------------------------------
-- 0. WEB SCRAPING EN PYTHON (no es SQL, va en el notebook)
-- Tabla weather_records desde la web de TripleTen
-- ------------------------------------------------------------
-- import requests
-- from bs4 import BeautifulSoup
-- import pandas as pd
-- URL = 'https://practicum-content.s3.us-west-1.amazonaws.com/data-analyst-eng/moved_chicago_weather_2017.html'
-- req = requests.get(URL)
-- soup = BeautifulSoup(req.text, 'lxml')
-- table = soup.find('table', attrs={"id": "weather_records"})
-- header = [row.text.strip() for row in table.find_all('th')]
-- content = []
-- for row in table.find_all('tr'):
--     if not row.find_all('th'):
--         content.append([element.text.strip() for element in row.find_all('td')])
-- weather_records = pd.DataFrame(content, columns=header)
-- print(weather_records.head()) -- Muestra solo los 5 primeros, no todo el DF

-- ------------------------------------------------------------
-- 1. VIAJES POR COMPAÑÍA - 15 al 16 Nov 2017
-- Para ver quién dominó en esos 2 días específicos.
-- ------------------------------------------------------------
SELECT
    cabs.company_name AS company_name,
    COUNT(trips.trip_id) AS trips_amount
FROM cabs
INNER JOIN trips ON cabs.cab_id = trips.cab_id
WHERE CAST(trips.start_ts AS date) BETWEEN '2017-11-15' AND '2017-11-16'
GROUP BY company_name
ORDER BY trips_amount DESC;

-- ------------------------------------------------------------
-- 2. YELLOW vs BLUE - 1 al 7 Nov 2017
-- Comparación directa de 2 compañías grandes en la primera semana.
-- ------------------------------------------------------------
SELECT
    cabs.company_name AS company_name,
    COUNT(trips.trip_id) AS trips_amount
FROM cabs
INNER JOIN trips ON cabs.cab_id = trips.cab_id
WHERE CAST(trips.start_ts AS date) BETWEEN '2017-11-01' AND '2017-11-07'
  AND (cabs.company_name LIKE '%Yellow%' OR cabs.company_name LIKE '%Blue%')
GROUP BY company_name;

-- ------------------------------------------------------------
-- 3. FLASH CAB vs TAXI AFFILIATION SERVICES vs OTHER
-- Esta es la gráfica principal de tu README.
-- Agrupamos el resto como 'Other' para que se vea limpio.
-- ------------------------------------------------------------
SELECT
    CASE
        WHEN cabs.company_name = 'Flash Cab' THEN 'Flash Cab'
        WHEN cabs.company_name = 'Taxi Affiliation Services' THEN 'Taxi Affiliation Services'
        ELSE 'Other'
    END AS company,
    COUNT(trips.trip_id) AS trips_amount
FROM cabs
INNER JOIN trips ON cabs.cab_id = trips.cab_id
WHERE CAST(trips.start_ts AS date) BETWEEN '2017-11-01' AND '2017-11-07'
GROUP BY company
ORDER BY trips_amount DESC;

-- Resultado: Flash Cab y Taxi Affiliation Services son las top.

-- ------------------------------------------------------------
-- 4. IDENTIFICAR IDs DE LOOP Y O'HARE
-- Loop = 50, O'Hare = 63. Esta query es la que te da esos números.
-- ------------------------------------------------------------
SELECT
    neighborhood_id,
    name
FROM neighborhoods
WHERE name LIKE 'Loop'
   OR name LIKE '%Hare%';

-- ------------------------------------------------------------
-- 5. CLASIFICAR CLIMA EN GOOD / BAD
-- A partir de la descripción del clima en weather_records.
-- 'rain' o 'storm' = Bad, todo lo demás = Good.
-- ------------------------------------------------------------
SELECT
    ts,
    CASE
        WHEN description LIKE '%rain%' OR description LIKE '%storm%' THEN 'Bad'
        ELSE 'Good'
    END AS weather_conditions
FROM weather_records;

-- ------------------------------------------------------------
-- 6. QUERY PRINCIPAL: LOOP -> O'HARE POR CLIMA
-- Aquí está la prueba de hipótesis.
-- Une trips con el clima y compara duración.
-- ------------------------------------------------------------
SELECT
    start_ts,
    SUBQ.weather_conditions,
    duration_seconds
FROM trips
INNER JOIN (
    SELECT
        ts,
        CASE
            WHEN description LIKE '%rain%' OR description LIKE '%storm%' THEN 'Bad'
            ELSE 'Good'
        END AS weather_conditions
    FROM weather_records
) AS SUBQ ON SUBQ.ts = trips.start_ts
WHERE trips.pickup_location_id = 50   -- Loop
  AND trips.dropoff_location_id = 63  -- O'Hare
  AND EXTRACT(DOW FROM trips.start_ts) = 6 -- 6 = Sábado. Si tu análisis era toda la semana, borra esta línea.
ORDER BY trip_id;

-- NOTA PARA ENTREVISTA:
-- En tu notebook, con estos datos haces la prueba en Python con scipy:
-- H0: duración promedio es igual con Good y Bad
-- H1: duración promedio es diferente
-- Resultado: Se rechaza H0 con alfa 0.05. Mal clima = ~7 min más (ETA).
-- ETA = Estimated Time of Arrival = tiempo estimado de llegada.
