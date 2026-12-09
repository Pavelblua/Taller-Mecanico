DELIMITER $$

CREATE PROCEDURE searchRol(IN idRol_in INT, IN idModulo_in INT)
BEGIN
    SELECT tp.id_modulo
FROM tb_roles tas
INNER JOIN tb_permisos tp ON tas.id_rol = tp.id_acceso
WHERE tas.id_rol = idRol_in
  AND tp.id_modulo = idModulo_in;
END$$

DELIMITER ;