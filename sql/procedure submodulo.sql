DELIMITER $$

CREATE PROCEDURE subModulo(IN mp_in INT)
BEGIN
    SELECT id_modulo,
           nombre,
           icono,
           url,
           id_modulo_padre,
           id_modulo_hijo,
           orden,
           id_estado
    FROM tb_modulos
    WHERE id_modulo_padre = mp_in
      AND id_modulo_hijo IS NULL
      AND id_estado = 1
    ORDER BY orden ASC;
END$$

DELIMITER ;