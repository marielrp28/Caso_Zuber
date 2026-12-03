# 📊 [Optimización de Servicios de transporte (Caso Zuber)]

## 📌 Resumen Ejecutivo (TL;DR)
* **Descripción del proyecto:** Zuber es una empresa de viajes compartidos que se está lanzando en Chicago.
* **Objetivo:** Zuber es una empresa de viajes compartidos que se está lanzando en Chicago. El proyecto requiere encontrar patrones en la información disponible para comprender las preferencias de los pasajeros y  [el impacto en de los factores externos en los viajes, además de analizar los datos de los competidores y probar una hipótesis sobre el impacto del clima en la frecuencia de los viajes].
* **Hallazgo principal:** [Al hacer análisis estadísticos con los datos se encontró que el clima si afecta significativamente la duración de los viajes].
* **Recomendación de negocio:** [En cuanto a los usuarios, estos deben considerar un tiempo adicional aproximadamente de 7 minutos cuando hay condiciones climáticas adversas y Zuber puede ajustar sus estimaciones de tiempo y tarifas dinámicas basándose en las condiciones climáticas].

---

## 🛠️ Herramientas y Habilidades Aplicadas
* **Lenguajes y Consultas:** Python (Pandas, NumPy, bs4, scipy), SQL
* **Visualización:** Matplotlib
* **Técnicas:** Limpieza de datos (ETL), Análisis Exploratorio (EDA), recuperación de datos de un sitio web, slicing, agrupación de datos, pruebas de hipótesis

---

## 🗂️ Origen y Limpieza de los Datos
* **Fuente:** https://practicum-content.s3.us-west-1.amazonaws.com/data-analyst-eng/moved_chicago_weather_2017.html
[Base de datos con información sobre viajes en taxi en Chicago] La siguiente imagen muestra la estructura de las tablas de la base de datos.
* <img width="965" height="487" alt="image" src="https://github.com/user-attachments/assets/e8f854cb-342a-47d5-810d-8edcea6a94a8" />
* Búsqueda de valores nulos, duplicados, negativos, revisión de tipografía de datos.

* **Transformaciones clave:**
  * Transformación de fechas como tipo DATE, JOIN de datos para compañias de taxi con ID de taxi, recuperación de tabla de trips con viajes comenzados en Loop y finalizados en O'Hare, además de obtener condiciones climáticas y duración del viaje.
  * Estandarización de formatos de fecha con el método pd.to_datetime() y eliminación de datos con viajes de tiempo de duración de 0 segundos (0.56% de los datos).
  * Pruebas de hipótesis: `[Con nivel se significancia de 0.05 siendo la hipótesis nula que la duración promedio de los viajes desde Loop hasta O'Hare es igual sin importar las condiciones climáticas y la hipótesis alternativa estableció que la duración promedio de los viajes es diferente]`.

---

## 📈 Hallazgos Clave y Visualizaciones

### 1. [Compañia de taxis con mayor demanda de viajes]
[A través de la consulta SQL se identificó que las empresas de taxis más populares son Flash Cab y Taxi Affiliation Services del 1 al 7 de noviembre de 2017, se agruparon las demás empresas en Other.] 

<img width="657" height="380" alt="image" src="https://github.com/user-attachments/assets/30e5ce5c-5b89-4366-8d09-d26d3dae317d" />
<img width="483" height="216" alt="image" src="https://github.com/user-attachments/assets/8883fffb-6dd5-4ed7-a796-d145622e1c02" />


### 2. [Variación de rangos de datos]
[Las estadísticas básicas mostraron mucha dispersión para los datos de compañía y finalización de viajes, el 75% de compañías tenía menos de 2,106 viajes pero la máxima es de 19,558. Por ello nos enfocamos en el top10 de barrios principales para tener una mejor visión de los datos. Los top10 barrios representan el 72.3% del total de los datos.]

<img width="213" height="381" alt="image" src="https://github.com/user-attachments/assets/3d7649cd-3dd5-4325-a268-61aaf263fe24" />

<img width="640" height="392" alt="image" src="https://github.com/user-attachments/assets/24b0f1b1-c75f-4bd6-8038-80faa9a94e58" />

<img width="584" height="384" alt="image" src="https://github.com/user-attachments/assets/e955e25b-a655-454e-8bc9-39e24c095745" />

### 3. [Condición climática vs duración del viaje]
[Se separaron los datos por condiciones climáticas (buena/mala) y se categorizaron los viajes conforme a su duración. Junto con los estadísticos de la prueba de hipótesis se encontró evidencia estadística de que las condiciones si afectan significativamente la duración de los viajes.]

<img width="1101" height="376" alt="image" src="https://github.com/user-attachments/assets/773a690e-fcf2-4b25-b7a6-ef9fdaf15b5d" />

---

## 💡 Conclusiones y Recomendaciones Accionables
1. **[Acción 1]:** [Zuber debería ajustar sus estimaciones de tiempo y tarifas dinámicas basándose en las condiciones climáticas].
2. **[Acción 2]:** [Considerar tener más conductores disponibles durante días con mal clima].
---

## 🚀 Cómo explorar este proyecto
Revisa el análisis completo y el código en el [Notebook de Jupyter](notebook caso Zuber.ipynb).

