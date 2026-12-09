DELIMITER //

CREATE DEFINER=`root`@`localhost` PROCEDURE `taller_pro`.`actualiza_rol`(
    IN nombre_in VARCHAR(100),
    IN id_estado_in INT,
    IN id_rol_in INT
)
BEGIN
    DECLARE v_rows INT DEFAULT 0;

    UPDATE tb_roles
    SET
        nombre = IF(nombre_in IS NOT NULL, nombre_in, nombre),
        id_estado = IF(id_estado_in IS NOT NULL, id_estado_in, id_estado)
    WHERE id_rol = id_rol_in;

    SET v_rows = ROW_COUNT();

    IF v_rows = 0 THEN
        IF EXISTS (
            SELECT 1
            FROM tb_roles
            WHERE id_rol = id_rol_in
        ) THEN
            SELECT 1 exito,
                   'Rol encontrado, pero no hubo cambios' mensaje;
        ELSE
            SELECT 0 exito,
                   'Rol no encontrado' mensaje;
        END IF;
    ELSE
        SELECT 1 exito,
               CONCAT('Rol actualizado. Registros modificados: ', v_rows) mensaje;
    END IF;
END//

DELIMITER ;