ALTER TABLE tb_permisos
  DROP FOREIGN KEY fk_perm_acc;

-- 2. Crear la nueva relación con tb_roles
ALTER TABLE tb_permisos
  ADD CONSTRAINT fk_permisos_roles
  FOREIGN KEY (id_acceso)
  REFERENCES tb_roles (id_rol)
  ON UPDATE CASCADE
  ON DELETE RESTRICT;