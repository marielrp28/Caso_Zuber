# 📊 Zuber - ¿El mal clima hace que los viajes duren más en Chicago?

**Pregunta de negocio:** Zuber va a lanzarse en Chicago. ¿Debe ajustar sus tiempos estimados y tarifas cuando hay mal clima en la ruta Loop -> O'Hare?

**Herramientas:** SQL, Python (pandas, scipy), Matplotlib

**Dataset:** Viajes en taxi de Chicago (Nov 2017) + Clima de Chicago 2017

## Resultado en 10 segundos
Sí. Con mal clima, los viajes de Loop a O'Hare duran en promedio **~7 minutos más**.
Prueba de hipótesis con alfa = 0.05: se rechaza la hipótesis nula. El clima sí afecta la duración.

## Hallazgos clave

**1. Flash Cab y Taxi Affiliation Services dominan**
Son las 2 compañías con más viajes del 1 al 7 de noviembre de 2017. El resto se agrupó como "Other" para no distorsionar el análisis.

**2. El mercado está muy concentrado**
El 75% de las compañías tiene menos de 2,106 viajes, pero la máxima es 19,558. El Top 10 de barrios concentra el 72.3% de los viajes. Por eso el análisis se enfocó en Loop -> O'Hare.

**3. Mal clima = viajes más largos (probado estadísticamente)**
- H0: La duración promedio Loop -> O'Hare es igual con buen y mal clima
- H1: La duración promedio es diferente
- Resultado: Se rechaza H0 con alfa 0.05. La diferencia es estadísticamente significativa.

## Recomendación de negocio para Zuber

1. **Ajustar ETA + tarifa dinámica:** Sumar ~7 min a la estimación en días de mal clima en la ruta al aeropuerto. Evita cancelaciones por impuntualidad.
2. **Más conductores en mal clima:** Programar más disponibilidad cuando el pronóstico sea adverso, porque la demanda y la duración suben al mismo tiempo.
3. **Avisar al usuario:** "Hoy hay mal clima, tu viaje puede tardar 7 min más" - mejora la experiencia y baja quejas/cancelaciones de servicio.

## Qué hice técnicamente
- **SQL:** JOIN de viajes + compañías por taxi_id, filtrado Loop -> O'Hare
- **Limpieza:** Conversión a DATE con `pd.to_datetime()`, eliminación de viajes de 0 segundos (0.56% de datos)
- **Web Scraping:** Recuperación de tabla de clima con `bs4`
- **Estadística:** Prueba de hipótesis para comparar medias por condición climática

## Archivos
- `Caso_Zuber.ipynb` - Análisis completo
- `queries_zuber.sql` - Queries SQL principales

## Visualizaciones
Top 10 Barrios:
<img width="1888" height="1122" alt="image" src="https://github.com/user-attachments/assets/71f44b81-1a55-4de8-b37a-71426785e08c" />

Condición climática vs duración del viaje:
<img width="2620" height="888" alt="image" src="https://github.com/user-attachments/assets/e3e4c305-cdce-410b-9309-e0757a5176b8" />


Compañías con mayor demanda de viajes:
<img width="1898" height="1218" alt="image" src="https://github.com/user-attachments/assets/ac99e4af-4405-4ca2-a86f-2806f4528e3c" />

