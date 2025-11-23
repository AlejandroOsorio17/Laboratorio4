-- Se crea la función para actualizar las tasas de cambio
CREATE OR REPLACE FUNCTION actualizar_tasa_cambio(
    p_sigla_moneda VARCHAR(5),
    p_fecha DATE,
    p_nuevo_cambio FLOAT
)

RETURNS VOID AS $$ DECLARE
    v_id_moneda INT;
BEGIN

-- Primero se busca en la tabla Moneda la fila donde la sigla coincida con la sigla que deseamos verificar
-- Y si la encuentra entonces toma el id de la fila y la guarda en v_id_moneda.
    SELECT Id INTO v_id_moneda FROM Moneda WHERE Sigla = p_sigla_moneda;

-- Antes de continuar, en caso de que el SELECT _ INTO no inserte nada entonces
-- Se dá un mensaje de error que sirve como aviso.
    IF v_id_moneda IS NULL THEN
        RAISE EXCEPTION 'La moneda con sigla % no existe. ¿Estás seguro de que lo escribiste correctamente?', p_sigla_moneda;
    END IF;

-- En caso contrario entonces se continua con la operación de insertar la información
    INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio)
        VALUES (v_id_moneda, p_fecha, p_nuevo_cambio)
-- Si hay un conflicto entonces se ejecuta un actualizar.
	ON CONFLICT (IdMoneda, Fecha)
        DO UPDATE SET
            Cambio = p_nuevo_cambio;

END;
$$ LANGUAGE plpgsql;