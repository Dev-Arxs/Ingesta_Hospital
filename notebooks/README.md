# Pipeline estructurado: lecturas de sensores

Este pipeline implementa la ingesta incremental de lecturas de sensores desde SQL Server mediante CDC (Change Data Capture).

## 1. Inicialización del entorno

Seguir las instrucciones del [README](../../README.md) del proyecto para preparar el entorno y generar los datos iniciales.

Desde la carpeta `docker-compose/`, ejecutar:

```bash
make run
```

Durante la inicialización se ejecuta automáticamente el script `init_sensor_readings.sql`:

- Crear la tabla `sensor_readings` en la base de datos `hospital`.
- Habilitar CDC en la tabla.
- Insertar las siete lecturas simuladas, incluyendo valores normales y anómalos.

## 2. Cargar los notebooks

Desde la carpeta `docker-compose/`, ejecutar:

```bash
make load-notebooks
```

## 3. Ejecutar el pipeline

El pipeline realiza las siguientes operaciones:

- **Bronze:** ingesta incremental de los cambios capturados mediante CDC.
- **Silver:** validación del esquema y filtrado de registros corruptos.
- **Gold:** cálculo de medias diarias de ECG y pulso por paciente, e identificación de pulsos anómalos mediante Spark SQL.
- **Checkpoint:** almacenamiento del último LSN.

## 4. Resultados esperados

| Tabla                         | Registros |
|:------------------------------|----------:|
| **Bronze** - Lecturas         |         7 |
| **Silver** - Lecturas válidas |         7 |
| **Gold** - Medias diarias     |         7 |
| **Gold** - Anomalías          |         4 |

Los resultados se puede visualizar [consola de MinIO](http://localhost:9001).

## 5. Pruebas CDC

La carpeta `scripts/` contiene los scripts SQL:

- Inserción de nuevas lecturas normales, anómalas y corruptas.
- Actualización y eliminación de lecturas existentes.
