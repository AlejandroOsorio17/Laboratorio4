-- Se verifica que los datos coincidan con los introducidos en el DML.
SELECT * FROM Moneda;
SELECT * FROM Pais;
SELECT * FROM CambioMoneda;

-- Primero se empieza por el caso de inserción de datos que escapan al rango de datos en el DML
SELECT actualizar_tasa_cambio('ARS', '2025-11-20', 950.50);
SELECT actualizar_tasa_cambio('COP', '2025-11-20', 4100.00);
SELECT actualizar_tasa_cambio('BRL', '2025-11-20', 5.50);
SELECT actualizar_tasa_cambio('CNY', '2025-11-20', 7.20);
SELECT actualizar_tasa_cambio('EUR', '2025-11-20', 0.92);

-- Y la verificación. Solo puse la del Euro pero para cada moneda solo es necesario reemplazar "EUR" por la sigla deseada
SELECT
    M.Sigla,
    CM.Fecha,
    CM.Cambio
FROM CambioMoneda CM
JOIN Moneda M ON CM.IdMoneda = M.Id
WHERE M.Sigla = 'EUR' AND CM.Fecha = '2025-11-20';

-- Ahora se realiza el caso de actualización de datos
SELECT actualizar_tasa_cambio('ARS', '2025-11-20', 900.50);
SELECT actualizar_tasa_cambio('COP', '2025-11-20', 3990.00);
SELECT actualizar_tasa_cambio('BRL', '2025-11-20', 6.10);
SELECT actualizar_tasa_cambio('CNY', '2025-11-20', 7.15);
SELECT actualizar_tasa_cambio('EUR', '2025-11-20', 0.89);

-- Y al igual que antes se verifica
SELECT
    M.Sigla,
    CM.Fecha,
    CM.Cambio
FROM CambioMoneda CM
JOIN Moneda M ON CM.IdMoneda = M.Id
WHERE M.Sigla = 'EUR' AND CM.Fecha = '2025-11-20';
