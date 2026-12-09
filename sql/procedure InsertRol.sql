DELIMITER $$

CREATE PROCEDURE InsertRol(
    IN nombre_in VARCHAR(100),
    IN estado_in INT
)
BEGIN
    INSERT INTO tb_roles (nombre, id_estado) VALUES (nombre_in, estado_in);
END$$

DELIMITER ;