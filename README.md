Análisis de Ratings, Géneros y Factores de Éxito en Películas. 
Objetivo del proyecto: Analizar qué factores parecen estar relacionados con el éxito de una película utilizando datos de ratings, géneros y recaudación. A través de distintas fuentes de datos, se buscó identificar patrones relacionados con:
1. La relación entre presupuesto y valoración.
2. Los géneros mejor valorados por el público.
3. Los factores más relacionados con el éxito comercial de una película.

Datasets utilizados:
1. Movie Metadata Dataset (Kaggle). Variables principales: 
- Title
- Budget
- Revenue
- Genres
- Runtime
- Release Date
- Vote Average
- Vote Count

2. Movie Ratings Dataset (Kaggle). Variables principales: 
- MovieId
- Rating
- Número de valoraciones

3. OMDb API
- IMDb Rating
- IMDb Votes
- Metascore
- Awards

Proceso de análisis:
1. Cleaning and transformation
- Valores nulos
- Valores duplicados
- Corregir data type 
2. Almacenamiento en MySQL
- Crear base de datos, tablas e importar los datos
- Realizar consultas para el análisis
3. Visualizaciones
- Crear visualizaciones para las diferentes hipótesis 

Hipótesis:
Hipótesis 1 - ¿Influye el presupuesto en la valoración de una película?
Hipótesis 2 - ¿Qué géneros reciben mejores valoraciones del público?
Hipótesis 3 - ¿Qué factores influyen más en el éxito de una película?

Resultados e insights:
- Las películas con mayor presupuesto no mostraron necesariamente mejores valoraciones.
- Los géneros Drama, Romance y Comedia obtuvieron las valoraciones promedio más altas.
- La opinión y participación del público mostraron una relación más fuerte con el éxito comercial que las valoraciones de críticos profesionales.
- El número de valoraciones y la interacción del público estuvieron más relacionados con la recaudación que factores como el presupuesto.

Obstáculos: 
- Limitaciones de la API OMDb (máximo de requests diarios- 1000).
- Integración de múltiples datasets con diferentes formatos y estructuras.
- Duplicados en títulos de películas, generando registros repetidos durante los joins SQL.

Next steps...
- Analizar cómo cambian los factores de éxito según la época o década.
- Ampliar la muestra de películas para obtener resultados más representativos.
- Analizar por qué las valoraciones del público parecen influir más que la crítica profesional. 