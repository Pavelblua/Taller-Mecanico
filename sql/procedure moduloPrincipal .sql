DELIMITER $$

DROP PROCEDURE IF EXISTS moduloPrincipal $$

CREATE PROCEDURE moduloPrincipal()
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
    WHERE id_modulo_padre IS NULL
      AND id_estado = 1;
END $$

DELIMITER ;