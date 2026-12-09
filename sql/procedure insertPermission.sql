DELIMITER $$

DROP PROCEDURE IF EXISTS insertPermission$$

CREATE PROCEDURE insertPermission(
    IN idRol_in INT,
    IN idModulo_in INT
)
BEGIN
    DECLARE v_sqlstate  CHAR(5)       DEFAULT '00000';
    DECLARE v_errno     INT           DEFAULT 0;
    DECLARE v_mensaje   TEXT          DEFAULT '';

    -- Captura cualquier error SQL, revierte y devuelve el detalle
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1
            v_sqlstate = RETURNED_SQLSTATE,
            v_errno    = MYSQL_ERRNO,
            v_mensaje  = MESSAGE_TEXT;

        ROLLBACK;

        SELECT 0            AS success,
               'ERROR'      AS status,
               v_errno      AS error_code,
               v_sqlstate   AS sql_state,
               v_mensaje    AS message;
    END;

    START TRANSACTION;

    INSERT INTO tb_permisos
        (id_acceso, id_modulo, puede_ver, puede_crear, puede_editar, puede_eliminar)
    VALUES
        (idRol_in, idModulo_in, 1, 1, 1, 1);

    COMMIT;

    SELECT 1                                   AS success,
           'OK'                                AS status,
           0                                   AS error_code,
           '00000'                             AS sql_state,
           'Permiso insertado correctamente'   AS message,
           LAST_INSERT_ID()                    AS id_generado;
END$$

DELIMITER ;