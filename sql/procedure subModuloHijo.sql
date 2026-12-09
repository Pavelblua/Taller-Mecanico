DELIMITER $$

CREATE PROCEDURE subModuloHijo(IN id_mod_hijo_in INT)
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
    WHERE id_modulo_padre IS NOT NULL
      AND id_modulo_hijo IS NOT NULL
      AND id_estado = 1
      AND id_modulo_hijo = id_mod_hijo_in
    ORDER BY orden ASC;
END$$

DELIMITER ;