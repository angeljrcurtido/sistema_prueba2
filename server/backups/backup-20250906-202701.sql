/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: actividades_economicas
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `actividades_economicas` (
  `idactividad` int(11) NOT NULL AUTO_INCREMENT,
  `descripcion` varchar(255) NOT NULL,
  PRIMARY KEY (`idactividad`)
) ENGINE = InnoDB AUTO_INCREMENT = 3 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: arqueo
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `arqueo` (
  `idarqueo` int(11) NOT NULL AUTO_INCREMENT,
  `a50` int(11) DEFAULT 0,
  `a100` int(11) DEFAULT 0,
  `a500` int(11) DEFAULT 0,
  `a1000` int(11) DEFAULT 0,
  `a2000` int(11) DEFAULT 0,
  `a5000` int(11) DEFAULT 0,
  `a10000` int(11) DEFAULT 0,
  `a20000` int(11) DEFAULT 0,
  `a50000` int(11) DEFAULT 0,
  `a100000` int(11) DEFAULT 0,
  `total` decimal(15, 2) NOT NULL DEFAULT 0.00,
  `detalle1` varchar(100) DEFAULT NULL,
  `monto1` decimal(15, 2) DEFAULT NULL,
  `detalle2` varchar(100) DEFAULT NULL,
  `monto2` decimal(15, 2) DEFAULT NULL,
  `detalle3` varchar(100) DEFAULT NULL,
  `monto3` decimal(15, 2) DEFAULT NULL,
  `detalle4` varchar(100) DEFAULT NULL,
  `monto4` decimal(15, 2) DEFAULT NULL,
  `detalle5` varchar(100) DEFAULT NULL,
  `monto5` decimal(15, 2) DEFAULT NULL,
  `idmovimiento` int(11) NOT NULL,
  PRIMARY KEY (`idarqueo`),
  KEY `idmovimiento` (`idmovimiento`),
  CONSTRAINT `arqueo_ibfk_1` FOREIGN KEY (`idmovimiento`) REFERENCES `movimiento_caja` (`idmovimiento`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 2 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: asientos_contables
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `asientos_contables` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `fecha` date DEFAULT NULL,
  `concepto` text DEFAULT NULL,
  `cuenta_debe` varchar(100) DEFAULT NULL,
  `cuenta_haber` varchar(100) DEFAULT NULL,
  `monto` decimal(15, 2) DEFAULT NULL,
  `referencia_origen` varchar(50) DEFAULT NULL,
  `tipo_origen` enum('ingreso', 'egreso', 'otro') DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: categorias
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `categorias` (
  `idcategorias` int(11) NOT NULL AUTO_INCREMENT,
  `categoria` varchar(100) NOT NULL,
  `estado` varchar(20) DEFAULT 'activo',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`idcategorias`)
) ENGINE = InnoDB AUTO_INCREMENT = 9 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: clientes
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `clientes` (
  `idcliente` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) NOT NULL,
  `tipo` varchar(50) NOT NULL,
  `numDocumento` varchar(50) NOT NULL,
  `telefono` varchar(50) DEFAULT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  `genero` varchar(20) DEFAULT NULL,
  `estado` varchar(20) DEFAULT 'activo',
  `descripcion` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL,
  `tipo_cliente` varchar(50) NOT NULL DEFAULT 'minorista',
  PRIMARY KEY (`idcliente`),
  UNIQUE KEY `numDocumento` (`numDocumento`)
) ENGINE = InnoDB AUTO_INCREMENT = 3 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: compras
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `compras` (
  `idcompra` int(11) NOT NULL AUTO_INCREMENT,
  `idusuarios` int(11) DEFAULT NULL,
  `idproveedor` int(11) DEFAULT NULL,
  `idmovimiento` int(11) DEFAULT NULL,
  `iddetalle_transferencia_compra` int(11) DEFAULT NULL,
  `iddetalle_tarjeta_compra` int(11) DEFAULT NULL,
  `total` decimal(10, 2) DEFAULT NULL,
  `fecha` datetime DEFAULT NULL,
  `nro_factura` varchar(50) DEFAULT NULL,
  `tipo` varchar(50) DEFAULT NULL,
  `estado` varchar(20) DEFAULT NULL,
  `descuento` decimal(10, 2) DEFAULT NULL,
  `observacion` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`idcompra`),
  KEY `idusuarios` (`idusuarios`),
  KEY `idproveedor` (`idproveedor`),
  KEY `idmovimiento` (`idmovimiento`),
  KEY `fk_compras_detalle_transferencia` (`iddetalle_transferencia_compra`),
  KEY `iddetalle_tarjeta_compra` (`iddetalle_tarjeta_compra`)
) ENGINE = InnoDB AUTO_INCREMENT = 10 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: configuracion
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `configuracion` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `clave` varchar(50) NOT NULL,
  `valor` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `clave` (`clave`)
) ENGINE = InnoDB AUTO_INCREMENT = 181 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: datos_bancarios
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `datos_bancarios` (
  `iddatos_bancarios` int(11) NOT NULL AUTO_INCREMENT,
  `banco_origen` varchar(100) NOT NULL,
  `numero_cuenta` varchar(50) NOT NULL,
  `tipo_cuenta` varchar(50) NOT NULL,
  `titular_cuenta` varchar(100) NOT NULL,
  `observacion` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`iddatos_bancarios`)
) ENGINE = InnoDB AUTO_INCREMENT = 3 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: datos_transferencia_venta
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `datos_transferencia_venta` (
  `idtransferencia` int(11) NOT NULL AUTO_INCREMENT,
  `idventa` int(11) NOT NULL,
  `banco_origen` varchar(100) NOT NULL,
  `numero_cuenta` varchar(30) NOT NULL,
  `tipo_cuenta` varchar(100) DEFAULT NULL,
  `titular_cuenta` varchar(100) DEFAULT NULL,
  `observacion` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`idtransferencia`),
  KEY `idventa` (`idventa`),
  CONSTRAINT `datos_transferencia_venta_ibfk_1` FOREIGN KEY (`idventa`) REFERENCES `ventas` (`idventa`) ON DELETE CASCADE
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: detalle_actividades_economicas
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `detalle_actividades_economicas` (
  `iddetalle` int(11) NOT NULL AUTO_INCREMENT,
  `idfacturador` int(11) NOT NULL,
  `idactividad` int(11) NOT NULL,
  PRIMARY KEY (`iddetalle`),
  KEY `idx_fact_actividad` (`idfacturador`, `idactividad`),
  KEY `fk_detalle_actividad` (`idactividad`)
) ENGINE = InnoDB AUTO_INCREMENT = 5 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: detalle_cheque_venta_cobro
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `detalle_cheque_venta_cobro` (
  `iddetalle_cheque_venta_cobro` int(11) NOT NULL AUTO_INCREMENT,
  `idingreso` int(11) NOT NULL,
  `banco` varchar(100) NOT NULL,
  `nro_cheque` varchar(50) NOT NULL,
  `monto` decimal(15, 2) NOT NULL,
  `fecha_emision` date NOT NULL,
  `fecha_vencimiento` date NOT NULL,
  `titular` varchar(100) DEFAULT NULL,
  `estado` varchar(20) DEFAULT 'pendiente',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`iddetalle_cheque_venta_cobro`),
  KEY `idingreso` (`idingreso`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: detalle_compra
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `detalle_compra` (
  `iddetalle` int(11) NOT NULL AUTO_INCREMENT,
  `idproducto` int(11) DEFAULT NULL,
  `idcompra` int(11) DEFAULT NULL,
  `idproveedor` int(11) DEFAULT NULL,
  `cantidad` decimal(10, 2) DEFAULT NULL,
  `precio` decimal(10, 2) DEFAULT NULL,
  `sub_total` decimal(10, 2) DEFAULT NULL,
  `fecha_vencimiento` date DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  `nombre_producto` varchar(255) DEFAULT NULL,
  `unidad_medida` varchar(50) DEFAULT NULL,
  `iva` decimal(5, 2) DEFAULT NULL,
  `stock_restante` decimal(10, 2) DEFAULT NULL,
  PRIMARY KEY (`iddetalle`),
  KEY `idcompra` (`idcompra`),
  KEY `idproveedor` (`idproveedor`),
  KEY `fk_idproducto` (`idproducto`)
) ENGINE = InnoDB AUTO_INCREMENT = 10 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: detalle_pago_deuda_compra
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `detalle_pago_deuda_compra` (
  `idpago_deuda_compra` int(11) NOT NULL AUTO_INCREMENT,
  `iddeuda_compra` int(11) NOT NULL,
  `monto_pagado` decimal(15, 2) NOT NULL,
  `fecha_pago` datetime DEFAULT current_timestamp(),
  `observacion` text DEFAULT NULL,
  `metodo_pago` varchar(50) DEFAULT NULL,
  `creado_por` varchar(50) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`idpago_deuda_compra`),
  KEY `iddeuda_compra` (`iddeuda_compra`)
) ENGINE = InnoDB AUTO_INCREMENT = 2 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: detalle_pago_deuda_venta
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `detalle_pago_deuda_venta` (
  `idpago_deuda` int(11) NOT NULL AUTO_INCREMENT,
  `iddeuda` int(11) NOT NULL,
  `total_deuda` decimal(15, 2) NOT NULL DEFAULT 0.00,
  `total_pagado` decimal(15, 2) NOT NULL DEFAULT 0.00,
  `saldo` decimal(15, 2) NOT NULL DEFAULT 0.00,
  `monto_pagado` decimal(15, 2) NOT NULL,
  `fecha_pago` datetime DEFAULT current_timestamp(),
  `observacion` text DEFAULT NULL,
  `idformapago` int(11) DEFAULT NULL,
  `creado_por` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  `iddetalle_transferencia_cobro` int(11) DEFAULT NULL,
  `iddetalle_tarjeta_venta_cobro` int(11) DEFAULT NULL,
  `iddetalle_cheque_venta_cobro` int(11) DEFAULT NULL,
  PRIMARY KEY (`idpago_deuda`),
  KEY `fk_pago_deuda` (`iddeuda`),
  KEY `fk_transferencia_pago_deuda` (`iddetalle_transferencia_cobro`),
  KEY `fk_tarjeta_pago_deuda` (`iddetalle_tarjeta_venta_cobro`),
  KEY `fk_cheque_pago_deuda` (`iddetalle_cheque_venta_cobro`)
) ENGINE = InnoDB AUTO_INCREMENT = 3 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: detalle_producto
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `detalle_producto` (
  `iddetalle` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_detalle` varchar(100) NOT NULL,
  `idproducto` int(11) DEFAULT NULL,
  `estado` varchar(20) DEFAULT 'activo',
  PRIMARY KEY (`iddetalle`),
  KEY `idproducto` (`idproducto`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: detalle_tarjeta_venta
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `detalle_tarjeta_venta` (
  `idtarjeta_venta` int(11) NOT NULL AUTO_INCREMENT,
  `idventa` int(11) NOT NULL,
  `tipo_tarjeta` varchar(10) NOT NULL,
  `entidad` varchar(50) DEFAULT NULL,
  `monto` decimal(15, 2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`idtarjeta_venta`),
  KEY `idventa` (`idventa`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: detalle_tarjeta_venta_cobro
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `detalle_tarjeta_venta_cobro` (
  `idtarjeta_venta_cobro` int(11) NOT NULL AUTO_INCREMENT,
  `idingreso` int(11) NOT NULL,
  `tipo_tarjeta` varchar(50) NOT NULL,
  `entidad` varchar(100) NOT NULL,
  `monto` decimal(15, 2) NOT NULL,
  `observacion` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`idtarjeta_venta_cobro`),
  KEY `idingreso` (`idingreso`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: detalle_transferencia_cobro
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `detalle_transferencia_cobro` (
  `idtransferencia_cobro` int(11) NOT NULL AUTO_INCREMENT,
  `idingreso` int(11) NOT NULL,
  `banco_origen` varchar(100) NOT NULL,
  `numero_cuenta` varchar(50) NOT NULL,
  `tipo_cuenta` varchar(50) NOT NULL,
  `titular_cuenta` varchar(100) NOT NULL,
  `observacion` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`idtransferencia_cobro`),
  KEY `idingreso` (`idingreso`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: detalle_transferencia_compra_pago
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `detalle_transferencia_compra_pago` (
  `idtransferencia_compra_pago` int(11) NOT NULL AUTO_INCREMENT,
  `idegreso` int(11) NOT NULL,
  `banco_origen` varchar(100) NOT NULL,
  `numero_cuenta` varchar(100) NOT NULL,
  `tipo_cuenta` varchar(50) NOT NULL,
  `titular_cuenta` varchar(100) NOT NULL,
  `observacion` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`idtransferencia_compra_pago`),
  KEY `idegreso` (`idegreso`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: detalle_venta
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `detalle_venta` (
  `iddetalle` int(11) NOT NULL AUTO_INCREMENT,
  `idventa` int(11) NOT NULL,
  `idproducto` int(11) DEFAULT NULL,
  `nombre_producto` varchar(255) DEFAULT NULL,
  `cantidad` decimal(10, 2) DEFAULT NULL,
  `precio_venta` decimal(15, 2) DEFAULT NULL,
  `precio_compra` decimal(15, 2) DEFAULT NULL,
  `ganancia` decimal(15, 2) DEFAULT 0.00,
  `sub_total` decimal(15, 2) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  `iva5` decimal(15, 2) DEFAULT 0.00,
  `iva10` decimal(15, 2) DEFAULT 0.00,
  `iddetalle_compra` int(11) DEFAULT NULL,
  PRIMARY KEY (`iddetalle`),
  KEY `idx_detalle_venta_idventa` (`idventa`),
  KEY `fk_detalle_compra` (`iddetalle_compra`)
) ENGINE = InnoDB AUTO_INCREMENT = 16 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: detalles_cheques_compra_pago
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `detalles_cheques_compra_pago` (
  `iddetalle_cheque_compra_pago` int(11) NOT NULL AUTO_INCREMENT,
  `idegreso` int(11) NOT NULL,
  `banco` varchar(100) NOT NULL,
  `nro_cheque` varchar(50) NOT NULL,
  `monto` decimal(15, 2) NOT NULL,
  `fecha_emision` date NOT NULL,
  `fecha_vencimiento` date DEFAULT NULL,
  `titular` varchar(100) NOT NULL,
  `estado` varchar(20) DEFAULT 'pendiente',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`iddetalle_cheque_compra_pago`),
  KEY `idegreso` (`idegreso`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: deuda_compra
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `deuda_compra` (
  `iddeuda_compra` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `idcompra` int(11) NOT NULL,
  `idproveedor` int(11) NOT NULL,
  `total_deuda` decimal(14, 2) NOT NULL DEFAULT 0.00,
  `total_pagado` decimal(14, 2) NOT NULL DEFAULT 0.00,
  `saldo` decimal(14, 2) GENERATED ALWAYS AS (`total_deuda` - `total_pagado`) STORED,
  `estado` enum('pendiente', 'pagado') NOT NULL DEFAULT 'pendiente',
  `fecha_deuda` date NOT NULL,
  `fecha_pago` date DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`iddeuda_compra`),
  KEY `idx_compra` (`idcompra`),
  KEY `idx_proveedor` (`idproveedor`),
  KEY `idx_estado` (`estado`),
  KEY `idx_fecha_deuda` (`fecha_deuda`),
  CONSTRAINT `fk_dc_compra` FOREIGN KEY (`idcompra`) REFERENCES `compras` (`idcompra`),
  CONSTRAINT `fk_dc_proveedor` FOREIGN KEY (`idproveedor`) REFERENCES `proveedor` (`idproveedor`)
) ENGINE = InnoDB AUTO_INCREMENT = 2 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: deuda_venta
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `deuda_venta` (
  `iddeuda` int(11) NOT NULL AUTO_INCREMENT,
  `idventa` int(11) NOT NULL,
  `idcliente` int(11) NOT NULL,
  `total_deuda` decimal(15, 2) NOT NULL,
  `total_pagado` decimal(15, 2) DEFAULT 0.00,
  `saldo` decimal(15, 2) DEFAULT 0.00,
  `estado` varchar(20) DEFAULT 'PENDIENTE',
  `fecha_deuda` date NOT NULL,
  `ult_fecha_pago` datetime DEFAULT NULL,
  `costo_empresa` decimal(15, 2) NOT NULL,
  `ganancia_credito` decimal(15, 2) DEFAULT 0.00,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`iddeuda`),
  KEY `fk_deuda_venta_venta` (`idventa`),
  KEY `fk_deuda_venta_cliente` (`idcliente`)
) ENGINE = InnoDB AUTO_INCREMENT = 3 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: egresos
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `egresos` (
  `idegreso` int(11) NOT NULL AUTO_INCREMENT,
  `idtipo_egreso` int(11) NOT NULL,
  `idformapago` int(11) DEFAULT NULL,
  `idcompra` int(11) DEFAULT NULL,
  `idpago_deuda_compra` int(11) DEFAULT NULL,
  `iddetalle_transferencia_pago` int(11) DEFAULT NULL,
  `iddetalle_cheque_compra_pago` int(11) DEFAULT NULL,
  `fecha` date NOT NULL,
  `hora` time DEFAULT NULL,
  `monto` decimal(15, 2) NOT NULL,
  `concepto` varchar(255) NOT NULL,
  `observacion` text DEFAULT NULL,
  `idmovimiento` int(11) NOT NULL,
  `creado_por` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  `iddetalle_tarjeta_compra_pago` int(11) DEFAULT NULL,
  PRIMARY KEY (`idegreso`),
  KEY `idtipo_egreso` (`idtipo_egreso`),
  KEY `idcompra` (`idcompra`),
  KEY `idpago_deuda_compra` (`idpago_deuda_compra`),
  KEY `fk_egresos_transferencia_pago` (`iddetalle_transferencia_pago`),
  KEY `fk_iddetalle_tarjeta_compra_pago` (`iddetalle_tarjeta_compra_pago`),
  KEY `fk_egresos_detalle_cheque_compra_pago` (`iddetalle_cheque_compra_pago`),
  KEY `fk_egresos_creado_por` (`creado_por`),
  KEY `idx_egresos_idformapago` (`idformapago`),
  CONSTRAINT `fk_egresos_forma_pago` FOREIGN KEY (`idformapago`) REFERENCES `formas_pago` (`idformapago`) ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 11 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: facturadores
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `facturadores` (
  `idfacturador` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_fantasia` varchar(255) NOT NULL,
  `titular` varchar(255) NOT NULL,
  `telefono` varchar(50) DEFAULT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  `ciudad` varchar(100) DEFAULT NULL,
  `ruc` varchar(20) NOT NULL,
  `timbrado_nro` varchar(20) NOT NULL,
  `fecha_inicio_vigente` date NOT NULL,
  `fecha_fin_vigente` date NOT NULL,
  `nro_factura_inicial_habilitada` varchar(20) DEFAULT NULL,
  `nro_factura_final_habilitada` varchar(20) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL,
  `culminado` tinyint(1) DEFAULT 0,
  `facturas_utilizadas` int(11) DEFAULT 0,
  `nro_factura_disponible` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`idfacturador`)
) ENGINE = InnoDB AUTO_INCREMENT = 4 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: formas_pago
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `formas_pago` (
  `idformapago` int(11) NOT NULL AUTO_INCREMENT,
  `descripcion` varchar(50) NOT NULL,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`idformapago`),
  UNIQUE KEY `descripcion` (`descripcion`)
) ENGINE = InnoDB AUTO_INCREMENT = 5 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: ingresos
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `ingresos` (
  `idingreso` int(11) NOT NULL AUTO_INCREMENT,
  `fecha` date NOT NULL,
  `hora` time DEFAULT curtime(),
  `monto` decimal(15, 2) NOT NULL,
  `concepto` varchar(255) DEFAULT NULL,
  `idtipo_ingreso` int(11) DEFAULT NULL,
  `observacion` text DEFAULT NULL,
  `idmovimiento` int(11) DEFAULT NULL,
  `creado_por` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `idventa` int(11) DEFAULT NULL,
  `idpago_deuda` int(11) DEFAULT NULL,
  `idformapago` int(11) DEFAULT NULL,
  `iddetalle_transferencia_cobro` int(11) DEFAULT NULL,
  `iddetalle_tarjeta_venta_cobro` int(11) DEFAULT NULL,
  `iddetalle_cheque_venta_cobro` int(11) DEFAULT NULL,
  PRIMARY KEY (`idingreso`),
  KEY `idtipo_ingreso` (`idtipo_ingreso`),
  KEY `fk_ingreso_venta` (`idventa`),
  KEY `fk_ingreso_pago_deuda` (`idpago_deuda`),
  KEY `fk_ingresos_formapago` (`idformapago`),
  KEY `fk_ingresos_transferencia` (`iddetalle_transferencia_cobro`),
  KEY `fk_ingresos_creado_por` (`creado_por`)
) ENGINE = InnoDB AUTO_INCREMENT = 15 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: libro_diario
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `libro_diario` (
  `id_diario` int(11) NOT NULL AUTO_INCREMENT,
  `fecha` date NOT NULL,
  `hora` time DEFAULT NULL,
  `concepto` varchar(255) NOT NULL,
  `cuenta_debe` varchar(50) NOT NULL,
  `cuenta_haber` varchar(50) NOT NULL,
  `monto` decimal(14, 2) NOT NULL,
  `idingreso` int(11) DEFAULT NULL,
  `idegreso` int(11) DEFAULT NULL,
  `idventa` int(11) DEFAULT NULL,
  `idcompra` int(11) DEFAULT NULL,
  `idcliente` int(11) DEFAULT NULL,
  `idproveedor` int(11) DEFAULT NULL,
  `idformapago` int(11) DEFAULT NULL,
  `idmovimiento` int(11) DEFAULT NULL,
  `creado_por` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_diario`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: movimiento_caja
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `movimiento_caja` (
  `idmovimiento` int(11) NOT NULL AUTO_INCREMENT,
  `idusuarios` int(11) DEFAULT NULL,
  `num_caja` int(11) DEFAULT NULL,
  `fecha_apertura` datetime DEFAULT NULL,
  `fecha_cierre` datetime DEFAULT NULL,
  `monto_apertura` decimal(10, 2) DEFAULT NULL,
  `monto_cierre` decimal(10, 2) DEFAULT NULL,
  `credito` decimal(10, 2) DEFAULT NULL,
  `gastos` decimal(10, 2) DEFAULT NULL,
  `cobrado` decimal(10, 2) DEFAULT NULL,
  `contado` decimal(10, 2) DEFAULT NULL,
  `ingresos` decimal(10, 2) DEFAULT NULL,
  `compras` decimal(10, 2) DEFAULT NULL,
  `estado` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`idmovimiento`),
  KEY `idusuarios` (`idusuarios`)
) ENGINE = InnoDB AUTO_INCREMENT = 4 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: producto_proveedor
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `producto_proveedor` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `idproducto` int(11) NOT NULL,
  `idproveedor` int(11) NOT NULL,
  `precio_compra` decimal(10, 2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `idproducto` (`idproducto`, `idproveedor`),
  UNIQUE KEY `unique_producto_proveedor` (`idproducto`, `idproveedor`),
  KEY `fk_proveedor` (`idproveedor`)
) ENGINE = InnoDB AUTO_INCREMENT = 7 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: productos
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `productos` (
  `idproducto` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_producto` varchar(100) NOT NULL,
  `cod_barra` varchar(100) DEFAULT NULL,
  `precio_compra` decimal(10, 2) DEFAULT NULL,
  `stock` decimal(10, 2) DEFAULT NULL,
  `idcategoria` int(11) DEFAULT NULL,
  `idproveedor` int(11) DEFAULT NULL,
  `precio_venta` decimal(10, 2) DEFAULT 0.00,
  `ubicacion` varchar(100) DEFAULT NULL,
  `iva` decimal(5, 2) DEFAULT 0.00,
  `estado` varchar(20) DEFAULT 'activo',
  `unidad_medida` varchar(10) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`idproducto`),
  UNIQUE KEY `nombre_producto` (`nombre_producto`),
  UNIQUE KEY `cod_barra` (`cod_barra`),
  KEY `idcategoria` (`idcategoria`),
  KEY `idproveedor` (`idproveedor`)
) ENGINE = InnoDB AUTO_INCREMENT = 5 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: proveedor
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `proveedor` (
  `idproveedor` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  `ruc` varchar(20) DEFAULT NULL,
  `razon` varchar(100) DEFAULT NULL,
  `estado` varchar(20) DEFAULT 'activo',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`idproveedor`)
) ENGINE = InnoDB AUTO_INCREMENT = 3 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: tipo_egreso
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `tipo_egreso` (
  `idtipo_egreso` int(11) NOT NULL AUTO_INCREMENT,
  `descripcion` varchar(100) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`idtipo_egreso`)
) ENGINE = InnoDB AUTO_INCREMENT = 6 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: tipo_ingreso
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `tipo_ingreso` (
  `idtipo_ingreso` int(11) NOT NULL AUTO_INCREMENT,
  `descripcion` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`idtipo_ingreso`)
) ENGINE = InnoDB AUTO_INCREMENT = 10 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: usuarios
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `usuarios` (
  `idusuarios` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `acceso` varchar(50) DEFAULT NULL,
  `login` varchar(50) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `estado` varchar(20) DEFAULT 'activo',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`idusuarios`),
  UNIQUE KEY `login` (`login`)
) ENGINE = InnoDB AUTO_INCREMENT = 2 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: ventas
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `ventas` (
  `idventa` int(11) NOT NULL AUTO_INCREMENT,
  `idusuarios` int(11) DEFAULT NULL,
  `idcliente` int(11) DEFAULT NULL,
  `total` decimal(15, 2) DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `hora` time DEFAULT NULL,
  `nro_factura` varchar(50) DEFAULT NULL,
  `nro_ticket` int(11) DEFAULT NULL,
  `tipo` enum('contado', 'credito') DEFAULT NULL,
  `estado` enum('activo', 'anulado') DEFAULT NULL,
  `idformapago` int(11) DEFAULT NULL,
  `iddato_transferencia_venta` int(11) DEFAULT NULL,
  `idmovimiento` int(11) DEFAULT NULL,
  `descuento` decimal(15, 2) DEFAULT 0.00,
  `saldo` decimal(15, 2) DEFAULT 0.00,
  `tipo_comprobante` enum('factura', 'ticket') DEFAULT NULL,
  `iva5` decimal(15, 2) DEFAULT 0.00,
  `iva10` decimal(15, 2) DEFAULT 0.00,
  `totaliva` decimal(15, 2) DEFAULT 0.00,
  `totalletras` text DEFAULT NULL,
  `estado_pago` enum('pagado', 'pendiente') DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  `idfacturador` int(11) DEFAULT NULL,
  `nombre_fantasia_facturador` varchar(255) DEFAULT NULL,
  `ruc_facturador` varchar(20) DEFAULT NULL,
  `timbrado_nro_facturador` varchar(20) DEFAULT NULL,
  `fecha_inicio_vigente_facturador` date DEFAULT NULL,
  `fecha_fin_vigente_facturador` date DEFAULT NULL,
  `iddetalle_cheque_venta` int(11) DEFAULT NULL,
  PRIMARY KEY (`idventa`),
  KEY `fk_venta_cliente` (`idcliente`),
  KEY `fk_ventas_usuarios` (`idusuarios`),
  KEY `fk_venta_formapago` (`idformapago`),
  KEY `fk_venta_transferencia` (`iddato_transferencia_venta`),
  KEY `fk_venta_cheque` (`iddetalle_cheque_venta`)
) ENGINE = InnoDB AUTO_INCREMENT = 14 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: ventas_programadas
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `ventas_programadas` (
  `idprogramacion` int(11) NOT NULL AUTO_INCREMENT,
  `idcliente` int(11) NOT NULL,
  `idproducto` int(11) NOT NULL,
  `cantidad` decimal(10, 2) NOT NULL DEFAULT 1.00,
  `fecha_inicio` date NOT NULL,
  `dia_programado` int(11) NOT NULL,
  `ultima_fecha_venta` date DEFAULT NULL,
  `estado` enum('activa', 'inactiva', 'cancelada') DEFAULT 'activa',
  `idusuario` int(11) NOT NULL,
  `observacion` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`idprogramacion`),
  KEY `idcliente` (`idcliente`),
  KEY `idproducto` (`idproducto`),
  KEY `idusuario` (`idusuario`)
) ENGINE = InnoDB AUTO_INCREMENT = 4 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: actividades_economicas
# ------------------------------------------------------------

INSERT INTO
  `actividades_economicas` (`idactividad`, `descripcion`)
VALUES
  (1, 'Test Activity Economy');
INSERT INTO
  `actividades_economicas` (`idactividad`, `descripcion`)
VALUES
  (2, 'TestActividad4');

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: arqueo
# ------------------------------------------------------------

INSERT INTO
  `arqueo` (
    `idarqueo`,
    `a50`,
    `a100`,
    `a500`,
    `a1000`,
    `a2000`,
    `a5000`,
    `a10000`,
    `a20000`,
    `a50000`,
    `a100000`,
    `total`,
    `detalle1`,
    `monto1`,
    `detalle2`,
    `monto2`,
    `detalle3`,
    `monto3`,
    `detalle4`,
    `monto4`,
    `detalle5`,
    `monto5`,
    `idmovimiento`
  )
VALUES
  (
    1,
    0,
    6,
    0,
    1,
    0,
    1,
    2,
    0,
    0,
    4,
    426600.00,
    '',
    0.00,
    '',
    0.00,
    '',
    0.00,
    '',
    0.00,
    '',
    0.00,
    2
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: asientos_contables
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: categorias
# ------------------------------------------------------------

INSERT INTO
  `categorias` (
    `idcategorias`,
    `categoria`,
    `estado`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    1,
    'TestCategory2',
    'activo',
    '2025-08-11 15:26:20',
    '2025-08-22 21:35:00',
    NULL
  );
INSERT INTO
  `categorias` (
    `idcategorias`,
    `categoria`,
    `estado`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    2,
    'Testcategory3',
    'activo',
    '2025-08-22 21:37:59',
    '2025-08-22 21:37:59',
    NULL
  );
INSERT INTO
  `categorias` (
    `idcategorias`,
    `categoria`,
    `estado`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    3,
    'Testcategory4',
    'activo',
    '2025-08-22 21:38:33',
    '2025-08-22 21:38:33',
    NULL
  );
INSERT INTO
  `categorias` (
    `idcategorias`,
    `categoria`,
    `estado`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    4,
    'Testcategory5',
    'activo',
    '2025-08-22 21:38:42',
    '2025-08-22 21:38:42',
    NULL
  );
INSERT INTO
  `categorias` (
    `idcategorias`,
    `categoria`,
    `estado`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    5,
    'Testcategory6',
    'activo',
    '2025-08-22 21:38:49',
    '2025-08-22 21:38:49',
    NULL
  );
INSERT INTO
  `categorias` (
    `idcategorias`,
    `categoria`,
    `estado`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    6,
    'testcategory7',
    'activo',
    '2025-08-22 21:38:56',
    '2025-08-22 21:38:56',
    NULL
  );
INSERT INTO
  `categorias` (
    `idcategorias`,
    `categoria`,
    `estado`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    7,
    'testcategory8',
    'activo',
    '2025-08-23 00:40:50',
    '2025-08-23 00:40:58',
    NULL
  );
INSERT INTO
  `categorias` (
    `idcategorias`,
    `categoria`,
    `estado`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    8,
    'testdsafasdf22',
    'activo',
    '2025-08-23 20:03:26',
    '2025-08-23 20:03:31',
    NULL
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: clientes
# ------------------------------------------------------------

INSERT INTO
  `clientes` (
    `idcliente`,
    `nombre`,
    `apellido`,
    `tipo`,
    `numDocumento`,
    `telefono`,
    `direccion`,
    `genero`,
    `estado`,
    `descripcion`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `tipo_cliente`
  )
VALUES
  (
    1,
    'TESTCLIENT3',
    'TESTCLIENT',
    'FISICA',
    '2222222',
    '0991332119',
    'TESTDIRECTION',
    'M',
    'activo',
    'TESTDESCRIPTION',
    '2025-08-11 15:24:56',
    '2025-08-28 20:39:08',
    NULL,
    'MINORISTA'
  );
INSERT INTO
  `clientes` (
    `idcliente`,
    `nombre`,
    `apellido`,
    `tipo`,
    `numDocumento`,
    `telefono`,
    `direccion`,
    `genero`,
    `estado`,
    `descripcion`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `tipo_cliente`
  )
VALUES
  (
    2,
    'TESTCLIENTE2',
    'TESTAPELLIDO',
    'FISICA',
    '123123',
    '12312312',
    'SDFSDFADSF',
    'M',
    'activo',
    'ADASDAS',
    '2025-08-28 20:39:42',
    '2025-08-28 20:39:42',
    NULL,
    'MINORISTA'
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: compras
# ------------------------------------------------------------

INSERT INTO
  `compras` (
    `idcompra`,
    `idusuarios`,
    `idproveedor`,
    `idmovimiento`,
    `iddetalle_transferencia_compra`,
    `iddetalle_tarjeta_compra`,
    `total`,
    `fecha`,
    `nro_factura`,
    `tipo`,
    `estado`,
    `descuento`,
    `observacion`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    1,
    1,
    1,
    2,
    NULL,
    NULL,
    50000.00,
    '2025-08-11 00:00:00',
    '00001',
    'contado',
    'pagado',
    0.00,
    'Inventario inicial',
    '2025-08-11 15:43:11',
    '2025-08-11 15:43:11',
    NULL
  );
INSERT INTO
  `compras` (
    `idcompra`,
    `idusuarios`,
    `idproveedor`,
    `idmovimiento`,
    `iddetalle_transferencia_compra`,
    `iddetalle_tarjeta_compra`,
    `total`,
    `fecha`,
    `nro_factura`,
    `tipo`,
    `estado`,
    `descuento`,
    `observacion`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    2,
    1,
    1,
    2,
    NULL,
    NULL,
    2500.00,
    '2025-08-11 00:00:00',
    '23213213',
    'credito',
    'pagado',
    0.00,
    'test',
    '2025-08-11 17:56:42',
    '2025-08-11 17:56:42',
    NULL
  );
INSERT INTO
  `compras` (
    `idcompra`,
    `idusuarios`,
    `idproveedor`,
    `idmovimiento`,
    `iddetalle_transferencia_compra`,
    `iddetalle_tarjeta_compra`,
    `total`,
    `fecha`,
    `nro_factura`,
    `tipo`,
    `estado`,
    `descuento`,
    `observacion`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    3,
    1,
    1,
    2,
    NULL,
    NULL,
    32000.00,
    '2025-08-23 00:00:00',
    '00001',
    'contado',
    'pagado',
    0.00,
    'Inventario inicial',
    '2025-08-23 20:19:22',
    '2025-08-23 20:19:22',
    NULL
  );
INSERT INTO
  `compras` (
    `idcompra`,
    `idusuarios`,
    `idproveedor`,
    `idmovimiento`,
    `iddetalle_transferencia_compra`,
    `iddetalle_tarjeta_compra`,
    `total`,
    `fecha`,
    `nro_factura`,
    `tipo`,
    `estado`,
    `descuento`,
    `observacion`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    4,
    1,
    2,
    3,
    NULL,
    NULL,
    3200.00,
    '2025-09-04 00:00:00',
    '3213123',
    'contado',
    'pagado',
    0.00,
    'test',
    '2025-09-04 14:24:14',
    '2025-09-04 14:24:14',
    NULL
  );
INSERT INTO
  `compras` (
    `idcompra`,
    `idusuarios`,
    `idproveedor`,
    `idmovimiento`,
    `iddetalle_transferencia_compra`,
    `iddetalle_tarjeta_compra`,
    `total`,
    `fecha`,
    `nro_factura`,
    `tipo`,
    `estado`,
    `descuento`,
    `observacion`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    5,
    1,
    2,
    3,
    NULL,
    NULL,
    3200.00,
    '2025-09-04 00:00:00',
    '565654',
    'contado',
    'pagado',
    0.00,
    'test',
    '2025-09-04 14:31:15',
    '2025-09-04 14:31:15',
    NULL
  );
INSERT INTO
  `compras` (
    `idcompra`,
    `idusuarios`,
    `idproveedor`,
    `idmovimiento`,
    `iddetalle_transferencia_compra`,
    `iddetalle_tarjeta_compra`,
    `total`,
    `fecha`,
    `nro_factura`,
    `tipo`,
    `estado`,
    `descuento`,
    `observacion`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    6,
    1,
    2,
    3,
    NULL,
    NULL,
    3200.00,
    '2025-09-04 00:00:00',
    '3342342',
    'contado',
    'pagado',
    0.00,
    NULL,
    '2025-09-04 14:32:06',
    '2025-09-04 14:32:06',
    NULL
  );
INSERT INTO
  `compras` (
    `idcompra`,
    `idusuarios`,
    `idproveedor`,
    `idmovimiento`,
    `iddetalle_transferencia_compra`,
    `iddetalle_tarjeta_compra`,
    `total`,
    `fecha`,
    `nro_factura`,
    `tipo`,
    `estado`,
    `descuento`,
    `observacion`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    7,
    1,
    1,
    3,
    NULL,
    NULL,
    60000.00,
    '2025-09-06 00:00:00',
    '00001',
    'contado',
    'pagado',
    0.00,
    'Inventario inicial',
    '2025-09-06 15:22:49',
    '2025-09-06 15:22:49',
    NULL
  );
INSERT INTO
  `compras` (
    `idcompra`,
    `idusuarios`,
    `idproveedor`,
    `idmovimiento`,
    `iddetalle_transferencia_compra`,
    `iddetalle_tarjeta_compra`,
    `total`,
    `fecha`,
    `nro_factura`,
    `tipo`,
    `estado`,
    `descuento`,
    `observacion`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    8,
    1,
    1,
    3,
    NULL,
    NULL,
    90000.00,
    '2025-09-06 00:00:00',
    '00001',
    'contado',
    'pagado',
    0.00,
    'Inventario inicial',
    '2025-09-06 20:16:00',
    '2025-09-06 20:16:00',
    NULL
  );
INSERT INTO
  `compras` (
    `idcompra`,
    `idusuarios`,
    `idproveedor`,
    `idmovimiento`,
    `iddetalle_transferencia_compra`,
    `iddetalle_tarjeta_compra`,
    `total`,
    `fecha`,
    `nro_factura`,
    `tipo`,
    `estado`,
    `descuento`,
    `observacion`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    9,
    1,
    2,
    3,
    NULL,
    NULL,
    3000.00,
    '2025-09-06 00:00:00',
    '3213212',
    'contado',
    'pagado',
    0.00,
    'TEST',
    '2025-09-06 20:17:28',
    '2025-09-06 20:17:28',
    NULL
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: configuracion
# ------------------------------------------------------------

INSERT INTO
  `configuracion` (`id`, `clave`, `valor`)
VALUES
  (1, 'sistema_venta_por_lote', 'false');
INSERT INTO
  `configuracion` (`id`, `clave`, `valor`)
VALUES
  (12, 'venta_fecha_vencimiento', 'false');
INSERT INTO
  `configuracion` (`id`, `clave`, `valor`)
VALUES
  (89, 'selectedTemplate', 't4');
INSERT INTO
  `configuracion` (`id`, `clave`, `valor`)
VALUES
  (156, 'ventas_programadas', 'true');

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: datos_bancarios
# ------------------------------------------------------------

INSERT INTO
  `datos_bancarios` (
    `iddatos_bancarios`,
    `banco_origen`,
    `numero_cuenta`,
    `tipo_cuenta`,
    `titular_cuenta`,
    `observacion`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    1,
    'banco',
    'tes',
    '13',
    'te',
    'o',
    '2025-08-31 19:30:35',
    '2025-08-31 19:30:35',
    NULL
  );
INSERT INTO
  `datos_bancarios` (
    `iddatos_bancarios`,
    `banco_origen`,
    `numero_cuenta`,
    `tipo_cuenta`,
    `titular_cuenta`,
    `observacion`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    2,
    'test',
    '123123',
    'CC',
    'Test Titular',
    'Test observacion2',
    '2025-08-31 19:43:31',
    '2025-08-31 19:54:24',
    NULL
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: datos_transferencia_venta
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: detalle_actividades_economicas
# ------------------------------------------------------------

INSERT INTO
  `detalle_actividades_economicas` (`iddetalle`, `idfacturador`, `idactividad`)
VALUES
  (1, 1, 1);
INSERT INTO
  `detalle_actividades_economicas` (`iddetalle`, `idfacturador`, `idactividad`)
VALUES
  (3, 2, 1);
INSERT INTO
  `detalle_actividades_economicas` (`iddetalle`, `idfacturador`, `idactividad`)
VALUES
  (4, 3, 2);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: detalle_cheque_venta_cobro
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: detalle_compra
# ------------------------------------------------------------

INSERT INTO
  `detalle_compra` (
    `iddetalle`,
    `idproducto`,
    `idcompra`,
    `idproveedor`,
    `cantidad`,
    `precio`,
    `sub_total`,
    `fecha_vencimiento`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `nombre_producto`,
    `unidad_medida`,
    `iva`,
    `stock_restante`
  )
VALUES
  (
    1,
    1,
    1,
    1,
    20.00,
    2500.00,
    50000.00,
    '2025-08-23',
    '2025-08-11 15:43:11',
    '2025-09-03 10:11:16',
    NULL,
    'TESTPRODUCT',
    'UNIDAD',
    10.00,
    16.00
  );
INSERT INTO
  `detalle_compra` (
    `iddetalle`,
    `idproducto`,
    `idcompra`,
    `idproveedor`,
    `cantidad`,
    `precio`,
    `sub_total`,
    `fecha_vencimiento`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `nombre_producto`,
    `unidad_medida`,
    `iva`,
    `stock_restante`
  )
VALUES
  (
    2,
    1,
    2,
    1,
    1.00,
    2500.00,
    2500.00,
    '2025-08-23',
    '2025-08-11 17:56:42',
    '2025-08-11 17:56:42',
    NULL,
    'TESTPRODUCT',
    'UNIDAD',
    10.00,
    1.00
  );
INSERT INTO
  `detalle_compra` (
    `iddetalle`,
    `idproducto`,
    `idcompra`,
    `idproveedor`,
    `cantidad`,
    `precio`,
    `sub_total`,
    `fecha_vencimiento`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `nombre_producto`,
    `unidad_medida`,
    `iva`,
    `stock_restante`
  )
VALUES
  (
    3,
    2,
    3,
    1,
    10.00,
    3200.00,
    32000.00,
    '0000-00-00',
    '2025-08-23 20:19:22',
    '2025-09-06 15:22:59',
    NULL,
    'TEST1',
    'UNIDAD',
    10.00,
    3.00
  );
INSERT INTO
  `detalle_compra` (
    `iddetalle`,
    `idproducto`,
    `idcompra`,
    `idproveedor`,
    `cantidad`,
    `precio`,
    `sub_total`,
    `fecha_vencimiento`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `nombre_producto`,
    `unidad_medida`,
    `iva`,
    `stock_restante`
  )
VALUES
  (
    4,
    2,
    4,
    2,
    1.00,
    3200.00,
    3200.00,
    '1899-11-30',
    '2025-09-04 14:24:14',
    '2025-09-04 14:24:14',
    NULL,
    'TEST1',
    'UNIDAD',
    10.00,
    1.00
  );
INSERT INTO
  `detalle_compra` (
    `iddetalle`,
    `idproducto`,
    `idcompra`,
    `idproveedor`,
    `cantidad`,
    `precio`,
    `sub_total`,
    `fecha_vencimiento`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `nombre_producto`,
    `unidad_medida`,
    `iva`,
    `stock_restante`
  )
VALUES
  (
    5,
    2,
    5,
    2,
    1.00,
    3200.00,
    3200.00,
    '2026-11-30',
    '2025-09-04 14:31:15',
    '2025-09-04 14:31:15',
    NULL,
    'TEST1',
    'UNIDAD',
    10.00,
    1.00
  );
INSERT INTO
  `detalle_compra` (
    `iddetalle`,
    `idproducto`,
    `idcompra`,
    `idproveedor`,
    `cantidad`,
    `precio`,
    `sub_total`,
    `fecha_vencimiento`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `nombre_producto`,
    `unidad_medida`,
    `iva`,
    `stock_restante`
  )
VALUES
  (
    6,
    2,
    6,
    2,
    1.00,
    3200.00,
    3200.00,
    '2027-11-30',
    '2025-09-04 14:32:06',
    '2025-09-04 14:32:06',
    NULL,
    'TEST1',
    'UNIDAD',
    10.00,
    1.00
  );
INSERT INTO
  `detalle_compra` (
    `iddetalle`,
    `idproducto`,
    `idcompra`,
    `idproveedor`,
    `cantidad`,
    `precio`,
    `sub_total`,
    `fecha_vencimiento`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `nombre_producto`,
    `unidad_medida`,
    `iva`,
    `stock_restante`
  )
VALUES
  (
    7,
    3,
    7,
    1,
    20.00,
    3000.00,
    60000.00,
    '2025-10-25',
    '2025-09-06 15:22:49',
    '2025-09-06 15:26:59',
    NULL,
    'GALLETA',
    'KG',
    10.00,
    19.30
  );
INSERT INTO
  `detalle_compra` (
    `iddetalle`,
    `idproducto`,
    `idcompra`,
    `idproveedor`,
    `cantidad`,
    `precio`,
    `sub_total`,
    `fecha_vencimiento`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `nombre_producto`,
    `unidad_medida`,
    `iva`,
    `stock_restante`
  )
VALUES
  (
    8,
    4,
    8,
    1,
    30.00,
    3000.00,
    90000.00,
    NULL,
    '2025-09-06 20:16:00',
    '2025-09-06 20:25:15',
    NULL,
    'REPUESTO1',
    'UNIDAD',
    10.00,
    28.00
  );
INSERT INTO
  `detalle_compra` (
    `iddetalle`,
    `idproducto`,
    `idcompra`,
    `idproveedor`,
    `cantidad`,
    `precio`,
    `sub_total`,
    `fecha_vencimiento`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `nombre_producto`,
    `unidad_medida`,
    `iva`,
    `stock_restante`
  )
VALUES
  (
    9,
    4,
    9,
    2,
    1.00,
    3000.00,
    3000.00,
    NULL,
    '2025-09-06 20:17:28',
    '2025-09-06 20:17:28',
    NULL,
    'REPUESTO1',
    'UNIDAD',
    10.00,
    1.00
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: detalle_pago_deuda_compra
# ------------------------------------------------------------

INSERT INTO
  `detalle_pago_deuda_compra` (
    `idpago_deuda_compra`,
    `iddeuda_compra`,
    `monto_pagado`,
    `fecha_pago`,
    `observacion`,
    `metodo_pago`,
    `creado_por`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    1,
    1,
    1.00,
    '2025-09-04 15:56:50',
    '---',
    'Desconocido',
    'sistema',
    '2025-09-04 15:56:50',
    '2025-09-04 15:56:50',
    NULL
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: detalle_pago_deuda_venta
# ------------------------------------------------------------

INSERT INTO
  `detalle_pago_deuda_venta` (
    `idpago_deuda`,
    `iddeuda`,
    `total_deuda`,
    `total_pagado`,
    `saldo`,
    `monto_pagado`,
    `fecha_pago`,
    `observacion`,
    `idformapago`,
    `creado_por`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `iddetalle_transferencia_cobro`,
    `iddetalle_tarjeta_venta_cobro`,
    `iddetalle_cheque_venta_cobro`
  )
VALUES
  (
    1,
    1,
    3500.00,
    2500.00,
    1000.00,
    2500.00,
    '2025-08-11 18:42:44',
    'test',
    1,
    1,
    '2025-08-11 18:42:44',
    '2025-08-11 18:42:44',
    NULL,
    NULL,
    NULL,
    NULL
  );
INSERT INTO
  `detalle_pago_deuda_venta` (
    `idpago_deuda`,
    `iddeuda`,
    `total_deuda`,
    `total_pagado`,
    `saldo`,
    `monto_pagado`,
    `fecha_pago`,
    `observacion`,
    `idformapago`,
    `creado_por`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `iddetalle_transferencia_cobro`,
    `iddetalle_tarjeta_venta_cobro`,
    `iddetalle_cheque_venta_cobro`
  )
VALUES
  (
    2,
    2,
    3500.00,
    1.00,
    3499.00,
    1.00,
    '2025-09-02 03:35:00',
    'test',
    1,
    1,
    '2025-09-02 03:35:00',
    '2025-09-02 03:35:00',
    NULL,
    NULL,
    NULL,
    NULL
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: detalle_producto
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: detalle_tarjeta_venta
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: detalle_tarjeta_venta_cobro
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: detalle_transferencia_cobro
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: detalle_transferencia_compra_pago
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: detalle_venta
# ------------------------------------------------------------

INSERT INTO
  `detalle_venta` (
    `iddetalle`,
    `idventa`,
    `idproducto`,
    `nombre_producto`,
    `cantidad`,
    `precio_venta`,
    `precio_compra`,
    `ganancia`,
    `sub_total`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `iva5`,
    `iva10`,
    `iddetalle_compra`
  )
VALUES
  (
    1,
    1,
    1,
    'TESTPRODUCT',
    1.00,
    3500.00,
    2500.00,
    1000.00,
    3500.00,
    '2025-08-11 17:50:14',
    '2025-08-11 17:50:14',
    NULL,
    0.00,
    318.18,
    1
  );
INSERT INTO
  `detalle_venta` (
    `iddetalle`,
    `idventa`,
    `idproducto`,
    `nombre_producto`,
    `cantidad`,
    `precio_venta`,
    `precio_compra`,
    `ganancia`,
    `sub_total`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `iva5`,
    `iva10`,
    `iddetalle_compra`
  )
VALUES
  (
    2,
    2,
    1,
    'TESTPRODUCT',
    1.00,
    3500.00,
    2500.00,
    0.00,
    3500.00,
    '2025-08-11 17:57:12',
    '2025-08-11 17:57:12',
    NULL,
    0.00,
    318.18,
    1
  );
INSERT INTO
  `detalle_venta` (
    `iddetalle`,
    `idventa`,
    `idproducto`,
    `nombre_producto`,
    `cantidad`,
    `precio_venta`,
    `precio_compra`,
    `ganancia`,
    `sub_total`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `iva5`,
    `iva10`,
    `iddetalle_compra`
  )
VALUES
  (
    3,
    3,
    1,
    'TESTPRODUCT',
    1.00,
    3500.00,
    2500.00,
    0.00,
    3500.00,
    '2025-08-18 20:35:30',
    '2025-08-18 20:35:30',
    NULL,
    0.00,
    318.18,
    1
  );
INSERT INTO
  `detalle_venta` (
    `iddetalle`,
    `idventa`,
    `idproducto`,
    `nombre_producto`,
    `cantidad`,
    `precio_venta`,
    `precio_compra`,
    `ganancia`,
    `sub_total`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `iva5`,
    `iva10`,
    `iddetalle_compra`
  )
VALUES
  (
    4,
    4,
    2,
    'TEST1',
    1.00,
    4500.00,
    3200.00,
    1300.00,
    4500.00,
    '2025-09-03 08:01:40',
    '2025-09-03 08:01:40',
    NULL,
    0.00,
    409.09,
    3
  );
INSERT INTO
  `detalle_venta` (
    `iddetalle`,
    `idventa`,
    `idproducto`,
    `nombre_producto`,
    `cantidad`,
    `precio_venta`,
    `precio_compra`,
    `ganancia`,
    `sub_total`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `iva5`,
    `iva10`,
    `iddetalle_compra`
  )
VALUES
  (
    5,
    5,
    2,
    'TEST1',
    1.00,
    4500.00,
    3200.00,
    1300.00,
    4500.00,
    '2025-09-03 08:12:46',
    '2025-09-03 08:12:46',
    NULL,
    0.00,
    409.09,
    3
  );
INSERT INTO
  `detalle_venta` (
    `iddetalle`,
    `idventa`,
    `idproducto`,
    `nombre_producto`,
    `cantidad`,
    `precio_venta`,
    `precio_compra`,
    `ganancia`,
    `sub_total`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `iva5`,
    `iva10`,
    `iddetalle_compra`
  )
VALUES
  (
    6,
    6,
    2,
    'TEST1',
    1.00,
    4500.00,
    3200.00,
    1300.00,
    4500.00,
    '2025-09-03 09:14:55',
    '2025-09-03 09:14:55',
    NULL,
    0.00,
    409.09,
    3
  );
INSERT INTO
  `detalle_venta` (
    `iddetalle`,
    `idventa`,
    `idproducto`,
    `nombre_producto`,
    `cantidad`,
    `precio_venta`,
    `precio_compra`,
    `ganancia`,
    `sub_total`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `iva5`,
    `iva10`,
    `iddetalle_compra`
  )
VALUES
  (
    7,
    7,
    2,
    'TEST1',
    1.00,
    4500.00,
    3200.00,
    1300.00,
    4500.00,
    '2025-09-03 09:30:01',
    '2025-09-03 09:30:01',
    NULL,
    0.00,
    409.09,
    3
  );
INSERT INTO
  `detalle_venta` (
    `iddetalle`,
    `idventa`,
    `idproducto`,
    `nombre_producto`,
    `cantidad`,
    `precio_venta`,
    `precio_compra`,
    `ganancia`,
    `sub_total`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `iva5`,
    `iva10`,
    `iddetalle_compra`
  )
VALUES
  (
    8,
    8,
    2,
    'TEST1',
    1.00,
    4500.00,
    3200.00,
    1300.00,
    4500.00,
    '2025-09-03 09:52:52',
    '2025-09-03 09:52:52',
    NULL,
    0.00,
    409.09,
    3
  );
INSERT INTO
  `detalle_venta` (
    `iddetalle`,
    `idventa`,
    `idproducto`,
    `nombre_producto`,
    `cantidad`,
    `precio_venta`,
    `precio_compra`,
    `ganancia`,
    `sub_total`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `iva5`,
    `iva10`,
    `iddetalle_compra`
  )
VALUES
  (
    9,
    9,
    2,
    'TEST1',
    1.00,
    4500.00,
    3200.00,
    1300.00,
    4500.00,
    '2025-09-03 10:11:16',
    '2025-09-03 10:11:16',
    NULL,
    0.00,
    409.09,
    3
  );
INSERT INTO
  `detalle_venta` (
    `iddetalle`,
    `idventa`,
    `idproducto`,
    `nombre_producto`,
    `cantidad`,
    `precio_venta`,
    `precio_compra`,
    `ganancia`,
    `sub_total`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `iva5`,
    `iva10`,
    `iddetalle_compra`
  )
VALUES
  (
    10,
    9,
    1,
    'TESTPRODUCT2',
    1.00,
    3500.00,
    2500.00,
    1000.00,
    3500.00,
    '2025-09-03 10:11:16',
    '2025-09-03 10:11:16',
    NULL,
    0.00,
    318.18,
    1
  );
INSERT INTO
  `detalle_venta` (
    `iddetalle`,
    `idventa`,
    `idproducto`,
    `nombre_producto`,
    `cantidad`,
    `precio_venta`,
    `precio_compra`,
    `ganancia`,
    `sub_total`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `iva5`,
    `iva10`,
    `iddetalle_compra`
  )
VALUES
  (
    11,
    10,
    2,
    'TEST1',
    1.00,
    4500.00,
    3200.00,
    1300.00,
    4500.00,
    '2025-09-06 15:22:59',
    '2025-09-06 15:22:59',
    NULL,
    0.00,
    409.09,
    3
  );
INSERT INTO
  `detalle_venta` (
    `iddetalle`,
    `idventa`,
    `idproducto`,
    `nombre_producto`,
    `cantidad`,
    `precio_venta`,
    `precio_compra`,
    `ganancia`,
    `sub_total`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `iva5`,
    `iva10`,
    `iddetalle_compra`
  )
VALUES
  (
    12,
    10,
    3,
    'GALLETA',
    0.60,
    4500.00,
    3000.00,
    900.00,
    2700.00,
    '2025-09-06 15:22:59',
    '2025-09-06 15:22:59',
    NULL,
    0.00,
    245.45,
    7
  );
INSERT INTO
  `detalle_venta` (
    `iddetalle`,
    `idventa`,
    `idproducto`,
    `nombre_producto`,
    `cantidad`,
    `precio_venta`,
    `precio_compra`,
    `ganancia`,
    `sub_total`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `iva5`,
    `iva10`,
    `iddetalle_compra`
  )
VALUES
  (
    13,
    11,
    3,
    'GALLETA',
    0.10,
    4500.00,
    3000.00,
    150.00,
    450.00,
    '2025-09-06 15:26:59',
    '2025-09-06 15:26:59',
    NULL,
    0.00,
    40.91,
    7
  );
INSERT INTO
  `detalle_venta` (
    `iddetalle`,
    `idventa`,
    `idproducto`,
    `nombre_producto`,
    `cantidad`,
    `precio_venta`,
    `precio_compra`,
    `ganancia`,
    `sub_total`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `iva5`,
    `iva10`,
    `iddetalle_compra`
  )
VALUES
  (
    14,
    12,
    4,
    'REPUESTO1',
    1.00,
    4500.00,
    3000.00,
    1500.00,
    4500.00,
    '2025-09-06 20:21:48',
    '2025-09-06 20:21:48',
    NULL,
    0.00,
    409.09,
    8
  );
INSERT INTO
  `detalle_venta` (
    `iddetalle`,
    `idventa`,
    `idproducto`,
    `nombre_producto`,
    `cantidad`,
    `precio_venta`,
    `precio_compra`,
    `ganancia`,
    `sub_total`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `iva5`,
    `iva10`,
    `iddetalle_compra`
  )
VALUES
  (
    15,
    13,
    4,
    'REPUESTO1',
    1.00,
    4500.00,
    3000.00,
    1500.00,
    4500.00,
    '2025-09-06 20:25:15',
    '2025-09-06 20:25:15',
    NULL,
    0.00,
    409.09,
    8
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: detalles_cheques_compra_pago
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: deuda_compra
# ------------------------------------------------------------

INSERT INTO
  `deuda_compra` (
    `iddeuda_compra`,
    `idcompra`,
    `idproveedor`,
    `total_deuda`,
    `total_pagado`,
    `saldo`,
    `estado`,
    `fecha_deuda`,
    `fecha_pago`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    1,
    2,
    1,
    2500.00,
    1.00,
    2499.00,
    'pendiente',
    '2025-08-11',
    NULL,
    '2025-08-11 17:56:42',
    '2025-09-04 15:56:50',
    NULL
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: deuda_venta
# ------------------------------------------------------------

INSERT INTO
  `deuda_venta` (
    `iddeuda`,
    `idventa`,
    `idcliente`,
    `total_deuda`,
    `total_pagado`,
    `saldo`,
    `estado`,
    `fecha_deuda`,
    `ult_fecha_pago`,
    `costo_empresa`,
    `ganancia_credito`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    1,
    2,
    1,
    3500.00,
    2500.00,
    1000.00,
    'pendiente',
    '2025-08-11',
    '2025-08-11 18:42:44',
    2500.00,
    0.00,
    '2025-08-11 17:57:12',
    '2025-08-11 18:42:44',
    NULL
  );
INSERT INTO
  `deuda_venta` (
    `iddeuda`,
    `idventa`,
    `idcliente`,
    `total_deuda`,
    `total_pagado`,
    `saldo`,
    `estado`,
    `fecha_deuda`,
    `ult_fecha_pago`,
    `costo_empresa`,
    `ganancia_credito`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    2,
    3,
    1,
    3500.00,
    1.00,
    3499.00,
    'pendiente',
    '2025-08-18',
    '2025-09-02 03:35:00',
    2500.00,
    -2499.00,
    '2025-08-18 20:35:30',
    '2025-09-02 03:35:00',
    NULL
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: egresos
# ------------------------------------------------------------

INSERT INTO
  `egresos` (
    `idegreso`,
    `idtipo_egreso`,
    `idformapago`,
    `idcompra`,
    `idpago_deuda_compra`,
    `iddetalle_transferencia_pago`,
    `iddetalle_cheque_compra_pago`,
    `fecha`,
    `hora`,
    `monto`,
    `concepto`,
    `observacion`,
    `idmovimiento`,
    `creado_por`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `iddetalle_tarjeta_compra_pago`
  )
VALUES
  (
    1,
    1,
    1,
    1,
    NULL,
    NULL,
    NULL,
    '2025-08-11',
    NULL,
    50000.00,
    'Egreso por compra ID 1',
    'Compra ID 1: TestProductx 20',
    2,
    1,
    '2025-08-11 15:43:11',
    NULL,
    NULL,
    NULL
  );
INSERT INTO
  `egresos` (
    `idegreso`,
    `idtipo_egreso`,
    `idformapago`,
    `idcompra`,
    `idpago_deuda_compra`,
    `iddetalle_transferencia_pago`,
    `iddetalle_cheque_compra_pago`,
    `fecha`,
    `hora`,
    `monto`,
    `concepto`,
    `observacion`,
    `idmovimiento`,
    `creado_por`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `iddetalle_tarjeta_compra_pago`
  )
VALUES
  (
    2,
    1,
    1,
    3,
    NULL,
    NULL,
    NULL,
    '2025-08-23',
    NULL,
    32000.00,
    'Egreso por compra ID 3',
    'Compra ID 3: test1x 10',
    2,
    1,
    '2025-08-23 20:19:22',
    NULL,
    NULL,
    NULL
  );
INSERT INTO
  `egresos` (
    `idegreso`,
    `idtipo_egreso`,
    `idformapago`,
    `idcompra`,
    `idpago_deuda_compra`,
    `iddetalle_transferencia_pago`,
    `iddetalle_cheque_compra_pago`,
    `fecha`,
    `hora`,
    `monto`,
    `concepto`,
    `observacion`,
    `idmovimiento`,
    `creado_por`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `iddetalle_tarjeta_compra_pago`
  )
VALUES
  (
    3,
    5,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    '2025-09-01',
    NULL,
    400.00,
    'test',
    'test',
    2,
    1,
    '2025-09-01 14:04:19',
    NULL,
    NULL,
    NULL
  );
INSERT INTO
  `egresos` (
    `idegreso`,
    `idtipo_egreso`,
    `idformapago`,
    `idcompra`,
    `idpago_deuda_compra`,
    `iddetalle_transferencia_pago`,
    `iddetalle_cheque_compra_pago`,
    `fecha`,
    `hora`,
    `monto`,
    `concepto`,
    `observacion`,
    `idmovimiento`,
    `creado_por`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `iddetalle_tarjeta_compra_pago`
  )
VALUES
  (
    4,
    1,
    1,
    4,
    NULL,
    NULL,
    NULL,
    '2025-09-04',
    NULL,
    3200.00,
    'Egreso por compra ID 4',
    'Compra ID 4: TEST1x 1',
    3,
    1,
    '2025-09-04 14:24:14',
    NULL,
    NULL,
    NULL
  );
INSERT INTO
  `egresos` (
    `idegreso`,
    `idtipo_egreso`,
    `idformapago`,
    `idcompra`,
    `idpago_deuda_compra`,
    `iddetalle_transferencia_pago`,
    `iddetalle_cheque_compra_pago`,
    `fecha`,
    `hora`,
    `monto`,
    `concepto`,
    `observacion`,
    `idmovimiento`,
    `creado_por`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `iddetalle_tarjeta_compra_pago`
  )
VALUES
  (
    5,
    1,
    1,
    5,
    NULL,
    NULL,
    NULL,
    '2025-09-04',
    NULL,
    3200.00,
    'Egreso por compra ID 5',
    'Compra ID 5: TEST1x 1',
    3,
    1,
    '2025-09-04 14:31:15',
    NULL,
    NULL,
    NULL
  );
INSERT INTO
  `egresos` (
    `idegreso`,
    `idtipo_egreso`,
    `idformapago`,
    `idcompra`,
    `idpago_deuda_compra`,
    `iddetalle_transferencia_pago`,
    `iddetalle_cheque_compra_pago`,
    `fecha`,
    `hora`,
    `monto`,
    `concepto`,
    `observacion`,
    `idmovimiento`,
    `creado_por`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `iddetalle_tarjeta_compra_pago`
  )
VALUES
  (
    6,
    1,
    1,
    6,
    NULL,
    NULL,
    NULL,
    '2025-09-04',
    NULL,
    3200.00,
    'Egreso por compra ID 6',
    'Compra ID 6: TEST1x 1',
    3,
    1,
    '2025-09-04 14:32:06',
    NULL,
    NULL,
    NULL
  );
INSERT INTO
  `egresos` (
    `idegreso`,
    `idtipo_egreso`,
    `idformapago`,
    `idcompra`,
    `idpago_deuda_compra`,
    `iddetalle_transferencia_pago`,
    `iddetalle_cheque_compra_pago`,
    `fecha`,
    `hora`,
    `monto`,
    `concepto`,
    `observacion`,
    `idmovimiento`,
    `creado_por`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `iddetalle_tarjeta_compra_pago`
  )
VALUES
  (
    7,
    2,
    NULL,
    2,
    1,
    NULL,
    NULL,
    '2025-09-04',
    NULL,
    1.00,
    'Egreso por pago de deuda de compra ID 1',
    '---',
    3,
    1,
    '2025-09-04 15:56:50',
    NULL,
    NULL,
    NULL
  );
INSERT INTO
  `egresos` (
    `idegreso`,
    `idtipo_egreso`,
    `idformapago`,
    `idcompra`,
    `idpago_deuda_compra`,
    `iddetalle_transferencia_pago`,
    `iddetalle_cheque_compra_pago`,
    `fecha`,
    `hora`,
    `monto`,
    `concepto`,
    `observacion`,
    `idmovimiento`,
    `creado_por`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `iddetalle_tarjeta_compra_pago`
  )
VALUES
  (
    8,
    1,
    1,
    7,
    NULL,
    NULL,
    NULL,
    '2025-09-06',
    NULL,
    60000.00,
    'Egreso por compra ID 7',
    'Compra ID 7: GALLETAx 20',
    3,
    1,
    '2025-09-06 15:22:49',
    NULL,
    NULL,
    NULL
  );
INSERT INTO
  `egresos` (
    `idegreso`,
    `idtipo_egreso`,
    `idformapago`,
    `idcompra`,
    `idpago_deuda_compra`,
    `iddetalle_transferencia_pago`,
    `iddetalle_cheque_compra_pago`,
    `fecha`,
    `hora`,
    `monto`,
    `concepto`,
    `observacion`,
    `idmovimiento`,
    `creado_por`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `iddetalle_tarjeta_compra_pago`
  )
VALUES
  (
    9,
    1,
    1,
    8,
    NULL,
    NULL,
    NULL,
    '2025-09-06',
    NULL,
    90000.00,
    'Egreso por compra ID 8',
    'Compra ID 8: REPUESTO1x 30',
    3,
    1,
    '2025-09-06 20:16:00',
    NULL,
    NULL,
    NULL
  );
INSERT INTO
  `egresos` (
    `idegreso`,
    `idtipo_egreso`,
    `idformapago`,
    `idcompra`,
    `idpago_deuda_compra`,
    `iddetalle_transferencia_pago`,
    `iddetalle_cheque_compra_pago`,
    `fecha`,
    `hora`,
    `monto`,
    `concepto`,
    `observacion`,
    `idmovimiento`,
    `creado_por`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `iddetalle_tarjeta_compra_pago`
  )
VALUES
  (
    10,
    1,
    1,
    9,
    NULL,
    NULL,
    NULL,
    '2025-09-06',
    NULL,
    3000.00,
    'Egreso por compra ID 9',
    'Compra ID 9: REPUESTO1x 1',
    3,
    1,
    '2025-09-06 20:17:28',
    NULL,
    NULL,
    NULL
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: facturadores
# ------------------------------------------------------------

INSERT INTO
  `facturadores` (
    `idfacturador`,
    `nombre_fantasia`,
    `titular`,
    `telefono`,
    `direccion`,
    `ciudad`,
    `ruc`,
    `timbrado_nro`,
    `fecha_inicio_vigente`,
    `fecha_fin_vigente`,
    `nro_factura_inicial_habilitada`,
    `nro_factura_final_habilitada`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `culminado`,
    `facturas_utilizadas`,
    `nro_factura_disponible`
  )
VALUES
  (
    1,
    'Test S.A',
    'TestFact',
    '0993333222',
    'TestDirection',
    'TestCity',
    '3333333-2',
    '5555555',
    '2025-08-11',
    '2026-08-11',
    '001-001-0001',
    '001-001-0030',
    '2025-08-11 15:45:11',
    '2025-08-11 15:45:11',
    NULL,
    0,
    0,
    NULL
  );
INSERT INTO
  `facturadores` (
    `idfacturador`,
    `nombre_fantasia`,
    `titular`,
    `telefono`,
    `direccion`,
    `ciudad`,
    `ruc`,
    `timbrado_nro`,
    `fecha_inicio_vigente`,
    `fecha_fin_vigente`,
    `nro_factura_inicial_habilitada`,
    `nro_factura_final_habilitada`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `culminado`,
    `facturas_utilizadas`,
    `nro_factura_disponible`
  )
VALUES
  (
    2,
    'test',
    'test',
    '234234',
    'test',
    'test',
    '564',
    '56565465',
    '2025-02-05',
    '2026-02-01',
    '001-001-00056',
    '001-001-00090',
    '2025-08-31 21:39:04',
    '2025-09-06 15:26:59',
    NULL,
    0,
    1,
    '001-001-0000057'
  );
INSERT INTO
  `facturadores` (
    `idfacturador`,
    `nombre_fantasia`,
    `titular`,
    `telefono`,
    `direccion`,
    `ciudad`,
    `ruc`,
    `timbrado_nro`,
    `fecha_inicio_vigente`,
    `fecha_fin_vigente`,
    `nro_factura_inicial_habilitada`,
    `nro_factura_final_habilitada`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `culminado`,
    `facturas_utilizadas`,
    `nro_factura_disponible`
  )
VALUES
  (
    3,
    'REPUESTOS S.A',
    'TITULAR PRUEBA',
    '65465465',
    'SAN JUAN',
    'SAN JUAN',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    '001-001-0001',
    '001-001-0030',
    '2025-09-06 20:24:29',
    '2025-09-06 20:25:15',
    NULL,
    0,
    1,
    '001-001-0000002'
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: formas_pago
# ------------------------------------------------------------

INSERT INTO
  `formas_pago` (`idformapago`, `descripcion`, `deleted_at`)
VALUES
  (1, 'Efectivo', NULL);
INSERT INTO
  `formas_pago` (`idformapago`, `descripcion`, `deleted_at`)
VALUES
  (2, 'Transferencia Bancaria', NULL);
INSERT INTO
  `formas_pago` (`idformapago`, `descripcion`, `deleted_at`)
VALUES
  (3, 'Cheque', NULL);
INSERT INTO
  `formas_pago` (`idformapago`, `descripcion`, `deleted_at`)
VALUES
  (4, 'Tarjeta C/D', NULL);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: ingresos
# ------------------------------------------------------------

INSERT INTO
  `ingresos` (
    `idingreso`,
    `fecha`,
    `hora`,
    `monto`,
    `concepto`,
    `idtipo_ingreso`,
    `observacion`,
    `idmovimiento`,
    `creado_por`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idventa`,
    `idpago_deuda`,
    `idformapago`,
    `iddetalle_transferencia_cobro`,
    `iddetalle_tarjeta_venta_cobro`,
    `iddetalle_cheque_venta_cobro`
  )
VALUES
  (
    1,
    '2025-08-11',
    NULL,
    3500.00,
    'Ingreso por venta contado ID 1',
    1,
    'Venta contado ID 1: 1x TESTPRODUCT',
    2,
    1,
    '2025-08-11 17:50:14',
    NULL,
    NULL,
    1,
    NULL,
    1,
    NULL,
    NULL,
    NULL
  );
INSERT INTO
  `ingresos` (
    `idingreso`,
    `fecha`,
    `hora`,
    `monto`,
    `concepto`,
    `idtipo_ingreso`,
    `observacion`,
    `idmovimiento`,
    `creado_por`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idventa`,
    `idpago_deuda`,
    `idformapago`,
    `iddetalle_transferencia_cobro`,
    `iddetalle_tarjeta_venta_cobro`,
    `iddetalle_cheque_venta_cobro`
  )
VALUES
  (
    2,
    '2025-08-11',
    NULL,
    2500.00,
    'Cobro de deuda de venta ID 1',
    2,
    'test',
    2,
    1,
    '2025-08-11 18:42:44',
    NULL,
    NULL,
    NULL,
    1,
    1,
    NULL,
    NULL,
    NULL
  );
INSERT INTO
  `ingresos` (
    `idingreso`,
    `fecha`,
    `hora`,
    `monto`,
    `concepto`,
    `idtipo_ingreso`,
    `observacion`,
    `idmovimiento`,
    `creado_por`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idventa`,
    `idpago_deuda`,
    `idformapago`,
    `iddetalle_transferencia_cobro`,
    `iddetalle_tarjeta_venta_cobro`,
    `iddetalle_cheque_venta_cobro`
  )
VALUES
  (
    3,
    '2025-09-01',
    NULL,
    3000.00,
    'test',
    4,
    'test',
    2,
    1,
    '2025-09-01 11:35:05',
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL
  );
INSERT INTO
  `ingresos` (
    `idingreso`,
    `fecha`,
    `hora`,
    `monto`,
    `concepto`,
    `idtipo_ingreso`,
    `observacion`,
    `idmovimiento`,
    `creado_por`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idventa`,
    `idpago_deuda`,
    `idformapago`,
    `iddetalle_transferencia_cobro`,
    `iddetalle_tarjeta_venta_cobro`,
    `iddetalle_cheque_venta_cobro`
  )
VALUES
  (
    4,
    '2025-09-02',
    NULL,
    1.00,
    'Cobro de deuda de venta ID 2',
    2,
    'test',
    3,
    1,
    '2025-09-02 03:35:00',
    NULL,
    NULL,
    NULL,
    2,
    1,
    NULL,
    NULL,
    NULL
  );
INSERT INTO
  `ingresos` (
    `idingreso`,
    `fecha`,
    `hora`,
    `monto`,
    `concepto`,
    `idtipo_ingreso`,
    `observacion`,
    `idmovimiento`,
    `creado_por`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idventa`,
    `idpago_deuda`,
    `idformapago`,
    `iddetalle_transferencia_cobro`,
    `iddetalle_tarjeta_venta_cobro`,
    `iddetalle_cheque_venta_cobro`
  )
VALUES
  (
    5,
    '2025-09-03',
    NULL,
    4500.00,
    'Ingreso por venta contado ID 4',
    1,
    'Venta contado ID 4: 1x TEST1',
    3,
    1,
    '2025-09-03 08:01:40',
    NULL,
    NULL,
    4,
    NULL,
    1,
    NULL,
    NULL,
    NULL
  );
INSERT INTO
  `ingresos` (
    `idingreso`,
    `fecha`,
    `hora`,
    `monto`,
    `concepto`,
    `idtipo_ingreso`,
    `observacion`,
    `idmovimiento`,
    `creado_por`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idventa`,
    `idpago_deuda`,
    `idformapago`,
    `iddetalle_transferencia_cobro`,
    `iddetalle_tarjeta_venta_cobro`,
    `iddetalle_cheque_venta_cobro`
  )
VALUES
  (
    6,
    '2025-09-03',
    NULL,
    4500.00,
    'Ingreso por venta contado ID 5',
    1,
    'Venta contado ID 5: 1x TEST1',
    3,
    1,
    '2025-09-03 08:12:46',
    NULL,
    NULL,
    5,
    NULL,
    1,
    NULL,
    NULL,
    NULL
  );
INSERT INTO
  `ingresos` (
    `idingreso`,
    `fecha`,
    `hora`,
    `monto`,
    `concepto`,
    `idtipo_ingreso`,
    `observacion`,
    `idmovimiento`,
    `creado_por`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idventa`,
    `idpago_deuda`,
    `idformapago`,
    `iddetalle_transferencia_cobro`,
    `iddetalle_tarjeta_venta_cobro`,
    `iddetalle_cheque_venta_cobro`
  )
VALUES
  (
    7,
    '2025-09-03',
    NULL,
    4500.00,
    'Ingreso por venta contado ID 6',
    1,
    'Venta contado ID 6: 1x TEST1',
    3,
    1,
    '2025-09-03 09:14:55',
    NULL,
    NULL,
    6,
    NULL,
    1,
    NULL,
    NULL,
    NULL
  );
INSERT INTO
  `ingresos` (
    `idingreso`,
    `fecha`,
    `hora`,
    `monto`,
    `concepto`,
    `idtipo_ingreso`,
    `observacion`,
    `idmovimiento`,
    `creado_por`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idventa`,
    `idpago_deuda`,
    `idformapago`,
    `iddetalle_transferencia_cobro`,
    `iddetalle_tarjeta_venta_cobro`,
    `iddetalle_cheque_venta_cobro`
  )
VALUES
  (
    8,
    '2025-09-03',
    NULL,
    4500.00,
    'Ingreso por venta contado ID 7',
    1,
    'Venta contado ID 7: 1x TEST1',
    3,
    1,
    '2025-09-03 09:30:01',
    NULL,
    NULL,
    7,
    NULL,
    1,
    NULL,
    NULL,
    NULL
  );
INSERT INTO
  `ingresos` (
    `idingreso`,
    `fecha`,
    `hora`,
    `monto`,
    `concepto`,
    `idtipo_ingreso`,
    `observacion`,
    `idmovimiento`,
    `creado_por`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idventa`,
    `idpago_deuda`,
    `idformapago`,
    `iddetalle_transferencia_cobro`,
    `iddetalle_tarjeta_venta_cobro`,
    `iddetalle_cheque_venta_cobro`
  )
VALUES
  (
    9,
    '2025-09-03',
    NULL,
    4500.00,
    'Ingreso por venta contado ID 8',
    1,
    'Venta contado ID 8: 1x TEST1',
    3,
    1,
    '2025-09-03 09:52:52',
    NULL,
    NULL,
    8,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL
  );
INSERT INTO
  `ingresos` (
    `idingreso`,
    `fecha`,
    `hora`,
    `monto`,
    `concepto`,
    `idtipo_ingreso`,
    `observacion`,
    `idmovimiento`,
    `creado_por`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idventa`,
    `idpago_deuda`,
    `idformapago`,
    `iddetalle_transferencia_cobro`,
    `iddetalle_tarjeta_venta_cobro`,
    `iddetalle_cheque_venta_cobro`
  )
VALUES
  (
    10,
    '2025-09-03',
    NULL,
    8000.00,
    'Ingreso por venta contado ID 9',
    1,
    'Venta contado ID 9: 1x TEST1, 1x TESTPRODUCT2',
    3,
    1,
    '2025-09-03 10:11:16',
    NULL,
    NULL,
    9,
    NULL,
    1,
    NULL,
    NULL,
    NULL
  );
INSERT INTO
  `ingresos` (
    `idingreso`,
    `fecha`,
    `hora`,
    `monto`,
    `concepto`,
    `idtipo_ingreso`,
    `observacion`,
    `idmovimiento`,
    `creado_por`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idventa`,
    `idpago_deuda`,
    `idformapago`,
    `iddetalle_transferencia_cobro`,
    `iddetalle_tarjeta_venta_cobro`,
    `iddetalle_cheque_venta_cobro`
  )
VALUES
  (
    11,
    '2025-09-06',
    NULL,
    7200.00,
    'Ingreso por venta contado ID 10',
    1,
    'Venta contado ID 10: 1x TEST1, 0.6x GALLETA',
    3,
    1,
    '2025-09-06 15:22:59',
    NULL,
    NULL,
    10,
    NULL,
    1,
    NULL,
    NULL,
    NULL
  );
INSERT INTO
  `ingresos` (
    `idingreso`,
    `fecha`,
    `hora`,
    `monto`,
    `concepto`,
    `idtipo_ingreso`,
    `observacion`,
    `idmovimiento`,
    `creado_por`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idventa`,
    `idpago_deuda`,
    `idformapago`,
    `iddetalle_transferencia_cobro`,
    `iddetalle_tarjeta_venta_cobro`,
    `iddetalle_cheque_venta_cobro`
  )
VALUES
  (
    12,
    '2025-09-06',
    NULL,
    450.00,
    'Ingreso por venta contado ID 11',
    1,
    'Venta contado ID 11: 0.1x GALLETA',
    3,
    1,
    '2025-09-06 15:26:59',
    NULL,
    NULL,
    11,
    NULL,
    1,
    NULL,
    NULL,
    NULL
  );
INSERT INTO
  `ingresos` (
    `idingreso`,
    `fecha`,
    `hora`,
    `monto`,
    `concepto`,
    `idtipo_ingreso`,
    `observacion`,
    `idmovimiento`,
    `creado_por`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idventa`,
    `idpago_deuda`,
    `idformapago`,
    `iddetalle_transferencia_cobro`,
    `iddetalle_tarjeta_venta_cobro`,
    `iddetalle_cheque_venta_cobro`
  )
VALUES
  (
    13,
    '2025-09-06',
    NULL,
    4500.00,
    'Ingreso por venta contado ID 12',
    1,
    'Venta contado ID 12: 1x REPUESTO1',
    3,
    1,
    '2025-09-06 20:21:48',
    NULL,
    NULL,
    12,
    NULL,
    1,
    NULL,
    NULL,
    NULL
  );
INSERT INTO
  `ingresos` (
    `idingreso`,
    `fecha`,
    `hora`,
    `monto`,
    `concepto`,
    `idtipo_ingreso`,
    `observacion`,
    `idmovimiento`,
    `creado_por`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idventa`,
    `idpago_deuda`,
    `idformapago`,
    `iddetalle_transferencia_cobro`,
    `iddetalle_tarjeta_venta_cobro`,
    `iddetalle_cheque_venta_cobro`
  )
VALUES
  (
    14,
    '2025-09-06',
    NULL,
    4500.00,
    'Ingreso por venta contado ID 13',
    1,
    'Venta contado ID 13: 1x REPUESTO1',
    3,
    1,
    '2025-09-06 20:25:15',
    NULL,
    NULL,
    13,
    NULL,
    1,
    NULL,
    NULL,
    NULL
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: libro_diario
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: movimiento_caja
# ------------------------------------------------------------

INSERT INTO
  `movimiento_caja` (
    `idmovimiento`,
    `idusuarios`,
    `num_caja`,
    `fecha_apertura`,
    `fecha_cierre`,
    `monto_apertura`,
    `monto_cierre`,
    `credito`,
    `gastos`,
    `cobrado`,
    `contado`,
    `ingresos`,
    `compras`,
    `estado`
  )
VALUES
  (
    2,
    1,
    1,
    '2025-08-11 18:26:50',
    '2025-09-01 16:56:57',
    500000.00,
    432600.00,
    7000.00,
    0.00,
    2500.00,
    3500.00,
    9000.00,
    82000.00,
    'cerrado'
  );
INSERT INTO
  `movimiento_caja` (
    `idmovimiento`,
    `idusuarios`,
    `num_caja`,
    `fecha_apertura`,
    `fecha_cierre`,
    `monto_apertura`,
    `monto_cierre`,
    `credito`,
    `gastos`,
    `cobrado`,
    `contado`,
    `ingresos`,
    `compras`,
    `estado`
  )
VALUES
  (
    3,
    1,
    2,
    '2025-09-01 20:01:05',
    NULL,
    300000.00,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    'abierto'
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: producto_proveedor
# ------------------------------------------------------------

INSERT INTO
  `producto_proveedor` (
    `id`,
    `idproducto`,
    `idproveedor`,
    `precio_compra`,
    `created_at`,
    `updated_at`
  )
VALUES
  (
    1,
    1,
    1,
    2500.00,
    '2025-08-11 15:43:11',
    '2025-08-11 15:43:11'
  );
INSERT INTO
  `producto_proveedor` (
    `id`,
    `idproducto`,
    `idproveedor`,
    `precio_compra`,
    `created_at`,
    `updated_at`
  )
VALUES
  (
    2,
    2,
    1,
    3200.00,
    '2025-08-23 20:19:22',
    '2025-08-23 20:19:22'
  );
INSERT INTO
  `producto_proveedor` (
    `id`,
    `idproducto`,
    `idproveedor`,
    `precio_compra`,
    `created_at`,
    `updated_at`
  )
VALUES
  (
    3,
    2,
    2,
    3200.00,
    '2025-09-04 14:24:14',
    '2025-09-04 14:24:14'
  );
INSERT INTO
  `producto_proveedor` (
    `id`,
    `idproducto`,
    `idproveedor`,
    `precio_compra`,
    `created_at`,
    `updated_at`
  )
VALUES
  (
    4,
    3,
    1,
    3000.00,
    '2025-09-06 15:22:49',
    '2025-09-06 15:22:49'
  );
INSERT INTO
  `producto_proveedor` (
    `id`,
    `idproducto`,
    `idproveedor`,
    `precio_compra`,
    `created_at`,
    `updated_at`
  )
VALUES
  (
    5,
    4,
    1,
    3000.00,
    '2025-09-06 20:16:00',
    '2025-09-06 20:16:00'
  );
INSERT INTO
  `producto_proveedor` (
    `id`,
    `idproducto`,
    `idproveedor`,
    `precio_compra`,
    `created_at`,
    `updated_at`
  )
VALUES
  (
    6,
    4,
    2,
    3000.00,
    '2025-09-06 20:17:28',
    '2025-09-06 20:17:28'
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: productos
# ------------------------------------------------------------

INSERT INTO
  `productos` (
    `idproducto`,
    `nombre_producto`,
    `cod_barra`,
    `precio_compra`,
    `stock`,
    `idcategoria`,
    `idproveedor`,
    `precio_venta`,
    `ubicacion`,
    `iva`,
    `estado`,
    `unidad_medida`,
    `deleted_at`,
    `created_at`,
    `updated_at`
  )
VALUES
  (
    1,
    'TESTPRODUCT2',
    '1321321',
    2500.00,
    17.00,
    1,
    NULL,
    3500.00,
    'TestUbication',
    10.00,
    'activo',
    'UNIDAD',
    NULL,
    '2025-08-11 15:43:11',
    '2025-09-03 10:11:16'
  );
INSERT INTO
  `productos` (
    `idproducto`,
    `nombre_producto`,
    `cod_barra`,
    `precio_compra`,
    `stock`,
    `idcategoria`,
    `idproveedor`,
    `precio_venta`,
    `ubicacion`,
    `iva`,
    `estado`,
    `unidad_medida`,
    `deleted_at`,
    `created_at`,
    `updated_at`
  )
VALUES
  (
    2,
    'TEST1',
    '5615',
    3200.00,
    6.00,
    8,
    NULL,
    4500.00,
    'test',
    10.00,
    'activo',
    'UNIDAD',
    NULL,
    '2025-08-23 20:19:22',
    '2025-09-06 15:22:59'
  );
INSERT INTO
  `productos` (
    `idproducto`,
    `nombre_producto`,
    `cod_barra`,
    `precio_compra`,
    `stock`,
    `idcategoria`,
    `idproveedor`,
    `precio_venta`,
    `ubicacion`,
    `iva`,
    `estado`,
    `unidad_medida`,
    `deleted_at`,
    `created_at`,
    `updated_at`
  )
VALUES
  (
    3,
    'GALLETA',
    '23123213',
    3000.00,
    19.30,
    8,
    NULL,
    4500.00,
    'GONDOLA',
    10.00,
    'activo',
    'KG',
    NULL,
    '2025-09-06 15:22:49',
    '2025-09-06 15:26:59'
  );
INSERT INTO
  `productos` (
    `idproducto`,
    `nombre_producto`,
    `cod_barra`,
    `precio_compra`,
    `stock`,
    `idcategoria`,
    `idproveedor`,
    `precio_venta`,
    `ubicacion`,
    `iva`,
    `estado`,
    `unidad_medida`,
    `deleted_at`,
    `created_at`,
    `updated_at`
  )
VALUES
  (
    4,
    'REPUESTO1',
    '34234234',
    3000.00,
    29.00,
    4,
    NULL,
    4500.00,
    'ADSFASD',
    10.00,
    'activo',
    'UNIDAD',
    NULL,
    '2025-09-06 20:16:00',
    '2025-09-06 20:25:15'
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: proveedor
# ------------------------------------------------------------

INSERT INTO
  `proveedor` (
    `idproveedor`,
    `nombre`,
    `telefono`,
    `direccion`,
    `ruc`,
    `razon`,
    `estado`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    1,
    'TestProvider',
    '0981222333',
    'TestDirection',
    '45555-1',
    'TestReason',
    'activo',
    '2025-08-11 14:57:43',
    '2025-08-11 14:57:43',
    NULL
  );
INSERT INTO
  `proveedor` (
    `idproveedor`,
    `nombre`,
    `telefono`,
    `direccion`,
    `ruc`,
    `razon`,
    `estado`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    2,
    'test5',
    '3432423',
    'asdasd',
    '12312',
    'sadas',
    'activo',
    '2025-08-26 22:32:22',
    '2025-08-26 22:50:05',
    NULL
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: tipo_egreso
# ------------------------------------------------------------

INSERT INTO
  `tipo_egreso` (
    `idtipo_egreso`,
    `descripcion`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    1,
    'Egresos Varios',
    '2025-07-29 21:12:13',
    '2025-07-29 23:43:01',
    NULL
  );
INSERT INTO
  `tipo_egreso` (
    `idtipo_egreso`,
    `descripcion`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    2,
    'Pago de compras',
    '2025-07-29 23:46:22',
    '2025-07-29 23:46:22',
    NULL
  );
INSERT INTO
  `tipo_egreso` (
    `idtipo_egreso`,
    `descripcion`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    3,
    'Egreso por ajuste',
    '2025-07-29 23:46:22',
    '2025-07-29 23:46:22',
    NULL
  );
INSERT INTO
  `tipo_egreso` (
    `idtipo_egreso`,
    `descripcion`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    4,
    'Egreso extra',
    '2025-07-29 23:46:22',
    '2025-07-29 23:46:22',
    NULL
  );
INSERT INTO
  `tipo_egreso` (
    `idtipo_egreso`,
    `descripcion`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    5,
    'Donación',
    '2025-07-29 23:46:22',
    '2025-07-29 23:46:22',
    NULL
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: tipo_ingreso
# ------------------------------------------------------------

INSERT INTO
  `tipo_ingreso` (
    `idtipo_ingreso`,
    `descripcion`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    1,
    'Ingresos Varios',
    '2025-07-13 00:13:16',
    '2025-07-13 00:13:16',
    NULL
  );
INSERT INTO
  `tipo_ingreso` (
    `idtipo_ingreso`,
    `descripcion`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    2,
    'Pago de deuda',
    '2025-07-26 16:18:01',
    NULL,
    NULL
  );
INSERT INTO
  `tipo_ingreso` (
    `idtipo_ingreso`,
    `descripcion`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    3,
    'Ingreso por ajuste',
    '2025-07-26 16:18:01',
    NULL,
    NULL
  );
INSERT INTO
  `tipo_ingreso` (
    `idtipo_ingreso`,
    `descripcion`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    4,
    'Ingreso extra',
    '2025-07-26 16:18:01',
    NULL,
    NULL
  );
INSERT INTO
  `tipo_ingreso` (
    `idtipo_ingreso`,
    `descripcion`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (5, 'Donación', '2025-07-26 16:18:01', NULL, NULL);
INSERT INTO
  `tipo_ingreso` (
    `idtipo_ingreso`,
    `descripcion`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (6, 'TestType', '2025-07-26 16:18:01', NULL, NULL);
INSERT INTO
  `tipo_ingreso` (
    `idtipo_ingreso`,
    `descripcion`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (7, 'TestType2', '2025-07-26 16:18:01', NULL, NULL);
INSERT INTO
  `tipo_ingreso` (
    `idtipo_ingreso`,
    `descripcion`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (8, 'test1', '2025-07-26 16:18:01', NULL, NULL);
INSERT INTO
  `tipo_ingreso` (
    `idtipo_ingreso`,
    `descripcion`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    9,
    'TestIngreso2',
    '2025-09-01 12:19:45',
    '2025-09-01 12:19:45',
    NULL
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: usuarios
# ------------------------------------------------------------

INSERT INTO
  `usuarios` (
    `idusuarios`,
    `nombre`,
    `apellido`,
    `telefono`,
    `acceso`,
    `login`,
    `password`,
    `estado`,
    `created_at`,
    `updated_at`,
    `deleted_at`
  )
VALUES
  (
    1,
    'Admin',
    'E',
    '9822222',
    'Administrador',
    'usuarioAdmin',
    '$2b$10$umv9ZWHw79d1SS21AhhJ0OqTKGPsWiUZ.ka5hqiCVJHtJHeAp99r6',
    'activo',
    '2025-07-31 17:49:10',
    '2025-08-11 14:59:32',
    NULL
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: ventas
# ------------------------------------------------------------

INSERT INTO
  `ventas` (
    `idventa`,
    `idusuarios`,
    `idcliente`,
    `total`,
    `fecha`,
    `hora`,
    `nro_factura`,
    `nro_ticket`,
    `tipo`,
    `estado`,
    `idformapago`,
    `iddato_transferencia_venta`,
    `idmovimiento`,
    `descuento`,
    `saldo`,
    `tipo_comprobante`,
    `iva5`,
    `iva10`,
    `totaliva`,
    `totalletras`,
    `estado_pago`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idfacturador`,
    `nombre_fantasia_facturador`,
    `ruc_facturador`,
    `timbrado_nro_facturador`,
    `fecha_inicio_vigente_facturador`,
    `fecha_fin_vigente_facturador`,
    `iddetalle_cheque_venta`
  )
VALUES
  (
    1,
    1,
    1,
    3500.00,
    '2025-08-11',
    '17:50:14',
    '',
    1,
    'contado',
    'activo',
    1,
    NULL,
    2,
    0.00,
    0.00,
    'ticket',
    0.00,
    318.18,
    318.18,
    'Tres Mil Quinientos guaraníes',
    NULL,
    '2025-08-11 17:50:14',
    '2025-08-11 17:50:14',
    NULL,
    1,
    'Test S.A',
    '3333333-2',
    '5555555',
    '2025-08-11',
    '2026-08-11',
    NULL
  );
INSERT INTO
  `ventas` (
    `idventa`,
    `idusuarios`,
    `idcliente`,
    `total`,
    `fecha`,
    `hora`,
    `nro_factura`,
    `nro_ticket`,
    `tipo`,
    `estado`,
    `idformapago`,
    `iddato_transferencia_venta`,
    `idmovimiento`,
    `descuento`,
    `saldo`,
    `tipo_comprobante`,
    `iva5`,
    `iva10`,
    `totaliva`,
    `totalletras`,
    `estado_pago`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idfacturador`,
    `nombre_fantasia_facturador`,
    `ruc_facturador`,
    `timbrado_nro_facturador`,
    `fecha_inicio_vigente_facturador`,
    `fecha_fin_vigente_facturador`,
    `iddetalle_cheque_venta`
  )
VALUES
  (
    2,
    1,
    1,
    3500.00,
    '2025-08-11',
    '17:57:12',
    '',
    2,
    'credito',
    'activo',
    NULL,
    NULL,
    2,
    0.00,
    0.00,
    'ticket',
    0.00,
    318.18,
    318.18,
    'Tres Mil Quinientos guaraníes',
    NULL,
    '2025-08-11 17:57:12',
    '2025-08-11 17:57:12',
    NULL,
    1,
    'Test S.A',
    '3333333-2',
    '5555555',
    '2025-08-11',
    '2026-08-11',
    NULL
  );
INSERT INTO
  `ventas` (
    `idventa`,
    `idusuarios`,
    `idcliente`,
    `total`,
    `fecha`,
    `hora`,
    `nro_factura`,
    `nro_ticket`,
    `tipo`,
    `estado`,
    `idformapago`,
    `iddato_transferencia_venta`,
    `idmovimiento`,
    `descuento`,
    `saldo`,
    `tipo_comprobante`,
    `iva5`,
    `iva10`,
    `totaliva`,
    `totalletras`,
    `estado_pago`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idfacturador`,
    `nombre_fantasia_facturador`,
    `ruc_facturador`,
    `timbrado_nro_facturador`,
    `fecha_inicio_vigente_facturador`,
    `fecha_fin_vigente_facturador`,
    `iddetalle_cheque_venta`
  )
VALUES
  (
    3,
    1,
    1,
    3500.00,
    '2025-08-18',
    '20:35:30',
    '',
    3,
    'credito',
    'activo',
    NULL,
    NULL,
    2,
    0.00,
    0.00,
    'ticket',
    0.00,
    318.18,
    318.18,
    'Tres Mil Quinientos guaraníes',
    NULL,
    '2025-08-18 20:35:30',
    '2025-08-18 20:35:30',
    NULL,
    1,
    'Test S.A',
    '3333333-2',
    '5555555',
    '2025-08-11',
    '2026-08-11',
    NULL
  );
INSERT INTO
  `ventas` (
    `idventa`,
    `idusuarios`,
    `idcliente`,
    `total`,
    `fecha`,
    `hora`,
    `nro_factura`,
    `nro_ticket`,
    `tipo`,
    `estado`,
    `idformapago`,
    `iddato_transferencia_venta`,
    `idmovimiento`,
    `descuento`,
    `saldo`,
    `tipo_comprobante`,
    `iva5`,
    `iva10`,
    `totaliva`,
    `totalletras`,
    `estado_pago`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idfacturador`,
    `nombre_fantasia_facturador`,
    `ruc_facturador`,
    `timbrado_nro_facturador`,
    `fecha_inicio_vigente_facturador`,
    `fecha_fin_vigente_facturador`,
    `iddetalle_cheque_venta`
  )
VALUES
  (
    4,
    1,
    2,
    4500.00,
    '2025-09-03',
    '08:01:40',
    '',
    4,
    'contado',
    'activo',
    1,
    NULL,
    3,
    0.00,
    0.00,
    'ticket',
    0.00,
    409.09,
    409.09,
    'Cuatro Mil Quinientos guaraníes',
    NULL,
    '2025-09-03 08:01:40',
    '2025-09-03 08:01:40',
    NULL,
    2,
    'test',
    '564',
    '56565465',
    '2025-02-05',
    '2026-02-01',
    NULL
  );
INSERT INTO
  `ventas` (
    `idventa`,
    `idusuarios`,
    `idcliente`,
    `total`,
    `fecha`,
    `hora`,
    `nro_factura`,
    `nro_ticket`,
    `tipo`,
    `estado`,
    `idformapago`,
    `iddato_transferencia_venta`,
    `idmovimiento`,
    `descuento`,
    `saldo`,
    `tipo_comprobante`,
    `iva5`,
    `iva10`,
    `totaliva`,
    `totalletras`,
    `estado_pago`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idfacturador`,
    `nombre_fantasia_facturador`,
    `ruc_facturador`,
    `timbrado_nro_facturador`,
    `fecha_inicio_vigente_facturador`,
    `fecha_fin_vigente_facturador`,
    `iddetalle_cheque_venta`
  )
VALUES
  (
    5,
    1,
    2,
    4500.00,
    '2025-09-03',
    '08:12:46',
    '',
    5,
    'contado',
    'activo',
    1,
    NULL,
    3,
    0.00,
    0.00,
    'ticket',
    0.00,
    409.09,
    409.09,
    'Cuatro Mil Quinientos guaraníes',
    NULL,
    '2025-09-03 08:12:46',
    '2025-09-03 08:12:46',
    NULL,
    2,
    'test',
    '564',
    '56565465',
    '2025-02-05',
    '2026-02-01',
    NULL
  );
INSERT INTO
  `ventas` (
    `idventa`,
    `idusuarios`,
    `idcliente`,
    `total`,
    `fecha`,
    `hora`,
    `nro_factura`,
    `nro_ticket`,
    `tipo`,
    `estado`,
    `idformapago`,
    `iddato_transferencia_venta`,
    `idmovimiento`,
    `descuento`,
    `saldo`,
    `tipo_comprobante`,
    `iva5`,
    `iva10`,
    `totaliva`,
    `totalletras`,
    `estado_pago`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idfacturador`,
    `nombre_fantasia_facturador`,
    `ruc_facturador`,
    `timbrado_nro_facturador`,
    `fecha_inicio_vigente_facturador`,
    `fecha_fin_vigente_facturador`,
    `iddetalle_cheque_venta`
  )
VALUES
  (
    6,
    1,
    2,
    4500.00,
    '2025-09-03',
    '09:14:55',
    '',
    6,
    'contado',
    'activo',
    1,
    NULL,
    3,
    0.00,
    0.00,
    'ticket',
    0.00,
    409.09,
    409.09,
    'Cuatro Mil Quinientos guaraníes',
    NULL,
    '2025-09-03 09:14:55',
    '2025-09-03 09:14:55',
    NULL,
    2,
    'test',
    '564',
    '56565465',
    '2025-02-05',
    '2026-02-01',
    NULL
  );
INSERT INTO
  `ventas` (
    `idventa`,
    `idusuarios`,
    `idcliente`,
    `total`,
    `fecha`,
    `hora`,
    `nro_factura`,
    `nro_ticket`,
    `tipo`,
    `estado`,
    `idformapago`,
    `iddato_transferencia_venta`,
    `idmovimiento`,
    `descuento`,
    `saldo`,
    `tipo_comprobante`,
    `iva5`,
    `iva10`,
    `totaliva`,
    `totalletras`,
    `estado_pago`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idfacturador`,
    `nombre_fantasia_facturador`,
    `ruc_facturador`,
    `timbrado_nro_facturador`,
    `fecha_inicio_vigente_facturador`,
    `fecha_fin_vigente_facturador`,
    `iddetalle_cheque_venta`
  )
VALUES
  (
    7,
    1,
    2,
    4500.00,
    '2025-09-03',
    '09:30:01',
    '',
    7,
    'contado',
    'activo',
    1,
    NULL,
    3,
    0.00,
    0.00,
    'ticket',
    0.00,
    409.09,
    409.09,
    'Cuatro Mil Quinientos guaraníes',
    NULL,
    '2025-09-03 09:30:01',
    '2025-09-03 09:30:01',
    NULL,
    2,
    'test',
    '564',
    '56565465',
    '2025-02-05',
    '2026-02-01',
    NULL
  );
INSERT INTO
  `ventas` (
    `idventa`,
    `idusuarios`,
    `idcliente`,
    `total`,
    `fecha`,
    `hora`,
    `nro_factura`,
    `nro_ticket`,
    `tipo`,
    `estado`,
    `idformapago`,
    `iddato_transferencia_venta`,
    `idmovimiento`,
    `descuento`,
    `saldo`,
    `tipo_comprobante`,
    `iva5`,
    `iva10`,
    `totaliva`,
    `totalletras`,
    `estado_pago`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idfacturador`,
    `nombre_fantasia_facturador`,
    `ruc_facturador`,
    `timbrado_nro_facturador`,
    `fecha_inicio_vigente_facturador`,
    `fecha_fin_vigente_facturador`,
    `iddetalle_cheque_venta`
  )
VALUES
  (
    8,
    1,
    2,
    4500.00,
    '2025-09-03',
    '09:52:52',
    '',
    8,
    'contado',
    'activo',
    NULL,
    NULL,
    3,
    0.00,
    0.00,
    'ticket',
    0.00,
    409.09,
    409.09,
    'Cuatro Mil Quinientos guaraníes',
    NULL,
    '2025-09-03 09:52:52',
    '2025-09-03 09:52:52',
    NULL,
    2,
    'test',
    '564',
    '56565465',
    '2025-02-05',
    '2026-02-01',
    NULL
  );
INSERT INTO
  `ventas` (
    `idventa`,
    `idusuarios`,
    `idcliente`,
    `total`,
    `fecha`,
    `hora`,
    `nro_factura`,
    `nro_ticket`,
    `tipo`,
    `estado`,
    `idformapago`,
    `iddato_transferencia_venta`,
    `idmovimiento`,
    `descuento`,
    `saldo`,
    `tipo_comprobante`,
    `iva5`,
    `iva10`,
    `totaliva`,
    `totalletras`,
    `estado_pago`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idfacturador`,
    `nombre_fantasia_facturador`,
    `ruc_facturador`,
    `timbrado_nro_facturador`,
    `fecha_inicio_vigente_facturador`,
    `fecha_fin_vigente_facturador`,
    `iddetalle_cheque_venta`
  )
VALUES
  (
    9,
    1,
    2,
    8000.00,
    '2025-09-03',
    '10:11:16',
    '',
    9,
    'contado',
    'activo',
    1,
    NULL,
    3,
    0.00,
    0.00,
    'ticket',
    0.00,
    727.27,
    727.27,
    'Ocho Mil guaraníes',
    NULL,
    '2025-09-03 10:11:16',
    '2025-09-03 10:11:16',
    NULL,
    2,
    'test',
    '564',
    '56565465',
    '2025-02-05',
    '2026-02-01',
    NULL
  );
INSERT INTO
  `ventas` (
    `idventa`,
    `idusuarios`,
    `idcliente`,
    `total`,
    `fecha`,
    `hora`,
    `nro_factura`,
    `nro_ticket`,
    `tipo`,
    `estado`,
    `idformapago`,
    `iddato_transferencia_venta`,
    `idmovimiento`,
    `descuento`,
    `saldo`,
    `tipo_comprobante`,
    `iva5`,
    `iva10`,
    `totaliva`,
    `totalletras`,
    `estado_pago`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idfacturador`,
    `nombre_fantasia_facturador`,
    `ruc_facturador`,
    `timbrado_nro_facturador`,
    `fecha_inicio_vigente_facturador`,
    `fecha_fin_vigente_facturador`,
    `iddetalle_cheque_venta`
  )
VALUES
  (
    10,
    1,
    2,
    7200.00,
    '2025-09-06',
    '15:22:59',
    '',
    10,
    'contado',
    'activo',
    1,
    NULL,
    3,
    0.00,
    0.00,
    'ticket',
    0.00,
    654.54,
    654.54,
    'Siete Mil Doscientos guaraníes',
    NULL,
    '2025-09-06 15:22:59',
    '2025-09-06 15:22:59',
    NULL,
    2,
    'test',
    '564',
    '56565465',
    '2025-02-05',
    '2026-02-01',
    NULL
  );
INSERT INTO
  `ventas` (
    `idventa`,
    `idusuarios`,
    `idcliente`,
    `total`,
    `fecha`,
    `hora`,
    `nro_factura`,
    `nro_ticket`,
    `tipo`,
    `estado`,
    `idformapago`,
    `iddato_transferencia_venta`,
    `idmovimiento`,
    `descuento`,
    `saldo`,
    `tipo_comprobante`,
    `iva5`,
    `iva10`,
    `totaliva`,
    `totalletras`,
    `estado_pago`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idfacturador`,
    `nombre_fantasia_facturador`,
    `ruc_facturador`,
    `timbrado_nro_facturador`,
    `fecha_inicio_vigente_facturador`,
    `fecha_fin_vigente_facturador`,
    `iddetalle_cheque_venta`
  )
VALUES
  (
    11,
    1,
    2,
    450.00,
    '2025-09-06',
    '15:26:59',
    '001-001-00056',
    11,
    'contado',
    'activo',
    1,
    NULL,
    3,
    0.00,
    0.00,
    'factura',
    0.00,
    40.91,
    40.91,
    'Cuatrocientos Cincuenta guaraníes',
    NULL,
    '2025-09-06 15:26:59',
    '2025-09-06 15:26:59',
    NULL,
    2,
    'test',
    '564',
    '56565465',
    '2025-02-05',
    '2026-02-01',
    NULL
  );
INSERT INTO
  `ventas` (
    `idventa`,
    `idusuarios`,
    `idcliente`,
    `total`,
    `fecha`,
    `hora`,
    `nro_factura`,
    `nro_ticket`,
    `tipo`,
    `estado`,
    `idformapago`,
    `iddato_transferencia_venta`,
    `idmovimiento`,
    `descuento`,
    `saldo`,
    `tipo_comprobante`,
    `iva5`,
    `iva10`,
    `totaliva`,
    `totalletras`,
    `estado_pago`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idfacturador`,
    `nombre_fantasia_facturador`,
    `ruc_facturador`,
    `timbrado_nro_facturador`,
    `fecha_inicio_vigente_facturador`,
    `fecha_fin_vigente_facturador`,
    `iddetalle_cheque_venta`
  )
VALUES
  (
    12,
    1,
    2,
    4500.00,
    '2025-09-06',
    '20:21:48',
    '',
    12,
    'contado',
    'activo',
    1,
    NULL,
    3,
    0.00,
    0.00,
    'ticket',
    0.00,
    409.09,
    409.09,
    'Cuatro Mil Quinientos guaraníes',
    NULL,
    '2025-09-06 20:21:48',
    '2025-09-06 20:21:48',
    NULL,
    2,
    'test',
    '564',
    '56565465',
    '2025-02-05',
    '2026-02-01',
    NULL
  );
INSERT INTO
  `ventas` (
    `idventa`,
    `idusuarios`,
    `idcliente`,
    `total`,
    `fecha`,
    `hora`,
    `nro_factura`,
    `nro_ticket`,
    `tipo`,
    `estado`,
    `idformapago`,
    `iddato_transferencia_venta`,
    `idmovimiento`,
    `descuento`,
    `saldo`,
    `tipo_comprobante`,
    `iva5`,
    `iva10`,
    `totaliva`,
    `totalletras`,
    `estado_pago`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idfacturador`,
    `nombre_fantasia_facturador`,
    `ruc_facturador`,
    `timbrado_nro_facturador`,
    `fecha_inicio_vigente_facturador`,
    `fecha_fin_vigente_facturador`,
    `iddetalle_cheque_venta`
  )
VALUES
  (
    13,
    1,
    2,
    4500.00,
    '2025-09-06',
    '20:25:15',
    '001-001-0001',
    13,
    'contado',
    'activo',
    1,
    NULL,
    3,
    0.00,
    0.00,
    'factura',
    0.00,
    409.09,
    409.09,
    'Cuatro Mil Quinientos guaraníes',
    NULL,
    '2025-09-06 20:25:15',
    '2025-09-06 20:25:15',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: ventas_programadas
# ------------------------------------------------------------

INSERT INTO
  `ventas_programadas` (
    `idprogramacion`,
    `idcliente`,
    `idproducto`,
    `cantidad`,
    `fecha_inicio`,
    `dia_programado`,
    `ultima_fecha_venta`,
    `estado`,
    `idusuario`,
    `observacion`,
    `created_at`,
    `deleted_at`,
    `updated_at`
  )
VALUES
  (
    1,
    1,
    1,
    1.00,
    '2025-08-11',
    18,
    '2025-08-18',
    'activa',
    1,
    'test',
    '2025-08-11 17:53:59',
    NULL,
    NULL
  );
INSERT INTO
  `ventas_programadas` (
    `idprogramacion`,
    `idcliente`,
    `idproducto`,
    `cantidad`,
    `fecha_inicio`,
    `dia_programado`,
    `ultima_fecha_venta`,
    `estado`,
    `idusuario`,
    `observacion`,
    `created_at`,
    `deleted_at`,
    `updated_at`
  )
VALUES
  (
    2,
    2,
    2,
    1.00,
    '2025-09-02',
    20,
    NULL,
    'activa',
    1,
    'test',
    '2025-09-02 11:28:48',
    NULL,
    NULL
  );
INSERT INTO
  `ventas_programadas` (
    `idprogramacion`,
    `idcliente`,
    `idproducto`,
    `cantidad`,
    `fecha_inicio`,
    `dia_programado`,
    `ultima_fecha_venta`,
    `estado`,
    `idusuario`,
    `observacion`,
    `created_at`,
    `deleted_at`,
    `updated_at`
  )
VALUES
  (
    3,
    2,
    2,
    1.00,
    '2025-09-02',
    20,
    NULL,
    'activa',
    1,
    'test',
    '2025-09-02 11:32:04',
    NULL,
    NULL
  );

# ------------------------------------------------------------
# TRIGGER DUMP FOR: before_insert_clientes
# ------------------------------------------------------------

DROP TRIGGER IF EXISTS before_insert_clientes;
DELIMITER ;;
CREATE TRIGGER `before_insert_clientes` BEFORE INSERT ON `clientes` FOR EACH ROW BEGIN
  SET NEW.nombre = UPPER(NEW.nombre);
  SET NEW.apellido = UPPER(NEW.apellido);
  SET NEW.direccion = UPPER(NEW.direccion);
  SET NEW.descripcion = UPPER(NEW.descripcion);
END;;
DELIMITER ;

# ------------------------------------------------------------
# TRIGGER DUMP FOR: before_update_clientes
# ------------------------------------------------------------

DROP TRIGGER IF EXISTS before_update_clientes;
DELIMITER ;;
CREATE TRIGGER `before_update_clientes` BEFORE UPDATE ON `clientes` FOR EACH ROW BEGIN
  SET NEW.nombre = UPPER(NEW.nombre);
  SET NEW.apellido = UPPER(NEW.apellido);
  SET NEW.direccion = UPPER(NEW.direccion);
  SET NEW.descripcion = UPPER(NEW.descripcion);
END;;
DELIMITER ;

# ------------------------------------------------------------
# TRIGGER DUMP FOR: trg_anular_deuda_compra_despues_update
# ------------------------------------------------------------

DROP TRIGGER IF EXISTS trg_anular_deuda_compra_despues_update;
DELIMITER ;;
CREATE TRIGGER `trg_anular_deuda_compra_despues_update` AFTER UPDATE ON `compras` FOR EACH ROW BEGIN
  DECLARE v_iddeuda_compra INT;

  -- Solo si la compra fue marcada como eliminada y era de tipo crédito
  IF NEW.deleted_at IS NOT NULL AND OLD.tipo = 'credito' THEN

    -- Buscar la deuda relacionada
    SELECT iddeuda_compra INTO v_iddeuda_compra
    FROM deuda_compra
    WHERE idcompra = NEW.idcompra AND deleted_at IS NULL
    LIMIT 1;

    -- Si se encontró deuda, marcarla como eliminada y actualizar estado
    IF v_iddeuda_compra IS NOT NULL THEN
      UPDATE deuda_compra
      SET deleted_at = NOW(), estado = 'anulada'
      WHERE iddeuda_compra = v_iddeuda_compra;

      UPDATE detalle_pago_deuda_compra
      SET deleted_at = NOW()
      WHERE iddeuda_compra = v_iddeuda_compra AND deleted_at IS NULL;
    END IF;

  END IF;
END;;
DELIMITER ;

# ------------------------------------------------------------
# TRIGGER DUMP FOR: detalle_compra_nombre_mayuscula
# ------------------------------------------------------------

DROP TRIGGER IF EXISTS detalle_compra_nombre_mayuscula;
DELIMITER ;;
CREATE TRIGGER `detalle_compra_nombre_mayuscula` BEFORE INSERT ON `detalle_compra` FOR EACH ROW BEGIN
  SET NEW.nombre_producto = UPPER(NEW.nombre_producto);
END;;
DELIMITER ;

# ------------------------------------------------------------
# TRIGGER DUMP FOR: detalle_compra_nombre_mayuscula_update
# ------------------------------------------------------------

DROP TRIGGER IF EXISTS detalle_compra_nombre_mayuscula_update;
DELIMITER ;;
CREATE TRIGGER `detalle_compra_nombre_mayuscula_update` BEFORE UPDATE ON `detalle_compra` FOR EACH ROW BEGIN
  SET NEW.nombre_producto = UPPER(NEW.nombre_producto);
END;;
DELIMITER ;

# ------------------------------------------------------------
# TRIGGER DUMP FOR: calcular_iva_detalle
# ------------------------------------------------------------

DROP TRIGGER IF EXISTS calcular_iva_detalle;
DELIMITER ;;
CREATE TRIGGER `calcular_iva_detalle` BEFORE INSERT ON `detalle_venta` FOR EACH ROW BEGIN
  DECLARE tipo_iva INT;

  SELECT iva INTO tipo_iva
  FROM productos
  WHERE idproducto = NEW.idproducto;

  IF tipo_iva = 10 THEN
    SET NEW.iva10 = NEW.sub_total / 11;
    SET NEW.iva5 = 0;
  ELSEIF tipo_iva = 5 THEN
    SET NEW.iva5 = NEW.sub_total / 21;
    SET NEW.iva10 = 0;
  ELSE
    SET NEW.iva5 = 0;
    SET NEW.iva10 = 0;
  END IF;
END;;
DELIMITER ;

# ------------------------------------------------------------
# TRIGGER DUMP FOR: actualizar_totaliva_ventas
# ------------------------------------------------------------

DROP TRIGGER IF EXISTS actualizar_totaliva_ventas;
DELIMITER ;;
CREATE TRIGGER `actualizar_totaliva_ventas` AFTER INSERT ON `detalle_venta` FOR EACH ROW BEGIN
  UPDATE ventas
  SET iva5 = (SELECT IFNULL(SUM(iva5), 0)  FROM detalle_venta WHERE idventa = NEW.idventa),
      iva10 = (SELECT IFNULL(SUM(iva10), 0) FROM detalle_venta WHERE idventa = NEW.idventa),
      totaliva = (SELECT IFNULL(SUM(iva5 + iva10), 0) FROM detalle_venta WHERE idventa = NEW.idventa)
  WHERE idventa = NEW.idventa;
END;;
DELIMITER ;

# ------------------------------------------------------------
# TRIGGER DUMP FOR: productos_before_insert
# ------------------------------------------------------------

DROP TRIGGER IF EXISTS productos_before_insert;
DELIMITER ;;
CREATE TRIGGER `productos_before_insert` BEFORE INSERT ON `productos` FOR EACH ROW BEGIN
  SET NEW.nombre_producto = UPPER(NEW.nombre_producto);
END;;
DELIMITER ;

# ------------------------------------------------------------
# TRIGGER DUMP FOR: productos_before_update
# ------------------------------------------------------------

DROP TRIGGER IF EXISTS productos_before_update;
DELIMITER ;;
CREATE TRIGGER `productos_before_update` BEFORE UPDATE ON `productos` FOR EACH ROW BEGIN
  SET NEW.nombre_producto = UPPER(NEW.nombre_producto);
END;;
DELIMITER ;

# ------------------------------------------------------------
# TRIGGER DUMP FOR: set_hora_before_insert
# ------------------------------------------------------------

DROP TRIGGER IF EXISTS set_hora_before_insert;
DELIMITER ;;
CREATE TRIGGER `set_hora_before_insert` BEFORE INSERT ON `ventas` FOR EACH ROW BEGIN
  SET NEW.hora = TIME(NOW());
END;;
DELIMITER ;

/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
