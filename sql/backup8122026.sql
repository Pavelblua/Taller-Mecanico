-- Respaldo completo de taller_pro generado desde metadatos y datos via MCP MySQL.
-- Fecha de captura: 2026-12-08. Incluye tablas, indices, relaciones, procedimientos y datos.
-- Inventario: 35 tablas, 85 indices, 44 claves foraneas, 30 procedimientos, 0 funciones, 0 vistas, 0 triggers y 0 eventos.
-- No incluye cuentas globales/GRANTs del servidor MySQL ni archivos externos de la aplicacion.
SET @BACKUP_OLD_SQL_MODE = @@SQL_MODE;
SET @BACKUP_OLD_TIME_ZONE = @@TIME_ZONE;
SET @BACKUP_OLD_FOREIGN_KEY_CHECKS = @@FOREIGN_KEY_CHECKS;
SET @BACKUP_OLD_CHARACTER_SET_CLIENT = @@CHARACTER_SET_CLIENT;
SET @BACKUP_OLD_CHARACTER_SET_RESULTS = @@CHARACTER_SET_RESULTS;
SET @BACKUP_OLD_CHARACTER_SET_CONNECTION = @@CHARACTER_SET_CONNECTION;
SET @BACKUP_OLD_COLLATION_CONNECTION = @@COLLATION_CONNECTION;
SET NAMES utf8mb4 COLLATE utf8mb4_general_ci;
SET SQL_MODE = 'NO_AUTO_VALUE_ON_ZERO';
SET time_zone = '+00:00';
CREATE DATABASE IF NOT EXISTS `taller_pro` DEFAULT CHARACTER SET utf8 COLLATE utf8_unicode_ci;
ALTER DATABASE `taller_pro` CHARACTER SET utf8 COLLATE utf8_unicode_ci;
USE `taller_pro`;
SET FOREIGN_KEY_CHECKS = 0;

-- Estructura: tb_accesos_sistema
DROP TABLE IF EXISTS `tb_accesos_sistema`;
-- Estructura: tb_asignacion_mecanico
DROP TABLE IF EXISTS `tb_asignacion_mecanico`;
-- Estructura: tb_asignacion_trabajo
DROP TABLE IF EXISTS `tb_asignacion_trabajo`;
-- Estructura: tb_asistencia
DROP TABLE IF EXISTS `tb_asistencia`;
-- Estructura: tb_auditoria
DROP TABLE IF EXISTS `tb_auditoria`;
-- Estructura: tb_clientes
DROP TABLE IF EXISTS `tb_clientes`;
-- Estructura: tb_cliente_vehiculo
DROP TABLE IF EXISTS `tb_cliente_vehiculo`;
-- Estructura: tb_contratos
DROP TABLE IF EXISTS `tb_contratos`;
-- Estructura: tb_cotizacion
DROP TABLE IF EXISTS `tb_cotizacion`;
-- Estructura: tb_cotizacion_items
DROP TABLE IF EXISTS `tb_cotizacion_items`;
-- Estructura: tb_danos_visuales
DROP TABLE IF EXISTS `tb_danos_visuales`;
-- Estructura: tb_departamento
DROP TABLE IF EXISTS `tb_departamento`;
-- Estructura: tb_destinatarios_reportes
DROP TABLE IF EXISTS `tb_destinatarios_reportes`;
-- Estructura: tb_diagnostico
DROP TABLE IF EXISTS `tb_diagnostico`;
-- Estructura: tb_distrito
DROP TABLE IF EXISTS `tb_distrito`;
-- Estructura: tb_empleados
DROP TABLE IF EXISTS `tb_empleados`;
-- Estructura: tb_estados
DROP TABLE IF EXISTS `tb_estados`;
-- Estructura: tb_historial_puestos
DROP TABLE IF EXISTS `tb_historial_puestos`;
-- Estructura: tb_ingresos
DROP TABLE IF EXISTS `tb_ingresos`;
-- Estructura: tb_marcas
DROP TABLE IF EXISTS `tb_marcas`;
-- Estructura: tb_modelos
DROP TABLE IF EXISTS `tb_modelos`;
-- Estructura: tb_modulos
DROP TABLE IF EXISTS `tb_modulos`;
-- Estructura: tb_pagos
DROP TABLE IF EXISTS `tb_pagos`;
-- Estructura: tb_pagos_personal
DROP TABLE IF EXISTS `tb_pagos_personal`;
-- Estructura: tb_permisos
DROP TABLE IF EXISTS `tb_permisos`;
-- Estructura: tb_proveedores
DROP TABLE IF EXISTS `tb_proveedores`;
-- Estructura: tb_provincia
DROP TABLE IF EXISTS `tb_provincia`;
-- Estructura: tb_puestos
DROP TABLE IF EXISTS `tb_puestos`;
-- Estructura: tb_repuestos_requeridos
DROP TABLE IF EXISTS `tb_repuestos_requeridos`;
-- Estructura: tb_roles
DROP TABLE IF EXISTS `tb_roles`;
-- Estructura: tb_tipo_contrato
DROP TABLE IF EXISTS `tb_tipo_contrato`;
-- Estructura: tb_tipo_documento
DROP TABLE IF EXISTS `tb_tipo_documento`;
-- Estructura: tb_tipo_vehiculo
DROP TABLE IF EXISTS `tb_tipo_vehiculo`;
-- Estructura: tb_usuarios
DROP TABLE IF EXISTS `tb_usuarios`;
-- Estructura: tb_vehiculos
DROP TABLE IF EXISTS `tb_vehiculos`;
DROP PROCEDURE IF EXISTS `InsertRol`;
DROP PROCEDURE IF EXISTS `InsertUpdateUser`;
DROP PROCEDURE IF EXISTS `InsertUpdateUserRol`;
DROP PROCEDURE IF EXISTS `Name_tipo_doc`;
DROP PROCEDURE IF EXISTS `Submenu`;
DROP PROCEDURE IF EXISTS `Submenufinal`;
DROP PROCEDURE IF EXISTS `actualiza_rol`;
DROP PROCEDURE IF EXISTS `actualiza_usuario`;
DROP PROCEDURE IF EXISTS `crea_usuario`;
DROP PROCEDURE IF EXISTS `data_acces`;
DROP PROCEDURE IF EXISTS `deletePermission`;
DROP PROCEDURE IF EXISTS `detalle_usuario`;
DROP PROCEDURE IF EXISTS `insertPermission`;
DROP PROCEDURE IF EXISTS `listRols`;
DROP PROCEDURE IF EXISTS `lista_usuario`;
DROP PROCEDURE IF EXISTS `menuPrincipal`;
DROP PROCEDURE IF EXISTS `moduloPrincipal`;
DROP PROCEDURE IF EXISTS `searchRol`;
DROP PROCEDURE IF EXISTS `searchUser`;
DROP PROCEDURE IF EXISTS `search_login`;
DROP PROCEDURE IF EXISTS `subModulo`;
DROP PROCEDURE IF EXISTS `subModuloHijo`;
DROP PROCEDURE IF EXISTS `tipo_doc`;
DROP PROCEDURE IF EXISTS `ubigeo_dep`;
DROP PROCEDURE IF EXISTS `ubigeo_depDet`;
DROP PROCEDURE IF EXISTS `ubigeo_dist`;
DROP PROCEDURE IF EXISTS `ubigeo_distDet`;
DROP PROCEDURE IF EXISTS `ubigeo_prov`;
DROP PROCEDURE IF EXISTS `ubigeo_provDet`;
DROP PROCEDURE IF EXISTS `userRolsDetail`;

CREATE TABLE `tb_accesos_sistema` (
  `id_acceso` int(11) NOT NULL AUTO_INCREMENT,
  `id_usuario` int(11) NULL DEFAULT NULL,
  `usuario_login` varchar(80) NULL DEFAULT NULL,
  `password_hash` varchar(255) NULL DEFAULT NULL,
  `id_rol` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id_acceso`),
  KEY `idx_acc_rol` (`id_rol`),
  KEY `idx_acc_user` (`id_usuario`),
  UNIQUE KEY `uidx_acc_login` (`usuario_login`)) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_asignacion_mecanico` (
  `id` char(38) NOT NULL,
  `id_asignacion` char(38) NULL DEFAULT NULL,
  `id_empleado` char(38) NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_am_asig` (`id_asignacion`),
  KEY `idx_am_emp` (`id_empleado`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_asignacion_trabajo` (
  `id` char(38) NOT NULL,
  `id_ingreso` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_asig_ing` (`id_ingreso`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_asistencia` (
  `id` char(38) NOT NULL,
  `id_empleado` char(38) NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_asis_emp` (`id_empleado`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_auditoria` (
  `id_audit` bigint(20) NOT NULL AUTO_INCREMENT,
  `tabla_afectada` varchar(80) NULL DEFAULT NULL,
  `accion` varchar(20) NULL DEFAULT NULL,
  `id_usuario` int(11) NULL DEFAULT NULL,
  `fecha` datetime NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_audit`),
  KEY `idx_audit_fecha` (`fecha`),
  KEY `idx_audit_usuario` (`id_usuario`)) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_clientes` (
  `id_cliente` int(11) NOT NULL AUTO_INCREMENT,
  `nombres` varchar(100) NULL DEFAULT NULL,
  `apellidos` varchar(100) NULL DEFAULT NULL,
  `id_dist` char(6) NULL DEFAULT NULL,
  `id_prov` char(4) NULL DEFAULT NULL,
  `id_dep` char(2) NULL DEFAULT NULL,
  PRIMARY KEY (`id_cliente`),
  KEY `fk_cliente_distrito` (`id_dist`, `id_prov`, `id_dep`)) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_cliente_vehiculo` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_cliente` int(11) NULL DEFAULT NULL,
  `id_vehiculo` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_cv_cliente` (`id_cliente`),
  KEY `idx_cv_vehiculo` (`id_vehiculo`)) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_contratos` (
  `id_contrato` char(38) NOT NULL,
  `id_empleado` char(38) NULL DEFAULT NULL,
  `id_tipo_contrato` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id_contrato`),
  KEY `idx_contrato_emp` (`id_empleado`),
  KEY `idx_contrato_tipo` (`id_tipo_contrato`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_cotizacion` (
  `id_cotizacion` int(11) NOT NULL AUTO_INCREMENT,
  `id_diagnostico` int(11) NULL DEFAULT NULL,
  `monto_total` decimal(10,2) NULL DEFAULT NULL,
  PRIMARY KEY (`id_cotizacion`),
  KEY `idx_cot_diag` (`id_diagnostico`)) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_cotizacion_items` (
  `id_item` int(11) NOT NULL AUTO_INCREMENT,
  `id_cotizacion` int(11) NOT NULL,
  `descripcion` varchar(200) NOT NULL,
  `tipo` enum('repuesto','mano_obra','otro') NULL DEFAULT 'repuesto',
  `cantidad` decimal(8,2) NULL DEFAULT 1.00,
  `precio_venta` decimal(10,2) NULL DEFAULT 0.00,
  `precio_costo` decimal(10,2) NULL DEFAULT 0.00,
  `id_proveedor` int(11) NULL DEFAULT NULL,
  `fecha_compra` date NULL DEFAULT NULL,
  `id_estado` int(11) NULL DEFAULT 1,
  PRIMARY KEY (`id_item`),
  KEY `idx_item_cot` (`id_cotizacion`),
  KEY `idx_item_estado` (`id_estado`),
  KEY `idx_item_prov` (`id_proveedor`)) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_danos_visuales` (
  `id_dano` int(11) NOT NULL AUTO_INCREMENT,
  `id_ingreso` int(11) NOT NULL,
  `coord_x` decimal(5,2) NULL DEFAULT NULL,
  `coord_y` decimal(5,2) NULL DEFAULT NULL,
  `tipo_dano` varchar(80) NULL DEFAULT NULL,
  `descripcion` varchar(200) NULL DEFAULT NULL,
  PRIMARY KEY (`id_dano`),
  KEY `idx_dano_ingreso` (`id_ingreso`)) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_departamento` (
  `id_dep` char(2) NOT NULL,
  `nombre` varchar(100) NULL DEFAULT NULL,
  PRIMARY KEY (`id_dep`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_destinatarios_reportes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_tipo_doc` int(11) NULL DEFAULT NULL,
  `num_documento` varchar(20) NULL DEFAULT NULL,
  `correo` varchar(100) NOT NULL,
  `nombre` varchar(150) NULL DEFAULT NULL,
  `activo` tinyint(1) NULL DEFAULT 1,
  `fecha_registro` datetime NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_dest_tipodoc` (`id_tipo_doc`)) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_diagnostico` (
  `id_diag` int(11) NOT NULL AUTO_INCREMENT,
  `id_ingreso` int(11) NULL DEFAULT NULL,
  `descripcion_falla` text NULL,
  PRIMARY KEY (`id_diag`),
  KEY `idx_diag_ingreso` (`id_ingreso`)) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_distrito` (
  `id_dist` char(6) NOT NULL,
  `id_prov` char(4) NOT NULL,
  `id_dep` char(2) NOT NULL,
  `nombre` varchar(100) NULL DEFAULT NULL,
  PRIMARY KEY (`id_dist`, `id_prov`, `id_dep`),
  KEY `fk_distrito_provincia` (`id_prov`, `id_dep`),
  KEY `idx_dist_prov` (`id_prov`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_empleados` (
  `id_empleado` char(38) NOT NULL,
  `id_usuario` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id_empleado`),
  KEY `idx_emp_user` (`id_usuario`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_estados` (
  `id_estado` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NULL DEFAULT NULL,
  `descripcion` varchar(200) NULL DEFAULT NULL,
  `color` varchar(30) NULL DEFAULT NULL,
  `fecha_registro` datetime NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_estado`)) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_historial_puestos` (
  `id_hist` int(11) NOT NULL AUTO_INCREMENT,
  `id_usuario` int(11) NOT NULL,
  `id_puesto` int(11) NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NULL DEFAULT NULL,
  `observacion` varchar(200) NULL DEFAULT NULL,
  `id_estado` int(11) NULL DEFAULT 1,
  `fecha_registro` datetime NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_hist`),
  KEY `idx_hist_estado` (`id_estado`),
  KEY `idx_hist_puesto` (`id_puesto`),
  KEY `idx_hist_usuario` (`id_usuario`)) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_ingresos` (
  `id_ingreso` int(11) NOT NULL AUTO_INCREMENT,
  `id_vehiculo` int(11) NULL DEFAULT NULL,
  `id_cliente` int(11) NULL DEFAULT NULL,
  `fecha_ingreso` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id_ingreso`),
  KEY `idx_ing_cliente` (`id_cliente`),
  KEY `idx_ing_vehiculo` (`id_vehiculo`)) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_marcas` (
  `id_marca` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) NULL DEFAULT NULL,
  PRIMARY KEY (`id_marca`)) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_modelos` (
  `id_modelo` int(11) NOT NULL AUTO_INCREMENT,
  `id_marca` int(11) NULL DEFAULT NULL,
  `nombre` varchar(80) NULL DEFAULT NULL,
  PRIMARY KEY (`id_modelo`),
  KEY `idx_modelo_marca` (`id_marca`)) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_modulos` (
  `id_modulo` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NULL DEFAULT NULL,
  `icono` varchar(80) NULL DEFAULT NULL,
  `url` varchar(200) NULL DEFAULT NULL,
  `id_modulo_padre` int(11) NULL DEFAULT NULL,
  `id_modulo_hijo` int(11) NULL DEFAULT NULL,
  `orden` int(11) NULL DEFAULT NULL,
  `id_estado` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id_modulo`),
  KEY `idx_mod_estado` (`id_estado`),
  KEY `idx_mod_padre` (`id_modulo_padre`)) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_pagos` (
  `id_pago` int(11) NOT NULL AUTO_INCREMENT,
  `id_cotizacion` int(11) NULL DEFAULT NULL,
  `monto_pagado` decimal(10,2) NULL DEFAULT NULL,
  PRIMARY KEY (`id_pago`),
  KEY `idx_pago_cot` (`id_cotizacion`)) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_pagos_personal` (
  `id_pago` char(38) NOT NULL,
  `id_contrato` char(38) NULL DEFAULT NULL,
  PRIMARY KEY (`id_pago`),
  KEY `idx_pagoper_contrato` (`id_contrato`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_permisos` (
  `id_permiso` int(11) NOT NULL AUTO_INCREMENT,
  `id_acceso` int(11) NULL DEFAULT NULL,
  `id_modulo` int(11) NULL DEFAULT NULL,
  `puede_ver` tinyint(4) NULL DEFAULT NULL,
  `puede_crear` tinyint(4) NULL DEFAULT NULL,
  `puede_editar` tinyint(4) NULL DEFAULT NULL,
  `puede_eliminar` tinyint(4) NULL DEFAULT NULL,
  PRIMARY KEY (`id_permiso`),
  KEY `idx_perm_acc` (`id_acceso`),
  KEY `idx_perm_mod` (`id_modulo`)) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_proveedores` (
  `id_proveedor` int(11) NOT NULL AUTO_INCREMENT,
  `ruc` varchar(20) NOT NULL,
  `razon_social` varchar(200) NOT NULL,
  `contacto` varchar(100) NULL DEFAULT NULL,
  `celular` varchar(20) NULL DEFAULT NULL,
  `correo` varchar(100) NULL DEFAULT NULL,
  `direccion` varchar(200) NULL DEFAULT NULL,
  `id_estado` int(11) NULL DEFAULT 1,
  `fecha_registro` datetime NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_proveedor`),
  KEY `idx_prov_estado` (`id_estado`)) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_provincia` (
  `id_prov` char(4) NOT NULL,
  `id_dep` char(2) NOT NULL,
  `nombre` varchar(100) NULL DEFAULT NULL,
  PRIMARY KEY (`id_prov`, `id_dep`),
  KEY `idx_prov_dep` (`id_dep`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_puestos` (
  `id_puesto` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `descripcion` varchar(200) NULL DEFAULT NULL,
  `id_estado` int(11) NULL DEFAULT 1,
  `fecha_registro` datetime NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_puesto`),
  KEY `idx_puesto_estado` (`id_estado`)) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_repuestos_requeridos` (
  `id_repuesto` int(11) NOT NULL AUTO_INCREMENT,
  `id_diag` int(11) NOT NULL,
  `descripcion` varchar(200) NOT NULL,
  `cantidad` decimal(8,2) NULL DEFAULT 1.00,
  `unidad` varchar(30) NULL DEFAULT 'und',
  `id_estado` int(11) NULL DEFAULT 1,
  PRIMARY KEY (`id_repuesto`),
  KEY `idx_rep_diag` (`id_diag`),
  KEY `idx_rep_estado` (`id_estado`)) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_roles` (
  `id_rol` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) NULL DEFAULT NULL,
  `id_estado` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id_rol`),
  KEY `idx_rol_estado` (`id_estado`)) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_tipo_contrato` (
  `id_tipo_contrato` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NULL DEFAULT NULL,
  PRIMARY KEY (`id_tipo_contrato`)) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_tipo_documento` (
  `id_tipo_doc` int(11) NOT NULL AUTO_INCREMENT,
  `descripcion` varchar(100) NOT NULL,
  `abreviatura` varchar(10) NOT NULL,
  `id_estado` int(11) NULL DEFAULT 1,
  `fecha_registro` datetime NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_tipo_doc`),
  KEY `idx_tipodoc_estado` (`id_estado`)) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_tipo_vehiculo` (
  `id_tipo` int(11) NOT NULL AUTO_INCREMENT,
  `descripcion` varchar(80) NOT NULL,
  `imagen_referencial` varchar(150) NULL DEFAULT NULL,
  `id_estado` int(11) NULL DEFAULT 1,
  PRIMARY KEY (`id_tipo`),
  KEY `idx_tipoveh_estado` (`id_estado`)) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_usuarios` (
  `id_usuario` int(11) NOT NULL AUTO_INCREMENT,
  `id_tipo_doc` int(11) NULL DEFAULT NULL,
  `nro_doc` varchar(20) NULL DEFAULT NULL,
  `nombres` varchar(100) NULL DEFAULT NULL,
  `apellidos` varchar(100) NULL DEFAULT NULL,
  `correo` varchar(100) NULL DEFAULT NULL,
  `celular` varchar(20) NULL DEFAULT NULL,
  `direccion` varchar(200) NULL DEFAULT NULL,
  `referencia` varchar(200) NULL DEFAULT NULL,
  `id_dist` char(6) NULL DEFAULT NULL,
  `id_prov` char(4) NULL DEFAULT NULL,
  `id_estado` int(11) NULL DEFAULT NULL,
  `id_dep` char(2) NULL DEFAULT NULL,
  PRIMARY KEY (`id_usuario`),
  KEY `fk_usuario_distrito` (`id_dist`, `id_prov`, `id_dep`),
  KEY `fk_usuario_tipo_doc` (`id_tipo_doc`),
  KEY `idx_user_dist` (`id_dist`),
  KEY `idx_user_estado` (`id_estado`)) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `tb_vehiculos` (
  `id_vehiculo` int(11) NOT NULL AUTO_INCREMENT,
  `id_modelo` int(11) NULL DEFAULT NULL,
  `placa` varchar(20) NULL DEFAULT NULL,
  PRIMARY KEY (`id_vehiculo`),
  KEY `idx_veh_modelo` (`id_modelo`),
  UNIQUE KEY `uidx_veh_placa` (`placa`)) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Relaciones entre tablas (claves foraneas)
ALTER TABLE `tb_accesos_sistema` ADD CONSTRAINT `fk_acc_rol` FOREIGN KEY (`id_rol`) REFERENCES `tb_roles` (`id_rol`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_accesos_sistema` ADD CONSTRAINT `fk_acc_user` FOREIGN KEY (`id_usuario`) REFERENCES `tb_usuarios` (`id_usuario`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_asignacion_mecanico` ADD CONSTRAINT `fk_am_asig` FOREIGN KEY (`id_asignacion`) REFERENCES `tb_asignacion_trabajo` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_asignacion_mecanico` ADD CONSTRAINT `fk_am_emp` FOREIGN KEY (`id_empleado`) REFERENCES `tb_empleados` (`id_empleado`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_asignacion_trabajo` ADD CONSTRAINT `fk_asig_ing` FOREIGN KEY (`id_ingreso`) REFERENCES `tb_ingresos` (`id_ingreso`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_asistencia` ADD CONSTRAINT `fk_asis_emp` FOREIGN KEY (`id_empleado`) REFERENCES `tb_empleados` (`id_empleado`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_cliente_vehiculo` ADD CONSTRAINT `fk_cv_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `tb_clientes` (`id_cliente`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_cliente_vehiculo` ADD CONSTRAINT `fk_cv_veh` FOREIGN KEY (`id_vehiculo`) REFERENCES `tb_vehiculos` (`id_vehiculo`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_clientes` ADD CONSTRAINT `fk_cliente_distrito` FOREIGN KEY (`id_dist`, `id_prov`, `id_dep`) REFERENCES `tb_distrito` (`id_dist`, `id_prov`, `id_dep`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_contratos` ADD CONSTRAINT `fk_contrato_emp` FOREIGN KEY (`id_empleado`) REFERENCES `tb_empleados` (`id_empleado`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_contratos` ADD CONSTRAINT `fk_contrato_tipo` FOREIGN KEY (`id_tipo_contrato`) REFERENCES `tb_tipo_contrato` (`id_tipo_contrato`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_cotizacion` ADD CONSTRAINT `fk_cot_diag` FOREIGN KEY (`id_diagnostico`) REFERENCES `tb_diagnostico` (`id_diag`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_cotizacion_items` ADD CONSTRAINT `fk_item_cot` FOREIGN KEY (`id_cotizacion`) REFERENCES `tb_cotizacion` (`id_cotizacion`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_cotizacion_items` ADD CONSTRAINT `fk_item_estado` FOREIGN KEY (`id_estado`) REFERENCES `tb_estados` (`id_estado`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_cotizacion_items` ADD CONSTRAINT `fk_item_prov` FOREIGN KEY (`id_proveedor`) REFERENCES `tb_proveedores` (`id_proveedor`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_danos_visuales` ADD CONSTRAINT `fk_dano_ingreso` FOREIGN KEY (`id_ingreso`) REFERENCES `tb_ingresos` (`id_ingreso`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_destinatarios_reportes` ADD CONSTRAINT `fk_dest_tipodoc` FOREIGN KEY (`id_tipo_doc`) REFERENCES `tb_tipo_documento` (`id_tipo_doc`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_diagnostico` ADD CONSTRAINT `fk_diag_ing` FOREIGN KEY (`id_ingreso`) REFERENCES `tb_ingresos` (`id_ingreso`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_distrito` ADD CONSTRAINT `fk_distrito_provincia` FOREIGN KEY (`id_prov`, `id_dep`) REFERENCES `tb_provincia` (`id_prov`, `id_dep`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_empleados` ADD CONSTRAINT `fk_emp_user` FOREIGN KEY (`id_usuario`) REFERENCES `tb_usuarios` (`id_usuario`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_historial_puestos` ADD CONSTRAINT `fk_hist_estado` FOREIGN KEY (`id_estado`) REFERENCES `tb_estados` (`id_estado`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_historial_puestos` ADD CONSTRAINT `fk_hist_puesto` FOREIGN KEY (`id_puesto`) REFERENCES `tb_puestos` (`id_puesto`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_historial_puestos` ADD CONSTRAINT `fk_hist_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `tb_usuarios` (`id_usuario`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_ingresos` ADD CONSTRAINT `fk_ing_cli` FOREIGN KEY (`id_cliente`) REFERENCES `tb_clientes` (`id_cliente`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_ingresos` ADD CONSTRAINT `fk_ing_veh` FOREIGN KEY (`id_vehiculo`) REFERENCES `tb_vehiculos` (`id_vehiculo`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_modelos` ADD CONSTRAINT `fk_modelo_marca` FOREIGN KEY (`id_marca`) REFERENCES `tb_marcas` (`id_marca`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_modulos` ADD CONSTRAINT `fk_mod_estado` FOREIGN KEY (`id_estado`) REFERENCES `tb_estados` (`id_estado`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_modulos` ADD CONSTRAINT `fk_mod_padre` FOREIGN KEY (`id_modulo_padre`) REFERENCES `tb_modulos` (`id_modulo`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_pagos` ADD CONSTRAINT `fk_pago_cot` FOREIGN KEY (`id_cotizacion`) REFERENCES `tb_cotizacion` (`id_cotizacion`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_pagos_personal` ADD CONSTRAINT `fk_pagoper_contrato` FOREIGN KEY (`id_contrato`) REFERENCES `tb_contratos` (`id_contrato`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_permisos` ADD CONSTRAINT `fk_perm_mod` FOREIGN KEY (`id_modulo`) REFERENCES `tb_modulos` (`id_modulo`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_permisos` ADD CONSTRAINT `fk_permisos_roles` FOREIGN KEY (`id_acceso`) REFERENCES `tb_roles` (`id_rol`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `tb_proveedores` ADD CONSTRAINT `fk_prov_estado` FOREIGN KEY (`id_estado`) REFERENCES `tb_estados` (`id_estado`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_provincia` ADD CONSTRAINT `fk_provincia_departamento` FOREIGN KEY (`id_dep`) REFERENCES `tb_departamento` (`id_dep`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_puestos` ADD CONSTRAINT `fk_puesto_estado` FOREIGN KEY (`id_estado`) REFERENCES `tb_estados` (`id_estado`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_repuestos_requeridos` ADD CONSTRAINT `fk_rep_diag` FOREIGN KEY (`id_diag`) REFERENCES `tb_diagnostico` (`id_diag`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_repuestos_requeridos` ADD CONSTRAINT `fk_rep_estado` FOREIGN KEY (`id_estado`) REFERENCES `tb_estados` (`id_estado`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_roles` ADD CONSTRAINT `fk_rol_estado` FOREIGN KEY (`id_estado`) REFERENCES `tb_estados` (`id_estado`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_tipo_documento` ADD CONSTRAINT `fk_tipodoc_estado` FOREIGN KEY (`id_estado`) REFERENCES `tb_estados` (`id_estado`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_tipo_vehiculo` ADD CONSTRAINT `fk_tipoveh_estado` FOREIGN KEY (`id_estado`) REFERENCES `tb_estados` (`id_estado`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_usuarios` ADD CONSTRAINT `fk_user_estado` FOREIGN KEY (`id_estado`) REFERENCES `tb_estados` (`id_estado`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_usuarios` ADD CONSTRAINT `fk_usuario_distrito` FOREIGN KEY (`id_dist`, `id_prov`, `id_dep`) REFERENCES `tb_distrito` (`id_dist`, `id_prov`, `id_dep`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_usuarios` ADD CONSTRAINT `fk_usuario_tipo_doc` FOREIGN KEY (`id_tipo_doc`) REFERENCES `tb_tipo_documento` (`id_tipo_doc`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_vehiculos` ADD CONSTRAINT `fk_veh_modelo` FOREIGN KEY (`id_modelo`) REFERENCES `tb_modelos` (`id_modelo`) ON DELETE RESTRICT ON UPDATE RESTRICT;

-- Datos
INSERT INTO `tb_accesos_sistema` (`id_acceso`, `id_usuario`, `usuario_login`, `password_hash`, `id_rol`) VALUES
(1, 1, 'admin', '$2y$10$fsaqfveAoiPz0zPob84/.O0x.nMiGHZjDULCASmojO1EG7LQ.8LYO', 1),
(5, 9, 'pavelescobar', '$2y$10$DyVFORS2.yQWbvesDUD2T.yIyAKgj7pqfYRidfeko.iuJDsC7IMCS', 4);

INSERT INTO `tb_departamento` (`id_dep`, `nombre`) VALUES
('01', 'Amazonas'),
('02', 'Ancash'),
('03', 'Apurimac'),
('04', 'Arequipa'),
('05', 'Ayacucho'),
('06', 'Cajamarca'),
('07', 'Cusco'),
('08', 'Huancavelica'),
('09', 'Huanuco'),
('10', 'Ica'),
('11', 'Junin'),
('12', 'La Libertad'),
('13', 'Lambayeque'),
('14', 'Lima'),
('15', 'Loreto'),
('16', 'Madre de Dios'),
('17', 'Moquegua'),
('18', 'Pasco'),
('19', 'Piura'),
('20', 'Puno'),
('21', 'San Martin'),
('22', 'Tacna'),
('23', 'Tumbes'),
('24', 'Callao'),
('25', 'Ucayali');

INSERT INTO `tb_distrito` (`id_dist`, `id_prov`, `id_dep`, `nombre`) VALUES
('01', '01', '01', 'Chachapoyas'),
('02', '01', '01', 'Asuncion'),
('03', '01', '01', 'Balsas'),
('04', '01', '01', 'Cheto'),
('05', '01', '01', 'Chiliquin'),
('06', '01', '01', 'Chuquibamba'),
('07', '01', '01', 'Granada'),
('08', '01', '01', 'Huancas'),
('09', '01', '01', 'La Jalca'),
('10', '01', '01', 'Leimebamba'),
('11', '01', '01', 'Levanto'),
('12', '01', '01', 'Magdalena'),
('13', '01', '01', 'Mariscal Castilla'),
('14', '01', '01', 'Molinopampa'),
('15', '01', '01', 'Montevideo'),
('16', '01', '01', 'Olleros'),
('17', '01', '01', 'Quinjalca'),
('18', '01', '01', 'San Francisco de Daguas'),
('19', '01', '01', 'San Isidro de Maino'),
('20', '01', '01', 'Soloco'),
('21', '01', '01', 'Sonche'),
('01', '02', '01', 'La Peca'),
('02', '02', '01', 'Aramango'),
('03', '02', '01', 'Copallin'),
('04', '02', '01', 'El Parco'),
('05', '02', '01', 'Bagua'),
('06', '02', '01', 'Imaza'),
('01', '03', '01', 'Jumbilla'),
('02', '03', '01', 'Corosha'),
('03', '03', '01', 'Cuispes'),
('04', '03', '01', 'Chisquilla'),
('05', '03', '01', 'Churuja'),
('06', '03', '01', 'Florida'),
('07', '03', '01', 'Recta'),
('08', '03', '01', 'San Carlos'),
('09', '03', '01', 'Shipasbamba'),
('10', '03', '01', 'Valera'),
('11', '03', '01', 'Yambrasbamba'),
('12', '03', '01', 'Jazan'),
('01', '04', '01', 'Lamud'),
('02', '04', '01', 'Camporredondo'),
('03', '04', '01', 'Cocabamba'),
('04', '04', '01', 'Colcamar'),
('05', '04', '01', 'Conila'),
('06', '04', '01', 'Inguilpata'),
('07', '04', '01', 'Longuita'),
('08', '04', '01', 'Lonya Chico'),
('09', '04', '01', 'Luya'),
('10', '04', '01', 'Luya Viejo'),
('11', '04', '01', 'Maria'),
('12', '04', '01', 'Ocalli'),
('13', '04', '01', 'Ocumal'),
('14', '04', '01', 'Pisuquia'),
('15', '04', '01', 'San Cristobal'),
('16', '04', '01', 'San Francisco del Yeso'),
('17', '04', '01', 'San Jeronimo'),
('18', '04', '01', 'San Juan de Lopecancha'),
('19', '04', '01', 'Santa Catalina'),
('20', '04', '01', 'Santo Tomas'),
('21', '04', '01', 'Tingo'),
('22', '04', '01', 'Trita'),
('23', '04', '01', 'Providencia'),
('01', '05', '01', 'San Nicolas'),
('02', '05', '01', 'Cochamal'),
('03', '05', '01', 'Chirimoto'),
('04', '05', '01', 'Huambo'),
('05', '05', '01', 'Limabamba'),
('06', '05', '01', 'Longar'),
('07', '05', '01', 'Milpuc'),
('08', '05', '01', 'Mariscal Benavides'),
('09', '05', '01', 'Omia'),
('10', '05', '01', 'Santa Rosa'),
('11', '05', '01', 'Totora'),
('12', '05', '01', 'Vista Alegre'),
('01', '06', '01', 'Nieva'),
('02', '06', '01', 'Rio Santiago'),
('03', '06', '01', 'El Cenepa'),
('01', '07', '01', 'Bagua Grande'),
('02', '07', '01', 'Cajaruro'),
('03', '07', '01', 'Cumba'),
('04', '07', '01', 'El Milagro'),
('05', '07', '01', 'Jamalca'),
('06', '07', '01', 'Lonya Grande'),
('07', '07', '01', 'Yamon'),
('01', '01', '02', 'Huaraz'),
('02', '01', '02', 'Independencia'),
('03', '01', '02', 'Cochabamba'),
('04', '01', '02', 'Colcabamba'),
('05', '01', '02', 'Huanchay'),
('06', '01', '02', 'Jangas'),
('07', '01', '02', 'La Libertad'),
('08', '01', '02', 'Olleros'),
('09', '01', '02', 'Pampas'),
('10', '01', '02', 'Pariacoto'),
('11', '01', '02', 'Pira'),
('12', '01', '02', 'Tarica'),
('01', '02', '02', 'Aija'),
('03', '02', '02', 'Coris'),
('05', '02', '02', 'Huacllan'),
('06', '02', '02', 'La Merced'),
('08', '02', '02', 'Succha'),
('01', '03', '02', 'Chiquian'),
('02', '03', '02', 'Abelardo Pardo Lezameta'),
('04', '03', '02', 'Aquia'),
('05', '03', '02', 'Cajacay'),
('10', '03', '02', 'Huayllacayan'),
('11', '03', '02', 'Huasta'),
('13', '03', '02', 'Mangas'),
('15', '03', '02', 'Pacllon'),
('17', '03', '02', 'San Miguel de Corpanqui'),
('20', '03', '02', 'Ticllos'),
('21', '03', '02', 'Antonio Raymondi'),
('22', '03', '02', 'Canis'),
('23', '03', '02', 'Colquioc'),
('24', '03', '02', 'La Primavera'),
('25', '03', '02', 'Huallanca'),
('01', '04', '02', 'Carhuaz'),
('02', '04', '02', 'Acopampa'),
('03', '04', '02', 'Amashca'),
('04', '04', '02', 'Anta'),
('05', '04', '02', 'Ataquero'),
('06', '04', '02', 'Marcara'),
('07', '04', '02', 'Pariahuanca'),
('08', '04', '02', 'San Miguel de Aco'),
('09', '04', '02', 'Shilla'),
('10', '04', '02', 'Tinco'),
('11', '04', '02', 'Yungar'),
('01', '05', '02', 'Casma'),
('02', '05', '02', 'Buena Vista Alta'),
('03', '05', '02', 'Comandante Noel'),
('05', '05', '02', 'Yautan'),
('01', '06', '02', 'Corongo'),
('02', '06', '02', 'Aco'),
('03', '06', '02', 'Bambas'),
('04', '06', '02', 'Cusca'),
('05', '06', '02', 'La Pampa'),
('06', '06', '02', 'Yanac'),
('07', '06', '02', 'Yupan'),
('01', '07', '02', 'Caraz'),
('02', '07', '02', 'Huallanca'),
('03', '07', '02', 'Huata'),
('04', '07', '02', 'Huaylas'),
('05', '07', '02', 'Mato'),
('06', '07', '02', 'Pamparomas'),
('07', '07', '02', 'Pueblo Libre'),
('08', '07', '02', 'Santa Cruz'),
('09', '07', '02', 'Yuracmarca'),
('10', '07', '02', 'Santo Toribio'),
('01', '08', '02', 'Huari'),
('02', '08', '02', 'Cajay'),
('03', '08', '02', 'Chavin de Huantar'),
('04', '08', '02', 'Huacachi'),
('05', '08', '02', 'Huachis'),
('06', '08', '02', 'Huacchis'),
('07', '08', '02', 'Huantar'),
('08', '08', '02', 'Masin'),
('09', '08', '02', 'Paucas'),
('10', '08', '02', 'Ponto'),
('11', '08', '02', 'Rahuapampa'),
('12', '08', '02', 'Rapayan'),
('13', '08', '02', 'San Marcos'),
('14', '08', '02', 'San Pedro de Chana'),
('15', '08', '02', 'Uco'),
('16', '08', '02', 'Anra'),
('01', '09', '02', 'Piscobamba'),
('02', '09', '02', 'Casca'),
('03', '09', '02', 'Lucma'),
('04', '09', '02', 'Fidel Olivas Escudero'),
('05', '09', '02', 'Llama'),
('06', '09', '02', 'Llumpa'),
('07', '09', '02', 'Musga'),
('08', '09', '02', 'Eleazar Guzman Barron'),
('01', '10', '02', 'Cabana'),
('02', '10', '02', 'Bolognesi'),
('03', '10', '02', 'Conchucos'),
('04', '10', '02', 'Huacaschuque'),
('05', '10', '02', 'Huandoval'),
('06', '10', '02', 'Lacabamba'),
('07', '10', '02', 'Llapo'),
('08', '10', '02', 'Pallasca'),
('09', '10', '02', 'Pampas'),
('10', '10', '02', 'Santa Rosa'),
('11', '10', '02', 'Tauca'),
('01', '11', '02', 'Pomabamba'),
('02', '11', '02', 'Huayllan'),
('03', '11', '02', 'Parobamba'),
('04', '11', '02', 'Quinuabamba'),
('01', '12', '02', 'Recuay'),
('02', '12', '02', 'Cotaparaco'),
('03', '12', '02', 'Huayllapampa'),
('04', '12', '02', 'Marca'),
('05', '12', '02', 'Pampas Chico'),
('06', '12', '02', 'Pararin'),
('07', '12', '02', 'Tapacocha'),
('08', '12', '02', 'Ticapampa'),
('09', '12', '02', 'Llacllin'),
('10', '12', '02', 'Catac'),
('01', '13', '02', 'Chimbote'),
('02', '13', '02', 'Caceres del Peru'),
('03', '13', '02', 'Macate'),
('04', '13', '02', 'Moro'),
('05', '13', '02', 'Nepeña'),
('06', '13', '02', 'Samanco'),
('07', '13', '02', 'Santa'),
('08', '13', '02', 'Coishco'),
('09', '13', '02', 'Nuevo Chimbote'),
('01', '14', '02', 'Sihuas'),
('02', '14', '02', 'Alfonso Ugarte'),
('03', '14', '02', 'Chingalpo'),
('04', '14', '02', 'Huayllabamba'),
('05', '14', '02', 'Quiches'),
('06', '14', '02', 'Sicsibamba'),
('07', '14', '02', 'Acobamba'),
('08', '14', '02', 'Cashapampa'),
('09', '14', '02', 'Ragash'),
('10', '14', '02', 'San Juan'),
('01', '15', '02', 'Yungay'),
('02', '15', '02', 'Cascapara'),
('03', '15', '02', 'Mancos'),
('04', '15', '02', 'Matacoto'),
('05', '15', '02', 'Quillo'),
('06', '15', '02', 'Ranrahirca'),
('07', '15', '02', 'Shupluy'),
('08', '15', '02', 'Yanama'),
('01', '16', '02', 'Llamellin'),
('02', '16', '02', 'Aczo'),
('03', '16', '02', 'Chaccho'),
('04', '16', '02', 'Chingas'),
('05', '16', '02', 'Mirgas'),
('06', '16', '02', 'San Juan de Rontoy'),
('01', '17', '02', 'San Luis'),
('02', '17', '02', 'Yauya'),
('03', '17', '02', 'San Nicolas'),
('01', '18', '02', 'Chacas'),
('02', '18', '02', 'Acochaca'),
('01', '19', '02', 'Huarmey'),
('02', '19', '02', 'Cochapeti'),
('03', '19', '02', 'Huayan'),
('04', '19', '02', 'Malvas'),
('05', '19', '02', 'Culebras'),
('01', '20', '02', 'Acas'),
('02', '20', '02', 'Cajamarquilla'),
('03', '20', '02', 'Carhuapampa'),
('04', '20', '02', 'Cochas'),
('05', '20', '02', 'Congas'),
('06', '20', '02', 'Llipa'),
('07', '20', '02', 'Ocros'),
('08', '20', '02', 'San Cristobal de Rajan'),
('09', '20', '02', 'San Pedro'),
('10', '20', '02', 'Santiago de Chilcas');
INSERT INTO `tb_distrito` (`id_dist`, `id_prov`, `id_dep`, `nombre`) VALUES
('01', '01', '03', 'Abancay'),
('02', '01', '03', 'Circa'),
('03', '01', '03', 'Curahuasi'),
('04', '01', '03', 'Chacoche'),
('05', '01', '03', 'Huanipaca'),
('06', '01', '03', 'Lambrama'),
('07', '01', '03', 'Pichirhua'),
('08', '01', '03', 'San Pedro de Cachora'),
('09', '01', '03', 'Tamburco'),
('01', '02', '03', 'Chalhuanca'),
('02', '02', '03', 'Capaya'),
('03', '02', '03', 'Caraybamba'),
('04', '02', '03', 'Colcabamba'),
('05', '02', '03', 'Cotaruse'),
('06', '02', '03', 'Chapimarca'),
('07', '02', '03', 'Huayllo'),
('08', '02', '03', 'Lucre'),
('09', '02', '03', 'Pocohuanca'),
('10', '02', '03', 'Sañayca'),
('11', '02', '03', 'Soraya'),
('12', '02', '03', 'Tapairihua'),
('13', '02', '03', 'Tintay'),
('14', '02', '03', 'Toraya'),
('15', '02', '03', 'Yanaca'),
('16', '02', '03', 'San Juan de Chacña'),
('17', '02', '03', 'Justo Apu Sahuaraura'),
('01', '03', '03', 'Andahuaylas'),
('02', '03', '03', 'Andarapa'),
('03', '03', '03', 'Chiara'),
('04', '03', '03', 'Huancarama'),
('05', '03', '03', 'Huancaray'),
('06', '03', '03', 'Kishuara'),
('07', '03', '03', 'Pacobamba'),
('08', '03', '03', 'Pampachiri'),
('09', '03', '03', 'San Antonio de Cachi'),
('10', '03', '03', 'San Jeronimo'),
('11', '03', '03', 'Talavera'),
('12', '03', '03', 'Turpo'),
('13', '03', '03', 'Pacucha'),
('14', '03', '03', 'Pomacocha'),
('15', '03', '03', 'Santa Maria de Chicmo'),
('16', '03', '03', 'Tumay Huaraca'),
('17', '03', '03', 'Huayana'),
('18', '03', '03', 'San Miguel de Chaccrampa'),
('19', '03', '03', 'Kaquiabamba'),
('01', '04', '03', 'Antabamba'),
('02', '04', '03', 'El Oro'),
('03', '04', '03', 'Huaquirca'),
('04', '04', '03', 'Juan Espinoza Medrano'),
('05', '04', '03', 'Oropesa'),
('06', '04', '03', 'Pachaconas'),
('07', '04', '03', 'Sabaino'),
('01', '05', '03', 'Tambobamba'),
('02', '05', '03', 'Coyllurqui'),
('03', '05', '03', 'Cotabambas'),
('04', '05', '03', 'Haquira'),
('05', '05', '03', 'Mara'),
('06', '05', '03', 'Challhuahuacho'),
('01', '06', '03', 'Chuquibambilla'),
('02', '06', '03', 'Curpahuasi'),
('03', '06', '03', 'Huayllati'),
('04', '06', '03', 'Mamara'),
('05', '06', '03', 'Gamarra'),
('06', '06', '03', 'Micaela Bastidas'),
('07', '06', '03', 'Progreso'),
('08', '06', '03', 'Pataypampa'),
('09', '06', '03', 'San Antonio'),
('10', '06', '03', 'Turpay'),
('11', '06', '03', 'Vilcabamba'),
('12', '06', '03', 'Virundo'),
('13', '06', '03', 'Santa Rosa'),
('14', '06', '03', 'Curasco'),
('01', '07', '03', 'Chincheros'),
('02', '07', '03', 'Ongoy'),
('03', '07', '03', 'Ocobamba'),
('04', '07', '03', 'Cocharcas'),
('05', '07', '03', 'Anco_Huallo'),
('06', '07', '03', 'Huaccana'),
('07', '07', '03', 'Uranmarca'),
('08', '07', '03', 'Ranracancha'),
('01', '01', '04', 'Arequipa'),
('02', '01', '04', 'Cayma'),
('03', '01', '04', 'Cerro Colorado'),
('04', '01', '04', 'Characato'),
('05', '01', '04', 'Chiguata'),
('06', '01', '04', 'La Joya'),
('07', '01', '04', 'Miraflores'),
('08', '01', '04', 'Mollebaya'),
('09', '01', '04', 'Paucarpata'),
('10', '01', '04', 'Pocsi'),
('11', '01', '04', 'Polobaya'),
('12', '01', '04', 'Quequeña'),
('13', '01', '04', 'Sabandia'),
('14', '01', '04', 'Sachaca'),
('15', '01', '04', 'San Juan de Siguas'),
('16', '01', '04', 'San Juan de Tarucani'),
('17', '01', '04', 'Santa Isabel de Siguas'),
('18', '01', '04', 'Santa Rita de Siguas'),
('19', '01', '04', 'Socabaya'),
('20', '01', '04', 'Tiabaya'),
('21', '01', '04', 'Uchumayo'),
('22', '01', '04', 'Vitor'),
('23', '01', '04', 'Yanahuara'),
('24', '01', '04', 'Yarabamba'),
('25', '01', '04', 'Yura'),
('26', '01', '04', 'Mariano Melgar'),
('27', '01', '04', 'Jacobo Hunter'),
('28', '01', '04', 'Alto Selva Alegre'),
('29', '01', '04', 'Jose Luis Bustamante y Rivero'),
('01', '02', '04', 'Chivay'),
('02', '02', '04', 'Achoma'),
('03', '02', '04', 'Cabanaconde'),
('04', '02', '04', 'Caylloma'),
('05', '02', '04', 'Callalli'),
('06', '02', '04', 'Coporaque'),
('07', '02', '04', 'Huambo'),
('08', '02', '04', 'Huanca'),
('09', '02', '04', 'Ichupampa'),
('10', '02', '04', 'Lari'),
('11', '02', '04', 'Lluta'),
('12', '02', '04', 'Maca'),
('13', '02', '04', 'Madrigal'),
('14', '02', '04', 'San Antonio de Chuca'),
('15', '02', '04', 'Sibayo'),
('16', '02', '04', 'Tapay'),
('17', '02', '04', 'Tisco'),
('18', '02', '04', 'Tuti'),
('19', '02', '04', 'Yanque'),
('20', '02', '04', 'Majes'),
('01', '03', '04', 'Camana'),
('02', '03', '04', 'Jose Maria Quimper'),
('03', '03', '04', 'Mariano Nicolas Valcarcel'),
('04', '03', '04', 'Mariscal Caceres'),
('05', '03', '04', 'Nicolas de Pierola'),
('06', '03', '04', 'Ocoña'),
('07', '03', '04', 'Quilca'),
('08', '03', '04', 'Samuel Pastor'),
('01', '04', '04', 'Caraveli'),
('02', '04', '04', 'Acari'),
('03', '04', '04', 'Atico'),
('04', '04', '04', 'Atiquipa'),
('05', '04', '04', 'Bella Union'),
('06', '04', '04', 'Cahuacho'),
('07', '04', '04', 'Chala'),
('08', '04', '04', 'Chaparra'),
('09', '04', '04', 'Huanuhuanu'),
('10', '04', '04', 'Jaqui'),
('11', '04', '04', 'Lomas'),
('12', '04', '04', 'Quicacha'),
('13', '04', '04', 'Yauca'),
('01', '05', '04', 'Aplao'),
('02', '05', '04', 'Andagua'),
('03', '05', '04', 'Ayo'),
('04', '05', '04', 'Chachas'),
('05', '05', '04', 'Chilcaymarca'),
('06', '05', '04', 'Choco'),
('07', '05', '04', 'Huancarqui'),
('08', '05', '04', 'Machaguay'),
('09', '05', '04', 'Orcopampa'),
('10', '05', '04', 'Pampacolca'),
('11', '05', '04', 'Tipan'),
('12', '05', '04', 'Uraca'),
('13', '05', '04', 'Uñon'),
('14', '05', '04', 'Viraco'),
('01', '06', '04', 'Chuquibamba'),
('02', '06', '04', 'Andaray'),
('03', '06', '04', 'Cayarani'),
('04', '06', '04', 'Chichas'),
('05', '06', '04', 'Iray'),
('06', '06', '04', 'Salamanca'),
('07', '06', '04', 'Yanaquihua'),
('08', '06', '04', 'Rio Grande'),
('01', '07', '04', 'Mollendo'),
('02', '07', '04', 'Cocachacra'),
('03', '07', '04', 'Dean Valdivia'),
('04', '07', '04', 'Islay'),
('05', '07', '04', 'Mejia'),
('06', '07', '04', 'Punta de Bombon'),
('01', '08', '04', 'Cotahuasi'),
('02', '08', '04', 'Alca'),
('03', '08', '04', 'Charcana'),
('04', '08', '04', 'Huaynacotas'),
('05', '08', '04', 'Pampamarca'),
('06', '08', '04', 'Puyca'),
('07', '08', '04', 'Quechualla'),
('08', '08', '04', 'Sayla'),
('09', '08', '04', 'Tauria'),
('10', '08', '04', 'Tomepampa'),
('11', '08', '04', 'Toro'),
('01', '01', '05', 'Ayacucho'),
('02', '01', '05', 'Acos Vinchos'),
('03', '01', '05', 'Carmen Alto'),
('04', '01', '05', 'Chiara'),
('05', '01', '05', 'Quinua'),
('06', '01', '05', 'San Jose de Ticllas'),
('07', '01', '05', 'San Juan Bautista'),
('08', '01', '05', 'Santiago de Pischa'),
('09', '01', '05', 'Vinchos'),
('10', '01', '05', 'Tambillo'),
('11', '01', '05', 'Acocro'),
('12', '01', '05', 'Socos'),
('13', '01', '05', 'Ocros'),
('14', '01', '05', 'Pacaycasa'),
('15', '01', '05', 'Jesus Nazareno'),
('01', '02', '05', 'Cangallo'),
('04', '02', '05', 'Chuschi'),
('06', '02', '05', 'Los Morochucos'),
('07', '02', '05', 'Paras'),
('08', '02', '05', 'Totos'),
('11', '02', '05', 'Maria Parado de Bellido'),
('01', '03', '05', 'Huanta'),
('02', '03', '05', 'Ayahuanco'),
('03', '03', '05', 'Huamanguilla'),
('04', '03', '05', 'Iguain'),
('05', '03', '05', 'Luricocha'),
('07', '03', '05', 'Santillana'),
('08', '03', '05', 'Sivia'),
('09', '03', '05', 'Llochegua'),
('01', '04', '05', 'San Miguel'),
('02', '04', '05', 'Anco'),
('03', '04', '05', 'Ayna'),
('04', '04', '05', 'Chilcas'),
('05', '04', '05', 'Chungui'),
('06', '04', '05', 'Tambo'),
('07', '04', '05', 'Luis Carranza'),
('08', '04', '05', 'Santa Rosa'),
('09', '04', '05', 'Samugari'),
('01', '05', '05', 'Puquio'),
('02', '05', '05', 'Aucara'),
('03', '05', '05', 'Cabana'),
('04', '05', '05', 'Carmen Salcedo'),
('06', '05', '05', 'Chaviña'),
('08', '05', '05', 'Chipao'),
('10', '05', '05', 'Huac-Huas'),
('11', '05', '05', 'Laramate'),
('12', '05', '05', 'Leoncio Prado'),
('13', '05', '05', 'Lucanas'),
('14', '05', '05', 'Llauta'),
('16', '05', '05', 'Ocaña'),
('17', '05', '05', 'Otoca'),
('20', '05', '05', 'Sancos'),
('21', '05', '05', 'San Juan'),
('22', '05', '05', 'San Pedro'),
('24', '05', '05', 'Santa Ana de Huaycahuacho'),
('25', '05', '05', 'Santa Lucia'),
('29', '05', '05', 'Saisa'),
('31', '05', '05', 'San Pedro de Palco'),
('32', '05', '05', 'San Cristobal'),
('01', '06', '05', 'Coracora'),
('04', '06', '05', 'Coronel Castañeda');
INSERT INTO `tb_distrito` (`id_dist`, `id_prov`, `id_dep`, `nombre`) VALUES
('05', '06', '05', 'Chumpi'),
('08', '06', '05', 'Pacapausa'),
('11', '06', '05', 'Pullo'),
('12', '06', '05', 'Puyusca'),
('15', '06', '05', 'San Francisco de Ravacayco'),
('16', '06', '05', 'Upahuacho'),
('01', '07', '05', 'Huancapi'),
('02', '07', '05', 'Alcamenca'),
('03', '07', '05', 'Apongo'),
('04', '07', '05', 'Canaria'),
('06', '07', '05', 'Cayara'),
('07', '07', '05', 'Colca'),
('08', '07', '05', 'Huaya'),
('09', '07', '05', 'Huamanquiquia'),
('10', '07', '05', 'Huancaraylla'),
('13', '07', '05', 'Sarhua'),
('14', '07', '05', 'Vilcanchos'),
('15', '07', '05', 'Asquipata'),
('01', '08', '05', 'Sancos'),
('02', '08', '05', 'Sacsamarca'),
('03', '08', '05', 'Santiago de Lucanamarca'),
('04', '08', '05', 'Carapo'),
('01', '09', '05', 'Vilcas Huaman'),
('02', '09', '05', 'Vischongo'),
('03', '09', '05', 'Accomarca'),
('04', '09', '05', 'Carhuanca'),
('05', '09', '05', 'Concepcion'),
('06', '09', '05', 'Huambalpa'),
('07', '09', '05', 'Saurama'),
('08', '09', '05', 'Independencia'),
('01', '10', '05', 'Pausa'),
('02', '10', '05', 'Colta'),
('03', '10', '05', 'Corculla'),
('04', '10', '05', 'Lampa'),
('05', '10', '05', 'Marcabamba'),
('06', '10', '05', 'Oyolo'),
('07', '10', '05', 'Pararca'),
('08', '10', '05', 'San Javier de Alpabamba'),
('09', '10', '05', 'San Jose de Ushua'),
('10', '10', '05', 'Sara Sara'),
('01', '11', '05', 'Querobamba'),
('02', '11', '05', 'Belen'),
('03', '11', '05', 'Chalcos'),
('04', '11', '05', 'San Salvador de Quije'),
('05', '11', '05', 'Paico'),
('06', '11', '05', 'Santiago de Paucaray'),
('07', '11', '05', 'San Pedro de Larcay'),
('08', '11', '05', 'Soras'),
('09', '11', '05', 'Huacaña'),
('10', '11', '05', 'Chilcayoc'),
('11', '11', '05', 'Morcolla'),
('01', '01', '06', 'Cajamarca'),
('02', '01', '06', 'Asuncion'),
('03', '01', '06', 'Cospan'),
('04', '01', '06', 'Chetilla'),
('05', '01', '06', 'Encañada'),
('06', '01', '06', 'Jesus'),
('07', '01', '06', 'Los Baños del Inca'),
('08', '01', '06', 'Llacanora'),
('09', '01', '06', 'Magdalena'),
('10', '01', '06', 'Matara'),
('11', '01', '06', 'Namora'),
('12', '01', '06', 'San Juan'),
('01', '02', '06', 'Cajabamba'),
('02', '02', '06', 'Cachachi'),
('03', '02', '06', 'Condebamba'),
('05', '02', '06', 'Sitacocha'),
('01', '03', '06', 'Celendin'),
('02', '03', '06', 'Cortegana'),
('03', '03', '06', 'Chumuch'),
('04', '03', '06', 'Huasmin'),
('05', '03', '06', 'Jorge Chavez'),
('06', '03', '06', 'Jose Galvez'),
('07', '03', '06', 'Miguel Iglesias'),
('08', '03', '06', 'Oxamarca'),
('09', '03', '06', 'Sorochuco'),
('10', '03', '06', 'Sucre'),
('11', '03', '06', 'Utco'),
('12', '03', '06', 'La Libertad de Pallan'),
('01', '04', '06', 'Contumaza'),
('03', '04', '06', 'Chilete'),
('04', '04', '06', 'Guzmango'),
('05', '04', '06', 'San Benito'),
('06', '04', '06', 'Cupisnique'),
('07', '04', '06', 'Tantarica'),
('08', '04', '06', 'Yonan'),
('09', '04', '06', 'Santa Cruz de Toled'),
('01', '05', '06', 'Cutervo'),
('02', '05', '06', 'Callayuc'),
('03', '05', '06', 'Cujillo'),
('04', '05', '06', 'Choros'),
('05', '05', '06', 'La Ramada'),
('06', '05', '06', 'Pimpingos'),
('07', '05', '06', 'Querocotillo'),
('08', '05', '06', 'San Andres de Cutervo'),
('09', '05', '06', 'San Juan de Cutervo'),
('10', '05', '06', 'San Luis de Lucma'),
('11', '05', '06', 'Santa Cruz'),
('12', '05', '06', 'Santo Domingo de La Capilla'),
('13', '05', '06', 'Santo Tomas'),
('14', '05', '06', 'Socota'),
('15', '05', '06', 'Toribio Casanova'),
('01', '06', '06', 'Chota'),
('02', '06', '06', 'Anguia'),
('03', '06', '06', 'Cochabamba'),
('04', '06', '06', 'Conchan'),
('05', '06', '06', 'Chadin'),
('06', '06', '06', 'Chiguirip'),
('07', '06', '06', 'Chimban'),
('08', '06', '06', 'Huambos'),
('09', '06', '06', 'Lajas'),
('10', '06', '06', 'Llama'),
('11', '06', '06', 'Miracosta'),
('12', '06', '06', 'Paccha'),
('13', '06', '06', 'Pion'),
('14', '06', '06', 'Querocoto'),
('15', '06', '06', 'Tacabamba'),
('16', '06', '06', 'Tocmoche'),
('17', '06', '06', 'San Juan de Licupis'),
('18', '06', '06', 'Choropampa'),
('19', '06', '06', 'Chalamarca'),
('01', '07', '06', 'Bambamarca'),
('02', '07', '06', 'Chugur'),
('03', '07', '06', 'Hualgayoc'),
('01', '08', '06', 'Jaen'),
('02', '08', '06', 'Bellavista'),
('03', '08', '06', 'Colasay'),
('04', '08', '06', 'Chontali'),
('05', '08', '06', 'Pomahuaca'),
('06', '08', '06', 'Pucara'),
('07', '08', '06', 'Sallique'),
('08', '08', '06', 'San Felipe'),
('09', '08', '06', 'San Jose del Alto'),
('10', '08', '06', 'Santa Rosa'),
('11', '08', '06', 'Las Pirias'),
('12', '08', '06', 'Huabal'),
('01', '09', '06', 'Santa Cruz'),
('02', '09', '06', 'Catache'),
('03', '09', '06', 'Chancaybaños'),
('04', '09', '06', 'La Esperanza'),
('05', '09', '06', 'Ninabamba'),
('06', '09', '06', 'Pulan'),
('07', '09', '06', 'Sexi'),
('08', '09', '06', 'Uticyacu'),
('09', '09', '06', 'Yauyucan'),
('10', '09', '06', 'Andabamba'),
('11', '09', '06', 'Saucepampa'),
('01', '10', '06', 'San Miguel'),
('02', '10', '06', 'Calquis'),
('03', '10', '06', 'La Florida'),
('04', '10', '06', 'Llapa'),
('05', '10', '06', 'Nanchoc'),
('06', '10', '06', 'Niepos'),
('07', '10', '06', 'San Gregorio'),
('08', '10', '06', 'San Silvestre de Cochan'),
('09', '10', '06', 'El Prado'),
('10', '10', '06', 'Union Agua Blanca'),
('11', '10', '06', 'Tongod'),
('12', '10', '06', 'Catilluc'),
('13', '10', '06', 'Bolivar'),
('01', '11', '06', 'San Ignacio'),
('02', '11', '06', 'Chirinos'),
('03', '11', '06', 'Huarango'),
('04', '11', '06', 'Namballe'),
('05', '11', '06', 'La Coipa'),
('06', '11', '06', 'San Jose de Lourdes'),
('07', '11', '06', 'Tabaconas'),
('01', '12', '06', 'Pedro Galvez'),
('02', '12', '06', 'Ichocan'),
('03', '12', '06', 'Gregorio Pita'),
('04', '12', '06', 'Jose Manuel Quiroz'),
('05', '12', '06', 'Eduardo Villanueva'),
('06', '12', '06', 'Jose Sabogal'),
('07', '12', '06', 'Chancay'),
('01', '13', '06', 'San Pablo'),
('02', '13', '06', 'San Bernardino'),
('03', '13', '06', 'San Luis'),
('04', '13', '06', 'Tumbaden'),
('01', '01', '07', 'Cusco'),
('02', '01', '07', 'Ccorca'),
('03', '01', '07', 'Poroy'),
('04', '01', '07', 'San Jeronimo'),
('05', '01', '07', 'San Sebastian'),
('06', '01', '07', 'Santiago'),
('07', '01', '07', 'Saylla'),
('08', '01', '07', 'Wanchaq'),
('01', '02', '07', 'Acomayo'),
('02', '02', '07', 'Acopia'),
('03', '02', '07', 'Acos'),
('04', '02', '07', 'Pomacanchi'),
('05', '02', '07', 'Rondocan'),
('06', '02', '07', 'Sangarara'),
('07', '02', '07', 'Mosoc Llacta'),
('01', '03', '07', 'Anta'),
('02', '03', '07', 'Chinchaypujio'),
('03', '03', '07', 'Huarocondo'),
('04', '03', '07', 'Limatambo'),
('05', '03', '07', 'Mollepata'),
('06', '03', '07', 'Pucyura'),
('07', '03', '07', 'Zurite'),
('08', '03', '07', 'Cachimayo'),
('09', '03', '07', 'Ancahuasi'),
('01', '04', '07', 'Calca'),
('02', '04', '07', 'Coya'),
('03', '04', '07', 'Lamay'),
('04', '04', '07', 'Lares'),
('05', '04', '07', 'Pisac'),
('06', '04', '07', 'San Salvador'),
('07', '04', '07', 'Taray'),
('08', '04', '07', 'Yanatile'),
('01', '05', '07', 'Yanaoca'),
('02', '05', '07', 'Checca'),
('03', '05', '07', 'Kunturkanki'),
('04', '05', '07', 'Langui'),
('05', '05', '07', 'Layo'),
('06', '05', '07', 'Pampamarca'),
('07', '05', '07', 'Quehue'),
('08', '05', '07', 'Tupac Amaru'),
('01', '06', '07', 'Sicuani'),
('02', '06', '07', 'Combapata'),
('03', '06', '07', 'Checacupe'),
('04', '06', '07', 'Marangani'),
('05', '06', '07', 'Pitumarca'),
('06', '06', '07', 'San Pablo'),
('07', '06', '07', 'San Pedro'),
('08', '06', '07', 'Tinta'),
('01', '07', '07', 'Santo Tomas'),
('02', '07', '07', 'Capacmarca'),
('03', '07', '07', 'Colquemarca'),
('04', '07', '07', 'Chamaca'),
('05', '07', '07', 'Livitaca'),
('06', '07', '07', 'Llusco'),
('07', '07', '07', 'Quiñota'),
('08', '07', '07', 'Velille'),
('01', '08', '07', 'Espinar'),
('02', '08', '07', 'Condoroma'),
('03', '08', '07', 'Coporaque'),
('04', '08', '07', 'Ocoruro'),
('05', '08', '07', 'Pallpata'),
('06', '08', '07', 'Pichigua'),
('07', '08', '07', 'Suyckutambo'),
('08', '08', '07', 'Alto Pichigua'),
('01', '09', '07', 'Santa Ana'),
('02', '09', '07', 'Echarate'),
('03', '09', '07', 'Huayopata'),
('04', '09', '07', 'Maranura'),
('05', '09', '07', 'Ocobamba'),
('06', '09', '07', 'Santa Teresa'),
('07', '09', '07', 'Vilcabamba'),
('08', '09', '07', 'Quellouno');
INSERT INTO `tb_distrito` (`id_dist`, `id_prov`, `id_dep`, `nombre`) VALUES
('09', '09', '07', 'Kimbiri'),
('10', '09', '07', 'Pichari'),
('01', '10', '07', 'Paruro'),
('02', '10', '07', 'Accha'),
('03', '10', '07', 'Ccapi'),
('04', '10', '07', 'Colcha'),
('05', '10', '07', 'Huanoquite'),
('06', '10', '07', 'Omacha'),
('07', '10', '07', 'Yaurisque'),
('08', '10', '07', 'Paccaritambo'),
('09', '10', '07', 'Pillpinto'),
('01', '11', '07', 'Paucartambo'),
('02', '11', '07', 'Caicay'),
('03', '11', '07', 'Colquepata'),
('04', '11', '07', 'Challabamba'),
('05', '11', '07', 'Kosñipata'),
('06', '11', '07', 'Huancarani'),
('01', '12', '07', 'Urcos'),
('02', '12', '07', 'Andahuaylillas'),
('03', '12', '07', 'Camanti'),
('04', '12', '07', 'Ccarhuayo'),
('05', '12', '07', 'Ccatca'),
('06', '12', '07', 'Cusipata'),
('07', '12', '07', 'Huaro'),
('08', '12', '07', 'Lucre'),
('09', '12', '07', 'Marcapata'),
('10', '12', '07', 'Ocongate'),
('11', '12', '07', 'Oropesa'),
('12', '12', '07', 'Quiquijana'),
('01', '13', '07', 'Urubamba'),
('02', '13', '07', 'Chinchero'),
('03', '13', '07', 'Huayllabamba'),
('04', '13', '07', 'Machupicchu'),
('05', '13', '07', 'Maras'),
('06', '13', '07', 'Ollantaytambo'),
('07', '13', '07', 'Yucay'),
('01', '01', '08', 'Huancavelica'),
('02', '01', '08', 'Acobambilla'),
('03', '01', '08', 'Acoria'),
('04', '01', '08', 'Conayca'),
('05', '01', '08', 'Cuenca'),
('06', '01', '08', 'Huachocolpa'),
('08', '01', '08', 'Huayllahuara'),
('09', '01', '08', 'Izcuchaca'),
('10', '01', '08', 'Laria'),
('11', '01', '08', 'Manta'),
('12', '01', '08', 'Mariscal Caceres'),
('13', '01', '08', 'Moya'),
('14', '01', '08', 'Nuevo Occoro'),
('15', '01', '08', 'Palca'),
('16', '01', '08', 'Pilchaca'),
('17', '01', '08', 'Vilca'),
('18', '01', '08', 'Yauli'),
('19', '01', '08', 'Ascension'),
('20', '01', '08', 'Huando'),
('01', '02', '08', 'Acobamba'),
('02', '02', '08', 'Anta'),
('03', '02', '08', 'Andabamba'),
('04', '02', '08', 'Caja'),
('05', '02', '08', 'Marcas'),
('06', '02', '08', 'Paucara'),
('07', '02', '08', 'Pomacocha'),
('08', '02', '08', 'Rosario'),
('01', '03', '08', 'Lircay'),
('02', '03', '08', 'Anchonga'),
('03', '03', '08', 'Callanmarca'),
('04', '03', '08', 'Congalla'),
('05', '03', '08', 'Chincho'),
('06', '03', '08', 'Huayllay Grande'),
('07', '03', '08', 'Huanca-Huanca'),
('08', '03', '08', 'Julcamarca'),
('09', '03', '08', 'San Antonio de Antaparco'),
('10', '03', '08', 'Santo Tomas de Pata'),
('11', '03', '08', 'Secclla'),
('12', '03', '08', 'Ccochaccasa'),
('01', '04', '08', 'Castrovirreyna'),
('02', '04', '08', 'Arma'),
('03', '04', '08', 'Aurahua'),
('05', '04', '08', 'Capillas'),
('06', '04', '08', 'Cocas'),
('08', '04', '08', 'Chupamarca'),
('09', '04', '08', 'Huachos'),
('10', '04', '08', 'Huamatambo'),
('14', '04', '08', 'Mollepampa'),
('22', '04', '08', 'San Juan'),
('27', '04', '08', 'Tantara'),
('28', '04', '08', 'Ticrapo'),
('29', '04', '08', 'Santa Ana'),
('01', '05', '08', 'Pampas'),
('02', '05', '08', 'Acostambo'),
('03', '05', '08', 'Acraquia'),
('04', '05', '08', 'Ahuaycha'),
('06', '05', '08', 'Colcabamba'),
('09', '05', '08', 'Daniel Hernandez'),
('11', '05', '08', 'Huachocolpa'),
('12', '05', '08', 'Huaribamba'),
('15', '05', '08', 'Ñahuimpuquio'),
('17', '05', '08', 'Pazos'),
('18', '05', '08', 'Quishuar'),
('19', '05', '08', 'Salcabamba'),
('20', '05', '08', 'San Marcos de Rocchac'),
('23', '05', '08', 'Surcubamba'),
('25', '05', '08', 'Tintay Puncu'),
('26', '05', '08', 'Salcahuasi'),
('01', '06', '08', 'Ayavi'),
('02', '06', '08', 'Cordova'),
('03', '06', '08', 'Huayacundo Arma'),
('04', '06', '08', 'Huaytara'),
('05', '06', '08', 'Laramarca'),
('06', '06', '08', 'Ocoyo'),
('07', '06', '08', 'Pilpichaca'),
('08', '06', '08', 'Querco'),
('09', '06', '08', 'Quito-Arma'),
('10', '06', '08', 'San Antonio de Cusicancha'),
('11', '06', '08', 'San Francisco de Sangayaico'),
('12', '06', '08', 'San Isidro'),
('13', '06', '08', 'Santiago de Chocorvos'),
('14', '06', '08', 'Santiago de Quirahuara'),
('15', '06', '08', 'Santo Domingo de Capillas'),
('16', '06', '08', 'Tambo'),
('01', '07', '08', 'Churcampa'),
('02', '07', '08', 'Anco'),
('03', '07', '08', 'Chinchihuasi'),
('04', '07', '08', 'El Carmen'),
('05', '07', '08', 'La Merced'),
('06', '07', '08', 'Locroja'),
('07', '07', '08', 'Paucarbamba'),
('08', '07', '08', 'San Miguel de Mayocc'),
('09', '07', '08', 'San Pedro de Coris'),
('10', '07', '08', 'Pachamarca'),
('11', '07', '08', 'Cosme'),
('01', '01', '09', 'Huanuco'),
('02', '01', '09', 'Chinchao'),
('03', '01', '09', 'Churubamba'),
('04', '01', '09', 'Margos'),
('05', '01', '09', 'Quisqui'),
('06', '01', '09', 'San Francisco de Cayran'),
('07', '01', '09', 'San Pedro de Chaulan'),
('08', '01', '09', 'Santa Maria del Valle'),
('09', '01', '09', 'Yarumayo'),
('10', '01', '09', 'Amarilis'),
('11', '01', '09', 'Pillco Marca'),
('12', '01', '09', 'Yacus'),
('01', '02', '09', 'Ambo'),
('02', '02', '09', 'Cayna'),
('03', '02', '09', 'Colpas'),
('04', '02', '09', 'Conchamarca'),
('05', '02', '09', 'Huacar'),
('06', '02', '09', 'San Francisco'),
('07', '02', '09', 'San Rafael'),
('08', '02', '09', 'Tomay Kichwa'),
('01', '03', '09', 'La Union'),
('07', '03', '09', 'Chuquis'),
('12', '03', '09', 'Marias'),
('14', '03', '09', 'Pachas'),
('16', '03', '09', 'Quivilla'),
('17', '03', '09', 'Ripan'),
('21', '03', '09', 'Shunqui'),
('22', '03', '09', 'Sillapata'),
('23', '03', '09', 'Yanas'),
('01', '04', '09', 'Llata'),
('02', '04', '09', 'Arancay'),
('03', '04', '09', 'Chavin de Pariarca'),
('04', '04', '09', 'Jacas Grande'),
('05', '04', '09', 'Jircan'),
('06', '04', '09', 'Miraflores'),
('07', '04', '09', 'Monzon'),
('08', '04', '09', 'Punchao'),
('09', '04', '09', 'Puños'),
('10', '04', '09', 'Singa'),
('11', '04', '09', 'Tantamayo'),
('01', '05', '09', 'Huacrachuco'),
('02', '05', '09', 'Cholon'),
('05', '05', '09', 'San Buenaventura'),
('01', '06', '09', 'Rupa-Rupa'),
('02', '06', '09', 'Daniel Alomias Robles'),
('03', '06', '09', 'Hermilio Valdizan'),
('04', '06', '09', 'Luyando'),
('05', '06', '09', 'Mariano Damaso Beraun'),
('06', '06', '09', 'Jose Crespo y Castillo'),
('01', '07', '09', 'Panao'),
('02', '07', '09', 'Chaglla'),
('04', '07', '09', 'Molino'),
('06', '07', '09', 'Umari'),
('01', '08', '09', 'Honoria'),
('02', '08', '09', 'Puerto Inca'),
('03', '08', '09', 'Codo del Pozuzo'),
('04', '08', '09', 'Tournavista'),
('05', '08', '09', 'Yuyapichis'),
('01', '09', '09', 'Huacaybamba'),
('02', '09', '09', 'Pinra'),
('03', '09', '09', 'Canchabamba'),
('04', '09', '09', 'Cochabamba'),
('01', '10', '09', 'Jesus'),
('02', '10', '09', 'Baños'),
('03', '10', '09', 'San Francisco de Asis'),
('04', '10', '09', 'Queropalca'),
('05', '10', '09', 'San Miguel de Cauri'),
('06', '10', '09', 'Rondos'),
('07', '10', '09', 'Jivia'),
('01', '11', '09', 'Chavinillo'),
('02', '11', '09', 'Aparicio Pomares'),
('03', '11', '09', 'Cahuac'),
('04', '11', '09', 'Chacabamba'),
('05', '11', '09', 'Jacas Chico'),
('06', '11', '09', 'Obas'),
('07', '11', '09', 'Pampamarca'),
('08', '11', '09', 'Choras'),
('01', '01', '10', 'Ica'),
('02', '01', '10', 'La Tinguiña'),
('03', '01', '10', 'Los Aquijes'),
('04', '01', '10', 'Parcona'),
('05', '01', '10', 'Pueblo Nuevo'),
('06', '01', '10', 'Salas'),
('07', '01', '10', 'San Jose de los Molinos'),
('08', '01', '10', 'San Juan Bautista'),
('09', '01', '10', 'Santiago'),
('10', '01', '10', 'Subtanjalla'),
('11', '01', '10', 'Yauca del Rosario'),
('12', '01', '10', 'Tate'),
('13', '01', '10', 'Pachacutec'),
('14', '01', '10', 'Ocucaje'),
('01', '02', '10', 'Chincha Alta'),
('02', '02', '10', 'Chavin'),
('03', '02', '10', 'Chincha Baja'),
('04', '02', '10', 'El Carmen'),
('05', '02', '10', 'Grocio Prado'),
('06', '02', '10', 'San Pedro de Huacarpana'),
('07', '02', '10', 'Sunampe'),
('08', '02', '10', 'Tambo de Mora'),
('09', '02', '10', 'Alto Laran'),
('10', '02', '10', 'Pueblo Nuevo'),
('11', '02', '10', 'San Juan de Yanac'),
('01', '03', '10', 'Nazca'),
('02', '03', '10', 'Changuillo'),
('03', '03', '10', 'El Ingenio'),
('04', '03', '10', 'Marcona'),
('05', '03', '10', 'Vista Alegre'),
('01', '04', '10', 'Pisco'),
('02', '04', '10', 'Huancano'),
('03', '04', '10', 'Humay'),
('04', '04', '10', 'Independencia'),
('05', '04', '10', 'Paracas'),
('06', '04', '10', 'San Andres'),
('07', '04', '10', 'San Clemente'),
('08', '04', '10', 'Tupac Amaru Inca'),
('01', '05', '10', 'Palpa'),
('02', '05', '10', 'Llipata'),
('03', '05', '10', 'Rio Grande'),
('04', '05', '10', 'Santa Cruz');
INSERT INTO `tb_distrito` (`id_dist`, `id_prov`, `id_dep`, `nombre`) VALUES
('05', '05', '10', 'Tibillo'),
('01', '01', '11', 'Huancayo'),
('03', '01', '11', 'Carhuacallanga'),
('04', '01', '11', 'Colca'),
('05', '01', '11', 'Cullhuas'),
('06', '01', '11', 'Chacapampa'),
('07', '01', '11', 'Chicche'),
('08', '01', '11', 'Chilca'),
('09', '01', '11', 'Chongos Alto'),
('12', '01', '11', 'Chupuro'),
('13', '01', '11', 'El Tambo'),
('14', '01', '11', 'Huacrapuquio'),
('16', '01', '11', 'Hualhuas'),
('18', '01', '11', 'Huancan'),
('19', '01', '11', 'Huasicancha'),
('20', '01', '11', 'Huayucachi'),
('21', '01', '11', 'Ingenio'),
('22', '01', '11', 'Pariahuanca'),
('23', '01', '11', 'Pilcomayo'),
('24', '01', '11', 'Pucara'),
('25', '01', '11', 'Quichuay'),
('26', '01', '11', 'Quilcas'),
('27', '01', '11', 'San Agustin'),
('28', '01', '11', 'San Jeronimo de Tunan'),
('31', '01', '11', 'Santo Domingo de Acobamba'),
('32', '01', '11', 'Saño'),
('33', '01', '11', 'Sapallanga'),
('34', '01', '11', 'Sicaya'),
('36', '01', '11', 'Viques'),
('01', '02', '11', 'Concepcion'),
('02', '02', '11', 'Aco'),
('03', '02', '11', 'Andamarca'),
('04', '02', '11', 'Comas'),
('05', '02', '11', 'Cochas'),
('06', '02', '11', 'Chambara'),
('07', '02', '11', 'Heroinas Toledo'),
('08', '02', '11', 'Manzanares'),
('09', '02', '11', 'Mariscal Castilla'),
('10', '02', '11', 'Matahuasi'),
('11', '02', '11', 'Mito'),
('12', '02', '11', 'Nueve de Julio'),
('13', '02', '11', 'Orcotuna'),
('14', '02', '11', 'Santa Rosa de Ocopa'),
('15', '02', '11', 'San Jose de Quero'),
('01', '03', '11', 'Jauja'),
('02', '03', '11', 'Acolla'),
('03', '03', '11', 'Apata'),
('04', '03', '11', 'Ataura'),
('05', '03', '11', 'Canchayllo'),
('06', '03', '11', 'El Mantaro'),
('07', '03', '11', 'Huamali'),
('08', '03', '11', 'Huaripampa'),
('09', '03', '11', 'Huertas'),
('10', '03', '11', 'Janjaillo'),
('11', '03', '11', 'Julcan'),
('12', '03', '11', 'Leonor Ordoñez'),
('13', '03', '11', 'Llocllapampa'),
('14', '03', '11', 'Marco'),
('15', '03', '11', 'Masma'),
('16', '03', '11', 'Molinos'),
('17', '03', '11', 'Monobamba'),
('18', '03', '11', 'Muqui'),
('19', '03', '11', 'Muquiyauyo'),
('20', '03', '11', 'Paca'),
('21', '03', '11', 'Paccha'),
('22', '03', '11', 'Pancan'),
('23', '03', '11', 'Parco'),
('24', '03', '11', 'Pomacancha'),
('25', '03', '11', 'Ricran'),
('26', '03', '11', 'San Lorenzo'),
('27', '03', '11', 'San Pedro de Chunan'),
('28', '03', '11', 'Sincos'),
('29', '03', '11', 'Tunan Marca'),
('30', '03', '11', 'Yauli'),
('31', '03', '11', 'Curicaca'),
('32', '03', '11', 'Masma Chicche'),
('33', '03', '11', 'Sausa'),
('34', '03', '11', 'Yauyos'),
('01', '04', '11', 'Junin'),
('02', '04', '11', 'Carhuamayo'),
('03', '04', '11', 'Ondores'),
('04', '04', '11', 'Ulcumayo'),
('01', '05', '11', 'Tarma'),
('02', '05', '11', 'Acobamba'),
('03', '05', '11', 'Huaricolca'),
('04', '05', '11', 'Huasahuasi'),
('05', '05', '11', 'La Union'),
('06', '05', '11', 'Palca'),
('07', '05', '11', 'Palcamayo'),
('08', '05', '11', 'San Pedro de Cajas'),
('09', '05', '11', 'Tapo'),
('01', '06', '11', 'La Oroya'),
('02', '06', '11', 'Chacapalpa'),
('03', '06', '11', 'Huay-Huay'),
('04', '06', '11', 'Marcapomacocha'),
('05', '06', '11', 'Morococha'),
('06', '06', '11', 'Paccha'),
('07', '06', '11', 'Santa Barbara de Carhuacayan'),
('08', '06', '11', 'Suitucancha'),
('09', '06', '11', 'Yauli'),
('10', '06', '11', 'Santa Rosa de Sacco'),
('01', '07', '11', 'Satipo'),
('02', '07', '11', 'Coviriali'),
('03', '07', '11', 'Llaylla'),
('04', '07', '11', 'Mazamari'),
('05', '07', '11', 'Pampa Hermosa'),
('06', '07', '11', 'Pangoa'),
('07', '07', '11', 'Rio Negro'),
('08', '07', '11', 'Rio Tambo'),
('01', '08', '11', 'Chanchamayo'),
('02', '08', '11', 'San Ramon'),
('03', '08', '11', 'Vitoc'),
('04', '08', '11', 'San Luis de Shuaro'),
('05', '08', '11', 'Pichanaqui'),
('06', '08', '11', 'Perene'),
('01', '09', '11', 'Chupaca'),
('02', '09', '11', 'Ahuac'),
('03', '09', '11', 'Chongos Bajo'),
('04', '09', '11', 'Huachac'),
('05', '09', '11', 'Huamancaca Chico'),
('06', '09', '11', 'San Juan de Yscos'),
('07', '09', '11', 'San Juan de Jarpa'),
('08', '09', '11', 'Tres de Diciembre'),
('09', '09', '11', 'Yanacancha'),
('01', '01', '12', 'Trujillo'),
('02', '01', '12', 'Huanchaco'),
('03', '01', '12', 'Laredo'),
('04', '01', '12', 'Moche'),
('05', '01', '12', 'Salaverry'),
('06', '01', '12', 'Simbal'),
('07', '01', '12', 'Victor Larco Herrera'),
('09', '01', '12', 'Poroto'),
('10', '01', '12', 'El Porvenir'),
('11', '01', '12', 'La Esperanza'),
('12', '01', '12', 'Florencia de Mora'),
('01', '02', '12', 'Bolivar'),
('02', '02', '12', 'Bambamarca'),
('03', '02', '12', 'Condormarca'),
('04', '02', '12', 'Longotea'),
('05', '02', '12', 'Ucuncha'),
('06', '02', '12', 'Uchumarca'),
('01', '03', '12', 'Huamachuco'),
('02', '03', '12', 'Cochorco'),
('03', '03', '12', 'Curgos'),
('04', '03', '12', 'Chugay'),
('05', '03', '12', 'Marcabal'),
('06', '03', '12', 'Sanagoran'),
('07', '03', '12', 'Sarin'),
('08', '03', '12', 'Sartimbamba'),
('01', '04', '12', 'Otuzco'),
('02', '04', '12', 'Agallpampa'),
('03', '04', '12', 'Charat'),
('04', '04', '12', 'Huaranchal'),
('05', '04', '12', 'La Cuesta'),
('08', '04', '12', 'Paranday'),
('09', '04', '12', 'Salpo'),
('10', '04', '12', 'Sinsicap'),
('11', '04', '12', 'Usquil'),
('13', '04', '12', 'Mache'),
('01', '05', '12', 'San Pedro de Lloc'),
('03', '05', '12', 'Guadalupe'),
('04', '05', '12', 'Jequetepeque'),
('06', '05', '12', 'Pacasmayo'),
('08', '05', '12', 'San Jose'),
('01', '06', '12', 'Tayabamba'),
('02', '06', '12', 'Buldibuyo'),
('03', '06', '12', 'Chillia'),
('04', '06', '12', 'Huaylillas'),
('05', '06', '12', 'Huancaspata'),
('06', '06', '12', 'Huayo'),
('07', '06', '12', 'Ongon'),
('08', '06', '12', 'Parcoy'),
('09', '06', '12', 'Pataz'),
('10', '06', '12', 'Pias'),
('11', '06', '12', 'Taurija'),
('12', '06', '12', 'Urpay'),
('13', '06', '12', 'Santiago de Challas'),
('01', '07', '12', 'Santiago de Chuco'),
('02', '07', '12', 'Cachicadan'),
('03', '07', '12', 'Mollebamba'),
('04', '07', '12', 'Mollepata'),
('05', '07', '12', 'Quiruvilca'),
('06', '07', '12', 'Santa Cruz de Chuca'),
('07', '07', '12', 'Sitabamba'),
('08', '07', '12', 'Angasmarca'),
('01', '08', '12', 'Ascope'),
('02', '08', '12', 'Chicama'),
('03', '08', '12', 'Chocope'),
('04', '08', '12', 'Santiago de Cao'),
('05', '08', '12', 'Magdalena de Cao'),
('06', '08', '12', 'Paijan'),
('07', '08', '12', 'Razuri'),
('08', '08', '12', 'Casa Grande'),
('01', '09', '12', 'Chepen'),
('02', '09', '12', 'Pacanga'),
('03', '09', '12', 'Pueblo Nuevo'),
('01', '10', '12', 'Julcan'),
('02', '10', '12', 'Carabamba'),
('03', '10', '12', 'Calamarca'),
('04', '10', '12', 'Huaso'),
('01', '11', '12', 'Cascas'),
('02', '11', '12', 'Lucma'),
('03', '11', '12', 'Marmot'),
('04', '11', '12', 'Sayapullo'),
('01', '12', '12', 'Viru'),
('02', '12', '12', 'Chao'),
('03', '12', '12', 'Guadalupito'),
('01', '01', '13', 'Chiclayo'),
('02', '01', '13', 'Chongoyape'),
('03', '01', '13', 'Eten'),
('04', '01', '13', 'Eten Puerto'),
('05', '01', '13', 'Lagunas'),
('06', '01', '13', 'Monsefu'),
('07', '01', '13', 'Nueva Arica'),
('08', '01', '13', 'Oyotun'),
('09', '01', '13', 'Picsi'),
('10', '01', '13', 'Pimentel'),
('11', '01', '13', 'Reque'),
('12', '01', '13', 'Jose Leonardo Ortiz'),
('13', '01', '13', 'Santa Rosa'),
('14', '01', '13', 'Saña'),
('15', '01', '13', 'La Victoria'),
('16', '01', '13', 'Cayalti'),
('17', '01', '13', 'Patapo'),
('18', '01', '13', 'Pomalca'),
('19', '01', '13', 'Pucala'),
('20', '01', '13', 'Tuman'),
('01', '02', '13', 'Ferreñafe'),
('02', '02', '13', 'Incahuasi'),
('03', '02', '13', 'Cañaris'),
('04', '02', '13', 'Pitipo'),
('05', '02', '13', 'Pueblo Nuevo'),
('06', '02', '13', 'Manuel Antonio Mesones Muro'),
('01', '03', '13', 'Lambayeque'),
('02', '03', '13', 'Chochope'),
('03', '03', '13', 'Illimo'),
('04', '03', '13', 'Jayanca'),
('05', '03', '13', 'Mochumi'),
('06', '03', '13', 'Morrope'),
('07', '03', '13', 'Motupe'),
('08', '03', '13', 'Olmos'),
('09', '03', '13', 'Pacora'),
('10', '03', '13', 'Salas'),
('11', '03', '13', 'San Jose'),
('12', '03', '13', 'Tucume'),
('01', '01', '14', 'Lima'),
('02', '01', '14', 'Ancon'),
('03', '01', '14', 'Ate'),
('04', '01', '14', 'Breña'),
('05', '01', '14', 'Carabayllo');
INSERT INTO `tb_distrito` (`id_dist`, `id_prov`, `id_dep`, `nombre`) VALUES
('06', '01', '14', 'Comas'),
('07', '01', '14', 'Chaclacayo'),
('08', '01', '14', 'Chorrillos'),
('09', '01', '14', 'La Victoria'),
('10', '01', '14', 'La Molina'),
('11', '01', '14', 'Lince'),
('12', '01', '14', 'Lurigancho'),
('13', '01', '14', 'Lurin'),
('14', '01', '14', 'Magdalena del Mar'),
('15', '01', '14', 'Miraflores'),
('16', '01', '14', 'Pachacamac'),
('17', '01', '14', 'Pueblo Libre'),
('18', '01', '14', 'Pucusana'),
('19', '01', '14', 'Puente Piedra'),
('20', '01', '14', 'Punta Hermosa'),
('21', '01', '14', 'Punta Negra'),
('22', '01', '14', 'Rimac'),
('23', '01', '14', 'San Bartolo'),
('24', '01', '14', 'San Isidro'),
('25', '01', '14', 'Barranco'),
('26', '01', '14', 'San Martin de Porres'),
('27', '01', '14', 'San Miguel'),
('28', '01', '14', 'Santa Maria del Mar'),
('29', '01', '14', 'Santa Rosa'),
('30', '01', '14', 'Santiago de Surco'),
('31', '01', '14', 'Surquillo'),
('32', '01', '14', 'Villa Maria del Triunfo'),
('33', '01', '14', 'Jesus Maria'),
('34', '01', '14', 'Independencia'),
('35', '01', '14', 'El Agustino'),
('36', '01', '14', 'San Juan de Miraflores'),
('37', '01', '14', 'San Juan de Lurigancho'),
('38', '01', '14', 'San Luis'),
('39', '01', '14', 'Cieneguilla'),
('40', '01', '14', 'San Borja'),
('41', '01', '14', 'Villa El Salvador'),
('42', '01', '14', 'Los Olivos'),
('43', '01', '14', 'Santa Anita'),
('01', '02', '14', 'Cajatambo'),
('05', '02', '14', 'Copa'),
('06', '02', '14', 'Gorgor'),
('07', '02', '14', 'Huancapon'),
('08', '02', '14', 'Manas'),
('01', '03', '14', 'Canta'),
('02', '03', '14', 'Arahuay'),
('03', '03', '14', 'Huamantanga'),
('04', '03', '14', 'Huaros'),
('05', '03', '14', 'Lachaqui'),
('06', '03', '14', 'San Buenaventura'),
('07', '03', '14', 'Santa Rosa de Quives'),
('01', '04', '14', 'San Vicente de Cañete'),
('02', '04', '14', 'Calango'),
('03', '04', '14', 'Cerro Azul'),
('04', '04', '14', 'Coayllo'),
('05', '04', '14', 'Chilca'),
('06', '04', '14', 'Imperial'),
('07', '04', '14', 'Lunahuana'),
('08', '04', '14', 'Mala'),
('09', '04', '14', 'Nuevo Imperial'),
('10', '04', '14', 'Pacaran'),
('11', '04', '14', 'Quilmana'),
('12', '04', '14', 'San Antonio'),
('13', '04', '14', 'San Luis'),
('14', '04', '14', 'Santa Cruz de Flores'),
('15', '04', '14', 'Zuñiga'),
('16', '04', '14', 'Asia'),
('01', '05', '14', 'Huacho'),
('02', '05', '14', 'Ambar'),
('04', '05', '14', 'Caleta de Carquin'),
('05', '05', '14', 'Checras'),
('06', '05', '14', 'Hualmay'),
('07', '05', '14', 'Huaura'),
('08', '05', '14', 'Leoncio Prado'),
('09', '05', '14', 'Paccho'),
('11', '05', '14', 'Santa Leonor'),
('12', '05', '14', 'Santa Maria'),
('13', '05', '14', 'Sayan'),
('16', '05', '14', 'Vegueta'),
('01', '06', '14', 'Matucana'),
('02', '06', '14', 'Antioquia'),
('03', '06', '14', 'Callahuanca'),
('04', '06', '14', 'Carampoma'),
('05', '06', '14', 'San Pedro de Casta'),
('06', '06', '14', 'Cuenca'),
('07', '06', '14', 'Chicla'),
('08', '06', '14', 'Huanza'),
('09', '06', '14', 'Huarochiri'),
('10', '06', '14', 'Lahuaytambo'),
('11', '06', '14', 'Langa'),
('12', '06', '14', 'Mariatana'),
('13', '06', '14', 'Ricardo Palma'),
('14', '06', '14', 'San Andres de Tupicocha'),
('15', '06', '14', 'San Antonio'),
('16', '06', '14', 'San Bartolome'),
('17', '06', '14', 'San Damian'),
('18', '06', '14', 'Sangallaya'),
('19', '06', '14', 'San Juan de Tantaranche'),
('20', '06', '14', 'San Lorenzo de Quinti'),
('21', '06', '14', 'San Mateo'),
('22', '06', '14', 'San Mateo de Otao'),
('23', '06', '14', 'San Pedro de Huancayre'),
('24', '06', '14', 'Santa Cruz de Cocachacra'),
('25', '06', '14', 'Santa Eulalia'),
('26', '06', '14', 'Santiago de Anchucaya'),
('27', '06', '14', 'Santiago de Tuna'),
('28', '06', '14', 'Santo Domingo de los Olleros'),
('29', '06', '14', 'Surco'),
('30', '06', '14', 'Huachupampa'),
('31', '06', '14', 'Laraos'),
('32', '06', '14', 'San Juan de Iris'),
('01', '07', '14', 'Yauyos'),
('02', '07', '14', 'Alis'),
('03', '07', '14', 'Ayauca'),
('04', '07', '14', 'Ayaviri'),
('05', '07', '14', 'Azangaro'),
('06', '07', '14', 'Cacra'),
('07', '07', '14', 'Carania'),
('08', '07', '14', 'Cochas'),
('09', '07', '14', 'Colonia'),
('10', '07', '14', 'Chocos'),
('11', '07', '14', 'Huampara'),
('12', '07', '14', 'Huancaya'),
('13', '07', '14', 'Huangascar'),
('14', '07', '14', 'Huantan'),
('15', '07', '14', 'Huañec'),
('16', '07', '14', 'Laraos'),
('17', '07', '14', 'Lincha'),
('18', '07', '14', 'Miraflores'),
('19', '07', '14', 'Omas'),
('20', '07', '14', 'Quinches'),
('21', '07', '14', 'Quinocay'),
('22', '07', '14', 'San Joaquin'),
('23', '07', '14', 'San Pedro de Pilas'),
('24', '07', '14', 'Tanta'),
('25', '07', '14', 'Tauripampa'),
('26', '07', '14', 'Tupe'),
('27', '07', '14', 'Tomas'),
('28', '07', '14', 'Viñac'),
('29', '07', '14', 'Vitis'),
('30', '07', '14', 'Hongos'),
('31', '07', '14', 'Madean'),
('32', '07', '14', 'Putinza'),
('33', '07', '14', 'Catahuasi'),
('01', '08', '14', 'Huaral'),
('02', '08', '14', 'Atavillos Alto'),
('03', '08', '14', 'Atavillos Bajo'),
('04', '08', '14', 'Aucallama'),
('05', '08', '14', 'Chancay'),
('06', '08', '14', 'Ihuari'),
('07', '08', '14', 'Lampian'),
('08', '08', '14', 'Pacaraos'),
('09', '08', '14', 'San Miguel de Acos'),
('10', '08', '14', 'Veintisiete de Noviembre'),
('11', '08', '14', 'Santa Cruz de Andamarca'),
('12', '08', '14', 'Sumbilca'),
('01', '09', '14', 'Barranca'),
('02', '09', '14', 'Paramonga'),
('03', '09', '14', 'Pativilca'),
('04', '09', '14', 'Supe'),
('05', '09', '14', 'Supe Puerto'),
('01', '10', '14', 'Oyon'),
('02', '10', '14', 'Navan'),
('03', '10', '14', 'Caujul'),
('04', '10', '14', 'Andajes'),
('05', '10', '14', 'Pachangara'),
('06', '10', '14', 'Cochamarca'),
('01', '01', '15', 'Iquitos'),
('02', '01', '15', 'Alto Nanay'),
('03', '01', '15', 'Fernando Lores'),
('04', '01', '15', 'Las Amazonas'),
('05', '01', '15', 'Mazan'),
('06', '01', '15', 'Napo'),
('07', '01', '15', 'Putumayo'),
('08', '01', '15', 'Torres Causana'),
('10', '01', '15', 'Indiana'),
('11', '01', '15', 'Punchana'),
('12', '01', '15', 'Belen'),
('13', '01', '15', 'San Juan Bautista'),
('14', '01', '15', 'Teniente Manuel Clavero'),
('01', '02', '15', 'Yurimaguas'),
('02', '02', '15', 'Balsapuerto'),
('05', '02', '15', 'Jeberos'),
('06', '02', '15', 'Lagunas'),
('10', '02', '15', 'Santa Cruz'),
('11', '02', '15', 'Teniente Cesar Lopez Rojas'),
('01', '03', '15', 'Nauta'),
('02', '03', '15', 'Parinari'),
('03', '03', '15', 'Tigre'),
('04', '03', '15', 'Urarinas'),
('05', '03', '15', 'Trompeteros'),
('01', '04', '15', 'Requena'),
('02', '04', '15', 'Alto Tapiche'),
('03', '04', '15', 'Capelo'),
('04', '04', '15', 'Emilio San Martin'),
('05', '04', '15', 'Maquia'),
('06', '04', '15', 'Puinahua'),
('07', '04', '15', 'Saquena'),
('08', '04', '15', 'Soplin'),
('09', '04', '15', 'Tapiche'),
('10', '04', '15', 'Jenaro Herrera'),
('11', '04', '15', 'Yaquerana'),
('01', '05', '15', 'Contamana'),
('02', '05', '15', 'Vargas Guerra'),
('03', '05', '15', 'Padre Marquez'),
('04', '05', '15', 'Pampa Hermosa'),
('05', '05', '15', 'Sarayacu'),
('06', '05', '15', 'Inahuaya'),
('01', '06', '15', 'Ramon Castilla'),
('02', '06', '15', 'Pebas'),
('03', '06', '15', 'Yavari'),
('04', '06', '15', 'San Pablo'),
('01', '07', '15', 'Barranca'),
('02', '07', '15', 'Andoas'),
('03', '07', '15', 'Cahuapanas'),
('04', '07', '15', 'Manseriche'),
('05', '07', '15', 'Morona'),
('06', '07', '15', 'Pastaza'),
('01', '01', '16', 'Tambopata'),
('02', '01', '16', 'Inambari'),
('03', '01', '16', 'Las Piedras'),
('04', '01', '16', 'Laberinto'),
('01', '02', '16', 'Manu'),
('02', '02', '16', 'Fitzcarrald'),
('03', '02', '16', 'Madre de Dios'),
('04', '02', '16', 'Huepetuhe'),
('01', '03', '16', 'Iñapari'),
('02', '03', '16', 'Iberia'),
('03', '03', '16', 'Tahuamanu'),
('01', '01', '17', 'Moquegua'),
('02', '01', '17', 'Carumas'),
('03', '01', '17', 'Cuchumbaya'),
('04', '01', '17', 'San Cristobal'),
('05', '01', '17', 'Torata'),
('06', '01', '17', 'Samegua'),
('01', '02', '17', 'Omate'),
('02', '02', '17', 'Coalaque'),
('03', '02', '17', 'Chojata'),
('04', '02', '17', 'Ichuña'),
('05', '02', '17', 'La Capilla'),
('06', '02', '17', 'Lloque'),
('07', '02', '17', 'Matalaque'),
('08', '02', '17', 'Puquina'),
('09', '02', '17', 'Quinistaquillas'),
('10', '02', '17', 'Ubinas'),
('11', '02', '17', 'Yunga'),
('01', '03', '17', 'Ilo'),
('02', '03', '17', 'El Algarrobal'),
('03', '03', '17', 'Pacocha'),
('01', '01', '18', 'Chaupimarca'),
('03', '01', '18', 'Huachon');
INSERT INTO `tb_distrito` (`id_dist`, `id_prov`, `id_dep`, `nombre`) VALUES
('04', '01', '18', 'Huariaca'),
('05', '01', '18', 'Huayllay'),
('06', '01', '18', 'Ninacaca'),
('07', '01', '18', 'Pallanchacra'),
('08', '01', '18', 'Paucartambo'),
('09', '01', '18', 'San Francisco de Asis de Yarusyacan'),
('10', '01', '18', 'Simon Bolivar'),
('11', '01', '18', 'Ticlacayan'),
('12', '01', '18', 'Tinyahuarco'),
('13', '01', '18', 'Vicco'),
('14', '01', '18', 'Yanacancha'),
('01', '02', '18', 'Yanahuanca'),
('02', '02', '18', 'Chacayan'),
('03', '02', '18', 'Goyllarisquizga'),
('04', '02', '18', 'Paucar'),
('05', '02', '18', 'San Pedro de Pillao'),
('06', '02', '18', 'Santa Ana de Tusi'),
('07', '02', '18', 'Tapuc'),
('08', '02', '18', 'Vilcabamba'),
('01', '03', '18', 'Oxapampa'),
('02', '03', '18', 'Chontabamba'),
('03', '03', '18', 'Huancabamba'),
('04', '03', '18', 'Puerto Bermudez'),
('05', '03', '18', 'Villa Rica'),
('06', '03', '18', 'Pozuzo'),
('07', '03', '18', 'Palcazu'),
('08', '03', '18', 'Constitución'),
('01', '01', '19', 'Piura'),
('03', '01', '19', 'Castilla'),
('04', '01', '19', 'Catacaos'),
('05', '01', '19', 'La Arena'),
('06', '01', '19', 'La Union'),
('07', '01', '19', 'Las Lomas'),
('09', '01', '19', 'Tambo Grande'),
('13', '01', '19', 'Cura Mori'),
('14', '01', '19', 'El Tallan'),
('01', '02', '19', 'Ayabaca'),
('02', '02', '19', 'Frias'),
('03', '02', '19', 'Lagunas'),
('04', '02', '19', 'Montero'),
('05', '02', '19', 'Pacaipampa'),
('06', '02', '19', 'Sapillica'),
('07', '02', '19', 'Sicchez'),
('08', '02', '19', 'Suyo'),
('09', '02', '19', 'Jilili'),
('10', '02', '19', 'Paimas'),
('01', '03', '19', 'Huancabamba'),
('02', '03', '19', 'Canchaque'),
('03', '03', '19', 'Huarmaca'),
('04', '03', '19', 'Sondor'),
('05', '03', '19', 'Sondorillo'),
('06', '03', '19', 'El Carmen de La Frontera'),
('07', '03', '19', 'San Miguel de El Faique'),
('08', '03', '19', 'Lalaquiz'),
('01', '04', '19', 'Chulucanas'),
('02', '04', '19', 'Buenos Aires'),
('03', '04', '19', 'Chalaco'),
('04', '04', '19', 'Morropon'),
('05', '04', '19', 'Salitral'),
('06', '04', '19', 'Santa Catalina de Mossa'),
('07', '04', '19', 'Santo Domingo'),
('08', '04', '19', 'La Matanza'),
('09', '04', '19', 'Yamango'),
('10', '04', '19', 'San Juan de Bigote'),
('01', '05', '19', 'Paita'),
('02', '05', '19', 'Amotape'),
('03', '05', '19', 'Arenal'),
('04', '05', '19', 'La Huaca'),
('05', '05', '19', 'Colan'),
('06', '05', '19', 'Tamarindo'),
('07', '05', '19', 'Vichayal'),
('01', '06', '19', 'Sullana'),
('02', '06', '19', 'Bellavista'),
('03', '06', '19', 'Lancones'),
('04', '06', '19', 'Marcavelica'),
('05', '06', '19', 'Miguel Checa'),
('06', '06', '19', 'Querecotillo'),
('07', '06', '19', 'Salitral'),
('08', '06', '19', 'Ignacio Escudero'),
('01', '07', '19', 'Pariñas'),
('02', '07', '19', 'El Alto'),
('03', '07', '19', 'La Brea'),
('04', '07', '19', 'Lobitos'),
('05', '07', '19', 'Mancora'),
('06', '07', '19', 'Los Organos'),
('01', '08', '19', 'Sechura'),
('02', '08', '19', 'Vice'),
('03', '08', '19', 'Bernal'),
('04', '08', '19', 'Bellavista de La Union'),
('05', '08', '19', 'Cristo Nos Valga'),
('06', '08', '19', 'Rinconada Llicuar'),
('01', '01', '20', 'Puno'),
('02', '01', '20', 'Acora'),
('03', '01', '20', 'Atuncolla'),
('04', '01', '20', 'Capachica'),
('05', '01', '20', 'Coata'),
('06', '01', '20', 'Chucuito'),
('07', '01', '20', 'Huata'),
('08', '01', '20', 'Mañazo'),
('09', '01', '20', 'Paucarcolla'),
('10', '01', '20', 'Pichacani'),
('11', '01', '20', 'San Antonio'),
('12', '01', '20', 'Tiquillaca'),
('13', '01', '20', 'Vilque'),
('14', '01', '20', 'Plateria'),
('15', '01', '20', 'Amantani'),
('01', '02', '20', 'Azangaro'),
('02', '02', '20', 'Achaya'),
('03', '02', '20', 'Arapa'),
('04', '02', '20', 'Asillo'),
('05', '02', '20', 'Caminaca'),
('06', '02', '20', 'Chupa'),
('07', '02', '20', 'Jose Domingo Choquehuanca'),
('08', '02', '20', 'Muñani'),
('10', '02', '20', 'Potoni'),
('12', '02', '20', 'Saman'),
('13', '02', '20', 'San Anton'),
('14', '02', '20', 'San Jose'),
('15', '02', '20', 'San Juan de Salinas'),
('16', '02', '20', 'Santiago de Pupuja'),
('17', '02', '20', 'Tirapata'),
('01', '03', '20', 'Macusani'),
('02', '03', '20', 'Ajoyani'),
('03', '03', '20', 'Ayapata'),
('04', '03', '20', 'Coasa'),
('05', '03', '20', 'Corani'),
('06', '03', '20', 'Crucero'),
('07', '03', '20', 'Ituata'),
('08', '03', '20', 'Ollachea'),
('09', '03', '20', 'San Gaban'),
('10', '03', '20', 'Usicayos'),
('01', '04', '20', 'Juli'),
('02', '04', '20', 'Desaguadero'),
('03', '04', '20', 'Huacullani'),
('06', '04', '20', 'Pisacoma'),
('07', '04', '20', 'Pomata'),
('10', '04', '20', 'Zepita'),
('12', '04', '20', 'Kelluyo'),
('01', '05', '20', 'Huancane'),
('02', '05', '20', 'Cojata'),
('04', '05', '20', 'Inchupalla'),
('06', '05', '20', 'Pusi'),
('07', '05', '20', 'Rosaspata'),
('08', '05', '20', 'Taraco'),
('09', '05', '20', 'Vilque Chico'),
('11', '05', '20', 'Huatasani'),
('01', '06', '20', 'Lampa'),
('02', '06', '20', 'Cabanilla'),
('03', '06', '20', 'Calapuja'),
('04', '06', '20', 'Nicasio'),
('05', '06', '20', 'Ocuviri'),
('06', '06', '20', 'Palca'),
('07', '06', '20', 'Paratia'),
('08', '06', '20', 'Pucara'),
('09', '06', '20', 'Santa Lucia'),
('10', '06', '20', 'Vilavila'),
('01', '07', '20', 'Ayaviri'),
('02', '07', '20', 'Antauta'),
('03', '07', '20', 'Cupi'),
('04', '07', '20', 'Llalli'),
('05', '07', '20', 'Macari'),
('06', '07', '20', 'Nuñoa'),
('07', '07', '20', 'Orurillo'),
('08', '07', '20', 'Santa Rosa'),
('09', '07', '20', 'Umachiri'),
('01', '08', '20', 'Sandia'),
('03', '08', '20', 'Cuyocuyo'),
('04', '08', '20', 'Limbani'),
('05', '08', '20', 'Phara'),
('06', '08', '20', 'Patambuco'),
('07', '08', '20', 'Quiaca'),
('08', '08', '20', 'San Juan del Oro'),
('10', '08', '20', 'Yanahuaya'),
('11', '08', '20', 'Alto Inambari'),
('12', '08', '20', 'San Pedro de Putina Punco'),
('01', '09', '20', 'Juliaca'),
('02', '09', '20', 'Cabana'),
('03', '09', '20', 'Cabanillas'),
('04', '09', '20', 'Caracoto'),
('01', '10', '20', 'Yunguyo'),
('02', '10', '20', 'Unicachi'),
('03', '10', '20', 'Anapia'),
('04', '10', '20', 'Copani'),
('05', '10', '20', 'Cuturapi'),
('06', '10', '20', 'Ollaraya'),
('07', '10', '20', 'Tinicachi'),
('01', '11', '20', 'Putina'),
('02', '11', '20', 'Pedro Vilca Apaza'),
('03', '11', '20', 'Quilcapuncu'),
('04', '11', '20', 'Ananea'),
('05', '11', '20', 'Sina'),
('01', '12', '20', 'Ilave'),
('02', '12', '20', 'Pilcuyo'),
('03', '12', '20', 'Santa Rosa'),
('04', '12', '20', 'Capazo'),
('05', '12', '20', 'Conduriri'),
('01', '13', '20', 'Moho'),
('02', '13', '20', 'Conima'),
('03', '13', '20', 'Tilali'),
('04', '13', '20', 'Huayrapata'),
('01', '01', '21', 'Moyobamba'),
('02', '01', '21', 'Calzada'),
('03', '01', '21', 'Habana'),
('04', '01', '21', 'Jepelacio'),
('05', '01', '21', 'Soritor'),
('06', '01', '21', 'Yantalo'),
('01', '02', '21', 'Saposoa'),
('02', '02', '21', 'Piscoyacu'),
('03', '02', '21', 'Sacanche'),
('04', '02', '21', 'Tingo de Saposoa'),
('05', '02', '21', 'Alto Saposoa'),
('06', '02', '21', 'El Eslabon'),
('01', '03', '21', 'Lamas'),
('03', '03', '21', 'Barranquita'),
('04', '03', '21', 'Caynarachi'),
('05', '03', '21', 'Cuñumbuqui'),
('06', '03', '21', 'Pinto Recodo'),
('07', '03', '21', 'Rumisapa'),
('11', '03', '21', 'Shanao'),
('13', '03', '21', 'Tabalosos'),
('14', '03', '21', 'Zapatero'),
('15', '03', '21', 'Alonso de Alvarado'),
('16', '03', '21', 'San Roque de Cumbaza'),
('01', '04', '21', 'Juanjui'),
('02', '04', '21', 'Campanilla'),
('03', '04', '21', 'Huicungo'),
('04', '04', '21', 'Pachiza'),
('05', '04', '21', 'Pajarillo'),
('01', '05', '21', 'Rioja'),
('02', '05', '21', 'Posic'),
('03', '05', '21', 'Yorongos'),
('04', '05', '21', 'Yuracyacu'),
('05', '05', '21', 'Nueva Cajamarca'),
('06', '05', '21', 'Elias Soplin Vargas'),
('07', '05', '21', 'San Fernando'),
('08', '05', '21', 'Pardo Miguel'),
('09', '05', '21', 'Awajun'),
('01', '06', '21', 'Tarapoto'),
('02', '06', '21', 'Alberto Leveau'),
('04', '06', '21', 'Cacatachi'),
('06', '06', '21', 'Chazuta'),
('07', '06', '21', 'Chipurana'),
('08', '06', '21', 'El Porvenir'),
('09', '06', '21', 'Huimbayoc'),
('10', '06', '21', 'Juan Guerra'),
('11', '06', '21', 'Morales'),
('12', '06', '21', 'Papaplaya'),
('16', '06', '21', 'San Antonio'),
('19', '06', '21', 'Sauce'),
('20', '06', '21', 'Shapaja');
INSERT INTO `tb_distrito` (`id_dist`, `id_prov`, `id_dep`, `nombre`) VALUES
('21', '06', '21', 'La Banda de Shilcayo'),
('01', '07', '21', 'Bellavista'),
('02', '07', '21', 'San Rafael'),
('03', '07', '21', 'San Pablo'),
('04', '07', '21', 'Alto Biavo'),
('05', '07', '21', 'Huallaga'),
('06', '07', '21', 'Bajo Biavo'),
('01', '08', '21', 'Tocache'),
('02', '08', '21', 'Nuevo Progreso'),
('03', '08', '21', 'Polvora'),
('04', '08', '21', 'Shunte'),
('05', '08', '21', 'Uchiza'),
('01', '09', '21', 'Picota'),
('02', '09', '21', 'Buenos Aires'),
('03', '09', '21', 'Caspisapa'),
('04', '09', '21', 'Pilluana'),
('05', '09', '21', 'Pucacaca'),
('06', '09', '21', 'San Cristobal'),
('07', '09', '21', 'San Hilarion'),
('08', '09', '21', 'Tingo de Ponasa'),
('09', '09', '21', 'Tres Unidos'),
('10', '09', '21', 'Shamboyacu'),
('01', '10', '21', 'San Jose de Sisa'),
('02', '10', '21', 'Agua Blanca'),
('03', '10', '21', 'Shatoja'),
('04', '10', '21', 'San Martin'),
('05', '10', '21', 'Santa Rosa'),
('01', '01', '22', 'Tacna'),
('02', '01', '22', 'Calana'),
('04', '01', '22', 'Inclan'),
('07', '01', '22', 'Pachia'),
('08', '01', '22', 'Palca'),
('09', '01', '22', 'Pocollay'),
('10', '01', '22', 'Sama'),
('11', '01', '22', 'Alto de La Alianza'),
('12', '01', '22', 'Ciudad Nueva'),
('13', '01', '22', 'Coronel Gregorio Albarracin Lanchipa'),
('01', '02', '22', 'Tarata'),
('05', '02', '22', 'Heroes Albarracin'),
('06', '02', '22', 'Estique'),
('07', '02', '22', 'Estique-Pampa'),
('10', '02', '22', 'Sitajara'),
('11', '02', '22', 'Susapaya'),
('12', '02', '22', 'Tarucachi'),
('13', '02', '22', 'Ticaco'),
('01', '03', '22', 'Locumba'),
('02', '03', '22', 'Ite'),
('03', '03', '22', 'Ilabaya'),
('01', '04', '22', 'Candarave'),
('02', '04', '22', 'Cairani'),
('03', '04', '22', 'Curibaya'),
('04', '04', '22', 'Huanuara'),
('05', '04', '22', 'Quilahuani'),
('06', '04', '22', 'Camilaca'),
('01', '01', '23', 'Tumbes'),
('02', '01', '23', 'Corrales'),
('03', '01', '23', 'La Cruz'),
('04', '01', '23', 'Pampas de Hospital'),
('05', '01', '23', 'San Jacinto'),
('06', '01', '23', 'San Juan de La Virgen'),
('01', '02', '23', 'Zorritos'),
('02', '02', '23', 'Casitas'),
('03', '02', '23', 'Canoas de Punta Sal'),
('01', '03', '23', 'Zarumilla'),
('02', '03', '23', 'Matapalo'),
('03', '03', '23', 'Papayal'),
('04', '03', '23', 'Aguas Verdes'),
('01', '01', '24', 'Callao'),
('02', '01', '24', 'Bellavista'),
('03', '01', '24', 'La Punta'),
('04', '01', '24', 'Carmen de La Legua'),
('05', '01', '24', 'La Perla'),
('06', '01', '24', 'Ventanilla'),
('01', '01', '25', 'Calleria'),
('02', '01', '25', 'Yarinacocha'),
('03', '01', '25', 'Masisea'),
('04', '01', '25', 'Campoverde'),
('05', '01', '25', 'Iparia'),
('06', '01', '25', 'Nueva Requena'),
('07', '01', '25', 'Manantay'),
('01', '02', '25', 'Padre Abad'),
('02', '02', '25', 'Irazola'),
('03', '02', '25', 'Curimana'),
('01', '03', '25', 'Raymondi'),
('02', '03', '25', 'Tahuania'),
('03', '03', '25', 'Yurua'),
('04', '03', '25', 'Sepahua'),
('01', '04', '25', 'Purus');

INSERT INTO `tb_estados` (`id_estado`, `nombre`, `descripcion`, `color`, `fecha_registro`) VALUES
(1, 'ACTIVO', 'Registro activo', 'success', '2026-04-12 03:42:16'),
(2, 'INACTIVO', 'Registro inactivo', 'secondary', '2026-04-12 03:42:16'),
(3, 'ELIMINADO', 'Registro eliminado lógico', 'danger', '2026-04-12 03:42:16'),
(4, 'PENDIENTE', 'Pendiente de aprobación', 'warning', '2026-04-12 03:42:16'),
(5, 'ANULADO', 'Proceso anulado', 'dark', '2026-04-12 03:42:16');

INSERT INTO `tb_marcas` (`id_marca`, `nombre`) VALUES
(1, 'Toyota'),
(2, 'Hyundai'),
(3, 'Kia'),
(4, 'Nissan');

INSERT INTO `tb_modelos` (`id_modelo`, `id_marca`, `nombre`) VALUES
(1, 1, 'Corolla'),
(2, 1, 'Hilux'),
(3, 2, 'Elantra'),
(4, 3, 'Rio');

INSERT INTO `tb_modulos` (`id_modulo`, `nombre`, `icono`, `url`, `id_modulo_padre`, `id_modulo_hijo`, `orden`, `id_estado`) VALUES
(1, 'Dashboard', 'bi-speedometer2', '', NULL, NULL, 1, 1),
(2, 'Usuarios', 'bi-people', '', NULL, NULL, 2, 1),
(3, 'Clientes', 'bi-person-badge', '', NULL, NULL, 3, 1),
(4, 'Automóviles', 'bi-car-front', '', NULL, NULL, 4, 1),
(5, 'Diagnóstico', 'bi-tools', '', NULL, NULL, 5, 1),
(6, 'Cotización', 'bi-cash-stack', '', NULL, NULL, 6, 1),
(7, 'Pagos', 'bi-credit-card', '', NULL, NULL, 7, 1),
(8, 'Gestión de Usuarios', NULL, '', 2, NULL, 1, 1),
(9, 'Gestionar Roles', NULL, '', 2, NULL, 2, 1),
(10, 'Permisos', NULL, 'administratorPermissions()', 2, NULL, 3, 1),
(11, 'Nuevo Usuario', NULL, 'newUser()', 2, 8, 1, 1),
(12, 'Editar Usuario', NULL, 'listUserEdit()', 2, 8, 2, 1),
(13, 'Baja Usuario', NULL, 'listUserDelete()', 2, 8, 3, 1),
(14, 'Lista de Usuarios', NULL, 'listUser()', 2, 8, 4, 1),
(15, 'Administrar Roles', NULL, 'administratorRols()', 2, 9, 1, 1),
(16, 'Asignar Roles', NULL, 'listUserRols()', 2, 9, 2, 1);

INSERT INTO `tb_permisos` (`id_permiso`, `id_acceso`, `id_modulo`, `puede_ver`, `puede_crear`, `puede_editar`, `puede_eliminar`) VALUES
(1, 1, 1, 1, 1, 1, 1),
(2, 1, 2, 1, 1, 1, 1),
(3, 1, 3, 1, 1, 1, 1),
(4, 1, 4, 1, 1, 1, 1),
(5, 1, 5, 1, 1, 1, 1),
(6, 1, 6, 1, 1, 1, 1),
(7, 1, 7, 1, 1, 1, 1),
(8, 1, 8, 1, 1, 1, 1),
(9, 1, 9, 1, 1, 1, 1),
(10, 1, 10, 1, 1, 1, 1),
(11, 1, 11, 1, 1, 1, 1),
(12, 1, 12, 1, 1, 1, 1),
(13, 1, 13, 1, 1, 1, 1),
(14, 1, 14, 1, 1, 1, 1),
(16, 1, 15, 1, 1, 1, 1),
(17, 1, 16, 1, 1, 1, 1),
(26, 4, 1, 1, 1, 1, 1),
(27, 4, 2, 1, 1, 1, 1),
(28, 4, 8, 1, 1, 1, 1),
(29, 4, 11, 1, 1, 1, 1),
(30, 4, 12, 1, 1, 1, 1),
(31, 4, 13, 1, 1, 1, 1),
(32, 4, 14, 1, 1, 1, 1),
(33, 4, 9, 1, 1, 1, 1),
(34, 4, 15, 1, 1, 1, 1),
(35, 4, 16, 1, 1, 1, 1),
(36, 4, 10, 1, 1, 1, 1),
(37, 4, 3, 1, 1, 1, 1),
(38, 4, 4, 1, 1, 1, 1),
(39, 4, 5, 1, 1, 1, 1),
(40, 4, 6, 1, 1, 1, 1),
(41, 4, 7, 1, 1, 1, 1);

INSERT INTO `tb_provincia` (`id_prov`, `id_dep`, `nombre`) VALUES
('01', '01', 'Chachapoyas'),
('02', '01', 'Bagua'),
('03', '01', 'Bongara'),
('04', '01', 'Luya'),
('05', '01', 'Rodriguez de Mendoza'),
('06', '01', 'Condorcanqui'),
('07', '01', 'Utcubamba'),
('01', '02', 'Huaraz'),
('02', '02', 'Aija'),
('03', '02', 'Bolognesi'),
('04', '02', 'Carhuaz'),
('05', '02', 'Casma'),
('06', '02', 'Corongo'),
('07', '02', 'Huaylas'),
('08', '02', 'Huari'),
('09', '02', 'Mariscal Luzuriaga'),
('10', '02', 'Pallasca'),
('11', '02', 'Pomabamba'),
('12', '02', 'Recuay'),
('13', '02', 'Santa'),
('14', '02', 'Sihuas'),
('15', '02', 'Yungay'),
('16', '02', 'Antonio Raymondi'),
('17', '02', 'Carlos Fermin Fitzca'),
('18', '02', 'Asuncion'),
('19', '02', 'Huarmey'),
('20', '02', 'Ocros'),
('01', '03', 'Abancay'),
('02', '03', 'Aymaraes'),
('03', '03', 'Andahuaylas'),
('04', '03', 'Antabamba'),
('05', '03', 'Cotabambas'),
('06', '03', 'Grau'),
('07', '03', 'Chincheros'),
('01', '04', 'Arequipa'),
('02', '04', 'Caylloma'),
('03', '04', 'Camana'),
('04', '04', 'Caraveli'),
('05', '04', 'Castilla'),
('06', '04', 'Condesuyos'),
('07', '04', 'Islay'),
('08', '04', 'La Union'),
('01', '05', 'Huamanga'),
('02', '05', 'Cangallo'),
('03', '05', 'Huanta'),
('04', '05', 'La Mar'),
('05', '05', 'Lucanas'),
('06', '05', 'Parinacochas'),
('07', '05', 'Victor Fajardo'),
('08', '05', 'Huanca Sancos'),
('09', '05', 'Vilcas Huaman'),
('10', '05', 'Paucar del Sara Sara'),
('11', '05', 'Sucre'),
('01', '06', 'Cajamarca'),
('02', '06', 'Cajabamba'),
('03', '06', 'Celendin'),
('04', '06', 'Contumaza'),
('05', '06', 'Cutervo'),
('06', '06', 'Chota'),
('07', '06', 'Hualgayoc'),
('08', '06', 'Jaen'),
('09', '06', 'Santa Cruz'),
('10', '06', 'San Miguel'),
('11', '06', 'San Ignacio'),
('12', '06', 'San Marcos'),
('13', '06', 'San Pablo'),
('01', '07', 'Cusco'),
('02', '07', 'Acomayo'),
('03', '07', 'Anta'),
('04', '07', 'Calca'),
('05', '07', 'Canas'),
('06', '07', 'Canchis'),
('07', '07', 'Chumbivilcas'),
('08', '07', 'Espinar'),
('09', '07', 'La Convencion'),
('10', '07', 'Paruro'),
('11', '07', 'Paucartambo'),
('12', '07', 'Quispicanchi'),
('13', '07', 'Urubamba'),
('01', '08', 'Huancavelica'),
('02', '08', 'Acobamba'),
('03', '08', 'Angaraes'),
('04', '08', 'Castrovirreyna'),
('05', '08', 'Tayacaja'),
('06', '08', 'Huaytara'),
('07', '08', 'Churcampa'),
('01', '09', 'Huanuco'),
('02', '09', 'Ambo'),
('03', '09', 'Dos de Mayo'),
('04', '09', 'Huamalies'),
('05', '09', 'Marañon'),
('06', '09', 'Leoncio Prado'),
('07', '09', 'Pachitea'),
('08', '09', 'Puerto Inca'),
('09', '09', 'Huacaybamba'),
('10', '09', 'Lauricocha'),
('11', '09', 'Yarowilca'),
('01', '10', 'Ica'),
('02', '10', 'Chincha'),
('03', '10', 'Nazca'),
('04', '10', 'Pisco'),
('05', '10', 'Palpa'),
('01', '11', 'Huancayo'),
('02', '11', 'Concepcion'),
('03', '11', 'Jauja'),
('04', '11', 'Junin'),
('05', '11', 'Tarma'),
('06', '11', 'Yauli'),
('07', '11', 'Satipo'),
('08', '11', 'Chanchamayo'),
('09', '11', 'Chupaca'),
('01', '12', 'Trujillo'),
('02', '12', 'Bolivar'),
('03', '12', 'Sanchez Carrion'),
('04', '12', 'Otuzco'),
('05', '12', 'Pacasmayo'),
('06', '12', 'Pataz'),
('07', '12', 'Santiago de Chuco'),
('08', '12', 'Ascope'),
('09', '12', 'Chepen'),
('10', '12', 'Julcan'),
('11', '12', 'Gran Chimu'),
('12', '12', 'Viru'),
('01', '13', 'Chiclayo'),
('02', '13', 'Ferreñafe'),
('03', '13', 'Lambayeque'),
('01', '14', 'Lima'),
('02', '14', 'Cajatambo'),
('03', '14', 'Canta'),
('04', '14', 'Cañete'),
('05', '14', 'Huaura'),
('06', '14', 'Huarochiri'),
('07', '14', 'Yauyos'),
('08', '14', 'Huaral'),
('09', '14', 'Barranca'),
('10', '14', 'Oyon'),
('01', '15', 'Maynas'),
('02', '15', 'Alto Amazonas'),
('03', '15', 'Loreto'),
('04', '15', 'Requena'),
('05', '15', 'Ucayali'),
('06', '15', 'Mariscal Ramon Castilla'),
('07', '15', 'Datem del Marañon'),
('01', '16', 'Tambopata'),
('02', '16', 'Manu'),
('03', '16', 'Tahuamanu'),
('01', '17', 'Mariscal Nieto'),
('02', '17', 'General Sanchez Cerro'),
('03', '17', 'Ilo'),
('01', '18', 'Pasco'),
('02', '18', 'Daniel Alcides Carrion'),
('03', '18', 'Oxapampa'),
('01', '19', 'Piura'),
('02', '19', 'Ayabaca'),
('03', '19', 'Huancabamba'),
('04', '19', 'Morropon'),
('05', '19', 'Paita'),
('06', '19', 'Sullana'),
('07', '19', 'Talara'),
('08', '19', 'Sechura'),
('01', '20', 'Puno'),
('02', '20', 'Azangaro'),
('03', '20', 'Carabaya'),
('04', '20', 'Chucuito'),
('05', '20', 'Huancane'),
('06', '20', 'Lampa'),
('07', '20', 'Melgar'),
('08', '20', 'Sandia'),
('09', '20', 'San Roman'),
('10', '20', 'Yunguyo'),
('11', '20', 'San Antonio de Putina'),
('12', '20', 'El Collao'),
('13', '20', 'Moho'),
('01', '21', 'Moyobamba'),
('02', '21', 'Huallaga'),
('03', '21', 'Lamas'),
('04', '21', 'Mariscal Caceres'),
('05', '21', 'Rioja'),
('06', '21', 'San Martin'),
('07', '21', 'Bellavista'),
('08', '21', 'Tocache'),
('09', '21', 'Picota'),
('10', '21', 'El Dorado'),
('01', '22', 'Tacna'),
('02', '22', 'Tarata'),
('03', '22', 'Jorge Basadre'),
('04', '22', 'Candarave'),
('01', '23', 'Tumbes'),
('02', '23', 'Contralmirante Villar'),
('03', '23', 'Zarumilla'),
('01', '24', 'Callao'),
('01', '25', 'Coronel Portillo'),
('02', '25', 'Padre Abad'),
('03', '25', 'Atalaya'),
('04', '25', 'Purus');

INSERT INTO `tb_roles` (`id_rol`, `nombre`, `id_estado`) VALUES
(1, 'ADMIN', 1),
(2, 'TECNICO', 1),
(3, 'CAJERO', 1),
(4, 'SUPERVISOR', 1);

INSERT INTO `tb_tipo_contrato` (`id_tipo_contrato`, `nombre`) VALUES
(1, 'PLANILLA'),
(2, 'RECIBO POR HONORARIOS');

INSERT INTO `tb_tipo_documento` (`id_tipo_doc`, `descripcion`, `abreviatura`, `id_estado`, `fecha_registro`) VALUES
(1, 'DOCUMENTO NACIONAL DE IDENTIDAD', 'DNI', 1, '2026-04-12 03:42:16'),
(2, 'REGISTRO UNICO DE CONTRIBUYENTES', 'RUC', 1, '2026-04-12 03:42:16'),
(3, 'CARNET DE EXTRANGERIA', 'CE', 1, '2026-04-12 03:42:16'),
(4, 'PASAPORTE', 'PASS', 1, '2026-04-12 03:42:16');

INSERT INTO `tb_usuarios` (`id_usuario`, `id_tipo_doc`, `nro_doc`, `nombres`, `apellidos`, `correo`, `celular`, `direccion`, `referencia`, `id_dist`, `id_prov`, `id_estado`, `id_dep`) VALUES
(1, 1, '01010101', 'ADMIN', 'SISTEMA', 'admin@taller.com', '938681095', 'Calle Ontario Nro 156', 'Mercado Santa Rosa', '08', '01', 1, '14'),
(9, 1, '41147336', 'Pavel Robert', 'Escobar Blua', 'sysadmin@taller.com', '938681095', 'Calle Ontario Nro 156', 'Mercado Santa Rosa', '08', '01', 2, '14');

-- Procedimientos almacenados y funciones
SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET character_set_client = utf8mb4;
SET collation_connection = utf8mb4_general_ci;
DELIMITER $$
CREATE DEFINER='root'@'localhost' PROCEDURE `InsertRol`(IN `nombre_in` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci, IN `estado_in` int(11))
    NOT DETERMINISTIC
    CONTAINS SQL
    SQL SECURITY DEFINER
BEGIN
    INSERT INTO tb_roles (nombre, id_estado) VALUES (nombre_in, estado_in);
END$$
DELIMITER ;

SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET character_set_client = utf8mb4;
SET collation_connection = utf8mb4_general_ci;
DELIMITER $$
CREATE DEFINER='root'@'localhost' PROCEDURE `InsertUpdateUser`(IN `id_usuario_in` int(11), IN `usuario_login_in` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci, IN `password_hash_in` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci, IN `id_rol_in` int(11))
    NOT DETERMINISTIC
    CONTAINS SQL
    SQL SECURITY DEFINER
BEGIN
    IF EXISTS (
        SELECT 1
        FROM tb_accesos_sistema
        WHERE id_usuario = id_usuario_in
    ) THEN
        IF password_hash_in IS NULL OR password_hash_in = '' THEN
            UPDATE tb_accesos_sistema
            SET id_rol = id_rol_in
            WHERE id_usuario = id_usuario_in;
        ELSE
            UPDATE tb_accesos_sistema
            SET password_hash = password_hash_in,
                id_rol = id_rol_in
            WHERE id_usuario = id_usuario_in;
        END IF;
    ELSE
        INSERT INTO tb_accesos_sistema (
            id_usuario,
            usuario_login,
            password_hash,
            id_rol
        )
        VALUES (
            id_usuario_in,
            usuario_login_in,
            password_hash_in,
            id_rol_in
        );
    END IF;
END$$
DELIMITER ;

SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET character_set_client = utf8mb4;
SET collation_connection = utf8mb4_general_ci;
DELIMITER $$
CREATE DEFINER='root'@'localhost' PROCEDURE `InsertUpdateUserRol`(IN `id_usuario_in` int(11), IN `usuario_login_in` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci, IN `password_hash_in` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci, IN `id_rol_in` int(11))
    NOT DETERMINISTIC
    CONTAINS SQL
    SQL SECURITY DEFINER
BEGIN
    IF EXISTS (
        SELECT 1
        FROM tb_accesos_sistema
        WHERE id_usuario = id_usuario_in
    ) THEN
        IF password_hash_in IS NULL OR password_hash_in = '' THEN
            UPDATE tb_accesos_sistema
            SET id_rol = id_rol_in
            WHERE id_usuario = id_usuario_in;
        ELSE
            UPDATE tb_accesos_sistema
            SET password_hash = password_hash_in,
                id_rol = id_rol_in
            WHERE id_usuario = id_usuario_in;
        END IF;
    ELSE
        INSERT INTO tb_accesos_sistema (
            id_usuario,
            usuario_login,
            password_hash,
            id_rol
        )
        VALUES (
            id_usuario_in,
            usuario_login_in,
            password_hash_in,
            id_rol_in
        );
    END IF;
END$$
DELIMITER ;

SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET character_set_client = utf8mb4;
SET collation_connection = utf8mb4_general_ci;
DELIMITER $$
CREATE DEFINER='root'@'localhost' PROCEDURE `Name_tipo_doc`(IN `p_id` varchar(20) CHARACTER SET utf8 COLLATE utf8_unicode_ci)
    NOT DETERMINISTIC
    CONTAINS SQL
    SQL SECURITY DEFINER
BEGIN
    SELECT abreviatura
    FROM tb_tipo_documento
    WHERE id_tipo_doc = p_id;
end$$
DELIMITER ;

SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET character_set_client = utf8mb4;
SET collation_connection = utf8mb4_general_ci;
DELIMITER $$
CREATE DEFINER='root'@'localhost' PROCEDURE `Submenu`(IN `id_in` int(11), IN `id_pa` int(11))
    NOT DETERMINISTIC
    CONTAINS SQL
    SQL SECURITY DEFINER
BEGIN
    SELECT
        pe.id_modulo,
        tm.nombre,
        tm.icono,
        tm.url,
        tm.id_modulo_padre,
        tm.id_modulo_hijo
    FROM tb_permisos AS pe
    INNER JOIN tb_modulos AS tm
        ON pe.id_modulo = tm.id_modulo
    WHERE pe.id_acceso = id_in
      AND tm.id_modulo_padre = id_pa
      AND tm.id_modulo_hijo IS NULL
      AND tm.id_estado = 1;
END$$
DELIMITER ;

SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET character_set_client = utf8mb4;
SET collation_connection = utf8mb4_general_ci;
DELIMITER $$
CREATE DEFINER='root'@'localhost' PROCEDURE `Submenufinal`(IN `id_in` int(11), IN `id_pa` int(11), IN `id_hi` int(11))
    NOT DETERMINISTIC
    CONTAINS SQL
    SQL SECURITY DEFINER
BEGIN
    SELECT
        pe.id_modulo,
        tm.nombre,
        tm.icono,
        tm.url,
        tm.id_modulo_padre,
        tm.id_modulo_hijo
    FROM tb_permisos AS pe
    INNER JOIN tb_modulos AS tm
        ON pe.id_modulo = tm.id_modulo
    WHERE pe.id_acceso = id_in
      AND tm.id_modulo_padre = id_pa
      AND tm.id_modulo_hijo = id_hi
      AND tm.id_estado = 1;
END$$
DELIMITER ;

SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET character_set_client = utf8mb4;
SET collation_connection = utf8mb4_general_ci;
DELIMITER $$
CREATE DEFINER='root'@'localhost' PROCEDURE `actualiza_rol`(IN `nombre_in` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci, IN `id_estado_in` int(11), IN `id_rol_in` int(11))
    NOT DETERMINISTIC
    CONTAINS SQL
    SQL SECURITY DEFINER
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
END$$
DELIMITER ;

SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET character_set_client = utf8mb4;
SET collation_connection = utf8mb4_general_ci;
DELIMITER $$
CREATE DEFINER='root'@'localhost' PROCEDURE `actualiza_usuario`(IN `p_id_tipo_doc` int(11), IN `p_nro_doc` varchar(20) CHARACTER SET utf8 COLLATE utf8_unicode_ci, IN `p_nombres` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci, IN `p_apellidos` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci, IN `p_correo` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci, IN `p_celular` varchar(20) CHARACTER SET utf8 COLLATE utf8_unicode_ci, IN `p_direccion` varchar(200) CHARACTER SET utf8 COLLATE utf8_unicode_ci, IN `p_referencia` varchar(200) CHARACTER SET utf8 COLLATE utf8_unicode_ci, IN `p_id_dep` varchar(10) CHARACTER SET utf8 COLLATE utf8_unicode_ci, IN `p_id_prov` varchar(10) CHARACTER SET utf8 COLLATE utf8_unicode_ci, IN `p_id_dist` varchar(10) CHARACTER SET utf8 COLLATE utf8_unicode_ci, IN `p_id_estado` int(11))
    NOT DETERMINISTIC
    CONTAINS SQL
    SQL SECURITY DEFINER
BEGIN

    DECLARE v_rows INT DEFAULT 0;

    UPDATE tb_usuarios
    SET
        nombres = IF(p_nombres IS NOT NULL, p_nombres, nombres),
        apellidos = IF(p_apellidos IS NOT NULL, p_apellidos, apellidos),
        correo = IF(p_correo IS NOT NULL, p_correo, correo),
        celular = IF(p_celular IS NOT NULL, p_celular, celular),
        direccion = IF(p_direccion IS NOT NULL, p_direccion, direccion),
        referencia = IF(p_referencia IS NOT NULL, p_referencia, referencia),
        id_dep = IF(p_id_dep IS NOT NULL, p_id_dep, id_dep),
        id_prov = IF(p_id_prov IS NOT NULL, p_id_prov, id_prov),
        id_dist = IF(p_id_dist IS NOT NULL, p_id_dist, id_dist),
        id_estado = IF(p_id_estado IS NOT NULL, p_id_estado, id_estado)
    WHERE id_tipo_doc = p_id_tipo_doc
      AND nro_doc = p_nro_doc;

    SET v_rows = ROW_COUNT();

    IF v_rows = 0 THEN

        IF EXISTS (
            SELECT 1
            FROM tb_usuarios
            WHERE id_tipo_doc = p_id_tipo_doc
              AND nro_doc = p_nro_doc
        ) THEN

            SELECT 1 exito,
                   'Usuario encontrado, pero no hubo cambios' mensaje;

        ELSE

            SELECT 0 exito,
                   'Usuario no encontrado' mensaje;

        END IF;

    ELSE

        SELECT 1 exito,
               CONCAT('Usuario actualizado. Registros modificados: ', v_rows) mensaje;

    END IF;

END$$
DELIMITER ;

SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET character_set_client = utf8mb4;
SET collation_connection = utf8mb4_general_ci;
DELIMITER $$
CREATE DEFINER='root'@'localhost' PROCEDURE `crea_usuario`(IN `p_id_tipo_doc` int(11), IN `p_nro_doc` varchar(20) CHARACTER SET utf8 COLLATE utf8_unicode_ci, IN `p_nombres` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci, IN `p_apellidos` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci, IN `p_correo` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci, IN `p_celular` varchar(20) CHARACTER SET utf8 COLLATE utf8_unicode_ci, IN `p_direccion` varchar(200) CHARACTER SET utf8 COLLATE utf8_unicode_ci, IN `p_referencia` varchar(200) CHARACTER SET utf8 COLLATE utf8_unicode_ci, IN `p_id_dep` varchar(10) CHARACTER SET utf8 COLLATE utf8_unicode_ci, IN `p_id_prov` varchar(10) CHARACTER SET utf8 COLLATE utf8_unicode_ci, IN `p_id_dist` varchar(10) CHARACTER SET utf8 COLLATE utf8_unicode_ci, IN `p_id_estado` int(11))
    NOT DETERMINISTIC
    CONTAINS SQL
    SQL SECURITY DEFINER
BEGIN
    INSERT INTO tb_usuarios (
        id_tipo_doc,
        nro_doc,
        nombres,
        apellidos,
        correo,
        celular,
        direccion,
        referencia,
        id_dep,
        id_prov,
        id_dist,
        id_estado
    ) VALUES (
        p_id_tipo_doc,
        p_nro_doc,
        p_nombres,
        p_apellidos,
        p_correo,
        p_celular,
        p_direccion,
        p_referencia,
        p_id_dep,
        p_id_prov,
        p_id_dist,
        p_id_estado
    );

    SELECT LAST_INSERT_ID() as id_usuario;
END$$
DELIMITER ;

SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET character_set_client = utf8mb4;
SET collation_connection = utf8mb4_general_ci;
DELIMITER $$
CREATE DEFINER='root'@'localhost' PROCEDURE `data_acces`(IN `p_id_usuario` int(11))
    NOT DETERMINISTIC
    CONTAINS SQL
    SQL SECURITY DEFINER
BEGIN

    SELECT
        usu.nombres,
        usu.correo,
        usu.celular,
        tr.nombre AS rol,
        tr.id_rol
    FROM tb_usuarios usu
    INNER JOIN tb_accesos_sistema acc
        ON usu.id_usuario = acc.id_usuario
    INNER JOIN tb_roles tr
        ON acc.id_rol = tr.id_rol
    WHERE acc.id_usuario = p_id_usuario;

END$$
DELIMITER ;

SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET character_set_client = utf8mb4;
SET collation_connection = utf8mb4_general_ci;
DELIMITER $$
CREATE DEFINER='root'@'localhost' PROCEDURE `deletePermission`(IN `idRol_in` int(11), IN `idModulo_in` int(11))
    NOT DETERMINISTIC
    CONTAINS SQL
    SQL SECURITY DEFINER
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

SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET character_set_client = utf8mb4;
SET collation_connection = utf8mb4_general_ci;
DELIMITER $$
CREATE DEFINER='root'@'localhost' PROCEDURE `detalle_usuario`(IN `p_id_tipo_doc` varchar(10) CHARACTER SET utf8 COLLATE utf8_unicode_ci, IN `p_nro_doc` varchar(20) CHARACTER SET utf8 COLLATE utf8_unicode_ci)
    NOT DETERMINISTIC
    CONTAINS SQL
    SQL SECURITY DEFINER
BEGIN
    SELECT
        us.id_usuario,
        us.id_tipo_doc,
        td.abreviatura as tipo_doc,
        us.nro_doc,
        us.nombres,
        us.apellidos,
        us.correo,
        us.celular,
        us.direccion,
        us.referencia,
        us.id_dep,
        tde.nombre  AS departamento,
        us.id_prov,
        tp.nombre   AS provincia,
        us.id_dist,
        tdi.nombre  AS distrito,
        us.id_estado,
        te.nombre   AS estado
    FROM tb_usuarios us
    INNER JOIN tb_tipo_documento td  ON us.id_tipo_doc = td.id_tipo_doc
    INNER JOIN tb_departamento tde   ON us.id_dep      = tde.id_dep
    INNER JOIN tb_provincia tp       ON us.id_dep      = tp.id_dep
                                    AND us.id_prov     = tp.id_prov
    INNER JOIN tb_distrito tdi       ON us.id_dep      = tdi.id_dep
                                    AND us.id_prov     = tdi.id_prov
                                    AND us.id_dist     = tdi.id_dist
    INNER JOIN tb_estados te         ON us.id_estado   = te.id_estado
    WHERE us.id_tipo_doc = p_id_tipo_doc
      AND us.nro_doc     = p_nro_doc;
END$$
DELIMITER ;

SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET character_set_client = utf8mb4;
SET collation_connection = utf8mb4_general_ci;
DELIMITER $$
CREATE DEFINER='root'@'localhost' PROCEDURE `insertPermission`(IN `idRol_in` int(11), IN `idModulo_in` int(11))
    NOT DETERMINISTIC
    CONTAINS SQL
    SQL SECURITY DEFINER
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

SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET character_set_client = utf8mb4;
SET collation_connection = utf8mb4_general_ci;
DELIMITER $$
CREATE DEFINER='root'@'localhost' PROCEDURE `listRols`()
    NOT DETERMINISTIC
    CONTAINS SQL
    SQL SECURITY DEFINER
BEGIN
    SELECT id_rol, nombre
    FROM tb_roles
    WHERE id_estado = 1;
END$$
DELIMITER ;

SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET character_set_client = utf8mb4;
SET collation_connection = utf8mb4_general_ci;
DELIMITER $$
CREATE DEFINER='root'@'localhost' PROCEDURE `lista_usuario`(IN `p_busqueda` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci)
    NOT DETERMINISTIC
    CONTAINS SQL
    SQL SECURITY DEFINER
BEGIN
    SELECT
        ttd.abreviatura AS tipo_doc,
        us.nro_doc,
        us.nombres,
        us.apellidos,
        us.celular,
        us.direccion,
        es.descripcion AS estado
    FROM tb_usuarios us
    INNER JOIN tb_tipo_documento ttd ON us.id_tipo_doc = ttd.id_tipo_doc
    INNER JOIN tb_estados es ON us.id_estado = es.id_estado
    WHERE us.apellidos LIKE CONCAT('%', p_busqueda, '%')
       OR us.nombres LIKE CONCAT('%', p_busqueda, '%');
END$$
DELIMITER ;

SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET character_set_client = utf8mb4;
SET collation_connection = utf8mb4_general_ci;
DELIMITER $$
CREATE DEFINER='root'@'localhost' PROCEDURE `menuPrincipal`(IN `id_in` int(11))
    NOT DETERMINISTIC
    CONTAINS SQL
    SQL SECURITY DEFINER
BEGIN
    SELECT
        pe.id_modulo,
        tm.nombre,
        tm.icono,
        tm.url,
        tm.id_modulo_padre,
        tm.id_modulo_hijo
    FROM tb_permisos AS pe
    INNER JOIN tb_modulos AS tm
        ON pe.id_modulo = tm.id_modulo
    WHERE pe.id_acceso = id_in
      AND tm.id_modulo_padre IS NULL
      AND tm.id_estado = 1;
END$$
DELIMITER ;

SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET character_set_client = utf8mb4;
SET collation_connection = utf8mb4_general_ci;
DELIMITER $$
CREATE DEFINER='root'@'localhost' PROCEDURE `moduloPrincipal`()
    NOT DETERMINISTIC
    CONTAINS SQL
    SQL SECURITY DEFINER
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
END$$
DELIMITER ;

SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET character_set_client = utf8mb4;
SET collation_connection = utf8mb4_general_ci;
DELIMITER $$
CREATE DEFINER='root'@'localhost' PROCEDURE `searchRol`(IN `idRol_in` int(11), IN `idModulo_in` int(11))
    NOT DETERMINISTIC
    CONTAINS SQL
    SQL SECURITY DEFINER
SELECT tp.id_modulo
FROM tb_roles tas
INNER JOIN tb_permisos tp ON tas.id_rol = tp.id_acceso
WHERE tas.id_rol = idRol_in
  AND tp.id_modulo = idModulo_in$$
DELIMITER ;

SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET character_set_client = utf8mb4;
SET collation_connection = utf8mb4_general_ci;
DELIMITER $$
CREATE DEFINER='root'@'localhost' PROCEDURE `searchUser`(IN `usuario_login_in` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci)
    NOT DETERMINISTIC
    CONTAINS SQL
    SQL SECURITY DEFINER
BEGIN
    SELECT id_usuario, usuario_login
    FROM tb_accesos_sistema
    WHERE tb_accesos_sistema.usuario_login = usuario_login_in;
END$$
DELIMITER ;

SET SQL_MODE = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET character_set_client = cp850;
SET collation_connection = cp850_general_ci;
DELIMITER $$
CREATE DEFINER='root'@'localhost' PROCEDURE `search_login`(IN `p_login` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci, OUT `p_id_usuario` int(11), OUT `p_password_hash` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci, OUT `p_error_code` int(11), OUT `p_error_message` text CHARACTER SET utf8 COLLATE utf8_unicode_ci)
    NOT DETERMINISTIC
    CONTAINS SQL
    SQL SECURITY DEFINER
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1
            p_error_code = MYSQL_ERRNO,
            p_error_message = MESSAGE_TEXT;
    END;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
    BEGIN
        SET p_id_usuario = NULL;
        SET p_password_hash = NULL;
        SET p_error_code = 404;
        SET p_error_message = 'Usuario no encontrado';
    END;

    SET p_id_usuario = NULL;
    SET p_password_hash = NULL;
    SET p_error_code = 0;
    SET p_error_message = 'OK';

    SELECT id_usuario, password_hash
    INTO p_id_usuario, p_password_hash
    FROM tb_accesos_sistema
    WHERE usuario_login = p_login
    LIMIT 1;

    IF p_error_code = 0 AND p_password_hash IS NULL THEN
        SET p_error_code = 404;
        SET p_error_message = 'Usuario no encontrado';
    END IF;

    SELECT p_id_usuario AS id_usuario,
           p_password_hash AS password_hash,
           p_error_code AS error_code,
           p_error_message AS error_message;
END$$
DELIMITER ;

SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET character_set_client = utf8mb4;
SET collation_connection = utf8mb4_general_ci;
DELIMITER $$
CREATE DEFINER='root'@'localhost' PROCEDURE `subModulo`(IN `mp_in` int(11))
    NOT DETERMINISTIC
    CONTAINS SQL
    SQL SECURITY DEFINER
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

SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET character_set_client = utf8mb4;
SET collation_connection = utf8mb4_general_ci;
DELIMITER $$
CREATE DEFINER='root'@'localhost' PROCEDURE `subModuloHijo`(IN `id_mod_hijo_in` int(11))
    NOT DETERMINISTIC
    CONTAINS SQL
    SQL SECURITY DEFINER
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

SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET character_set_client = utf8mb4;
SET collation_connection = utf8mb4_general_ci;
DELIMITER $$
CREATE DEFINER='root'@'localhost' PROCEDURE `tipo_doc`(IN `p_abreviatura` varchar(20) CHARACTER SET utf8 COLLATE utf8_unicode_ci)
    NOT DETERMINISTIC
    CONTAINS SQL
    SQL SECURITY DEFINER
BEGIN
    SELECT id_tipo_doc
    FROM tb_tipo_documento
    WHERE abreviatura = p_abreviatura;
END$$
DELIMITER ;

SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET character_set_client = utf8mb4;
SET collation_connection = utf8mb4_general_ci;
DELIMITER $$
CREATE DEFINER='root'@'localhost' PROCEDURE `ubigeo_dep`(IN `p_nombre` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci)
    NOT DETERMINISTIC
    CONTAINS SQL
    SQL SECURITY DEFINER
BEGIN
    SELECT id_dep
    FROM tb_departamento
    WHERE nombre = p_nombre;
END$$
DELIMITER ;

SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET character_set_client = utf8mb4;
SET collation_connection = utf8mb4_general_ci;
DELIMITER $$
CREATE DEFINER='root'@'localhost' PROCEDURE `ubigeo_depDet`(IN `id_dep_in` int(11))
    NOT DETERMINISTIC
    CONTAINS SQL
    SQL SECURITY DEFINER
BEGIN
    SELECT nombre
    FROM tb_departamento
    WHERE id_dep = id_dep_in;
END$$
DELIMITER ;

SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET character_set_client = utf8mb4;
SET collation_connection = utf8mb4_general_ci;
DELIMITER $$
CREATE DEFINER='root'@'localhost' PROCEDURE `ubigeo_dist`(IN `p_id_dep` varchar(10) CHARACTER SET utf8 COLLATE utf8_unicode_ci, IN `p_id_prov` varchar(10) CHARACTER SET utf8 COLLATE utf8_unicode_ci, IN `p_nombre` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci)
    NOT DETERMINISTIC
    CONTAINS SQL
    SQL SECURITY DEFINER
BEGIN
    SELECT id_dist
    FROM tb_distrito
    WHERE id_dep  = p_id_dep
      AND id_prov = p_id_prov
      AND nombre  = p_nombre;
END$$
DELIMITER ;

SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET character_set_client = utf8mb4;
SET collation_connection = utf8mb4_general_ci;
DELIMITER $$
CREATE DEFINER='root'@'localhost' PROCEDURE `ubigeo_distDet`(IN `p_id_dep` int(11), IN `p_id_prov` int(11), IN `p_id_dist` int(11))
    NOT DETERMINISTIC
    CONTAINS SQL
    SQL SECURITY DEFINER
BEGIN
    SELECT  nombre
    FROM tb_distrito
    WHERE id_dep  = p_id_dep
      AND id_prov = p_id_prov
      AND id_dist  = p_id_dist;
END$$
DELIMITER ;

SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET character_set_client = utf8mb4;
SET collation_connection = utf8mb4_general_ci;
DELIMITER $$
CREATE DEFINER='root'@'localhost' PROCEDURE `ubigeo_prov`(IN `p_id_dep` varchar(10) CHARACTER SET utf8 COLLATE utf8_unicode_ci, IN `p_nombre` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci)
    NOT DETERMINISTIC
    CONTAINS SQL
    SQL SECURITY DEFINER
BEGIN
    SELECT id_prov
    FROM tb_provincia
    WHERE id_dep = p_id_dep
      AND nombre = p_nombre;
END$$
DELIMITER ;

SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET character_set_client = utf8mb4;
SET collation_connection = utf8mb4_general_ci;
DELIMITER $$
CREATE DEFINER='root'@'localhost' PROCEDURE `ubigeo_provDet`(IN `p_id_dep` varchar(10) CHARACTER SET utf8 COLLATE utf8_unicode_ci, IN `p_id_prov` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci)
    NOT DETERMINISTIC
    CONTAINS SQL
    SQL SECURITY DEFINER
BEGIN
    SELECT nombre
    FROM tb_provincia
    WHERE id_dep = p_id_dep
      AND id_prov = p_id_prov;
END$$
DELIMITER ;

SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET character_set_client = utf8mb4;
SET collation_connection = utf8mb4_general_ci;
DELIMITER $$
CREATE DEFINER='root'@'localhost' PROCEDURE `userRolsDetail`(IN `tipo_doc_in` int(11), IN `nro_in` varchar(20) CHARACTER SET utf8 COLLATE utf8_unicode_ci)
    NOT DETERMINISTIC
    CONTAINS SQL
    SQL SECURITY DEFINER
BEGIN
    SELECT
        tu.id_tipo_doc,
        tu.nro_doc,
        tu.id_usuario,
        tas.usuario_login,
        tu.nombres,
        tu.apellidos,
        tu.celular,
        tu.correo,
        tas.id_rol
    FROM tb_usuarios tu
    LEFT JOIN tb_accesos_sistema tas
           ON tu.id_usuario = tas.id_usuario
    WHERE tu.id_tipo_doc = tipo_doc_in
      AND tu.nro_doc = nro_in;
END$$
DELIMITER ;

-- No se encontraron vistas, triggers ni eventos en information_schema.
SET FOREIGN_KEY_CHECKS = @BACKUP_OLD_FOREIGN_KEY_CHECKS;
SET SQL_MODE = @BACKUP_OLD_SQL_MODE;
SET time_zone = @BACKUP_OLD_TIME_ZONE;
SET CHARACTER_SET_CLIENT = @BACKUP_OLD_CHARACTER_SET_CLIENT;
SET CHARACTER_SET_RESULTS = @BACKUP_OLD_CHARACTER_SET_RESULTS;
SET CHARACTER_SET_CONNECTION = @BACKUP_OLD_CHARACTER_SET_CONNECTION;
SET COLLATION_CONNECTION = @BACKUP_OLD_COLLATION_CONNECTION;
