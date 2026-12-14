-- Las tablas de la demo están en el esquema bookings.
SET search_path TO bookings, public;

-- Ejercicio 1: Vuelos con status 'On Time'
-- El estado está guardado como 'On Time'. Comparo con =, sin comodines.
SELECT flight_id
FROM flights
WHERE status = 'On Time';

-- Ejercicio 2: Reservas de importe elevado
-- Dejo el umbral en 1 000 000, como pide el enunciado.
-- El importe máximo que hay en la tabla es 1204500.00.
SELECT *
FROM bookings
WHERE total_amount > 1000000;

-- Ejercicio 3: Modelos de avión disponibles
-- En esta base la tabla se llama aircrafts_data. El modelo viene en JSON.
SELECT *
FROM aircrafts_data;

-- Ejercicio 4: Vuelos operados por un Boeing 737
-- En el ejercicio 3, el Boeing 737-300 tiene el código 733.
-- flights guarda ese código, así que filtro ahí. Pido flight_id, no el código del avión.
SELECT flight_id
FROM flights
WHERE aircraft_code = '733';

-- Ejercicio 5: Tickets de las pasajeras/os llamados "Irina"
-- El nombre y el apellido van juntos y en mayúsculas, por ejemplo IRINA IVANOVA.
-- Busco las que empiezan por IRINA y un espacio: así IRINA es el nombre, no un trozo de otra palabra.
-- Devuelvo el ticket completo, también el contacto.
SELECT *
FROM tickets
WHERE passenger_name LIKE 'IRINA %';

-- Ejercicio 6: Ciudades con más de un aeropuerto
-- La ciudad está en JSON. Saco el texto en inglés, agrupo y me quedo con las que superan un aeropuerto.
SELECT city ->> 'en' AS ciudad,
       COUNT(*) AS aeropuertos
FROM airports_data
GROUP BY city ->> 'en'
HAVING COUNT(*) > 1
ORDER BY aeropuertos DESC, ciudad;

-- Ejercicio 7: Número de vuelos por modelo de avión
-- Uno cada vuelo con su modelo. Cada vuelo tiene un solo avión, así que el JOIN no duplica filas.
-- El Airbus A320-200 (código 320) no opera ningún vuelo en esta demo y no aparece.
SELECT a.model ->> 'en' AS modelo,
       COUNT(*) AS vuelos
FROM flights AS f
JOIN aircrafts_data AS a ON a.aircraft_code = f.aircraft_code
GROUP BY a.model ->> 'en'
ORDER BY vuelos DESC, modelo;

-- Ejercicio 8: Reservas con más de un billete
-- Agrupo los tickets por su reserva y me quedo con los grupos de más de uno.
SELECT book_ref,
       COUNT(*) AS billetes
FROM tickets
GROUP BY book_ref
HAVING COUNT(*) > 1;

-- Ejercicio 9: Vuelos con retraso de salida superior a una hora
-- Comparo la salida real con la programada, no la llegada.
-- Si el vuelo no ha salido, la salida real es NULL y no entra. Una hora exacta tampoco.
SELECT flight_id,
       actual_departure - scheduled_departure AS retraso
FROM flights
WHERE actual_departure IS NOT NULL
  AND actual_departure - scheduled_departure > INTERVAL '1 hour';

-- Ejercicio 10: Las 10 rutas con más vuelos
-- Ida y vuelta son combinaciones distintas.
-- Si empatan a vuelos, ordeno por los aeropuertos para que el décimo puesto no cambie de una ejecución a otra.
SELECT departure_airport,
       arrival_airport,
       COUNT(*) AS vuelos
FROM flights
GROUP BY departure_airport, arrival_airport
ORDER BY vuelos DESC, departure_airport, arrival_airport
LIMIT 10;

-- Ejercicio 11: Pasajeros de un vuelo concreto
-- Elijo el flight_id 1: es el más pequeño que tiene pasajeros.
-- El nombre está en tickets y el vuelo, en ticket_flights.
SELECT t.passenger_name
FROM ticket_flights AS tf
JOIN tickets AS t ON t.ticket_no = tf.ticket_no
WHERE tf.flight_id = 1;

-- Ejercicio 12: Aeropuertos sin ningún vuelo de salida
-- NOT EXISTS responde qué aeropuertos no aparecen como origen.
-- NOT IN fallaría si la subconsulta devolviera un NULL; aquí lo evito con NOT EXISTS.
-- En esta demo todos los aeropuertos tienen alguna salida, así que no devuelve filas.
SELECT a.airport_code,
       a.airport_name ->> 'en' AS aeropuerto
FROM airports_data AS a
WHERE NOT EXISTS (
    SELECT 1
    FROM flights AS f
    WHERE f.departure_airport = a.airport_code
);
