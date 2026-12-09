-- Respaldo completo generado desde la conexion MySQL local.
-- Base origen: taller_pro; host local: 127.0.0.1.
-- Inventario: 35 tablas, 44 FKs, 23 procedimientos/funciones (23 procedimientos, 0 funciones), 0 vistas, 0 triggers, 0 eventos.
-- No incluye cuentas globales/GRANTs del servidor ni archivos externos de la aplicacion.
SET @BACKUP_OLD_SQL_MODE = @@SQL_MODE;
SET @BACKUP_OLD_TIME_ZONE = @@TIME_ZONE;
SET SQL_MODE = 'NO_AUTO_VALUE_ON_ZERO';
SET time_zone = '+00:00';
CREATE DATABASE IF NOT EXISTS `taller_pro` DEFAULT CHARACTER SET `utf8` COLLATE `utf8_unicode_ci`;
USE `taller_pro`;
SET FOREIGN_KEY_CHECKS = 0;

-- Estructura: tb_accesos_sistema
DROP TABLE IF EXISTS `tb_accesos_sistema`;
CREATE TABLE `tb_accesos_sistema` (
  `id_acceso` int(11) NOT NULL AUTO_INCREMENT,
  `id_usuario` int(11) DEFAULT NULL,
  `usuario_login` varchar(80) DEFAULT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  `id_rol` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_acceso`),
  UNIQUE KEY `uidx_acc_login` (`usuario_login`),
  KEY `idx_acc_user` (`id_usuario`),
  KEY `idx_acc_rol` (`id_rol`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_asignacion_mecanico
DROP TABLE IF EXISTS `tb_asignacion_mecanico`;
CREATE TABLE `tb_asignacion_mecanico` (
  `id` char(38) NOT NULL,
  `id_asignacion` char(38) DEFAULT NULL,
  `id_empleado` char(38) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_am_asig` (`id_asignacion`),
  KEY `idx_am_emp` (`id_empleado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_asignacion_trabajo
DROP TABLE IF EXISTS `tb_asignacion_trabajo`;
CREATE TABLE `tb_asignacion_trabajo` (
  `id` char(38) NOT NULL,
  `id_ingreso` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_asig_ing` (`id_ingreso`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_asistencia
DROP TABLE IF EXISTS `tb_asistencia`;
CREATE TABLE `tb_asistencia` (
  `id` char(38) NOT NULL,
  `id_empleado` char(38) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_asis_emp` (`id_empleado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_auditoria
DROP TABLE IF EXISTS `tb_auditoria`;
CREATE TABLE `tb_auditoria` (
  `id_audit` bigint(20) NOT NULL AUTO_INCREMENT,
  `tabla_afectada` varchar(80) DEFAULT NULL,
  `accion` varchar(20) DEFAULT NULL,
  `id_usuario` int(11) DEFAULT NULL,
  `fecha` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id_audit`),
  KEY `idx_audit_usuario` (`id_usuario`),
  KEY `idx_audit_fecha` (`fecha`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_clientes
DROP TABLE IF EXISTS `tb_clientes`;
CREATE TABLE `tb_clientes` (
  `id_cliente` int(11) NOT NULL AUTO_INCREMENT,
  `nombres` varchar(100) DEFAULT NULL,
  `apellidos` varchar(100) DEFAULT NULL,
  `id_dist` char(6) DEFAULT NULL,
  `id_prov` char(4) DEFAULT NULL,
  `id_dep` char(2) DEFAULT NULL,
  PRIMARY KEY (`id_cliente`),
  KEY `fk_cliente_distrito` (`id_dist`,`id_prov`,`id_dep`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_cliente_vehiculo
DROP TABLE IF EXISTS `tb_cliente_vehiculo`;
CREATE TABLE `tb_cliente_vehiculo` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_cliente` int(11) DEFAULT NULL,
  `id_vehiculo` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_cv_cliente` (`id_cliente`),
  KEY `idx_cv_vehiculo` (`id_vehiculo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_contratos
DROP TABLE IF EXISTS `tb_contratos`;
CREATE TABLE `tb_contratos` (
  `id_contrato` char(38) NOT NULL,
  `id_empleado` char(38) DEFAULT NULL,
  `id_tipo_contrato` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_contrato`),
  KEY `idx_contrato_emp` (`id_empleado`),
  KEY `idx_contrato_tipo` (`id_tipo_contrato`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_cotizacion
DROP TABLE IF EXISTS `tb_cotizacion`;
CREATE TABLE `tb_cotizacion` (
  `id_cotizacion` int(11) NOT NULL AUTO_INCREMENT,
  `id_diagnostico` int(11) DEFAULT NULL,
  `monto_total` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id_cotizacion`),
  KEY `idx_cot_diag` (`id_diagnostico`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_cotizacion_items
DROP TABLE IF EXISTS `tb_cotizacion_items`;
CREATE TABLE `tb_cotizacion_items` (
  `id_item` int(11) NOT NULL AUTO_INCREMENT,
  `id_cotizacion` int(11) NOT NULL,
  `descripcion` varchar(200) NOT NULL,
  `tipo` enum('repuesto','mano_obra','otro') DEFAULT 'repuesto',
  `cantidad` decimal(8,2) DEFAULT 1.00,
  `precio_venta` decimal(10,2) DEFAULT 0.00,
  `precio_costo` decimal(10,2) DEFAULT 0.00,
  `id_proveedor` int(11) DEFAULT NULL,
  `fecha_compra` date DEFAULT NULL,
  `id_estado` int(11) DEFAULT 1,
  PRIMARY KEY (`id_item`),
  KEY `idx_item_cot` (`id_cotizacion`),
  KEY `idx_item_prov` (`id_proveedor`),
  KEY `idx_item_estado` (`id_estado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_danos_visuales
DROP TABLE IF EXISTS `tb_danos_visuales`;
CREATE TABLE `tb_danos_visuales` (
  `id_dano` int(11) NOT NULL AUTO_INCREMENT,
  `id_ingreso` int(11) NOT NULL,
  `coord_x` decimal(5,2) DEFAULT NULL,
  `coord_y` decimal(5,2) DEFAULT NULL,
  `tipo_dano` varchar(80) DEFAULT NULL,
  `descripcion` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`id_dano`),
  KEY `idx_dano_ingreso` (`id_ingreso`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_departamento
DROP TABLE IF EXISTS `tb_departamento`;
CREATE TABLE `tb_departamento` (
  `id_dep` char(2) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_dep`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_destinatarios_reportes
DROP TABLE IF EXISTS `tb_destinatarios_reportes`;
CREATE TABLE `tb_destinatarios_reportes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_tipo_doc` int(11) DEFAULT NULL,
  `num_documento` varchar(20) DEFAULT NULL,
  `correo` varchar(100) NOT NULL,
  `nombre` varchar(150) DEFAULT NULL,
  `activo` tinyint(1) DEFAULT 1,
  `fecha_registro` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_dest_tipodoc` (`id_tipo_doc`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_diagnostico
DROP TABLE IF EXISTS `tb_diagnostico`;
CREATE TABLE `tb_diagnostico` (
  `id_diag` int(11) NOT NULL AUTO_INCREMENT,
  `id_ingreso` int(11) DEFAULT NULL,
  `descripcion_falla` text DEFAULT NULL,
  PRIMARY KEY (`id_diag`),
  KEY `idx_diag_ingreso` (`id_ingreso`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_distrito
DROP TABLE IF EXISTS `tb_distrito`;
CREATE TABLE `tb_distrito` (
  `id_dist` char(6) NOT NULL,
  `id_prov` char(4) NOT NULL,
  `id_dep` char(2) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_dist`,`id_prov`,`id_dep`),
  KEY `idx_dist_prov` (`id_prov`),
  KEY `fk_distrito_provincia` (`id_prov`,`id_dep`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_empleados
DROP TABLE IF EXISTS `tb_empleados`;
CREATE TABLE `tb_empleados` (
  `id_empleado` char(38) NOT NULL,
  `id_usuario` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_empleado`),
  KEY `idx_emp_user` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_estados
DROP TABLE IF EXISTS `tb_estados`;
CREATE TABLE `tb_estados` (
  `id_estado` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) DEFAULT NULL,
  `descripcion` varchar(200) DEFAULT NULL,
  `color` varchar(30) DEFAULT NULL,
  `fecha_registro` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id_estado`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_historial_puestos
DROP TABLE IF EXISTS `tb_historial_puestos`;
CREATE TABLE `tb_historial_puestos` (
  `id_hist` int(11) NOT NULL AUTO_INCREMENT,
  `id_usuario` int(11) NOT NULL,
  `id_puesto` int(11) NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date DEFAULT NULL,
  `observacion` varchar(200) DEFAULT NULL,
  `id_estado` int(11) DEFAULT 1,
  `fecha_registro` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id_hist`),
  KEY `idx_hist_usuario` (`id_usuario`),
  KEY `idx_hist_puesto` (`id_puesto`),
  KEY `idx_hist_estado` (`id_estado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_ingresos
DROP TABLE IF EXISTS `tb_ingresos`;
CREATE TABLE `tb_ingresos` (
  `id_ingreso` int(11) NOT NULL AUTO_INCREMENT,
  `id_vehiculo` int(11) DEFAULT NULL,
  `id_cliente` int(11) DEFAULT NULL,
  `fecha_ingreso` datetime DEFAULT NULL,
  PRIMARY KEY (`id_ingreso`),
  KEY `idx_ing_vehiculo` (`id_vehiculo`),
  KEY `idx_ing_cliente` (`id_cliente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_marcas
DROP TABLE IF EXISTS `tb_marcas`;
CREATE TABLE `tb_marcas` (
  `id_marca` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) DEFAULT NULL,
  PRIMARY KEY (`id_marca`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_modelos
DROP TABLE IF EXISTS `tb_modelos`;
CREATE TABLE `tb_modelos` (
  `id_modelo` int(11) NOT NULL AUTO_INCREMENT,
  `id_marca` int(11) DEFAULT NULL,
  `nombre` varchar(80) DEFAULT NULL,
  PRIMARY KEY (`id_modelo`),
  KEY `idx_modelo_marca` (`id_marca`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_modulos
DROP TABLE IF EXISTS `tb_modulos`;
CREATE TABLE `tb_modulos` (
  `id_modulo` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) DEFAULT NULL,
  `icono` varchar(80) DEFAULT NULL,
  `url` varchar(200) DEFAULT NULL,
  `id_modulo_padre` int(11) DEFAULT NULL,
  `id_modulo_hijo` int(11) DEFAULT NULL,
  `orden` int(11) DEFAULT NULL,
  `id_estado` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_modulo`),
  KEY `idx_mod_estado` (`id_estado`),
  KEY `idx_mod_padre` (`id_modulo_padre`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_pagos
DROP TABLE IF EXISTS `tb_pagos`;
CREATE TABLE `tb_pagos` (
  `id_pago` int(11) NOT NULL AUTO_INCREMENT,
  `id_cotizacion` int(11) DEFAULT NULL,
  `monto_pagado` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id_pago`),
  KEY `idx_pago_cot` (`id_cotizacion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_pagos_personal
DROP TABLE IF EXISTS `tb_pagos_personal`;
CREATE TABLE `tb_pagos_personal` (
  `id_pago` char(38) NOT NULL,
  `id_contrato` char(38) DEFAULT NULL,
  PRIMARY KEY (`id_pago`),
  KEY `idx_pagoper_contrato` (`id_contrato`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_permisos
DROP TABLE IF EXISTS `tb_permisos`;
CREATE TABLE `tb_permisos` (
  `id_permiso` int(11) NOT NULL AUTO_INCREMENT,
  `id_acceso` int(11) DEFAULT NULL,
  `id_modulo` int(11) DEFAULT NULL,
  `puede_ver` tinyint(4) DEFAULT NULL,
  `puede_crear` tinyint(4) DEFAULT NULL,
  `puede_editar` tinyint(4) DEFAULT NULL,
  `puede_eliminar` tinyint(4) DEFAULT NULL,
  PRIMARY KEY (`id_permiso`),
  KEY `idx_perm_acc` (`id_acceso`),
  KEY `idx_perm_mod` (`id_modulo`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_proveedores
DROP TABLE IF EXISTS `tb_proveedores`;
CREATE TABLE `tb_proveedores` (
  `id_proveedor` int(11) NOT NULL AUTO_INCREMENT,
  `ruc` varchar(20) NOT NULL,
  `razon_social` varchar(200) NOT NULL,
  `contacto` varchar(100) DEFAULT NULL,
  `celular` varchar(20) DEFAULT NULL,
  `correo` varchar(100) DEFAULT NULL,
  `direccion` varchar(200) DEFAULT NULL,
  `id_estado` int(11) DEFAULT 1,
  `fecha_registro` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id_proveedor`),
  KEY `idx_prov_estado` (`id_estado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_provincia
DROP TABLE IF EXISTS `tb_provincia`;
CREATE TABLE `tb_provincia` (
  `id_prov` char(4) NOT NULL,
  `id_dep` char(2) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_prov`,`id_dep`),
  KEY `idx_prov_dep` (`id_dep`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_puestos
DROP TABLE IF EXISTS `tb_puestos`;
CREATE TABLE `tb_puestos` (
  `id_puesto` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `descripcion` varchar(200) DEFAULT NULL,
  `id_estado` int(11) DEFAULT 1,
  `fecha_registro` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id_puesto`),
  KEY `idx_puesto_estado` (`id_estado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_repuestos_requeridos
DROP TABLE IF EXISTS `tb_repuestos_requeridos`;
CREATE TABLE `tb_repuestos_requeridos` (
  `id_repuesto` int(11) NOT NULL AUTO_INCREMENT,
  `id_diag` int(11) NOT NULL,
  `descripcion` varchar(200) NOT NULL,
  `cantidad` decimal(8,2) DEFAULT 1.00,
  `unidad` varchar(30) DEFAULT 'und',
  `id_estado` int(11) DEFAULT 1,
  PRIMARY KEY (`id_repuesto`),
  KEY `idx_rep_diag` (`id_diag`),
  KEY `idx_rep_estado` (`id_estado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_roles
DROP TABLE IF EXISTS `tb_roles`;
CREATE TABLE `tb_roles` (
  `id_rol` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) DEFAULT NULL,
  `id_estado` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_rol`),
  KEY `idx_rol_estado` (`id_estado`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_tipo_contrato
DROP TABLE IF EXISTS `tb_tipo_contrato`;
CREATE TABLE `tb_tipo_contrato` (
  `id_tipo_contrato` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id_tipo_contrato`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_tipo_documento
DROP TABLE IF EXISTS `tb_tipo_documento`;
CREATE TABLE `tb_tipo_documento` (
  `id_tipo_doc` int(11) NOT NULL AUTO_INCREMENT,
  `descripcion` varchar(100) NOT NULL,
  `abreviatura` varchar(10) NOT NULL,
  `id_estado` int(11) DEFAULT 1,
  `fecha_registro` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id_tipo_doc`),
  KEY `idx_tipodoc_estado` (`id_estado`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_tipo_vehiculo
DROP TABLE IF EXISTS `tb_tipo_vehiculo`;
CREATE TABLE `tb_tipo_vehiculo` (
  `id_tipo` int(11) NOT NULL AUTO_INCREMENT,
  `descripcion` varchar(80) NOT NULL,
  `imagen_referencial` varchar(150) DEFAULT NULL,
  `id_estado` int(11) DEFAULT 1,
  PRIMARY KEY (`id_tipo`),
  KEY `idx_tipoveh_estado` (`id_estado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_usuarios
DROP TABLE IF EXISTS `tb_usuarios`;
CREATE TABLE `tb_usuarios` (
  `id_usuario` int(11) NOT NULL AUTO_INCREMENT,
  `id_tipo_doc` int(11) DEFAULT NULL,
  `nro_doc` varchar(20) DEFAULT NULL,
  `nombres` varchar(100) DEFAULT NULL,
  `apellidos` varchar(100) DEFAULT NULL,
  `correo` varchar(100) DEFAULT NULL,
  `celular` varchar(20) DEFAULT NULL,
  `direccion` varchar(200) DEFAULT NULL,
  `referencia` varchar(200) DEFAULT NULL,
  `id_dist` char(6) DEFAULT NULL,
  `id_prov` char(4) DEFAULT NULL,
  `id_estado` int(11) DEFAULT NULL,
  `id_dep` char(2) DEFAULT NULL,
  PRIMARY KEY (`id_usuario`),
  KEY `idx_user_dist` (`id_dist`),
  KEY `idx_user_estado` (`id_estado`),
  KEY `fk_usuario_tipo_doc` (`id_tipo_doc`),
  KEY `fk_usuario_distrito` (`id_dist`,`id_prov`,`id_dep`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Estructura: tb_vehiculos
DROP TABLE IF EXISTS `tb_vehiculos`;
CREATE TABLE `tb_vehiculos` (
  `id_vehiculo` int(11) NOT NULL AUTO_INCREMENT,
  `id_modelo` int(11) DEFAULT NULL,
  `placa` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_vehiculo`),
  UNIQUE KEY `uidx_veh_placa` (`placa`),
  KEY `idx_veh_modelo` (`id_modelo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Datos
INSERT INTO `tb_accesos_sistema` (`id_acceso`, `id_usuario`, `usuario_login`, `password_hash`, `id_rol`) VALUES
(1, 1, 'admin', '$2y$10$fsaqfveAoiPz0zPob84/.O0x.nMiGHZjDULCASmojO1EG7LQ.8LYO', 1),
(5, 9, 'pavelescobar', '$2y$10$DyVFORS2.yQWbvesDUD2T.yIyAKgj7pqfYRidfeko.iuJDsC7IMCS', 1);
-- Filas exportadas (tb_accesos_sistema): 2
-- Filas exportadas (tb_asignacion_mecanico): 0
-- Filas exportadas (tb_asignacion_trabajo): 0
-- Filas exportadas (tb_asistencia): 0
-- Filas exportadas (tb_auditoria): 0
-- Filas exportadas (tb_clientes): 0
-- Filas exportadas (tb_cliente_vehiculo): 0
-- Filas exportadas (tb_contratos): 0
-- Filas exportadas (tb_cotizacion): 0
-- Filas exportadas (tb_cotizacion_items): 0
-- Filas exportadas (tb_danos_visuales): 0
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
-- Filas exportadas (tb_departamento): 25
-- Filas exportadas (tb_destinatarios_reportes): 0
-- Filas exportadas (tb_diagnostico): 0
INSERT INTO `tb_distrito` (`id_dist`, `id_prov`, `id_dep`, `nombre`) VALUES
('01', '01', '01', 'Chachapoyas'),
('01', '01', '02', 'Huaraz'),
('01', '01', '03', 'Abancay'),
('01', '01', '04', 'Arequipa'),
('01', '01', '05', 'Ayacucho'),
('01', '01', '06', 'Cajamarca'),
('01', '01', '07', 'Cusco'),
('01', '01', '08', 'Huancavelica'),
('01', '01', '09', 'Huanuco'),
('01', '01', '10', 'Ica'),
('01', '01', '11', 'Huancayo'),
('01', '01', '12', 'Trujillo'),
('01', '01', '13', 'Chiclayo'),
('01', '01', '14', 'Lima'),
('01', '01', '15', 'Iquitos'),
('01', '01', '16', 'Tambopata'),
('01', '01', '17', 'Moquegua'),
('01', '01', '18', 'Chaupimarca'),
('01', '01', '19', 'Piura'),
('01', '01', '20', 'Puno'),
('01', '01', '21', 'Moyobamba'),
('01', '01', '22', 'Tacna'),
('01', '01', '23', 'Tumbes'),
('01', '01', '24', 'Callao'),
('01', '01', '25', 'Calleria'),
('01', '02', '01', 'La Peca'),
('01', '02', '02', 'Aija'),
('01', '02', '03', 'Chalhuanca'),
('01', '02', '04', 'Chivay'),
('01', '02', '05', 'Cangallo'),
('01', '02', '06', 'Cajabamba'),
('01', '02', '07', 'Acomayo'),
('01', '02', '08', 'Acobamba'),
('01', '02', '09', 'Ambo'),
('01', '02', '10', 'Chincha Alta'),
('01', '02', '11', 'Concepcion'),
('01', '02', '12', 'Bolivar'),
('01', '02', '13', 'Ferreñafe'),
('01', '02', '14', 'Cajatambo'),
('01', '02', '15', 'Yurimaguas'),
('01', '02', '16', 'Manu'),
('01', '02', '17', 'Omate'),
('01', '02', '18', 'Yanahuanca'),
('01', '02', '19', 'Ayabaca'),
('01', '02', '20', 'Azangaro'),
('01', '02', '21', 'Saposoa'),
('01', '02', '22', 'Tarata'),
('01', '02', '23', 'Zorritos'),
('01', '02', '25', 'Padre Abad'),
('01', '03', '01', 'Jumbilla'),
('01', '03', '02', 'Chiquian'),
('01', '03', '03', 'Andahuaylas'),
('01', '03', '04', 'Camana'),
('01', '03', '05', 'Huanta'),
('01', '03', '06', 'Celendin'),
('01', '03', '07', 'Anta'),
('01', '03', '08', 'Lircay'),
('01', '03', '09', 'La Union'),
('01', '03', '10', 'Nazca'),
('01', '03', '11', 'Jauja'),
('01', '03', '12', 'Huamachuco'),
('01', '03', '13', 'Lambayeque'),
('01', '03', '14', 'Canta'),
('01', '03', '15', 'Nauta'),
('01', '03', '16', 'Iñapari'),
('01', '03', '17', 'Ilo'),
('01', '03', '18', 'Oxapampa'),
('01', '03', '19', 'Huancabamba'),
('01', '03', '20', 'Macusani'),
('01', '03', '21', 'Lamas'),
('01', '03', '22', 'Locumba'),
('01', '03', '23', 'Zarumilla'),
('01', '03', '25', 'Raymondi'),
('01', '04', '01', 'Lamud'),
('01', '04', '02', 'Carhuaz'),
('01', '04', '03', 'Antabamba'),
('01', '04', '04', 'Caraveli'),
('01', '04', '05', 'San Miguel'),
('01', '04', '06', 'Contumaza'),
('01', '04', '07', 'Calca'),
('01', '04', '08', 'Castrovirreyna'),
('01', '04', '09', 'Llata'),
('01', '04', '10', 'Pisco'),
('01', '04', '11', 'Junin'),
('01', '04', '12', 'Otuzco'),
('01', '04', '14', 'San Vicente de Cañete'),
('01', '04', '15', 'Requena'),
('01', '04', '19', 'Chulucanas'),
('01', '04', '20', 'Juli'),
('01', '04', '21', 'Juanjui'),
('01', '04', '22', 'Candarave'),
('01', '04', '25', 'Purus'),
('01', '05', '01', 'San Nicolas'),
('01', '05', '02', 'Casma'),
('01', '05', '03', 'Tambobamba'),
('01', '05', '04', 'Aplao'),
('01', '05', '05', 'Puquio'),
('01', '05', '06', 'Cutervo'),
('01', '05', '07', 'Yanaoca'),
('01', '05', '08', 'Pampas');
INSERT INTO `tb_distrito` (`id_dist`, `id_prov`, `id_dep`, `nombre`) VALUES
('01', '05', '09', 'Huacrachuco'),
('01', '05', '10', 'Palpa'),
('01', '05', '11', 'Tarma'),
('01', '05', '12', 'San Pedro de Lloc'),
('01', '05', '14', 'Huacho'),
('01', '05', '15', 'Contamana'),
('01', '05', '19', 'Paita'),
('01', '05', '20', 'Huancane'),
('01', '05', '21', 'Rioja'),
('01', '06', '01', 'Nieva'),
('01', '06', '02', 'Corongo'),
('01', '06', '03', 'Chuquibambilla'),
('01', '06', '04', 'Chuquibamba'),
('01', '06', '05', 'Coracora'),
('01', '06', '06', 'Chota'),
('01', '06', '07', 'Sicuani'),
('01', '06', '08', 'Ayavi'),
('01', '06', '09', 'Rupa-Rupa'),
('01', '06', '11', 'La Oroya'),
('01', '06', '12', 'Tayabamba'),
('01', '06', '14', 'Matucana'),
('01', '06', '15', 'Ramon Castilla'),
('01', '06', '19', 'Sullana'),
('01', '06', '20', 'Lampa'),
('01', '06', '21', 'Tarapoto'),
('01', '07', '01', 'Bagua Grande'),
('01', '07', '02', 'Caraz'),
('01', '07', '03', 'Chincheros'),
('01', '07', '04', 'Mollendo'),
('01', '07', '05', 'Huancapi'),
('01', '07', '06', 'Bambamarca'),
('01', '07', '07', 'Santo Tomas'),
('01', '07', '08', 'Churcampa'),
('01', '07', '09', 'Panao'),
('01', '07', '11', 'Satipo'),
('01', '07', '12', 'Santiago de Chuco'),
('01', '07', '14', 'Yauyos'),
('01', '07', '15', 'Barranca'),
('01', '07', '19', 'Pariñas'),
('01', '07', '20', 'Ayaviri'),
('01', '07', '21', 'Bellavista'),
('01', '08', '02', 'Huari'),
('01', '08', '04', 'Cotahuasi'),
('01', '08', '05', 'Sancos'),
('01', '08', '06', 'Jaen'),
('01', '08', '07', 'Espinar'),
('01', '08', '09', 'Honoria'),
('01', '08', '11', 'Chanchamayo'),
('01', '08', '12', 'Ascope'),
('01', '08', '14', 'Huaral'),
('01', '08', '19', 'Sechura'),
('01', '08', '20', 'Sandia'),
('01', '08', '21', 'Tocache'),
('01', '09', '02', 'Piscobamba'),
('01', '09', '05', 'Vilcas Huaman'),
('01', '09', '06', 'Santa Cruz'),
('01', '09', '07', 'Santa Ana'),
('01', '09', '09', 'Huacaybamba'),
('01', '09', '11', 'Chupaca'),
('01', '09', '12', 'Chepen'),
('01', '09', '14', 'Barranca'),
('01', '09', '20', 'Juliaca'),
('01', '09', '21', 'Picota'),
('01', '10', '02', 'Cabana'),
('01', '10', '05', 'Pausa'),
('01', '10', '06', 'San Miguel'),
('01', '10', '07', 'Paruro'),
('01', '10', '09', 'Jesus'),
('01', '10', '12', 'Julcan'),
('01', '10', '14', 'Oyon'),
('01', '10', '20', 'Yunguyo'),
('01', '10', '21', 'San Jose de Sisa'),
('01', '11', '02', 'Pomabamba'),
('01', '11', '05', 'Querobamba'),
('01', '11', '06', 'San Ignacio'),
('01', '11', '07', 'Paucartambo'),
('01', '11', '09', 'Chavinillo'),
('01', '11', '12', 'Cascas'),
('01', '11', '20', 'Putina'),
('01', '12', '02', 'Recuay'),
('01', '12', '06', 'Pedro Galvez'),
('01', '12', '07', 'Urcos'),
('01', '12', '12', 'Viru'),
('01', '12', '20', 'Ilave'),
('01', '13', '02', 'Chimbote'),
('01', '13', '06', 'San Pablo'),
('01', '13', '07', 'Urubamba'),
('01', '13', '20', 'Moho'),
('01', '14', '02', 'Sihuas'),
('01', '15', '02', 'Yungay'),
('01', '16', '02', 'Llamellin'),
('01', '17', '02', 'San Luis'),
('01', '18', '02', 'Chacas'),
('01', '19', '02', 'Huarmey'),
('01', '20', '02', 'Acas'),
('02', '01', '01', 'Asuncion'),
('02', '01', '02', 'Independencia'),
('02', '01', '03', 'Circa'),
('02', '01', '04', 'Cayma'),
('02', '01', '05', 'Acos Vinchos');
INSERT INTO `tb_distrito` (`id_dist`, `id_prov`, `id_dep`, `nombre`) VALUES
('02', '01', '06', 'Asuncion'),
('02', '01', '07', 'Ccorca'),
('02', '01', '08', 'Acobambilla'),
('02', '01', '09', 'Chinchao'),
('02', '01', '10', 'La Tinguiña'),
('02', '01', '12', 'Huanchaco'),
('02', '01', '13', 'Chongoyape'),
('02', '01', '14', 'Ancon'),
('02', '01', '15', 'Alto Nanay'),
('02', '01', '16', 'Inambari'),
('02', '01', '17', 'Carumas'),
('02', '01', '20', 'Acora'),
('02', '01', '21', 'Calzada'),
('02', '01', '22', 'Calana'),
('02', '01', '23', 'Corrales'),
('02', '01', '24', 'Bellavista'),
('02', '01', '25', 'Yarinacocha'),
('02', '02', '01', 'Aramango'),
('02', '02', '03', 'Capaya'),
('02', '02', '04', 'Achoma'),
('02', '02', '06', 'Cachachi'),
('02', '02', '07', 'Acopia'),
('02', '02', '08', 'Anta'),
('02', '02', '09', 'Cayna'),
('02', '02', '10', 'Chavin'),
('02', '02', '11', 'Aco'),
('02', '02', '12', 'Bambamarca'),
('02', '02', '13', 'Incahuasi'),
('02', '02', '15', 'Balsapuerto'),
('02', '02', '16', 'Fitzcarrald'),
('02', '02', '17', 'Coalaque'),
('02', '02', '18', 'Chacayan'),
('02', '02', '19', 'Frias'),
('02', '02', '20', 'Achaya'),
('02', '02', '21', 'Piscoyacu'),
('02', '02', '23', 'Casitas'),
('02', '02', '25', 'Irazola'),
('02', '03', '01', 'Corosha'),
('02', '03', '02', 'Abelardo Pardo Lezameta'),
('02', '03', '03', 'Andarapa'),
('02', '03', '04', 'Jose Maria Quimper'),
('02', '03', '05', 'Ayahuanco'),
('02', '03', '06', 'Cortegana'),
('02', '03', '07', 'Chinchaypujio'),
('02', '03', '08', 'Anchonga'),
('02', '03', '10', 'Changuillo'),
('02', '03', '11', 'Acolla'),
('02', '03', '12', 'Cochorco'),
('02', '03', '13', 'Chochope'),
('02', '03', '14', 'Arahuay'),
('02', '03', '15', 'Parinari'),
('02', '03', '16', 'Iberia'),
('02', '03', '17', 'El Algarrobal'),
('02', '03', '18', 'Chontabamba'),
('02', '03', '19', 'Canchaque'),
('02', '03', '20', 'Ajoyani'),
('02', '03', '22', 'Ite'),
('02', '03', '23', 'Matapalo'),
('02', '03', '25', 'Tahuania'),
('02', '04', '01', 'Camporredondo'),
('02', '04', '02', 'Acopampa'),
('02', '04', '03', 'El Oro'),
('02', '04', '04', 'Acari'),
('02', '04', '05', 'Anco'),
('02', '04', '07', 'Coya'),
('02', '04', '08', 'Arma'),
('02', '04', '09', 'Arancay'),
('02', '04', '10', 'Huancano'),
('02', '04', '11', 'Carhuamayo'),
('02', '04', '12', 'Agallpampa'),
('02', '04', '14', 'Calango'),
('02', '04', '15', 'Alto Tapiche'),
('02', '04', '19', 'Buenos Aires'),
('02', '04', '20', 'Desaguadero'),
('02', '04', '21', 'Campanilla'),
('02', '04', '22', 'Cairani'),
('02', '05', '01', 'Cochamal'),
('02', '05', '02', 'Buena Vista Alta'),
('02', '05', '03', 'Coyllurqui'),
('02', '05', '04', 'Andagua'),
('02', '05', '05', 'Aucara'),
('02', '05', '06', 'Callayuc'),
('02', '05', '07', 'Checca'),
('02', '05', '08', 'Acostambo'),
('02', '05', '09', 'Cholon'),
('02', '05', '10', 'Llipata'),
('02', '05', '11', 'Acobamba'),
('02', '05', '14', 'Ambar'),
('02', '05', '15', 'Vargas Guerra'),
('02', '05', '19', 'Amotape'),
('02', '05', '20', 'Cojata'),
('02', '05', '21', 'Posic'),
('02', '06', '01', 'Rio Santiago'),
('02', '06', '02', 'Aco'),
('02', '06', '03', 'Curpahuasi'),
('02', '06', '04', 'Andaray'),
('02', '06', '06', 'Anguia'),
('02', '06', '07', 'Combapata'),
('02', '06', '08', 'Cordova'),
('02', '06', '09', 'Daniel Alomias Robles');
INSERT INTO `tb_distrito` (`id_dist`, `id_prov`, `id_dep`, `nombre`) VALUES
('02', '06', '11', 'Chacapalpa'),
('02', '06', '12', 'Buldibuyo'),
('02', '06', '14', 'Antioquia'),
('02', '06', '15', 'Pebas'),
('02', '06', '19', 'Bellavista'),
('02', '06', '20', 'Cabanilla'),
('02', '06', '21', 'Alberto Leveau'),
('02', '07', '01', 'Cajaruro'),
('02', '07', '02', 'Huallanca'),
('02', '07', '03', 'Ongoy'),
('02', '07', '04', 'Cocachacra'),
('02', '07', '05', 'Alcamenca'),
('02', '07', '06', 'Chugur'),
('02', '07', '07', 'Capacmarca'),
('02', '07', '08', 'Anco'),
('02', '07', '09', 'Chaglla'),
('02', '07', '11', 'Coviriali'),
('02', '07', '12', 'Cachicadan'),
('02', '07', '14', 'Alis'),
('02', '07', '15', 'Andoas'),
('02', '07', '19', 'El Alto'),
('02', '07', '20', 'Antauta'),
('02', '07', '21', 'San Rafael'),
('02', '08', '02', 'Cajay'),
('02', '08', '04', 'Alca'),
('02', '08', '05', 'Sacsamarca'),
('02', '08', '06', 'Bellavista'),
('02', '08', '07', 'Condoroma'),
('02', '08', '09', 'Puerto Inca'),
('02', '08', '11', 'San Ramon'),
('02', '08', '12', 'Chicama'),
('02', '08', '14', 'Atavillos Alto'),
('02', '08', '19', 'Vice'),
('02', '08', '21', 'Nuevo Progreso'),
('02', '09', '02', 'Casca'),
('02', '09', '05', 'Vischongo'),
('02', '09', '06', 'Catache'),
('02', '09', '07', 'Echarate'),
('02', '09', '09', 'Pinra'),
('02', '09', '11', 'Ahuac'),
('02', '09', '12', 'Pacanga'),
('02', '09', '14', 'Paramonga'),
('02', '09', '20', 'Cabana'),
('02', '09', '21', 'Buenos Aires'),
('02', '10', '02', 'Bolognesi'),
('02', '10', '05', 'Colta'),
('02', '10', '06', 'Calquis'),
('02', '10', '07', 'Accha'),
('02', '10', '09', 'Baños'),
('02', '10', '12', 'Carabamba'),
('02', '10', '14', 'Navan'),
('02', '10', '20', 'Unicachi'),
('02', '10', '21', 'Agua Blanca'),
('02', '11', '02', 'Huayllan'),
('02', '11', '05', 'Belen'),
('02', '11', '06', 'Chirinos'),
('02', '11', '07', 'Caicay'),
('02', '11', '09', 'Aparicio Pomares'),
('02', '11', '12', 'Lucma'),
('02', '11', '20', 'Pedro Vilca Apaza'),
('02', '12', '02', 'Cotaparaco'),
('02', '12', '06', 'Ichocan'),
('02', '12', '07', 'Andahuaylillas'),
('02', '12', '12', 'Chao'),
('02', '12', '20', 'Pilcuyo'),
('02', '13', '02', 'Caceres del Peru'),
('02', '13', '06', 'San Bernardino'),
('02', '13', '07', 'Chinchero'),
('02', '13', '20', 'Conima'),
('02', '14', '02', 'Alfonso Ugarte'),
('02', '15', '02', 'Cascapara'),
('02', '16', '02', 'Aczo'),
('02', '17', '02', 'Yauya'),
('02', '18', '02', 'Acochaca'),
('02', '19', '02', 'Cochapeti'),
('02', '20', '02', 'Cajamarquilla'),
('03', '01', '01', 'Balsas'),
('03', '01', '02', 'Cochabamba'),
('03', '01', '03', 'Curahuasi'),
('03', '01', '04', 'Cerro Colorado'),
('03', '01', '05', 'Carmen Alto'),
('03', '01', '06', 'Cospan'),
('03', '01', '07', 'Poroy'),
('03', '01', '08', 'Acoria'),
('03', '01', '09', 'Churubamba'),
('03', '01', '10', 'Los Aquijes'),
('03', '01', '11', 'Carhuacallanga'),
('03', '01', '12', 'Laredo'),
('03', '01', '13', 'Eten'),
('03', '01', '14', 'Ate'),
('03', '01', '15', 'Fernando Lores'),
('03', '01', '16', 'Las Piedras'),
('03', '01', '17', 'Cuchumbaya'),
('03', '01', '18', 'Huachon'),
('03', '01', '19', 'Castilla'),
('03', '01', '20', 'Atuncolla'),
('03', '01', '21', 'Habana'),
('03', '01', '23', 'La Cruz'),
('03', '01', '24', 'La Punta'),
('03', '01', '25', 'Masisea');
INSERT INTO `tb_distrito` (`id_dist`, `id_prov`, `id_dep`, `nombre`) VALUES
('03', '02', '01', 'Copallin'),
('03', '02', '02', 'Coris'),
('03', '02', '03', 'Caraybamba'),
('03', '02', '04', 'Cabanaconde'),
('03', '02', '06', 'Condebamba'),
('03', '02', '07', 'Acos'),
('03', '02', '08', 'Andabamba'),
('03', '02', '09', 'Colpas'),
('03', '02', '10', 'Chincha Baja'),
('03', '02', '11', 'Andamarca'),
('03', '02', '12', 'Condormarca'),
('03', '02', '13', 'Cañaris'),
('03', '02', '16', 'Madre de Dios'),
('03', '02', '17', 'Chojata'),
('03', '02', '18', 'Goyllarisquizga'),
('03', '02', '19', 'Lagunas'),
('03', '02', '20', 'Arapa'),
('03', '02', '21', 'Sacanche'),
('03', '02', '23', 'Canoas de Punta Sal'),
('03', '02', '25', 'Curimana'),
('03', '03', '01', 'Cuispes'),
('03', '03', '03', 'Chiara'),
('03', '03', '04', 'Mariano Nicolas Valcarcel'),
('03', '03', '05', 'Huamanguilla'),
('03', '03', '06', 'Chumuch'),
('03', '03', '07', 'Huarocondo'),
('03', '03', '08', 'Callanmarca'),
('03', '03', '10', 'El Ingenio'),
('03', '03', '11', 'Apata'),
('03', '03', '12', 'Curgos'),
('03', '03', '13', 'Illimo'),
('03', '03', '14', 'Huamantanga'),
('03', '03', '15', 'Tigre'),
('03', '03', '16', 'Tahuamanu'),
('03', '03', '17', 'Pacocha'),
('03', '03', '18', 'Huancabamba'),
('03', '03', '19', 'Huarmaca'),
('03', '03', '20', 'Ayapata'),
('03', '03', '21', 'Barranquita'),
('03', '03', '22', 'Ilabaya'),
('03', '03', '23', 'Papayal'),
('03', '03', '25', 'Yurua'),
('03', '04', '01', 'Cocabamba'),
('03', '04', '02', 'Amashca'),
('03', '04', '03', 'Huaquirca'),
('03', '04', '04', 'Atico'),
('03', '04', '05', 'Ayna'),
('03', '04', '06', 'Chilete'),
('03', '04', '07', 'Lamay'),
('03', '04', '08', 'Aurahua'),
('03', '04', '09', 'Chavin de Pariarca'),
('03', '04', '10', 'Humay'),
('03', '04', '11', 'Ondores'),
('03', '04', '12', 'Charat'),
('03', '04', '14', 'Cerro Azul'),
('03', '04', '15', 'Capelo'),
('03', '04', '19', 'Chalaco'),
('03', '04', '20', 'Huacullani'),
('03', '04', '21', 'Huicungo'),
('03', '04', '22', 'Curibaya'),
('03', '05', '01', 'Chirimoto'),
('03', '05', '02', 'Comandante Noel'),
('03', '05', '03', 'Cotabambas'),
('03', '05', '04', 'Ayo'),
('03', '05', '05', 'Cabana'),
('03', '05', '06', 'Cujillo'),
('03', '05', '07', 'Kunturkanki'),
('03', '05', '08', 'Acraquia'),
('03', '05', '10', 'Rio Grande'),
('03', '05', '11', 'Huaricolca'),
('03', '05', '12', 'Guadalupe'),
('03', '05', '15', 'Padre Marquez'),
('03', '05', '19', 'Arenal'),
('03', '05', '21', 'Yorongos'),
('03', '06', '01', 'El Cenepa'),
('03', '06', '02', 'Bambas'),
('03', '06', '03', 'Huayllati'),
('03', '06', '04', 'Cayarani'),
('03', '06', '06', 'Cochabamba'),
('03', '06', '07', 'Checacupe'),
('03', '06', '08', 'Huayacundo Arma'),
('03', '06', '09', 'Hermilio Valdizan'),
('03', '06', '11', 'Huay-Huay'),
('03', '06', '12', 'Chillia'),
('03', '06', '14', 'Callahuanca'),
('03', '06', '15', 'Yavari'),
('03', '06', '19', 'Lancones'),
('03', '06', '20', 'Calapuja'),
('03', '07', '01', 'Cumba'),
('03', '07', '02', 'Huata'),
('03', '07', '03', 'Ocobamba'),
('03', '07', '04', 'Dean Valdivia'),
('03', '07', '05', 'Apongo'),
('03', '07', '06', 'Hualgayoc'),
('03', '07', '07', 'Colquemarca'),
('03', '07', '08', 'Chinchihuasi'),
('03', '07', '11', 'Llaylla'),
('03', '07', '12', 'Mollebamba'),
('03', '07', '14', 'Ayauca'),
('03', '07', '15', 'Cahuapanas');
INSERT INTO `tb_distrito` (`id_dist`, `id_prov`, `id_dep`, `nombre`) VALUES
('03', '07', '19', 'La Brea'),
('03', '07', '20', 'Cupi'),
('03', '07', '21', 'San Pablo'),
('03', '08', '02', 'Chavin de Huantar'),
('03', '08', '04', 'Charcana'),
('03', '08', '05', 'Santiago de Lucanamarca'),
('03', '08', '06', 'Colasay'),
('03', '08', '07', 'Coporaque'),
('03', '08', '09', 'Codo del Pozuzo'),
('03', '08', '11', 'Vitoc'),
('03', '08', '12', 'Chocope'),
('03', '08', '14', 'Atavillos Bajo'),
('03', '08', '19', 'Bernal'),
('03', '08', '20', 'Cuyocuyo'),
('03', '08', '21', 'Polvora'),
('03', '09', '02', 'Lucma'),
('03', '09', '05', 'Accomarca'),
('03', '09', '06', 'Chancaybaños'),
('03', '09', '07', 'Huayopata'),
('03', '09', '09', 'Canchabamba'),
('03', '09', '11', 'Chongos Bajo'),
('03', '09', '12', 'Pueblo Nuevo'),
('03', '09', '14', 'Pativilca'),
('03', '09', '20', 'Cabanillas'),
('03', '09', '21', 'Caspisapa'),
('03', '10', '02', 'Conchucos'),
('03', '10', '05', 'Corculla'),
('03', '10', '06', 'La Florida'),
('03', '10', '07', 'Ccapi'),
('03', '10', '09', 'San Francisco de Asis'),
('03', '10', '12', 'Calamarca'),
('03', '10', '14', 'Caujul'),
('03', '10', '20', 'Anapia'),
('03', '10', '21', 'Shatoja'),
('03', '11', '02', 'Parobamba'),
('03', '11', '05', 'Chalcos'),
('03', '11', '06', 'Huarango'),
('03', '11', '07', 'Colquepata'),
('03', '11', '09', 'Cahuac'),
('03', '11', '12', 'Marmot'),
('03', '11', '20', 'Quilcapuncu'),
('03', '12', '02', 'Huayllapampa'),
('03', '12', '06', 'Gregorio Pita'),
('03', '12', '07', 'Camanti'),
('03', '12', '12', 'Guadalupito'),
('03', '12', '20', 'Santa Rosa'),
('03', '13', '02', 'Macate'),
('03', '13', '06', 'San Luis'),
('03', '13', '07', 'Huayllabamba'),
('03', '13', '20', 'Tilali'),
('03', '14', '02', 'Chingalpo'),
('03', '15', '02', 'Mancos'),
('03', '16', '02', 'Chaccho'),
('03', '17', '02', 'San Nicolas'),
('03', '19', '02', 'Huayan'),
('03', '20', '02', 'Carhuapampa'),
('04', '01', '01', 'Cheto'),
('04', '01', '02', 'Colcabamba'),
('04', '01', '03', 'Chacoche'),
('04', '01', '04', 'Characato'),
('04', '01', '05', 'Chiara'),
('04', '01', '06', 'Chetilla'),
('04', '01', '07', 'San Jeronimo'),
('04', '01', '08', 'Conayca'),
('04', '01', '09', 'Margos'),
('04', '01', '10', 'Parcona'),
('04', '01', '11', 'Colca'),
('04', '01', '12', 'Moche'),
('04', '01', '13', 'Eten Puerto'),
('04', '01', '14', 'Breña'),
('04', '01', '15', 'Las Amazonas'),
('04', '01', '16', 'Laberinto'),
('04', '01', '17', 'San Cristobal'),
('04', '01', '18', 'Huariaca'),
('04', '01', '19', 'Catacaos'),
('04', '01', '20', 'Capachica'),
('04', '01', '21', 'Jepelacio'),
('04', '01', '22', 'Inclan'),
('04', '01', '23', 'Pampas de Hospital'),
('04', '01', '24', 'Carmen de La Legua'),
('04', '01', '25', 'Campoverde'),
('04', '02', '01', 'El Parco'),
('04', '02', '03', 'Colcabamba'),
('04', '02', '04', 'Caylloma'),
('04', '02', '05', 'Chuschi'),
('04', '02', '07', 'Pomacanchi'),
('04', '02', '08', 'Caja'),
('04', '02', '09', 'Conchamarca'),
('04', '02', '10', 'El Carmen'),
('04', '02', '11', 'Comas'),
('04', '02', '12', 'Longotea'),
('04', '02', '13', 'Pitipo'),
('04', '02', '16', 'Huepetuhe'),
('04', '02', '17', 'Ichuña'),
('04', '02', '18', 'Paucar'),
('04', '02', '19', 'Montero'),
('04', '02', '20', 'Asillo'),
('04', '02', '21', 'Tingo de Saposoa'),
('04', '03', '01', 'Chisquilla'),
('04', '03', '02', 'Aquia');
INSERT INTO `tb_distrito` (`id_dist`, `id_prov`, `id_dep`, `nombre`) VALUES
('04', '03', '03', 'Huancarama'),
('04', '03', '04', 'Mariscal Caceres'),
('04', '03', '05', 'Iguain'),
('04', '03', '06', 'Huasmin'),
('04', '03', '07', 'Limatambo'),
('04', '03', '08', 'Congalla'),
('04', '03', '10', 'Marcona'),
('04', '03', '11', 'Ataura'),
('04', '03', '12', 'Chugay'),
('04', '03', '13', 'Jayanca'),
('04', '03', '14', 'Huaros'),
('04', '03', '15', 'Urarinas'),
('04', '03', '18', 'Puerto Bermudez'),
('04', '03', '19', 'Sondor'),
('04', '03', '20', 'Coasa'),
('04', '03', '21', 'Caynarachi'),
('04', '03', '23', 'Aguas Verdes'),
('04', '03', '25', 'Sepahua'),
('04', '04', '01', 'Colcamar'),
('04', '04', '02', 'Anta'),
('04', '04', '03', 'Juan Espinoza Medrano'),
('04', '04', '04', 'Atiquipa'),
('04', '04', '05', 'Chilcas'),
('04', '04', '06', 'Guzmango'),
('04', '04', '07', 'Lares'),
('04', '04', '09', 'Jacas Grande'),
('04', '04', '10', 'Independencia'),
('04', '04', '11', 'Ulcumayo'),
('04', '04', '12', 'Huaranchal'),
('04', '04', '14', 'Coayllo'),
('04', '04', '15', 'Emilio San Martin'),
('04', '04', '19', 'Morropon'),
('04', '04', '21', 'Pachiza'),
('04', '04', '22', 'Huanuara'),
('04', '05', '01', 'Huambo'),
('04', '05', '03', 'Haquira'),
('04', '05', '04', 'Chachas'),
('04', '05', '05', 'Carmen Salcedo'),
('04', '05', '06', 'Choros'),
('04', '05', '07', 'Langui'),
('04', '05', '08', 'Ahuaycha'),
('04', '05', '10', 'Santa Cruz'),
('04', '05', '11', 'Huasahuasi'),
('04', '05', '12', 'Jequetepeque'),
('04', '05', '14', 'Caleta de Carquin'),
('04', '05', '15', 'Pampa Hermosa'),
('04', '05', '19', 'La Huaca'),
('04', '05', '20', 'Inchupalla'),
('04', '05', '21', 'Yuracyacu'),
('04', '06', '02', 'Cusca'),
('04', '06', '03', 'Mamara'),
('04', '06', '04', 'Chichas'),
('04', '06', '05', 'Coronel Castañeda'),
('04', '06', '06', 'Conchan'),
('04', '06', '07', 'Marangani'),
('04', '06', '08', 'Huaytara'),
('04', '06', '09', 'Luyando'),
('04', '06', '11', 'Marcapomacocha'),
('04', '06', '12', 'Huaylillas'),
('04', '06', '14', 'Carampoma'),
('04', '06', '15', 'San Pablo'),
('04', '06', '19', 'Marcavelica'),
('04', '06', '20', 'Nicasio'),
('04', '06', '21', 'Cacatachi'),
('04', '07', '01', 'El Milagro'),
('04', '07', '02', 'Huaylas'),
('04', '07', '03', 'Cocharcas'),
('04', '07', '04', 'Islay'),
('04', '07', '05', 'Canaria'),
('04', '07', '07', 'Chamaca'),
('04', '07', '08', 'El Carmen'),
('04', '07', '09', 'Molino'),
('04', '07', '11', 'Mazamari'),
('04', '07', '12', 'Mollepata'),
('04', '07', '14', 'Ayaviri'),
('04', '07', '15', 'Manseriche'),
('04', '07', '19', 'Lobitos'),
('04', '07', '20', 'Llalli'),
('04', '07', '21', 'Alto Biavo'),
('04', '08', '02', 'Huacachi'),
('04', '08', '04', 'Huaynacotas'),
('04', '08', '05', 'Carapo'),
('04', '08', '06', 'Chontali'),
('04', '08', '07', 'Ocoruro'),
('04', '08', '09', 'Tournavista'),
('04', '08', '11', 'San Luis de Shuaro'),
('04', '08', '12', 'Santiago de Cao'),
('04', '08', '14', 'Aucallama'),
('04', '08', '19', 'Bellavista de La Union'),
('04', '08', '20', 'Limbani'),
('04', '08', '21', 'Shunte'),
('04', '09', '02', 'Fidel Olivas Escudero'),
('04', '09', '05', 'Carhuanca'),
('04', '09', '06', 'La Esperanza'),
('04', '09', '07', 'Maranura'),
('04', '09', '09', 'Cochabamba'),
('04', '09', '11', 'Huachac'),
('04', '09', '14', 'Supe'),
('04', '09', '20', 'Caracoto'),
('04', '09', '21', 'Pilluana');
INSERT INTO `tb_distrito` (`id_dist`, `id_prov`, `id_dep`, `nombre`) VALUES
('04', '10', '02', 'Huacaschuque'),
('04', '10', '05', 'Lampa'),
('04', '10', '06', 'Llapa'),
('04', '10', '07', 'Colcha'),
('04', '10', '09', 'Queropalca'),
('04', '10', '12', 'Huaso'),
('04', '10', '14', 'Andajes'),
('04', '10', '20', 'Copani'),
('04', '10', '21', 'San Martin'),
('04', '11', '02', 'Quinuabamba'),
('04', '11', '05', 'San Salvador de Quije'),
('04', '11', '06', 'Namballe'),
('04', '11', '07', 'Challabamba'),
('04', '11', '09', 'Chacabamba'),
('04', '11', '12', 'Sayapullo'),
('04', '11', '20', 'Ananea'),
('04', '12', '02', 'Marca'),
('04', '12', '06', 'Jose Manuel Quiroz'),
('04', '12', '07', 'Ccarhuayo'),
('04', '12', '20', 'Capazo'),
('04', '13', '02', 'Moro'),
('04', '13', '06', 'Tumbaden'),
('04', '13', '07', 'Machupicchu'),
('04', '13', '20', 'Huayrapata'),
('04', '14', '02', 'Huayllabamba'),
('04', '15', '02', 'Matacoto'),
('04', '16', '02', 'Chingas'),
('04', '19', '02', 'Malvas'),
('04', '20', '02', 'Cochas'),
('05', '01', '01', 'Chiliquin'),
('05', '01', '02', 'Huanchay'),
('05', '01', '03', 'Huanipaca'),
('05', '01', '04', 'Chiguata'),
('05', '01', '05', 'Quinua'),
('05', '01', '06', 'Encañada'),
('05', '01', '07', 'San Sebastian'),
('05', '01', '08', 'Cuenca'),
('05', '01', '09', 'Quisqui'),
('05', '01', '10', 'Pueblo Nuevo'),
('05', '01', '11', 'Cullhuas'),
('05', '01', '12', 'Salaverry'),
('05', '01', '13', 'Lagunas'),
('05', '01', '14', 'Carabayllo'),
('05', '01', '15', 'Mazan'),
('05', '01', '17', 'Torata'),
('05', '01', '18', 'Huayllay'),
('05', '01', '19', 'La Arena'),
('05', '01', '20', 'Coata'),
('05', '01', '21', 'Soritor'),
('05', '01', '23', 'San Jacinto'),
('05', '01', '24', 'La Perla'),
('05', '01', '25', 'Iparia'),
('05', '02', '01', 'Bagua'),
('05', '02', '02', 'Huacllan'),
('05', '02', '03', 'Cotaruse'),
('05', '02', '04', 'Callalli'),
('05', '02', '06', 'Sitacocha'),
('05', '02', '07', 'Rondocan'),
('05', '02', '08', 'Marcas'),
('05', '02', '09', 'Huacar'),
('05', '02', '10', 'Grocio Prado'),
('05', '02', '11', 'Cochas'),
('05', '02', '12', 'Ucuncha'),
('05', '02', '13', 'Pueblo Nuevo'),
('05', '02', '14', 'Copa'),
('05', '02', '15', 'Jeberos'),
('05', '02', '17', 'La Capilla'),
('05', '02', '18', 'San Pedro de Pillao'),
('05', '02', '19', 'Pacaipampa'),
('05', '02', '20', 'Caminaca'),
('05', '02', '21', 'Alto Saposoa'),
('05', '02', '22', 'Heroes Albarracin'),
('05', '03', '01', 'Churuja'),
('05', '03', '02', 'Cajacay'),
('05', '03', '03', 'Huancaray'),
('05', '03', '04', 'Nicolas de Pierola'),
('05', '03', '05', 'Luricocha'),
('05', '03', '06', 'Jorge Chavez'),
('05', '03', '07', 'Mollepata'),
('05', '03', '08', 'Chincho'),
('05', '03', '10', 'Vista Alegre'),
('05', '03', '11', 'Canchayllo'),
('05', '03', '12', 'Marcabal'),
('05', '03', '13', 'Mochumi'),
('05', '03', '14', 'Lachaqui'),
('05', '03', '15', 'Trompeteros'),
('05', '03', '18', 'Villa Rica'),
('05', '03', '19', 'Sondorillo'),
('05', '03', '20', 'Corani'),
('05', '03', '21', 'Cuñumbuqui'),
('05', '04', '01', 'Conila'),
('05', '04', '02', 'Ataquero'),
('05', '04', '03', 'Oropesa'),
('05', '04', '04', 'Bella Union'),
('05', '04', '05', 'Chungui'),
('05', '04', '06', 'San Benito'),
('05', '04', '07', 'Pisac'),
('05', '04', '08', 'Capillas'),
('05', '04', '09', 'Jircan'),
('05', '04', '10', 'Paracas');
INSERT INTO `tb_distrito` (`id_dist`, `id_prov`, `id_dep`, `nombre`) VALUES
('05', '04', '12', 'La Cuesta'),
('05', '04', '14', 'Chilca'),
('05', '04', '15', 'Maquia'),
('05', '04', '19', 'Salitral'),
('05', '04', '21', 'Pajarillo'),
('05', '04', '22', 'Quilahuani'),
('05', '05', '01', 'Limabamba'),
('05', '05', '02', 'Yautan'),
('05', '05', '03', 'Mara'),
('05', '05', '04', 'Chilcaymarca'),
('05', '05', '06', 'La Ramada'),
('05', '05', '07', 'Layo'),
('05', '05', '09', 'San Buenaventura'),
('05', '05', '10', 'Tibillo'),
('05', '05', '11', 'La Union'),
('05', '05', '14', 'Checras'),
('05', '05', '15', 'Sarayacu'),
('05', '05', '19', 'Colan'),
('05', '05', '21', 'Nueva Cajamarca'),
('05', '06', '02', 'La Pampa'),
('05', '06', '03', 'Gamarra'),
('05', '06', '04', 'Iray'),
('05', '06', '05', 'Chumpi'),
('05', '06', '06', 'Chadin'),
('05', '06', '07', 'Pitumarca'),
('05', '06', '08', 'Laramarca'),
('05', '06', '09', 'Mariano Damaso Beraun'),
('05', '06', '11', 'Morococha'),
('05', '06', '12', 'Huancaspata'),
('05', '06', '14', 'San Pedro de Casta'),
('05', '06', '19', 'Miguel Checa'),
('05', '06', '20', 'Ocuviri'),
('05', '07', '01', 'Jamalca'),
('05', '07', '02', 'Mato'),
('05', '07', '03', 'Anco_Huallo'),
('05', '07', '04', 'Mejia'),
('05', '07', '07', 'Livitaca'),
('05', '07', '08', 'La Merced'),
('05', '07', '11', 'Pampa Hermosa'),
('05', '07', '12', 'Quiruvilca'),
('05', '07', '14', 'Azangaro'),
('05', '07', '15', 'Morona'),
('05', '07', '19', 'Mancora'),
('05', '07', '20', 'Macari'),
('05', '07', '21', 'Huallaga'),
('05', '08', '02', 'Huachis'),
('05', '08', '04', 'Pampamarca'),
('05', '08', '06', 'Pomahuaca'),
('05', '08', '07', 'Pallpata'),
('05', '08', '09', 'Yuyapichis'),
('05', '08', '11', 'Pichanaqui'),
('05', '08', '12', 'Magdalena de Cao'),
('05', '08', '14', 'Chancay'),
('05', '08', '19', 'Cristo Nos Valga'),
('05', '08', '20', 'Phara'),
('05', '08', '21', 'Uchiza'),
('05', '09', '02', 'Llama'),
('05', '09', '05', 'Concepcion'),
('05', '09', '06', 'Ninabamba'),
('05', '09', '07', 'Ocobamba'),
('05', '09', '11', 'Huamancaca Chico'),
('05', '09', '14', 'Supe Puerto'),
('05', '09', '21', 'Pucacaca'),
('05', '10', '02', 'Huandoval'),
('05', '10', '05', 'Marcabamba'),
('05', '10', '06', 'Nanchoc'),
('05', '10', '07', 'Huanoquite'),
('05', '10', '09', 'San Miguel de Cauri'),
('05', '10', '14', 'Pachangara'),
('05', '10', '20', 'Cuturapi'),
('05', '10', '21', 'Santa Rosa'),
('05', '11', '05', 'Paico'),
('05', '11', '06', 'La Coipa'),
('05', '11', '07', 'Kosñipata'),
('05', '11', '09', 'Jacas Chico'),
('05', '11', '20', 'Sina'),
('05', '12', '02', 'Pampas Chico'),
('05', '12', '06', 'Eduardo Villanueva'),
('05', '12', '07', 'Ccatca'),
('05', '12', '20', 'Conduriri'),
('05', '13', '02', 'Nepeña'),
('05', '13', '07', 'Maras'),
('05', '14', '02', 'Quiches'),
('05', '15', '02', 'Quillo'),
('05', '16', '02', 'Mirgas'),
('05', '19', '02', 'Culebras'),
('05', '20', '02', 'Congas'),
('06', '01', '01', 'Chuquibamba'),
('06', '01', '02', 'Jangas'),
('06', '01', '03', 'Lambrama'),
('06', '01', '04', 'La Joya'),
('06', '01', '05', 'San Jose de Ticllas'),
('06', '01', '06', 'Jesus'),
('06', '01', '07', 'Santiago'),
('06', '01', '08', 'Huachocolpa'),
('06', '01', '09', 'San Francisco de Cayran'),
('06', '01', '10', 'Salas'),
('06', '01', '11', 'Chacapampa'),
('06', '01', '12', 'Simbal'),
('06', '01', '13', 'Monsefu');
INSERT INTO `tb_distrito` (`id_dist`, `id_prov`, `id_dep`, `nombre`) VALUES
('06', '01', '14', 'Comas'),
('06', '01', '15', 'Napo'),
('06', '01', '17', 'Samegua'),
('06', '01', '18', 'Ninacaca'),
('06', '01', '19', 'La Union'),
('06', '01', '20', 'Chucuito'),
('06', '01', '21', 'Yantalo'),
('06', '01', '23', 'San Juan de La Virgen'),
('06', '01', '24', 'Ventanilla'),
('06', '01', '25', 'Nueva Requena'),
('06', '02', '01', 'Imaza'),
('06', '02', '02', 'La Merced'),
('06', '02', '03', 'Chapimarca'),
('06', '02', '04', 'Coporaque'),
('06', '02', '05', 'Los Morochucos'),
('06', '02', '07', 'Sangarara'),
('06', '02', '08', 'Paucara'),
('06', '02', '09', 'San Francisco'),
('06', '02', '10', 'San Pedro de Huacarpana'),
('06', '02', '11', 'Chambara'),
('06', '02', '12', 'Uchumarca'),
('06', '02', '13', 'Manuel Antonio Mesones Muro'),
('06', '02', '14', 'Gorgor'),
('06', '02', '15', 'Lagunas'),
('06', '02', '17', 'Lloque'),
('06', '02', '18', 'Santa Ana de Tusi'),
('06', '02', '19', 'Sapillica'),
('06', '02', '20', 'Chupa'),
('06', '02', '21', 'El Eslabon'),
('06', '02', '22', 'Estique'),
('06', '03', '01', 'Florida'),
('06', '03', '03', 'Kishuara'),
('06', '03', '04', 'Ocoña'),
('06', '03', '06', 'Jose Galvez'),
('06', '03', '07', 'Pucyura'),
('06', '03', '08', 'Huayllay Grande'),
('06', '03', '11', 'El Mantaro'),
('06', '03', '12', 'Sanagoran'),
('06', '03', '13', 'Morrope'),
('06', '03', '14', 'San Buenaventura'),
('06', '03', '18', 'Pozuzo'),
('06', '03', '19', 'El Carmen de La Frontera'),
('06', '03', '20', 'Crucero'),
('06', '03', '21', 'Pinto Recodo'),
('06', '04', '01', 'Inguilpata'),
('06', '04', '02', 'Marcara'),
('06', '04', '03', 'Pachaconas'),
('06', '04', '04', 'Cahuacho'),
('06', '04', '05', 'Tambo'),
('06', '04', '06', 'Cupisnique'),
('06', '04', '07', 'San Salvador'),
('06', '04', '08', 'Cocas'),
('06', '04', '09', 'Miraflores'),
('06', '04', '10', 'San Andres'),
('06', '04', '14', 'Imperial'),
('06', '04', '15', 'Puinahua'),
('06', '04', '19', 'Santa Catalina de Mossa'),
('06', '04', '20', 'Pisacoma'),
('06', '04', '22', 'Camilaca'),
('06', '05', '01', 'Longar'),
('06', '05', '03', 'Challhuahuacho'),
('06', '05', '04', 'Choco'),
('06', '05', '05', 'Chaviña'),
('06', '05', '06', 'Pimpingos'),
('06', '05', '07', 'Pampamarca'),
('06', '05', '08', 'Colcabamba'),
('06', '05', '11', 'Palca'),
('06', '05', '12', 'Pacasmayo'),
('06', '05', '14', 'Hualmay'),
('06', '05', '15', 'Inahuaya'),
('06', '05', '19', 'Tamarindo'),
('06', '05', '20', 'Pusi'),
('06', '05', '21', 'Elias Soplin Vargas'),
('06', '06', '02', 'Yanac'),
('06', '06', '03', 'Micaela Bastidas'),
('06', '06', '04', 'Salamanca'),
('06', '06', '06', 'Chiguirip'),
('06', '06', '07', 'San Pablo'),
('06', '06', '08', 'Ocoyo'),
('06', '06', '09', 'Jose Crespo y Castillo'),
('06', '06', '11', 'Paccha'),
('06', '06', '12', 'Huayo'),
('06', '06', '14', 'Cuenca'),
('06', '06', '19', 'Querecotillo'),
('06', '06', '20', 'Palca'),
('06', '06', '21', 'Chazuta'),
('06', '07', '01', 'Lonya Grande'),
('06', '07', '02', 'Pamparomas'),
('06', '07', '03', 'Huaccana'),
('06', '07', '04', 'Punta de Bombon'),
('06', '07', '05', 'Cayara'),
('06', '07', '07', 'Llusco'),
('06', '07', '08', 'Locroja'),
('06', '07', '09', 'Umari'),
('06', '07', '11', 'Pangoa'),
('06', '07', '12', 'Santa Cruz de Chuca'),
('06', '07', '14', 'Cacra'),
('06', '07', '15', 'Pastaza'),
('06', '07', '19', 'Los Organos'),
('06', '07', '20', 'Nuñoa');
INSERT INTO `tb_distrito` (`id_dist`, `id_prov`, `id_dep`, `nombre`) VALUES
('06', '07', '21', 'Bajo Biavo'),
('06', '08', '02', 'Huacchis'),
('06', '08', '04', 'Puyca'),
('06', '08', '06', 'Pucara'),
('06', '08', '07', 'Pichigua'),
('06', '08', '11', 'Perene'),
('06', '08', '12', 'Paijan'),
('06', '08', '14', 'Ihuari'),
('06', '08', '19', 'Rinconada Llicuar'),
('06', '08', '20', 'Patambuco'),
('06', '09', '02', 'Llumpa'),
('06', '09', '05', 'Huambalpa'),
('06', '09', '06', 'Pulan'),
('06', '09', '07', 'Santa Teresa'),
('06', '09', '11', 'San Juan de Yscos'),
('06', '09', '21', 'San Cristobal'),
('06', '10', '02', 'Lacabamba'),
('06', '10', '05', 'Oyolo'),
('06', '10', '06', 'Niepos'),
('06', '10', '07', 'Omacha'),
('06', '10', '09', 'Rondos'),
('06', '10', '14', 'Cochamarca'),
('06', '10', '20', 'Ollaraya'),
('06', '11', '05', 'Santiago de Paucaray'),
('06', '11', '06', 'San Jose de Lourdes'),
('06', '11', '07', 'Huancarani'),
('06', '11', '09', 'Obas'),
('06', '12', '02', 'Pararin'),
('06', '12', '06', 'Jose Sabogal'),
('06', '12', '07', 'Cusipata'),
('06', '13', '02', 'Samanco'),
('06', '13', '07', 'Ollantaytambo'),
('06', '14', '02', 'Sicsibamba'),
('06', '15', '02', 'Ranrahirca'),
('06', '16', '02', 'San Juan de Rontoy'),
('06', '20', '02', 'Llipa'),
('07', '01', '01', 'Granada'),
('07', '01', '02', 'La Libertad'),
('07', '01', '03', 'Pichirhua'),
('07', '01', '04', 'Miraflores'),
('07', '01', '05', 'San Juan Bautista'),
('07', '01', '06', 'Los Baños del Inca'),
('07', '01', '07', 'Saylla'),
('07', '01', '09', 'San Pedro de Chaulan'),
('07', '01', '10', 'San Jose de los Molinos'),
('07', '01', '11', 'Chicche'),
('07', '01', '12', 'Victor Larco Herrera'),
('07', '01', '13', 'Nueva Arica'),
('07', '01', '14', 'Chaclacayo'),
('07', '01', '15', 'Putumayo'),
('07', '01', '18', 'Pallanchacra'),
('07', '01', '19', 'Las Lomas'),
('07', '01', '20', 'Huata'),
('07', '01', '22', 'Pachia'),
('07', '01', '25', 'Manantay'),
('07', '02', '03', 'Huayllo'),
('07', '02', '04', 'Huambo'),
('07', '02', '05', 'Paras'),
('07', '02', '07', 'Mosoc Llacta'),
('07', '02', '08', 'Pomacocha'),
('07', '02', '09', 'San Rafael'),
('07', '02', '10', 'Sunampe'),
('07', '02', '11', 'Heroinas Toledo'),
('07', '02', '14', 'Huancapon'),
('07', '02', '17', 'Matalaque'),
('07', '02', '18', 'Tapuc'),
('07', '02', '19', 'Sicchez'),
('07', '02', '20', 'Jose Domingo Choquehuanca'),
('07', '02', '22', 'Estique-Pampa'),
('07', '03', '01', 'Recta'),
('07', '03', '03', 'Pacobamba'),
('07', '03', '04', 'Quilca'),
('07', '03', '05', 'Santillana'),
('07', '03', '06', 'Miguel Iglesias'),
('07', '03', '07', 'Zurite'),
('07', '03', '08', 'Huanca-Huanca'),
('07', '03', '09', 'Chuquis'),
('07', '03', '11', 'Huamali'),
('07', '03', '12', 'Sarin'),
('07', '03', '13', 'Motupe'),
('07', '03', '14', 'Santa Rosa de Quives'),
('07', '03', '18', 'Palcazu'),
('07', '03', '19', 'San Miguel de El Faique'),
('07', '03', '20', 'Ituata'),
('07', '03', '21', 'Rumisapa'),
('07', '04', '01', 'Longuita'),
('07', '04', '02', 'Pariahuanca'),
('07', '04', '03', 'Sabaino'),
('07', '04', '04', 'Chala'),
('07', '04', '05', 'Luis Carranza'),
('07', '04', '06', 'Tantarica'),
('07', '04', '07', 'Taray'),
('07', '04', '09', 'Monzon'),
('07', '04', '10', 'San Clemente'),
('07', '04', '14', 'Lunahuana'),
('07', '04', '15', 'Saquena'),
('07', '04', '19', 'Santo Domingo'),
('07', '04', '20', 'Pomata'),
('07', '05', '01', 'Milpuc'),
('07', '05', '04', 'Huancarqui');
INSERT INTO `tb_distrito` (`id_dist`, `id_prov`, `id_dep`, `nombre`) VALUES
('07', '05', '06', 'Querocotillo'),
('07', '05', '07', 'Quehue'),
('07', '05', '11', 'Palcamayo'),
('07', '05', '14', 'Huaura'),
('07', '05', '19', 'Vichayal'),
('07', '05', '20', 'Rosaspata'),
('07', '05', '21', 'San Fernando'),
('07', '06', '02', 'Yupan'),
('07', '06', '03', 'Progreso'),
('07', '06', '04', 'Yanaquihua'),
('07', '06', '06', 'Chimban'),
('07', '06', '07', 'San Pedro'),
('07', '06', '08', 'Pilpichaca'),
('07', '06', '11', 'Santa Barbara de Carhuacayan'),
('07', '06', '12', 'Ongon'),
('07', '06', '14', 'Chicla'),
('07', '06', '19', 'Salitral'),
('07', '06', '20', 'Paratia'),
('07', '06', '21', 'Chipurana'),
('07', '07', '01', 'Yamon'),
('07', '07', '02', 'Pueblo Libre'),
('07', '07', '03', 'Uranmarca'),
('07', '07', '05', 'Colca'),
('07', '07', '07', 'Quiñota'),
('07', '07', '08', 'Paucarbamba'),
('07', '07', '11', 'Rio Negro'),
('07', '07', '12', 'Sitabamba'),
('07', '07', '14', 'Carania'),
('07', '07', '20', 'Orurillo'),
('07', '08', '02', 'Huantar'),
('07', '08', '04', 'Quechualla'),
('07', '08', '06', 'Sallique'),
('07', '08', '07', 'Suyckutambo'),
('07', '08', '12', 'Razuri'),
('07', '08', '14', 'Lampian'),
('07', '08', '20', 'Quiaca'),
('07', '09', '02', 'Musga'),
('07', '09', '05', 'Saurama'),
('07', '09', '06', 'Sexi'),
('07', '09', '07', 'Vilcabamba'),
('07', '09', '11', 'San Juan de Jarpa'),
('07', '09', '21', 'San Hilarion'),
('07', '10', '02', 'Llapo'),
('07', '10', '05', 'Pararca'),
('07', '10', '06', 'San Gregorio'),
('07', '10', '07', 'Yaurisque'),
('07', '10', '09', 'Jivia'),
('07', '10', '20', 'Tinicachi'),
('07', '11', '05', 'San Pedro de Larcay'),
('07', '11', '06', 'Tabaconas'),
('07', '11', '09', 'Pampamarca'),
('07', '12', '02', 'Tapacocha'),
('07', '12', '06', 'Chancay'),
('07', '12', '07', 'Huaro'),
('07', '13', '02', 'Santa'),
('07', '13', '07', 'Yucay'),
('07', '14', '02', 'Acobamba'),
('07', '15', '02', 'Shupluy'),
('07', '20', '02', 'Ocros'),
('08', '01', '01', 'Huancas'),
('08', '01', '02', 'Olleros'),
('08', '01', '03', 'San Pedro de Cachora'),
('08', '01', '04', 'Mollebaya'),
('08', '01', '05', 'Santiago de Pischa'),
('08', '01', '06', 'Llacanora'),
('08', '01', '07', 'Wanchaq'),
('08', '01', '08', 'Huayllahuara'),
('08', '01', '09', 'Santa Maria del Valle'),
('08', '01', '10', 'San Juan Bautista'),
('08', '01', '11', 'Chilca'),
('08', '01', '13', 'Oyotun'),
('08', '01', '14', 'Chorrillos'),
('08', '01', '15', 'Torres Causana'),
('08', '01', '18', 'Paucartambo'),
('08', '01', '20', 'Mañazo'),
('08', '01', '22', 'Palca'),
('08', '02', '02', 'Succha'),
('08', '02', '03', 'Lucre'),
('08', '02', '04', 'Huanca'),
('08', '02', '05', 'Totos'),
('08', '02', '08', 'Rosario'),
('08', '02', '09', 'Tomay Kichwa'),
('08', '02', '10', 'Tambo de Mora'),
('08', '02', '11', 'Manzanares'),
('08', '02', '14', 'Manas'),
('08', '02', '17', 'Puquina'),
('08', '02', '18', 'Vilcabamba'),
('08', '02', '19', 'Suyo'),
('08', '02', '20', 'Muñani'),
('08', '03', '01', 'San Carlos'),
('08', '03', '03', 'Pampachiri'),
('08', '03', '04', 'Samuel Pastor'),
('08', '03', '05', 'Sivia'),
('08', '03', '06', 'Oxamarca'),
('08', '03', '07', 'Cachimayo'),
('08', '03', '08', 'Julcamarca'),
('08', '03', '11', 'Huaripampa'),
('08', '03', '12', 'Sartimbamba'),
('08', '03', '13', 'Olmos'),
('08', '03', '18', 'Constitución');
INSERT INTO `tb_distrito` (`id_dist`, `id_prov`, `id_dep`, `nombre`) VALUES
('08', '03', '19', 'Lalaquiz'),
('08', '03', '20', 'Ollachea'),
('08', '04', '01', 'Lonya Chico'),
('08', '04', '02', 'San Miguel de Aco'),
('08', '04', '04', 'Chaparra'),
('08', '04', '05', 'Santa Rosa'),
('08', '04', '06', 'Yonan'),
('08', '04', '07', 'Yanatile'),
('08', '04', '08', 'Chupamarca'),
('08', '04', '09', 'Punchao'),
('08', '04', '10', 'Tupac Amaru Inca'),
('08', '04', '12', 'Paranday'),
('08', '04', '14', 'Mala'),
('08', '04', '15', 'Soplin'),
('08', '04', '19', 'La Matanza'),
('08', '05', '01', 'Mariscal Benavides'),
('08', '05', '04', 'Machaguay'),
('08', '05', '05', 'Chipao'),
('08', '05', '06', 'San Andres de Cutervo'),
('08', '05', '07', 'Tupac Amaru'),
('08', '05', '11', 'San Pedro de Cajas'),
('08', '05', '12', 'San Jose'),
('08', '05', '14', 'Leoncio Prado'),
('08', '05', '20', 'Taraco'),
('08', '05', '21', 'Pardo Miguel'),
('08', '06', '03', 'Pataypampa'),
('08', '06', '04', 'Rio Grande'),
('08', '06', '05', 'Pacapausa'),
('08', '06', '06', 'Huambos'),
('08', '06', '07', 'Tinta'),
('08', '06', '08', 'Querco'),
('08', '06', '11', 'Suitucancha'),
('08', '06', '12', 'Parcoy'),
('08', '06', '14', 'Huanza'),
('08', '06', '19', 'Ignacio Escudero'),
('08', '06', '20', 'Pucara'),
('08', '06', '21', 'El Porvenir'),
('08', '07', '02', 'Santa Cruz'),
('08', '07', '03', 'Ranracancha'),
('08', '07', '05', 'Huaya'),
('08', '07', '07', 'Velille'),
('08', '07', '08', 'San Miguel de Mayocc'),
('08', '07', '11', 'Rio Tambo'),
('08', '07', '12', 'Angasmarca'),
('08', '07', '14', 'Cochas'),
('08', '07', '20', 'Santa Rosa'),
('08', '08', '02', 'Masin'),
('08', '08', '04', 'Sayla'),
('08', '08', '06', 'San Felipe'),
('08', '08', '07', 'Alto Pichigua'),
('08', '08', '12', 'Casa Grande'),
('08', '08', '14', 'Pacaraos'),
('08', '08', '20', 'San Juan del Oro'),
('08', '09', '02', 'Eleazar Guzman Barron'),
('08', '09', '05', 'Independencia'),
('08', '09', '06', 'Uticyacu'),
('08', '09', '07', 'Quellouno'),
('08', '09', '11', 'Tres de Diciembre'),
('08', '09', '21', 'Tingo de Ponasa'),
('08', '10', '02', 'Pallasca'),
('08', '10', '05', 'San Javier de Alpabamba'),
('08', '10', '06', 'San Silvestre de Cochan'),
('08', '10', '07', 'Paccaritambo'),
('08', '11', '05', 'Soras'),
('08', '11', '09', 'Choras'),
('08', '12', '02', 'Ticapampa'),
('08', '12', '07', 'Lucre'),
('08', '13', '02', 'Coishco'),
('08', '14', '02', 'Cashapampa'),
('08', '15', '02', 'Yanama'),
('08', '20', '02', 'San Cristobal de Rajan'),
('09', '01', '01', 'La Jalca'),
('09', '01', '02', 'Pampas'),
('09', '01', '03', 'Tamburco'),
('09', '01', '04', 'Paucarpata'),
('09', '01', '05', 'Vinchos'),
('09', '01', '06', 'Magdalena'),
('09', '01', '08', 'Izcuchaca'),
('09', '01', '09', 'Yarumayo'),
('09', '01', '10', 'Santiago'),
('09', '01', '11', 'Chongos Alto'),
('09', '01', '12', 'Poroto'),
('09', '01', '13', 'Picsi'),
('09', '01', '14', 'La Victoria'),
('09', '01', '18', 'San Francisco de Asis de Yarusyacan'),
('09', '01', '19', 'Tambo Grande'),
('09', '01', '20', 'Paucarcolla'),
('09', '01', '22', 'Pocollay'),
('09', '02', '03', 'Pocohuanca'),
('09', '02', '04', 'Ichupampa'),
('09', '02', '10', 'Alto Laran'),
('09', '02', '11', 'Mariscal Castilla'),
('09', '02', '17', 'Quinistaquillas'),
('09', '02', '19', 'Jilili'),
('09', '03', '01', 'Shipasbamba'),
('09', '03', '03', 'San Antonio de Cachi'),
('09', '03', '05', 'Llochegua'),
('09', '03', '06', 'Sorochuco'),
('09', '03', '07', 'Ancahuasi'),
('09', '03', '08', 'San Antonio de Antaparco');
INSERT INTO `tb_distrito` (`id_dist`, `id_prov`, `id_dep`, `nombre`) VALUES
('09', '03', '11', 'Huertas'),
('09', '03', '13', 'Pacora'),
('09', '03', '20', 'San Gaban'),
('09', '04', '01', 'Luya'),
('09', '04', '02', 'Shilla'),
('09', '04', '04', 'Huanuhuanu'),
('09', '04', '05', 'Samugari'),
('09', '04', '06', 'Santa Cruz de Toled'),
('09', '04', '08', 'Huachos'),
('09', '04', '09', 'Puños'),
('09', '04', '12', 'Salpo'),
('09', '04', '14', 'Nuevo Imperial'),
('09', '04', '15', 'Tapiche'),
('09', '04', '19', 'Yamango'),
('09', '05', '01', 'Omia'),
('09', '05', '04', 'Orcopampa'),
('09', '05', '06', 'San Juan de Cutervo'),
('09', '05', '08', 'Daniel Hernandez'),
('09', '05', '11', 'Tapo'),
('09', '05', '14', 'Paccho'),
('09', '05', '20', 'Vilque Chico'),
('09', '05', '21', 'Awajun'),
('09', '06', '03', 'San Antonio'),
('09', '06', '06', 'Lajas'),
('09', '06', '08', 'Quito-Arma'),
('09', '06', '11', 'Yauli'),
('09', '06', '12', 'Pataz'),
('09', '06', '14', 'Huarochiri'),
('09', '06', '20', 'Santa Lucia'),
('09', '06', '21', 'Huimbayoc'),
('09', '07', '02', 'Yuracmarca'),
('09', '07', '05', 'Huamanquiquia'),
('09', '07', '08', 'San Pedro de Coris'),
('09', '07', '14', 'Colonia'),
('09', '07', '20', 'Umachiri'),
('09', '08', '02', 'Paucas'),
('09', '08', '04', 'Tauria'),
('09', '08', '06', 'San Jose del Alto'),
('09', '08', '14', 'San Miguel de Acos'),
('09', '09', '06', 'Yauyucan'),
('09', '09', '07', 'Kimbiri'),
('09', '09', '11', 'Yanacancha'),
('09', '09', '21', 'Tres Unidos'),
('09', '10', '02', 'Pampas'),
('09', '10', '05', 'San Jose de Ushua'),
('09', '10', '06', 'El Prado'),
('09', '10', '07', 'Pillpinto'),
('09', '11', '05', 'Huacaña'),
('09', '12', '02', 'Llacllin'),
('09', '12', '07', 'Marcapata'),
('09', '13', '02', 'Nuevo Chimbote'),
('09', '14', '02', 'Ragash'),
('09', '20', '02', 'San Pedro'),
('10', '01', '01', 'Leimebamba'),
('10', '01', '02', 'Pariacoto'),
('10', '01', '04', 'Pocsi'),
('10', '01', '05', 'Tambillo'),
('10', '01', '06', 'Matara'),
('10', '01', '08', 'Laria'),
('10', '01', '09', 'Amarilis'),
('10', '01', '10', 'Subtanjalla'),
('10', '01', '12', 'El Porvenir'),
('10', '01', '13', 'Pimentel'),
('10', '01', '14', 'La Molina'),
('10', '01', '15', 'Indiana'),
('10', '01', '18', 'Simon Bolivar'),
('10', '01', '20', 'Pichacani'),
('10', '01', '22', 'Sama'),
('10', '02', '03', 'Sañayca'),
('10', '02', '04', 'Lari'),
('10', '02', '10', 'Pueblo Nuevo'),
('10', '02', '11', 'Matahuasi'),
('10', '02', '15', 'Santa Cruz'),
('10', '02', '17', 'Ubinas'),
('10', '02', '19', 'Paimas'),
('10', '02', '20', 'Potoni'),
('10', '02', '22', 'Sitajara'),
('10', '03', '01', 'Valera'),
('10', '03', '02', 'Huayllacayan'),
('10', '03', '03', 'San Jeronimo'),
('10', '03', '06', 'Sucre'),
('10', '03', '08', 'Santo Tomas de Pata'),
('10', '03', '11', 'Janjaillo'),
('10', '03', '13', 'Salas'),
('10', '03', '20', 'Usicayos'),
('10', '04', '01', 'Luya Viejo'),
('10', '04', '02', 'Tinco'),
('10', '04', '04', 'Jaqui'),
('10', '04', '08', 'Huamatambo'),
('10', '04', '09', 'Singa'),
('10', '04', '12', 'Sinsicap'),
('10', '04', '14', 'Pacaran'),
('10', '04', '15', 'Jenaro Herrera'),
('10', '04', '19', 'San Juan de Bigote'),
('10', '04', '20', 'Zepita'),
('10', '05', '01', 'Santa Rosa'),
('10', '05', '04', 'Pampacolca'),
('10', '05', '05', 'Huac-Huas'),
('10', '05', '06', 'San Luis de Lucma'),
('10', '06', '03', 'Turpay');
INSERT INTO `tb_distrito` (`id_dist`, `id_prov`, `id_dep`, `nombre`) VALUES
('10', '06', '06', 'Llama'),
('10', '06', '08', 'San Antonio de Cusicancha'),
('10', '06', '11', 'Santa Rosa de Sacco'),
('10', '06', '12', 'Pias'),
('10', '06', '14', 'Lahuaytambo'),
('10', '06', '20', 'Vilavila'),
('10', '06', '21', 'Juan Guerra'),
('10', '07', '02', 'Santo Toribio'),
('10', '07', '05', 'Huancaraylla'),
('10', '07', '08', 'Pachamarca'),
('10', '07', '14', 'Chocos'),
('10', '08', '02', 'Ponto'),
('10', '08', '04', 'Tomepampa'),
('10', '08', '06', 'Santa Rosa'),
('10', '08', '14', 'Veintisiete de Noviembre'),
('10', '08', '20', 'Yanahuaya'),
('10', '09', '06', 'Andabamba'),
('10', '09', '07', 'Pichari'),
('10', '09', '21', 'Shamboyacu'),
('10', '10', '02', 'Santa Rosa'),
('10', '10', '05', 'Sara Sara'),
('10', '10', '06', 'Union Agua Blanca'),
('10', '11', '05', 'Chilcayoc'),
('10', '12', '02', 'Catac'),
('10', '12', '07', 'Ocongate'),
('10', '14', '02', 'San Juan'),
('10', '20', '02', 'Santiago de Chilcas'),
('11', '01', '01', 'Levanto'),
('11', '01', '02', 'Pira'),
('11', '01', '04', 'Polobaya'),
('11', '01', '05', 'Acocro'),
('11', '01', '06', 'Namora'),
('11', '01', '08', 'Manta'),
('11', '01', '09', 'Pillco Marca'),
('11', '01', '10', 'Yauca del Rosario'),
('11', '01', '12', 'La Esperanza'),
('11', '01', '13', 'Reque'),
('11', '01', '14', 'Lince'),
('11', '01', '15', 'Punchana'),
('11', '01', '18', 'Ticlacayan'),
('11', '01', '20', 'San Antonio'),
('11', '01', '22', 'Alto de La Alianza'),
('11', '02', '03', 'Soraya'),
('11', '02', '04', 'Lluta'),
('11', '02', '05', 'Maria Parado de Bellido'),
('11', '02', '10', 'San Juan de Yanac'),
('11', '02', '11', 'Mito'),
('11', '02', '15', 'Teniente Cesar Lopez Rojas'),
('11', '02', '17', 'Yunga'),
('11', '02', '22', 'Susapaya'),
('11', '03', '01', 'Yambrasbamba'),
('11', '03', '02', 'Huasta'),
('11', '03', '03', 'Talavera'),
('11', '03', '06', 'Utco'),
('11', '03', '08', 'Secclla'),
('11', '03', '11', 'Julcan'),
('11', '03', '13', 'San Jose'),
('11', '03', '21', 'Shanao'),
('11', '04', '01', 'Maria'),
('11', '04', '02', 'Yungar'),
('11', '04', '04', 'Lomas'),
('11', '04', '09', 'Tantamayo'),
('11', '04', '12', 'Usquil'),
('11', '04', '14', 'Quilmana'),
('11', '04', '15', 'Yaquerana'),
('11', '05', '01', 'Totora'),
('11', '05', '04', 'Tipan'),
('11', '05', '05', 'Laramate'),
('11', '05', '06', 'Santa Cruz'),
('11', '05', '08', 'Huachocolpa'),
('11', '05', '14', 'Santa Leonor'),
('11', '05', '20', 'Huatasani'),
('11', '06', '03', 'Vilcabamba'),
('11', '06', '05', 'Pullo'),
('11', '06', '06', 'Miracosta'),
('11', '06', '08', 'San Francisco de Sangayaico'),
('11', '06', '12', 'Taurija'),
('11', '06', '14', 'Langa'),
('11', '06', '21', 'Morales'),
('11', '07', '08', 'Cosme'),
('11', '07', '14', 'Huampara'),
('11', '08', '02', 'Rahuapampa'),
('11', '08', '04', 'Toro'),
('11', '08', '06', 'Las Pirias'),
('11', '08', '14', 'Santa Cruz de Andamarca'),
('11', '08', '20', 'Alto Inambari'),
('11', '09', '06', 'Saucepampa'),
('11', '10', '02', 'Tauca'),
('11', '10', '06', 'Tongod'),
('11', '11', '05', 'Morcolla'),
('11', '12', '07', 'Oropesa'),
('12', '01', '01', 'Magdalena'),
('12', '01', '02', 'Tarica'),
('12', '01', '04', 'Quequeña'),
('12', '01', '05', 'Socos'),
('12', '01', '06', 'San Juan'),
('12', '01', '08', 'Mariscal Caceres'),
('12', '01', '09', 'Yacus'),
('12', '01', '10', 'Tate'),
('12', '01', '11', 'Chupuro');
INSERT INTO `tb_distrito` (`id_dist`, `id_prov`, `id_dep`, `nombre`) VALUES
('12', '01', '12', 'Florencia de Mora'),
('12', '01', '13', 'Jose Leonardo Ortiz'),
('12', '01', '14', 'Lurigancho'),
('12', '01', '15', 'Belen'),
('12', '01', '18', 'Tinyahuarco'),
('12', '01', '20', 'Tiquillaca'),
('12', '01', '22', 'Ciudad Nueva'),
('12', '02', '03', 'Tapairihua'),
('12', '02', '04', 'Maca'),
('12', '02', '11', 'Nueve de Julio'),
('12', '02', '20', 'Saman'),
('12', '02', '22', 'Tarucachi'),
('12', '03', '01', 'Jazan'),
('12', '03', '03', 'Turpo'),
('12', '03', '06', 'La Libertad de Pallan'),
('12', '03', '08', 'Ccochaccasa'),
('12', '03', '09', 'Marias'),
('12', '03', '11', 'Leonor Ordoñez'),
('12', '03', '13', 'Tucume'),
('12', '04', '01', 'Ocalli'),
('12', '04', '04', 'Quicacha'),
('12', '04', '14', 'San Antonio'),
('12', '04', '20', 'Kelluyo'),
('12', '05', '01', 'Vista Alegre'),
('12', '05', '04', 'Uraca'),
('12', '05', '05', 'Leoncio Prado'),
('12', '05', '06', 'Santo Domingo de La Capilla'),
('12', '05', '08', 'Huaribamba'),
('12', '05', '14', 'Santa Maria'),
('12', '06', '03', 'Virundo'),
('12', '06', '05', 'Puyusca'),
('12', '06', '06', 'Paccha'),
('12', '06', '08', 'San Isidro'),
('12', '06', '12', 'Urpay'),
('12', '06', '14', 'Mariatana'),
('12', '06', '21', 'Papaplaya'),
('12', '07', '14', 'Huancaya'),
('12', '08', '02', 'Rapayan'),
('12', '08', '06', 'Huabal'),
('12', '08', '14', 'Sumbilca'),
('12', '08', '20', 'San Pedro de Putina Punco'),
('12', '10', '06', 'Catilluc'),
('12', '12', '07', 'Quiquijana'),
('13', '01', '01', 'Mariscal Castilla'),
('13', '01', '04', 'Sabandia'),
('13', '01', '05', 'Ocros'),
('13', '01', '08', 'Moya'),
('13', '01', '10', 'Pachacutec'),
('13', '01', '11', 'El Tambo'),
('13', '01', '13', 'Santa Rosa'),
('13', '01', '14', 'Lurin'),
('13', '01', '15', 'San Juan Bautista'),
('13', '01', '18', 'Vicco'),
('13', '01', '19', 'Cura Mori'),
('13', '01', '20', 'Vilque'),
('13', '01', '22', 'Coronel Gregorio Albarracin Lanchipa'),
('13', '02', '03', 'Tintay'),
('13', '02', '04', 'Madrigal'),
('13', '02', '11', 'Orcotuna'),
('13', '02', '20', 'San Anton'),
('13', '02', '22', 'Ticaco'),
('13', '03', '02', 'Mangas'),
('13', '03', '03', 'Pacucha'),
('13', '03', '11', 'Llocllapampa'),
('13', '03', '21', 'Tabalosos'),
('13', '04', '01', 'Ocumal'),
('13', '04', '04', 'Yauca'),
('13', '04', '12', 'Mache'),
('13', '04', '14', 'San Luis'),
('13', '05', '04', 'Uñon'),
('13', '05', '05', 'Lucanas'),
('13', '05', '06', 'Santo Tomas'),
('13', '05', '14', 'Sayan'),
('13', '06', '03', 'Santa Rosa'),
('13', '06', '06', 'Pion'),
('13', '06', '08', 'Santiago de Chocorvos'),
('13', '06', '12', 'Santiago de Challas'),
('13', '06', '14', 'Ricardo Palma'),
('13', '07', '05', 'Sarhua'),
('13', '07', '14', 'Huangascar'),
('13', '08', '02', 'San Marcos'),
('13', '10', '06', 'Bolivar'),
('14', '01', '01', 'Molinopampa'),
('14', '01', '04', 'Sachaca'),
('14', '01', '05', 'Pacaycasa'),
('14', '01', '08', 'Nuevo Occoro'),
('14', '01', '10', 'Ocucaje'),
('14', '01', '11', 'Huacrapuquio'),
('14', '01', '13', 'Saña'),
('14', '01', '14', 'Magdalena del Mar'),
('14', '01', '15', 'Teniente Manuel Clavero'),
('14', '01', '18', 'Yanacancha'),
('14', '01', '19', 'El Tallan'),
('14', '01', '20', 'Plateria'),
('14', '02', '03', 'Toraya'),
('14', '02', '04', 'San Antonio de Chuca'),
('14', '02', '11', 'Santa Rosa de Ocopa'),
('14', '02', '20', 'San Jose'),
('14', '03', '03', 'Pomacocha'),
('14', '03', '09', 'Pachas');
INSERT INTO `tb_distrito` (`id_dist`, `id_prov`, `id_dep`, `nombre`) VALUES
('14', '03', '11', 'Marco'),
('14', '03', '21', 'Zapatero'),
('14', '04', '01', 'Pisuquia'),
('14', '04', '08', 'Mollepampa'),
('14', '04', '14', 'Santa Cruz de Flores'),
('14', '05', '04', 'Viraco'),
('14', '05', '05', 'Llauta'),
('14', '05', '06', 'Socota'),
('14', '06', '03', 'Curasco'),
('14', '06', '06', 'Querocoto'),
('14', '06', '08', 'Santiago de Quirahuara'),
('14', '06', '14', 'San Andres de Tupicocha'),
('14', '07', '05', 'Vilcanchos'),
('14', '07', '14', 'Huantan'),
('14', '08', '02', 'San Pedro de Chana'),
('15', '01', '01', 'Montevideo'),
('15', '01', '04', 'San Juan de Siguas'),
('15', '01', '05', 'Jesus Nazareno'),
('15', '01', '08', 'Palca'),
('15', '01', '13', 'La Victoria'),
('15', '01', '14', 'Miraflores'),
('15', '01', '20', 'Amantani'),
('15', '02', '03', 'Yanaca'),
('15', '02', '04', 'Sibayo'),
('15', '02', '11', 'San Jose de Quero'),
('15', '02', '20', 'San Juan de Salinas'),
('15', '03', '02', 'Pacllon'),
('15', '03', '03', 'Santa Maria de Chicmo'),
('15', '03', '11', 'Masma'),
('15', '03', '21', 'Alonso de Alvarado'),
('15', '04', '01', 'San Cristobal'),
('15', '04', '14', 'Zuñiga'),
('15', '05', '06', 'Toribio Casanova'),
('15', '05', '08', 'Ñahuimpuquio'),
('15', '06', '05', 'San Francisco de Ravacayco'),
('15', '06', '06', 'Tacabamba'),
('15', '06', '08', 'Santo Domingo de Capillas'),
('15', '06', '14', 'San Antonio'),
('15', '07', '05', 'Asquipata'),
('15', '07', '14', 'Huañec'),
('15', '08', '02', 'Uco'),
('16', '01', '01', 'Olleros'),
('16', '01', '04', 'San Juan de Tarucani'),
('16', '01', '08', 'Pilchaca'),
('16', '01', '11', 'Hualhuas'),
('16', '01', '13', 'Cayalti'),
('16', '01', '14', 'Pachacamac'),
('16', '02', '03', 'San Juan de Chacña'),
('16', '02', '04', 'Tapay'),
('16', '02', '20', 'Santiago de Pupuja'),
('16', '03', '03', 'Tumay Huaraca'),
('16', '03', '09', 'Quivilla'),
('16', '03', '11', 'Molinos'),
('16', '03', '21', 'San Roque de Cumbaza'),
('16', '04', '01', 'San Francisco del Yeso'),
('16', '04', '14', 'Asia'),
('16', '05', '05', 'Ocaña'),
('16', '05', '14', 'Vegueta'),
('16', '06', '05', 'Upahuacho'),
('16', '06', '06', 'Tocmoche'),
('16', '06', '08', 'Tambo'),
('16', '06', '14', 'San Bartolome'),
('16', '06', '21', 'San Antonio'),
('16', '07', '14', 'Laraos'),
('16', '08', '02', 'Anra'),
('17', '01', '01', 'Quinjalca'),
('17', '01', '04', 'Santa Isabel de Siguas'),
('17', '01', '08', 'Vilca'),
('17', '01', '13', 'Patapo'),
('17', '01', '14', 'Pueblo Libre'),
('17', '02', '03', 'Justo Apu Sahuaraura'),
('17', '02', '04', 'Tisco'),
('17', '02', '20', 'Tirapata'),
('17', '03', '02', 'San Miguel de Corpanqui'),
('17', '03', '03', 'Huayana'),
('17', '03', '09', 'Ripan'),
('17', '03', '11', 'Monobamba'),
('17', '04', '01', 'San Jeronimo'),
('17', '05', '05', 'Otoca'),
('17', '05', '08', 'Pazos'),
('17', '06', '06', 'San Juan de Licupis'),
('17', '06', '14', 'San Damian'),
('17', '07', '14', 'Lincha'),
('18', '01', '01', 'San Francisco de Daguas'),
('18', '01', '04', 'Santa Rita de Siguas'),
('18', '01', '08', 'Yauli'),
('18', '01', '11', 'Huancan'),
('18', '01', '13', 'Pomalca'),
('18', '01', '14', 'Pucusana'),
('18', '02', '04', 'Tuti'),
('18', '03', '03', 'San Miguel de Chaccrampa'),
('18', '03', '11', 'Muqui'),
('18', '04', '01', 'San Juan de Lopecancha'),
('18', '05', '08', 'Quishuar'),
('18', '06', '06', 'Choropampa'),
('18', '06', '14', 'Sangallaya'),
('18', '07', '14', 'Miraflores'),
('19', '01', '01', 'San Isidro de Maino'),
('19', '01', '04', 'Socabaya'),
('19', '01', '08', 'Ascension');
INSERT INTO `tb_distrito` (`id_dist`, `id_prov`, `id_dep`, `nombre`) VALUES
('19', '01', '11', 'Huasicancha'),
('19', '01', '13', 'Pucala'),
('19', '01', '14', 'Puente Piedra'),
('19', '02', '04', 'Yanque'),
('19', '03', '03', 'Kaquiabamba'),
('19', '03', '11', 'Muquiyauyo'),
('19', '04', '01', 'Santa Catalina'),
('19', '05', '08', 'Salcabamba'),
('19', '06', '06', 'Chalamarca'),
('19', '06', '14', 'San Juan de Tantaranche'),
('19', '06', '21', 'Sauce'),
('19', '07', '14', 'Omas'),
('20', '01', '01', 'Soloco'),
('20', '01', '04', 'Tiabaya'),
('20', '01', '08', 'Huando'),
('20', '01', '11', 'Huayucachi'),
('20', '01', '13', 'Tuman'),
('20', '01', '14', 'Punta Hermosa'),
('20', '02', '04', 'Majes'),
('20', '03', '02', 'Ticllos'),
('20', '03', '11', 'Paca'),
('20', '04', '01', 'Santo Tomas'),
('20', '05', '05', 'Sancos'),
('20', '05', '08', 'San Marcos de Rocchac'),
('20', '06', '14', 'San Lorenzo de Quinti'),
('20', '06', '21', 'Shapaja'),
('20', '07', '14', 'Quinches'),
('21', '01', '01', 'Sonche'),
('21', '01', '04', 'Uchumayo'),
('21', '01', '11', 'Ingenio'),
('21', '01', '14', 'Punta Negra'),
('21', '03', '02', 'Antonio Raymondi'),
('21', '03', '09', 'Shunqui'),
('21', '03', '11', 'Paccha'),
('21', '04', '01', 'Tingo'),
('21', '05', '05', 'San Juan'),
('21', '06', '14', 'San Mateo'),
('21', '06', '21', 'La Banda de Shilcayo'),
('21', '07', '14', 'Quinocay'),
('22', '01', '04', 'Vitor'),
('22', '01', '11', 'Pariahuanca'),
('22', '01', '14', 'Rimac'),
('22', '03', '02', 'Canis'),
('22', '03', '09', 'Sillapata'),
('22', '03', '11', 'Pancan'),
('22', '04', '01', 'Trita'),
('22', '04', '08', 'San Juan'),
('22', '05', '05', 'San Pedro'),
('22', '06', '14', 'San Mateo de Otao'),
('22', '07', '14', 'San Joaquin'),
('23', '01', '04', 'Yanahuara'),
('23', '01', '11', 'Pilcomayo'),
('23', '01', '14', 'San Bartolo'),
('23', '03', '02', 'Colquioc'),
('23', '03', '09', 'Yanas'),
('23', '03', '11', 'Parco'),
('23', '04', '01', 'Providencia'),
('23', '05', '08', 'Surcubamba'),
('23', '06', '14', 'San Pedro de Huancayre'),
('23', '07', '14', 'San Pedro de Pilas'),
('24', '01', '04', 'Yarabamba'),
('24', '01', '11', 'Pucara'),
('24', '01', '14', 'San Isidro'),
('24', '03', '02', 'La Primavera'),
('24', '03', '11', 'Pomacancha'),
('24', '05', '05', 'Santa Ana de Huaycahuacho'),
('24', '06', '14', 'Santa Cruz de Cocachacra'),
('24', '07', '14', 'Tanta'),
('25', '01', '04', 'Yura'),
('25', '01', '11', 'Quichuay'),
('25', '01', '14', 'Barranco'),
('25', '03', '02', 'Huallanca'),
('25', '03', '11', 'Ricran'),
('25', '05', '05', 'Santa Lucia'),
('25', '05', '08', 'Tintay Puncu'),
('25', '06', '14', 'Santa Eulalia'),
('25', '07', '14', 'Tauripampa'),
('26', '01', '04', 'Mariano Melgar'),
('26', '01', '11', 'Quilcas'),
('26', '01', '14', 'San Martin de Porres'),
('26', '03', '11', 'San Lorenzo'),
('26', '05', '08', 'Salcahuasi'),
('26', '06', '14', 'Santiago de Anchucaya'),
('26', '07', '14', 'Tupe'),
('27', '01', '04', 'Jacobo Hunter'),
('27', '01', '11', 'San Agustin'),
('27', '01', '14', 'San Miguel'),
('27', '03', '11', 'San Pedro de Chunan'),
('27', '04', '08', 'Tantara'),
('27', '06', '14', 'Santiago de Tuna'),
('27', '07', '14', 'Tomas'),
('28', '01', '04', 'Alto Selva Alegre'),
('28', '01', '11', 'San Jeronimo de Tunan'),
('28', '01', '14', 'Santa Maria del Mar'),
('28', '03', '11', 'Sincos'),
('28', '04', '08', 'Ticrapo'),
('28', '06', '14', 'Santo Domingo de los Olleros'),
('28', '07', '14', 'Viñac'),
('29', '01', '04', 'Jose Luis Bustamante y Rivero'),
('29', '01', '14', 'Santa Rosa');
INSERT INTO `tb_distrito` (`id_dist`, `id_prov`, `id_dep`, `nombre`) VALUES
('29', '03', '11', 'Tunan Marca'),
('29', '04', '08', 'Santa Ana'),
('29', '05', '05', 'Saisa'),
('29', '06', '14', 'Surco'),
('29', '07', '14', 'Vitis'),
('30', '01', '14', 'Santiago de Surco'),
('30', '03', '11', 'Yauli'),
('30', '06', '14', 'Huachupampa'),
('30', '07', '14', 'Hongos'),
('31', '01', '11', 'Santo Domingo de Acobamba'),
('31', '01', '14', 'Surquillo'),
('31', '03', '11', 'Curicaca'),
('31', '05', '05', 'San Pedro de Palco'),
('31', '06', '14', 'Laraos'),
('31', '07', '14', 'Madean'),
('32', '01', '11', 'Saño'),
('32', '01', '14', 'Villa Maria del Triunfo'),
('32', '03', '11', 'Masma Chicche'),
('32', '05', '05', 'San Cristobal'),
('32', '06', '14', 'San Juan de Iris'),
('32', '07', '14', 'Putinza'),
('33', '01', '11', 'Sapallanga'),
('33', '01', '14', 'Jesus Maria'),
('33', '03', '11', 'Sausa'),
('33', '07', '14', 'Catahuasi'),
('34', '01', '11', 'Sicaya'),
('34', '01', '14', 'Independencia'),
('34', '03', '11', 'Yauyos'),
('35', '01', '14', 'El Agustino'),
('36', '01', '11', 'Viques'),
('36', '01', '14', 'San Juan de Miraflores'),
('37', '01', '14', 'San Juan de Lurigancho'),
('38', '01', '14', 'San Luis'),
('39', '01', '14', 'Cieneguilla'),
('40', '01', '14', 'San Borja'),
('41', '01', '14', 'Villa El Salvador'),
('42', '01', '14', 'Los Olivos'),
('43', '01', '14', 'Santa Anita');
-- Filas exportadas (tb_distrito): 1838
-- Filas exportadas (tb_empleados): 0
INSERT INTO `tb_estados` (`id_estado`, `nombre`, `descripcion`, `color`, `fecha_registro`) VALUES
(1, 'ACTIVO', 'Registro activo', 'success', '2026-04-11 22:42:16'),
(2, 'INACTIVO', 'Registro inactivo', 'secondary', '2026-04-11 22:42:16'),
(3, 'ELIMINADO', 'Registro eliminado lógico', 'danger', '2026-04-11 22:42:16'),
(4, 'PENDIENTE', 'Pendiente de aprobación', 'warning', '2026-04-11 22:42:16'),
(5, 'ANULADO', 'Proceso anulado', 'dark', '2026-04-11 22:42:16');
-- Filas exportadas (tb_estados): 5
-- Filas exportadas (tb_historial_puestos): 0
-- Filas exportadas (tb_ingresos): 0
INSERT INTO `tb_marcas` (`id_marca`, `nombre`) VALUES
(1, 'Toyota'),
(2, 'Hyundai'),
(3, 'Kia'),
(4, 'Nissan');
-- Filas exportadas (tb_marcas): 4
INSERT INTO `tb_modelos` (`id_modelo`, `id_marca`, `nombre`) VALUES
(1, 1, 'Corolla'),
(2, 1, 'Hilux'),
(3, 2, 'Elantra'),
(4, 3, 'Rio');
-- Filas exportadas (tb_modelos): 4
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
(10, 'Permisos', NULL, '', 2, NULL, 3, 1),
(11, 'Nuevo Usuario', NULL, 'newUser()', 2, 8, 1, 1),
(12, 'Editar Usuario', NULL, 'listUserEdit()', 2, 8, 2, 1),
(13, 'Baja Usuario', NULL, 'listUserDelete()', 2, 8, 3, 1),
(14, 'Lista de Usuarios', NULL, 'listUser()', 2, 8, 4, 1),
(15, 'Administrar Roles', NULL, 'administratorRols()', 2, 9, 1, 1),
(16, 'Asignar Roles', NULL, 'listUserRols()', 2, 9, 2, 1);
-- Filas exportadas (tb_modulos): 16
-- Filas exportadas (tb_pagos): 0
-- Filas exportadas (tb_pagos_personal): 0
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
(17, 1, 16, 1, 1, 1, 1);
-- Filas exportadas (tb_permisos): 16
-- Filas exportadas (tb_proveedores): 0
INSERT INTO `tb_provincia` (`id_prov`, `id_dep`, `nombre`) VALUES
('01', '01', 'Chachapoyas'),
('01', '02', 'Huaraz'),
('01', '03', 'Abancay'),
('01', '04', 'Arequipa'),
('01', '05', 'Huamanga'),
('01', '06', 'Cajamarca'),
('01', '07', 'Cusco'),
('01', '08', 'Huancavelica'),
('01', '09', 'Huanuco'),
('01', '10', 'Ica'),
('01', '11', 'Huancayo'),
('01', '12', 'Trujillo'),
('01', '13', 'Chiclayo'),
('01', '14', 'Lima'),
('01', '15', 'Maynas'),
('01', '16', 'Tambopata'),
('01', '17', 'Mariscal Nieto'),
('01', '18', 'Pasco'),
('01', '19', 'Piura'),
('01', '20', 'Puno'),
('01', '21', 'Moyobamba'),
('01', '22', 'Tacna'),
('01', '23', 'Tumbes'),
('01', '24', 'Callao'),
('01', '25', 'Coronel Portillo'),
('02', '01', 'Bagua'),
('02', '02', 'Aija'),
('02', '03', 'Aymaraes'),
('02', '04', 'Caylloma'),
('02', '05', 'Cangallo'),
('02', '06', 'Cajabamba'),
('02', '07', 'Acomayo'),
('02', '08', 'Acobamba'),
('02', '09', 'Ambo'),
('02', '10', 'Chincha'),
('02', '11', 'Concepcion'),
('02', '12', 'Bolivar'),
('02', '13', 'Ferreñafe'),
('02', '14', 'Cajatambo'),
('02', '15', 'Alto Amazonas'),
('02', '16', 'Manu'),
('02', '17', 'General Sanchez Cerro'),
('02', '18', 'Daniel Alcides Carrion'),
('02', '19', 'Ayabaca'),
('02', '20', 'Azangaro'),
('02', '21', 'Huallaga'),
('02', '22', 'Tarata'),
('02', '23', 'Contralmirante Villar'),
('02', '25', 'Padre Abad'),
('03', '01', 'Bongara'),
('03', '02', 'Bolognesi'),
('03', '03', 'Andahuaylas'),
('03', '04', 'Camana'),
('03', '05', 'Huanta'),
('03', '06', 'Celendin'),
('03', '07', 'Anta'),
('03', '08', 'Angaraes'),
('03', '09', 'Dos de Mayo'),
('03', '10', 'Nazca'),
('03', '11', 'Jauja'),
('03', '12', 'Sanchez Carrion'),
('03', '13', 'Lambayeque'),
('03', '14', 'Canta'),
('03', '15', 'Loreto'),
('03', '16', 'Tahuamanu'),
('03', '17', 'Ilo'),
('03', '18', 'Oxapampa'),
('03', '19', 'Huancabamba'),
('03', '20', 'Carabaya'),
('03', '21', 'Lamas'),
('03', '22', 'Jorge Basadre'),
('03', '23', 'Zarumilla'),
('03', '25', 'Atalaya'),
('04', '01', 'Luya'),
('04', '02', 'Carhuaz'),
('04', '03', 'Antabamba'),
('04', '04', 'Caraveli'),
('04', '05', 'La Mar'),
('04', '06', 'Contumaza'),
('04', '07', 'Calca'),
('04', '08', 'Castrovirreyna'),
('04', '09', 'Huamalies'),
('04', '10', 'Pisco'),
('04', '11', 'Junin'),
('04', '12', 'Otuzco'),
('04', '14', 'Cañete'),
('04', '15', 'Requena'),
('04', '19', 'Morropon'),
('04', '20', 'Chucuito'),
('04', '21', 'Mariscal Caceres'),
('04', '22', 'Candarave'),
('04', '25', 'Purus'),
('05', '01', 'Rodriguez de Mendoza'),
('05', '02', 'Casma'),
('05', '03', 'Cotabambas'),
('05', '04', 'Castilla'),
('05', '05', 'Lucanas'),
('05', '06', 'Cutervo'),
('05', '07', 'Canas'),
('05', '08', 'Tayacaja');
INSERT INTO `tb_provincia` (`id_prov`, `id_dep`, `nombre`) VALUES
('05', '09', 'Marañon'),
('05', '10', 'Palpa'),
('05', '11', 'Tarma'),
('05', '12', 'Pacasmayo'),
('05', '14', 'Huaura'),
('05', '15', 'Ucayali'),
('05', '19', 'Paita'),
('05', '20', 'Huancane'),
('05', '21', 'Rioja'),
('06', '01', 'Condorcanqui'),
('06', '02', 'Corongo'),
('06', '03', 'Grau'),
('06', '04', 'Condesuyos'),
('06', '05', 'Parinacochas'),
('06', '06', 'Chota'),
('06', '07', 'Canchis'),
('06', '08', 'Huaytara'),
('06', '09', 'Leoncio Prado'),
('06', '11', 'Yauli'),
('06', '12', 'Pataz'),
('06', '14', 'Huarochiri'),
('06', '15', 'Mariscal Ramon Castilla'),
('06', '19', 'Sullana'),
('06', '20', 'Lampa'),
('06', '21', 'San Martin'),
('07', '01', 'Utcubamba'),
('07', '02', 'Huaylas'),
('07', '03', 'Chincheros'),
('07', '04', 'Islay'),
('07', '05', 'Victor Fajardo'),
('07', '06', 'Hualgayoc'),
('07', '07', 'Chumbivilcas'),
('07', '08', 'Churcampa'),
('07', '09', 'Pachitea'),
('07', '11', 'Satipo'),
('07', '12', 'Santiago de Chuco'),
('07', '14', 'Yauyos'),
('07', '15', 'Datem del Marañon'),
('07', '19', 'Talara'),
('07', '20', 'Melgar'),
('07', '21', 'Bellavista'),
('08', '02', 'Huari'),
('08', '04', 'La Union'),
('08', '05', 'Huanca Sancos'),
('08', '06', 'Jaen'),
('08', '07', 'Espinar'),
('08', '09', 'Puerto Inca'),
('08', '11', 'Chanchamayo'),
('08', '12', 'Ascope'),
('08', '14', 'Huaral'),
('08', '19', 'Sechura'),
('08', '20', 'Sandia'),
('08', '21', 'Tocache'),
('09', '02', 'Mariscal Luzuriaga'),
('09', '05', 'Vilcas Huaman'),
('09', '06', 'Santa Cruz'),
('09', '07', 'La Convencion'),
('09', '09', 'Huacaybamba'),
('09', '11', 'Chupaca'),
('09', '12', 'Chepen'),
('09', '14', 'Barranca'),
('09', '20', 'San Roman'),
('09', '21', 'Picota'),
('10', '02', 'Pallasca'),
('10', '05', 'Paucar del Sara Sara'),
('10', '06', 'San Miguel'),
('10', '07', 'Paruro'),
('10', '09', 'Lauricocha'),
('10', '12', 'Julcan'),
('10', '14', 'Oyon'),
('10', '20', 'Yunguyo'),
('10', '21', 'El Dorado'),
('11', '02', 'Pomabamba'),
('11', '05', 'Sucre'),
('11', '06', 'San Ignacio'),
('11', '07', 'Paucartambo'),
('11', '09', 'Yarowilca'),
('11', '12', 'Gran Chimu'),
('11', '20', 'San Antonio de Putina'),
('12', '02', 'Recuay'),
('12', '06', 'San Marcos'),
('12', '07', 'Quispicanchi'),
('12', '12', 'Viru'),
('12', '20', 'El Collao'),
('13', '02', 'Santa'),
('13', '06', 'San Pablo'),
('13', '07', 'Urubamba'),
('13', '20', 'Moho'),
('14', '02', 'Sihuas'),
('15', '02', 'Yungay'),
('16', '02', 'Antonio Raymondi'),
('17', '02', 'Carlos Fermin Fitzca'),
('18', '02', 'Asuncion'),
('19', '02', 'Huarmey'),
('20', '02', 'Ocros');
-- Filas exportadas (tb_provincia): 195
-- Filas exportadas (tb_puestos): 0
-- Filas exportadas (tb_repuestos_requeridos): 0
INSERT INTO `tb_roles` (`id_rol`, `nombre`, `id_estado`) VALUES
(1, 'ADMIN', 1),
(2, 'TECNICO', 1),
(3, 'CAJERO', 1),
(4, 'SUPERVISOR', 1);
-- Filas exportadas (tb_roles): 4
INSERT INTO `tb_tipo_contrato` (`id_tipo_contrato`, `nombre`) VALUES
(1, 'PLANILLA'),
(2, 'RECIBO POR HONORARIOS');
-- Filas exportadas (tb_tipo_contrato): 2
INSERT INTO `tb_tipo_documento` (`id_tipo_doc`, `descripcion`, `abreviatura`, `id_estado`, `fecha_registro`) VALUES
(1, 'DOCUMENTO NACIONAL DE IDENTIDAD', 'DNI', 1, '2026-04-11 22:42:16'),
(2, 'REGISTRO UNICO DE CONTRIBUYENTES', 'RUC', 1, '2026-04-11 22:42:16'),
(3, 'CARNET DE EXTRANGERIA', 'CE', 1, '2026-04-11 22:42:16'),
(4, 'PASAPORTE', 'PASS', 1, '2026-04-11 22:42:16');
-- Filas exportadas (tb_tipo_documento): 4
-- Filas exportadas (tb_tipo_vehiculo): 0
INSERT INTO `tb_usuarios` (`id_usuario`, `id_tipo_doc`, `nro_doc`, `nombres`, `apellidos`, `correo`, `celular`, `direccion`, `referencia`, `id_dist`, `id_prov`, `id_estado`, `id_dep`) VALUES
(1, 1, '01010101', 'ADMIN', 'SISTEMA', 'admin@taller.com', '938681095', 'Calle Ontario Nro 156', 'Mercado Santa Rosa', '08', '01', 1, '14'),
(9, 1, '41147336', 'Pavel Robert', 'Escobar Blua', 'sysadmin@taller.com', '938681095', 'Calle Ontario Nro 156', 'Mercado Santa Rosa', '08', '01', 2, '14'),
(10, 1, '4117336', 'Pavel Robert', 'Escobar Blua', 'pavelblua@gmail.com', '938681095', 'calle ontario 156 la campiña chorrillos', 'casa', '08', '01', NULL, '14');
-- Filas exportadas (tb_usuarios): 3
-- Filas exportadas (tb_vehiculos): 0

-- Llaves foraneas restauradas despues de cargar todas las tablas.
SET FOREIGN_KEY_CHECKS = 1;
ALTER TABLE `tb_accesos_sistema` ADD CONSTRAINT `fk_acc_rol` FOREIGN KEY (`id_rol`) REFERENCES `tb_roles` (`id_rol`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_accesos_sistema` ADD CONSTRAINT `fk_acc_user` FOREIGN KEY (`id_usuario`) REFERENCES `tb_usuarios` (`id_usuario`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_asignacion_mecanico` ADD CONSTRAINT `fk_am_asig` FOREIGN KEY (`id_asignacion`) REFERENCES `tb_asignacion_trabajo` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_asignacion_mecanico` ADD CONSTRAINT `fk_am_emp` FOREIGN KEY (`id_empleado`) REFERENCES `tb_empleados` (`id_empleado`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_asignacion_trabajo` ADD CONSTRAINT `fk_asig_ing` FOREIGN KEY (`id_ingreso`) REFERENCES `tb_ingresos` (`id_ingreso`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_asistencia` ADD CONSTRAINT `fk_asis_emp` FOREIGN KEY (`id_empleado`) REFERENCES `tb_empleados` (`id_empleado`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_clientes` ADD CONSTRAINT `fk_cliente_distrito` FOREIGN KEY (`id_dist`, `id_prov`, `id_dep`) REFERENCES `tb_distrito` (`id_dist`, `id_prov`, `id_dep`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_cliente_vehiculo` ADD CONSTRAINT `fk_cv_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `tb_clientes` (`id_cliente`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_cliente_vehiculo` ADD CONSTRAINT `fk_cv_veh` FOREIGN KEY (`id_vehiculo`) REFERENCES `tb_vehiculos` (`id_vehiculo`) ON DELETE RESTRICT ON UPDATE RESTRICT;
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
ALTER TABLE `tb_permisos` ADD CONSTRAINT `fk_perm_acc` FOREIGN KEY (`id_acceso`) REFERENCES `tb_accesos_sistema` (`id_acceso`) ON DELETE RESTRICT ON UPDATE RESTRICT;
ALTER TABLE `tb_permisos` ADD CONSTRAINT `fk_perm_mod` FOREIGN KEY (`id_modulo`) REFERENCES `tb_modulos` (`id_modulo`) ON DELETE RESTRICT ON UPDATE RESTRICT;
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

-- Rutina: PROCEDURE actualiza_rol; DEFINER sera el usuario que restaure.
SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET NAMES `utf8mb4` COLLATE `utf8mb4_general_ci`;
DELIMITER //
CREATE PROCEDURE `actualiza_rol`(
    IN nombre_in VARCHAR(100),
    IN id_estado_in INT,
    IN id_rol_in INT
)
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
END//
DELIMITER ;

-- Rutina: PROCEDURE actualiza_usuario; DEFINER sera el usuario que restaure.
SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET NAMES `utf8mb4` COLLATE `utf8mb4_general_ci`;
DELIMITER //
CREATE PROCEDURE `actualiza_usuario`(
    IN p_id_tipo_doc INT,
    IN p_nro_doc VARCHAR(20),
    IN p_nombres VARCHAR(100),
    IN p_apellidos VARCHAR(100),
    IN p_correo VARCHAR(100),
    IN p_celular VARCHAR(20),
    IN p_direccion VARCHAR(200),
    IN p_referencia VARCHAR(200),
    IN p_id_dep VARCHAR(10),
    IN p_id_prov VARCHAR(10),
    IN p_id_dist VARCHAR(10),
    IN p_id_estado INT
)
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

END//
DELIMITER ;

-- Rutina: PROCEDURE crea_usuario; DEFINER sera el usuario que restaure.
SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET NAMES `utf8mb4` COLLATE `utf8mb4_general_ci`;
DELIMITER //
CREATE PROCEDURE `crea_usuario`(
    IN p_id_tipo_doc INT,
    IN p_nro_doc VARCHAR(20),
    IN p_nombres VARCHAR(100),
    IN p_apellidos VARCHAR(100),
    IN p_correo VARCHAR(100),
    IN p_celular VARCHAR(20),
    IN p_direccion VARCHAR(200),
    IN p_referencia VARCHAR(200),
    IN p_id_dep VARCHAR(10),
    IN p_id_prov VARCHAR(10),
    IN p_id_dist VARCHAR(10),
    IN p_id_estado INT
)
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
END//
DELIMITER ;

-- Rutina: PROCEDURE data_acces; DEFINER sera el usuario que restaure.
SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET NAMES `utf8mb4` COLLATE `utf8mb4_general_ci`;
DELIMITER //
CREATE PROCEDURE `data_acces`(
    IN p_id_usuario INT
)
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

END//
DELIMITER ;

-- Rutina: PROCEDURE detalle_usuario; DEFINER sera el usuario que restaure.
SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET NAMES `utf8mb4` COLLATE `utf8mb4_general_ci`;
DELIMITER //
CREATE PROCEDURE `detalle_usuario`(IN p_id_tipo_doc VARCHAR(10), IN p_nro_doc VARCHAR(20))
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
END//
DELIMITER ;

-- Rutina: PROCEDURE InsertUpdateUser; DEFINER sera el usuario que restaure.
SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET NAMES `utf8mb4` COLLATE `utf8mb4_general_ci`;
DELIMITER //
CREATE PROCEDURE `InsertUpdateUser`(
    IN id_usuario_in INT,
    IN usuario_login_in VARCHAR(255),
    IN password_hash_in VARCHAR(255),
    IN id_rol_in INT
)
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
END//
DELIMITER ;

-- Rutina: PROCEDURE InsertUpdateUserRol; DEFINER sera el usuario que restaure.
SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET NAMES `utf8mb4` COLLATE `utf8mb4_general_ci`;
DELIMITER //
CREATE PROCEDURE `InsertUpdateUserRol`(
    IN id_usuario_in INT,
    IN usuario_login_in VARCHAR(255),
    IN password_hash_in VARCHAR(255),
    IN id_rol_in INT
)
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
END//
DELIMITER ;

-- Rutina: PROCEDURE lista_usuario; DEFINER sera el usuario que restaure.
SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET NAMES `utf8mb4` COLLATE `utf8mb4_general_ci`;
DELIMITER //
CREATE PROCEDURE `lista_usuario`(IN p_busqueda VARCHAR(100))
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
END//
DELIMITER ;

-- Rutina: PROCEDURE listRols; DEFINER sera el usuario que restaure.
SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET NAMES `utf8mb4` COLLATE `utf8mb4_general_ci`;
DELIMITER //
CREATE PROCEDURE `listRols`()
BEGIN
    SELECT id_rol, nombre
    FROM tb_roles
    WHERE id_estado = 1;
END//
DELIMITER ;

-- Rutina: PROCEDURE menuPrincipal; DEFINER sera el usuario que restaure.
SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET NAMES `utf8mb4` COLLATE `utf8mb4_general_ci`;
DELIMITER //
CREATE PROCEDURE `menuPrincipal`(IN id_in INT)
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
END//
DELIMITER ;

-- Rutina: PROCEDURE Name_tipo_doc; DEFINER sera el usuario que restaure.
SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET NAMES `utf8mb4` COLLATE `utf8mb4_general_ci`;
DELIMITER //
CREATE PROCEDURE `Name_tipo_doc`(IN p_id VARCHAR(20))
BEGIN
    SELECT abreviatura 
    FROM tb_tipo_documento 
    WHERE id_tipo_doc = p_id;
end//
DELIMITER ;

-- Rutina: PROCEDURE searchUser; DEFINER sera el usuario que restaure.
SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET NAMES `utf8mb4` COLLATE `utf8mb4_general_ci`;
DELIMITER //
CREATE PROCEDURE `searchUser`(IN usuario_login_in VARCHAR(255))
BEGIN
    SELECT id_usuario, usuario_login
    FROM tb_accesos_sistema
    WHERE tb_accesos_sistema.usuario_login = usuario_login_in;
END//
DELIMITER ;

-- Rutina: PROCEDURE search_login; DEFINER sera el usuario que restaure.
SET SQL_MODE = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET NAMES `cp850` COLLATE `cp850_general_ci`;
DELIMITER //
CREATE PROCEDURE `search_login`(
    IN p_login VARCHAR(255),
    OUT p_id_usuario INT,
    OUT p_password_hash VARCHAR(255),
    OUT p_error_code INT,
    OUT p_error_message TEXT
)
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
END//
DELIMITER ;

-- Rutina: PROCEDURE Submenu; DEFINER sera el usuario que restaure.
SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET NAMES `utf8mb4` COLLATE `utf8mb4_general_ci`;
DELIMITER //
CREATE PROCEDURE `Submenu`(
    IN id_in INT,
    IN id_pa INT
)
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
END//
DELIMITER ;

-- Rutina: PROCEDURE Submenufinal; DEFINER sera el usuario que restaure.
SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET NAMES `utf8mb4` COLLATE `utf8mb4_general_ci`;
DELIMITER //
CREATE PROCEDURE `Submenufinal`(
    IN id_in INT,
    IN id_pa INT,
    IN id_hi INT
)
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
END//
DELIMITER ;

-- Rutina: PROCEDURE tipo_doc; DEFINER sera el usuario que restaure.
SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET NAMES `utf8mb4` COLLATE `utf8mb4_general_ci`;
DELIMITER //
CREATE PROCEDURE `tipo_doc`(IN p_abreviatura VARCHAR(20))
BEGIN
    SELECT id_tipo_doc 
    FROM tb_tipo_documento 
    WHERE abreviatura = p_abreviatura;
END//
DELIMITER ;

-- Rutina: PROCEDURE ubigeo_dep; DEFINER sera el usuario que restaure.
SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET NAMES `utf8mb4` COLLATE `utf8mb4_general_ci`;
DELIMITER //
CREATE PROCEDURE `ubigeo_dep`(IN p_nombre VARCHAR(100))
BEGIN
    SELECT id_dep 
    FROM tb_departamento 
    WHERE nombre = p_nombre;
END//
DELIMITER ;

-- Rutina: PROCEDURE ubigeo_depDet; DEFINER sera el usuario que restaure.
SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET NAMES `utf8mb4` COLLATE `utf8mb4_general_ci`;
DELIMITER //
CREATE PROCEDURE `ubigeo_depDet`(IN id_dep_in int)
BEGIN
    SELECT nombre 
    FROM tb_departamento 
    WHERE id_dep = id_dep_in;
END//
DELIMITER ;

-- Rutina: PROCEDURE ubigeo_dist; DEFINER sera el usuario que restaure.
SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET NAMES `utf8mb4` COLLATE `utf8mb4_general_ci`;
DELIMITER //
CREATE PROCEDURE `ubigeo_dist`(IN p_id_dep VARCHAR(10), IN p_id_prov VARCHAR(10), IN p_nombre VARCHAR(100))
BEGIN
    SELECT id_dist 
    FROM tb_distrito 
    WHERE id_dep  = p_id_dep
      AND id_prov = p_id_prov
      AND nombre  = p_nombre;
END//
DELIMITER ;

-- Rutina: PROCEDURE ubigeo_distDet; DEFINER sera el usuario que restaure.
SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET NAMES `utf8mb4` COLLATE `utf8mb4_general_ci`;
DELIMITER //
CREATE PROCEDURE `ubigeo_distDet`(IN p_id_dep int, IN p_id_prov int, IN p_id_dist int)
BEGIN
    SELECT  nombre
    FROM tb_distrito 
    WHERE id_dep  = p_id_dep
      AND id_prov = p_id_prov
      AND id_dist  = p_id_dist;
END//
DELIMITER ;

-- Rutina: PROCEDURE ubigeo_prov; DEFINER sera el usuario que restaure.
SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET NAMES `utf8mb4` COLLATE `utf8mb4_general_ci`;
DELIMITER //
CREATE PROCEDURE `ubigeo_prov`(IN p_id_dep VARCHAR(10), IN p_nombre VARCHAR(100))
BEGIN
    SELECT id_prov 
    FROM tb_provincia 
    WHERE id_dep = p_id_dep
      AND nombre = p_nombre;
END//
DELIMITER ;

-- Rutina: PROCEDURE ubigeo_provDet; DEFINER sera el usuario que restaure.
SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET NAMES `utf8mb4` COLLATE `utf8mb4_general_ci`;
DELIMITER //
CREATE PROCEDURE `ubigeo_provDet`(IN p_id_dep VARCHAR(10), IN p_id_prov VARCHAR(100))
BEGIN
    SELECT nombre 
    FROM tb_provincia 
    WHERE id_dep = p_id_dep
      AND id_prov = p_id_prov;
END//
DELIMITER ;

-- Rutina: PROCEDURE userRolsDetail; DEFINER sera el usuario que restaure.
SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';
SET NAMES `utf8mb4` COLLATE `utf8mb4_general_ci`;
DELIMITER //
CREATE PROCEDURE `userRolsDetail`(
    IN tipo_doc_in INT,
    IN nro_in VARCHAR(20)
)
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
END//
DELIMITER ;

SET FOREIGN_KEY_CHECKS = 1;
SET SQL_MODE = @BACKUP_OLD_SQL_MODE;
SET time_zone = @BACKUP_OLD_TIME_ZONE;
-- Fin del respaldo.
