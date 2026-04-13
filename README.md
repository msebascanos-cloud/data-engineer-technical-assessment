\# Data Engineering Technical Assessment



\## Overview



Este proyecto implementa un pipeline de datos orientado a transformar un dataset de ofertas laborales en un modelo relacional normalizado (3NF), con el objetivo de consolidar una fuente única y confiable para análisis posteriores.



El enfoque principal estuvo en la correcta estructuración de la información, manejo de datos semi-estructurados y diseño de un modelo escalable.



\---



\## Pipeline



El flujo de procesamiento se estructuró en las siguientes etapas:



1\. \*\*Ingesta de datos\*\*



&#x20;  \* Lectura del archivo `data\_jobs.csv`

&#x20;  \* Manejo de inconsistencias en el dataset mediante `on\_bad\_lines='skip'`



2\. \*\*Exploración y calidad de datos\*\*



&#x20;  \* Identificación de valores nulos

&#x20;  \* Detección de inconsistencias en campos como ubicación y salario



3\. \*\*Transformación\*\*



&#x20;  \* Conversión de datos semi-estructurados (`job\_skills`) a estructuras utilizables

&#x20;  \* Limpieza y estandarización de atributos relevantes



4\. \*\*Modelado\*\*



&#x20;  \* Diseño de un modelo relacional en tercera forma normal (3NF)

&#x20;  \* Separación de entidades principales

&#x20;  \* Resolución de relaciones many-to-many



5\. \*\*Persistencia\*\*



&#x20;  \* Almacenamiento del modelo en una base de datos SQLite



\---



\## Modelo de Datos



Se definieron las siguientes entidades:



\### jobs



\* job\_id (PK)

\* job\_title

\* job\_title\_short

\* company\_id (FK)

\* location\_id (FK)

\* job\_schedule\_type

\* job\_work\_from\_home

\* job\_posted\_date

\* job\_no\_degree\_mention

\* job\_health\_insurance



\### companies



\* company\_id (PK)

\* company\_name



\### locations



\* location\_id (PK)

\* job\_location

\* job\_country



\### skills



\* skill\_id (PK)

\* skill\_name



\### job\_skills



Tabla puente que resuelve la relación entre trabajos y habilidades:



\* job\_id (FK)

\* skill\_id (FK)



\---



\## Decisiones de Diseño



\* Se aplicó normalización (3NF) para evitar redundancia y facilitar escalabilidad.

\* La relación entre trabajos y habilidades se resolvió mediante una tabla intermedia (`job\_skills`).

\* Los datos semi-estructurados fueron transformados a estructuras manejables antes del modelado.

\* Se priorizó la integridad del modelo sobre la completitud de ciertos campos (ej. salarios con alta tasa de nulos).

\*El campo `job_type_skills` no fue incorporado en el modelo actual debido a su complejidad y al enfoque del ejercicio. Sin embargo, podría modelarse mediante una estructura adicional que relacione tipos de habilidades con cada skill.

\---



\## Consideraciones de Calidad de Datos



Durante el análisis se identificaron:



\* Alta proporción de valores nulos en campos de salario

\* Registros sin información de habilidades

\* Inconsistencias en ubicaciones (ej. "Anywhere")



Estos aspectos fueron considerados en el diseño del modelo, tratándolos como atributos opcionales o sujetos a mejora en etapas posteriores.



\---



\## Implementación

Se utilizó SQLite como motor de base de datos por simplicidad en entorno local, permitiendo una implementación rápida del modelo. El diseño es completamente compatible con motores como PostgreSQL.

El modelo fue persistido en una base de datos SQLite (`jobs.db`) con las siguientes tablas:



\* jobs

\* companies

\* locations

\* skills

\* job\_skills



El esquema de la base de datos se encuentra documentado en el archivo `schema.sql`.



\---



\## Ejecución



1\. Instalar dependencias:



```bash

pip install pandas sqlalchemy

```



2\. Ejecutar el script o notebook del pipeline



3\. Se generará la base de datos `jobs.db` con las tablas del modelo



\---



\## Modelo Analítico (Conceptual)



Para un escenario de analítica (BI), el modelo podría evolucionar a un esquema tipo estrella:



\* \*\*Tabla de hechos:\*\* jobs (granularidad por oferta laboral)

\* \*\*Dimensiones:\*\*



&#x20; \* empresa

&#x20; \* ubicación

&#x20; \* fecha

&#x20; \* habilidades

\* \*\*Medidas:\*\*



&#x20; \* cantidad de ofertas

&#x20; \* salario promedio (cuando esté disponible)



\---



\## Posibles Mejoras



\* Implementación en PostgreSQL con Docker Compose

\* Orquestación del pipeline (Airflow o Prefect)

\* Validación de calidad de datos (Pandera / Great Expectations)

\* Pruebas unitarias con pytest



\---



\## Conclusión



Se construyó un pipeline completo que cubre ingesta, transformación, modelado y persistencia de datos, aplicando principios de normalización y buenas prácticas de ingeniería de datos.

## Repository Structure

- README.md → documentación del proyecto  
- schema.sql → definición del modelo de datos  
- jobs.db → base de datos generada  
- pipeline.ipynb → implementación del pipeline  




