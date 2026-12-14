# Proyecto 4: SQL — Consultas sobre la base de datos Airlines

Doce consultas de lectura sobre la demo Airlines de PostgreSQL. El fichero con las consultas es `IntroBBDD.sql`.

## Cómo ejecutarlas

Hace falta PostgreSQL con la demo ligera Airlines importada (el esquema se llama `bookings`). Estas consultas se probaron con el volcado `demo-small-en` del 15/08/2017, en PostgreSQL 18. El volcado oficial es https://edu.postgrespro.com/demo-small-en.zip.

En pgAdmin: abre la base, Query Tool, carga `IntroBBDD.sql` y ejecútalo.

En la terminal, desde esta carpeta:

```text
psql -d TU_BASE -f IntroBBDD.sql
```

La primera sentencia fija el `search_path` en `bookings`. Los nombres de tablas son los de la demo clásica: `flights` guarda `aircraft_code` y los modelos están en `aircrafts_data`. El Boeing 737-300 de estos datos es el código `733`.

## Decisiones de las consultas

- Ejercicio 2: el filtro se queda en un importe mayor de 1 000 000. En esta demo el máximo es 1204500.00.
- Ejercicio 5: el pasajero figura como nombre y apellido en mayúsculas. El patrón `IRINA %` se queda con quienes se llaman Irina.
- Ejercicio 7: solo entran los modelos que tienen vuelos. En esta demo el Airbus A320-200 no opera ninguno.
- Ejercicio 9: el retraso es el de la salida. Una salida aún vacía no entra, ni un retraso de una hora exacta.
- Ejercicio 10: si dos pares empatan a vuelos, el orden de los aeropuertos fija el décimo puesto.
- Ejercicio 11: los pasajeros son los del `flight_id` 1.
- Ejercicio 12: la consulta usa `NOT EXISTS`. En esta demo no devuelve filas: todos los aeropuertos tienen alguna salida.

## Declaración de uso de IA

Para resolver las consultas me he apoyado en IA (ChatGPT 6.2 high) como herramienta de ayuda.
