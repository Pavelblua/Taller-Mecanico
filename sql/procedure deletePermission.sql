
DELIMITER $$

DROP PROCEDURE IF EXISTS deletePermission$$

CREATE PROCEDURE deletePermission(
    IN idRol_in INT,
    IN idModulo_in INT
)
BEGIN
    DECLARE v_sqlstate  CHAR(5)  DEFAULT '00000';
    DECLARE v_errno     INT      DEFAULT 0;
    DECLARE v_mensaje   TEXT     DEFAULT '';
    DECLARE v_filas     INT      DEFAULT 0;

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
               v_mensaje    AS message,
               0            AS filas_afectadas;
    END;

    START TRANSACTION;

    DELETE FROM tb_permisos
    WHERE id_acceso = idRol_in
      AND id_modulo = idModulo_in;

    SET v_filas = ROW_COUNT();

    COMMIT;

    IF v_filas > 0 THEN
        SELECT 1                                  AS success,
               'OK'                               AS status,
               0                                  AS error_code,
               '00000'                            AS sql_state,
               'Permiso eliminado correctamente'  AS message,
               v_filas                            AS filas_afectadas;
    ELSE
        SELECT 0                                                      AS success,
               'NOT_FOUND'                                            AS status,
               0                                                      AS error_code,
               '00000'                                                AS sql_state,
               'No existe un permiso para ese rol y módulo'           AS message,
               0                                                      AS filas_afectadas;
    END IF;
END$$

DELIMITER ;