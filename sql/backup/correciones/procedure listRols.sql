DELIMITER $$

CREATE PROCEDURE listRols()
BEGIN
    SELECT id_rol, nombre
    FROM tb_roles
    WHERE id_estado = 1;
END$$

DELIMITER ;
