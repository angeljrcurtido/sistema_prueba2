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
) ENGINE = InnoDB AUTO_INCREMENT = 3 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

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
  `idusuario` int(11) DEFAULT NULL,
  PRIMARY KEY (`idcliente`),
  UNIQUE KEY `unique_documento_usuario` (`numDocumento`, `idusuario`),
  KEY `fk_clientes_usuarios` (`idusuario`),
  CONSTRAINT `fk_clientes_usuarios` FOREIGN KEY (`idusuario`) REFERENCES `usuarios` (`idusuarios`)
) ENGINE = InnoDB AUTO_INCREMENT = 10 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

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
) ENGINE = InnoDB AUTO_INCREMENT = 21 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: configuracion
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `configuracion` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `clave` varchar(50) NOT NULL,
  `valor` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `clave` (`clave`)
) ENGINE = InnoDB AUTO_INCREMENT = 189 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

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
) ENGINE = InnoDB AUTO_INCREMENT = 21 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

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
) ENGINE = InnoDB AUTO_INCREMENT = 3 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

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
) ENGINE = InnoDB AUTO_INCREMENT = 4 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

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
  `descuento` decimal(15, 2) DEFAULT 0.00,
  PRIMARY KEY (`iddetalle`),
  KEY `idx_detalle_venta_idventa` (`idventa`),
  KEY `fk_detalle_compra` (`iddetalle_compra`)
) ENGINE = InnoDB AUTO_INCREMENT = 87 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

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
) ENGINE = InnoDB AUTO_INCREMENT = 9 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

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
) ENGINE = InnoDB AUTO_INCREMENT = 26 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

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
) ENGINE = InnoDB AUTO_INCREMENT = 69 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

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
) ENGINE = InnoDB AUTO_INCREMENT = 5 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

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
) ENGINE = InnoDB AUTO_INCREMENT = 18 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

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
  `idusuario` int(11) DEFAULT NULL,
  PRIMARY KEY (`idproducto`),
  UNIQUE KEY `unique_nombre_usuario` (`nombre_producto`, `idusuario`),
  UNIQUE KEY `unique_codigo_usuario` (`cod_barra`, `idusuario`),
  KEY `idcategoria` (`idcategoria`),
  KEY `idproveedor` (`idproveedor`),
  KEY `fk_productos_usuarios` (`idusuario`),
  CONSTRAINT `fk_productos_usuarios` FOREIGN KEY (`idusuario`) REFERENCES `usuarios` (`idusuarios`)
) ENGINE = InnoDB AUTO_INCREMENT = 15 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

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
  `idusuario` int(11) DEFAULT NULL,
  PRIMARY KEY (`idproveedor`),
  KEY `fk_proveedor_usuarios` (`idusuario`),
  CONSTRAINT `fk_proveedor_usuarios` FOREIGN KEY (`idusuario`) REFERENCES `usuarios` (`idusuarios`)
) ENGINE = InnoDB AUTO_INCREMENT = 5 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: tipo_egreso
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `tipo_egreso` (
  `idtipo_egreso` int(11) NOT NULL AUTO_INCREMENT,
  `descripcion` varchar(100) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  `idusuario` int(11) DEFAULT NULL,
  PRIMARY KEY (`idtipo_egreso`),
  KEY `fk_tipo_egreso_usuario` (`idusuario`),
  CONSTRAINT `fk_tipo_egreso_usuario` FOREIGN KEY (`idusuario`) REFERENCES `usuarios` (`idusuarios`)
) ENGINE = InnoDB AUTO_INCREMENT = 16 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: tipo_ingreso
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `tipo_ingreso` (
  `idtipo_ingreso` int(11) NOT NULL AUTO_INCREMENT,
  `descripcion` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `idusuario` int(11) DEFAULT NULL,
  PRIMARY KEY (`idtipo_ingreso`),
  KEY `fk_tipo_ingreso_usuario` (`idusuario`),
  CONSTRAINT `fk_tipo_ingreso_usuario` FOREIGN KEY (`idusuario`) REFERENCES `usuarios` (`idusuarios`)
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
) ENGINE = InnoDB AUTO_INCREMENT = 5 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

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
  `total_descuento` decimal(10, 2) DEFAULT 0.00,
  `tipo_descuento` enum(
  'sin_descuento',
  'descuento_total',
  'descuento_producto'
  ) DEFAULT 'sin_descuento' COMMENT 'Tipo de descuento aplicado',
  `total_original` decimal(10, 2) DEFAULT 0.00 COMMENT 'Total antes de aplicar descuentos',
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
  `total_ganancia` decimal(15, 2) DEFAULT 0.00,
  PRIMARY KEY (`idventa`),
  KEY `fk_venta_cliente` (`idcliente`),
  KEY `fk_ventas_usuarios` (`idusuarios`),
  KEY `fk_venta_formapago` (`idformapago`),
  KEY `fk_venta_transferencia` (`iddato_transferencia_venta`),
  KEY `fk_venta_cheque` (`iddetalle_cheque_venta`)
) ENGINE = InnoDB AUTO_INCREMENT = 74 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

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
) ENGINE = InnoDB AUTO_INCREMENT = 7 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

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
    2,
    1,
    5,
    0,
    0,
    2,
    0,
    1,
    1,
    1,
    1,
    184550.00,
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
    3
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
    `tipo_cliente`,
    `idusuario`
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
    '2025-09-13 18:23:58',
    NULL,
    'MINORISTA',
    1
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
    `tipo_cliente`,
    `idusuario`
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
    '2025-09-13 18:24:04',
    NULL,
    'MINORISTA',
    1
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
    `tipo_cliente`,
    `idusuario`
  )
VALUES
  (
    5,
    'SDFASDF',
    'ASDFASDF',
    'FISICA',
    '444433332',
    '3123213',
    'SDASDAS',
    'M',
    'activo',
    'ASDASD',
    '2025-09-13 18:49:03',
    '2025-09-13 18:49:03',
    NULL,
    'MINORISTA',
    1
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
    `tipo_cliente`,
    `idusuario`
  )
VALUES
  (
    6,
    'TESTSDF',
    'TESTSDFSAGX',
    'FISICA',
    '223344',
    '0985454234',
    'TESTASDF',
    'M',
    'activo',
    'DFFASDF',
    '2025-09-13 18:50:07',
    '2025-09-13 18:50:07',
    NULL,
    'MINORISTA',
    2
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
    `tipo_cliente`,
    `idusuario`
  )
VALUES
  (
    8,
    'ASDFASDF',
    'EQWEQWE',
    'FISICA',
    '123123',
    '3123123',
    'ASDFASDF',
    'M',
    'activo',
    'TEST',
    '2025-09-13 18:57:33',
    '2025-09-13 18:57:33',
    NULL,
    'MINORISTA',
    2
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
    `tipo_cliente`,
    `idusuario`
  )
VALUES
  (
    9,
    'TESTNAME',
    'TESTAPELLIDO',
    'FISICA',
    'sdfasdf',
    '213123',
    'ASDFASDF',
    'M',
    'activo',
    'ASDFASFD',
    '2025-09-24 18:27:21',
    '2025-09-24 18:27:21',
    NULL,
    'MINORISTA',
    1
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
    10,
    1,
    1,
    4,
    NULL,
    NULL,
    75000.00,
    '2025-09-07 00:00:00',
    '00001',
    'contado',
    'pagado',
    0.00,
    'Inventario inicial',
    '2025-09-07 08:32:53',
    '2025-09-07 08:32:53',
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
    11,
    1,
    1,
    4,
    NULL,
    NULL,
    105000.00,
    '2025-09-07 00:00:00',
    '00001',
    'contado',
    'pagado',
    0.00,
    'Inventario inicial',
    '2025-09-07 08:33:55',
    '2025-09-07 08:33:55',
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
    12,
    1,
    1,
    4,
    NULL,
    NULL,
    70400.00,
    '2025-09-07 00:00:00',
    '00001',
    'contado',
    'pagado',
    0.00,
    'Inventario inicial',
    '2025-09-07 08:34:22',
    '2025-09-07 08:34:22',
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
    13,
    2,
    2,
    4,
    NULL,
    NULL,
    3520.00,
    '2025-09-10 00:00:00',
    '465465',
    'contado',
    'pagado',
    0.00,
    NULL,
    '2025-09-10 20:12:49',
    '2025-09-10 20:12:49',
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
    14,
    2,
    1,
    4,
    NULL,
    NULL,
    5082.00,
    '2025-09-13 00:00:00',
    '00001',
    'contado',
    'pagado',
    0.00,
    'Inventario inicial',
    '2025-09-13 19:56:20',
    '2025-09-13 19:56:20',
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
    15,
    2,
    1,
    4,
    NULL,
    NULL,
    191744.00,
    '2025-09-13 00:00:00',
    '00001',
    'contado',
    'pagado',
    0.00,
    'Inventario inicial',
    '2025-09-13 20:34:09',
    '2025-09-13 20:34:09',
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
    16,
    2,
    1,
    4,
    NULL,
    NULL,
    157500.00,
    '2025-09-13 00:00:00',
    '00001',
    'contado',
    'pagado',
    0.00,
    'Inventario inicial',
    '2025-09-13 20:37:07',
    '2025-09-13 20:37:07',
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
    17,
    2,
    1,
    4,
    NULL,
    NULL,
    65000.00,
    '2025-09-13 00:00:00',
    '00001',
    'contado',
    'pagado',
    0.00,
    'Inventario inicial',
    '2025-09-13 20:45:05',
    '2025-09-13 20:45:05',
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
    18,
    1,
    1,
    4,
    NULL,
    NULL,
    50000.00,
    '2025-09-24 00:00:00',
    '00001',
    'contado',
    'pagado',
    0.00,
    'Inventario inicial',
    '2025-09-24 18:27:56',
    '2025-09-24 18:27:56',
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
    19,
    1,
    1,
    4,
    NULL,
    NULL,
    40000.00,
    '2025-09-24 00:00:00',
    '00001',
    'contado',
    'pagado',
    0.00,
    'Inventario inicial',
    '2025-09-24 18:28:47',
    '2025-09-24 18:28:47',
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
    20,
    1,
    4,
    4,
    NULL,
    NULL,
    12000.00,
    '2025-09-24 00:00:00',
    '5132123',
    'contado',
    'pagado',
    0.00,
    NULL,
    '2025-09-24 18:29:17',
    '2025-09-24 18:29:17',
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
    '2025-09-18 00:00:00',
    NULL,
    'TESTPRODUCT',
    'UNIDAD',
    10.00,
    15.00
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
    '2025-09-21 17:43:33',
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
    10,
    5,
    10,
    1,
    30.00,
    2500.00,
    75000.00,
    NULL,
    '2025-09-07 08:32:53',
    '2025-09-21 17:43:35',
    NULL,
    'REPUESTO2',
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
    11,
    7,
    11,
    1,
    30.00,
    3500.00,
    105000.00,
    NULL,
    '2025-09-07 08:33:55',
    '2025-09-07 20:33:30',
    NULL,
    'REPUESTO3',
    'UNIDAD',
    5.00,
    0.00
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
    12,
    8,
    12,
    1,
    20.00,
    3520.00,
    70400.00,
    NULL,
    '2025-09-07 08:34:22',
    '2025-09-15 00:00:00',
    NULL,
    'REPUESTO4',
    'KG',
    10.00,
    15.80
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
    13,
    8,
    13,
    2,
    1.00,
    3520.00,
    3520.00,
    NULL,
    '2025-09-10 20:12:49',
    '2025-09-10 20:12:49',
    NULL,
    'REPUESTO4',
    'KG',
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
    14,
    9,
    14,
    1,
    22.00,
    231.00,
    5082.00,
    NULL,
    '2025-09-13 19:56:20',
    '2025-09-13 19:56:20',
    NULL,
    'SDFDSF',
    'UNIDAD',
    10.00,
    22.00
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
    15,
    10,
    15,
    1,
    56.00,
    3424.00,
    191744.00,
    NULL,
    '2025-09-13 20:34:09',
    '2025-09-16 18:38:45',
    NULL,
    'TEST',
    'UNIDAD',
    10.00,
    55.00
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
    16,
    11,
    16,
    1,
    45.00,
    3500.00,
    157500.00,
    NULL,
    '2025-09-13 20:37:07',
    '2025-09-23 08:56:12',
    NULL,
    'DSAFASDF',
    'UNIDAD',
    10.00,
    44.00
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
    17,
    12,
    17,
    1,
    20.00,
    3250.00,
    65000.00,
    NULL,
    '2025-09-13 20:45:05',
    '2025-09-13 20:45:05',
    NULL,
    'TESTIDUSE',
    'UNIDAD',
    10.00,
    20.00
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
    18,
    13,
    18,
    1,
    20.00,
    2500.00,
    50000.00,
    NULL,
    '2025-09-24 18:27:56',
    '2025-09-24 18:27:56',
    NULL,
    'TESTPRODUCTO',
    'UNIDAD',
    10.00,
    20.00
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
    19,
    14,
    19,
    1,
    20.00,
    2000.00,
    40000.00,
    NULL,
    '2025-09-24 18:28:47',
    '2025-09-24 18:34:30',
    NULL,
    'TESASDFASDF',
    'UNIDAD',
    10.00,
    14.00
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
    20,
    14,
    20,
    4,
    6.00,
    2000.00,
    12000.00,
    NULL,
    '2025-09-24 18:29:17',
    '2025-09-24 18:29:17',
    NULL,
    'TESASDFASDF',
    'UNIDAD',
    10.00,
    6.00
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
    2,
    1,
    9.00,
    '2025-09-13 15:18:22',
    '---',
    'Desconocido',
    'sistema',
    '2025-09-13 15:18:22',
    '2025-09-13 15:18:22',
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
    3,
    2,
    3500.00,
    1001.00,
    2499.00,
    1000.00,
    '2025-09-12 21:50:37',
    '---',
    1,
    1,
    '2025-09-12 21:50:37',
    '2025-09-12 21:50:37',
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
    `iddetalle_compra`,
    `descuento`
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
    1,
    0.00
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
    `iddetalle_compra`,
    `descuento`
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
    1,
    0.00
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
    `iddetalle_compra`,
    `descuento`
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
    1,
    0.00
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
    `iddetalle_compra`,
    `descuento`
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
    3,
    0.00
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
    `iddetalle_compra`,
    `descuento`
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
    3,
    0.00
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
    `iddetalle_compra`,
    `descuento`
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
    3,
    0.00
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
    `iddetalle_compra`,
    `descuento`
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
    3,
    0.00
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
    `iddetalle_compra`,
    `descuento`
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
    3,
    0.00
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
    `iddetalle_compra`,
    `descuento`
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
    3,
    0.00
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
    `iddetalle_compra`,
    `descuento`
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
    1,
    0.00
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
    `iddetalle_compra`,
    `descuento`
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
    3,
    0.00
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
    `iddetalle_compra`,
    `descuento`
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
    7,
    0.00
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
    `iddetalle_compra`,
    `descuento`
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
    7,
    0.00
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
    `iddetalle_compra`,
    `descuento`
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
    8,
    0.00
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
    `iddetalle_compra`,
    `descuento`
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
    8,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    16,
    14,
    8,
    'REPUESTO4',
    0.20,
    4250.00,
    3520.00,
    146.00,
    850.00,
    '2025-09-07 08:34:54',
    '2025-09-07 08:34:54',
    NULL,
    0.00,
    77.27,
    12,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    17,
    15,
    8,
    'REPUESTO4',
    0.10,
    4250.00,
    3520.00,
    73.00,
    425.00,
    '2025-09-07 08:55:10',
    '2025-09-07 08:55:10',
    NULL,
    0.00,
    38.64,
    12,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    18,
    15,
    7,
    'REPUESTO3',
    1.00,
    4500.00,
    3500.00,
    1000.00,
    4500.00,
    '2025-09-07 08:55:10',
    '2025-09-07 08:55:10',
    NULL,
    214.29,
    0.00,
    11,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    19,
    16,
    8,
    'REPUESTO4',
    0.10,
    4250.00,
    3520.00,
    73.00,
    425.00,
    '2025-09-07 09:08:16',
    '2025-09-07 09:08:16',
    NULL,
    0.00,
    38.64,
    12,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    20,
    16,
    7,
    'REPUESTO3',
    1.00,
    4500.00,
    3500.00,
    1000.00,
    4500.00,
    '2025-09-07 09:08:16',
    '2025-09-07 09:08:16',
    NULL,
    214.29,
    0.00,
    11,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    21,
    17,
    8,
    'REPUESTO4',
    0.10,
    4250.00,
    3520.00,
    73.00,
    425.00,
    '2025-09-07 09:54:02',
    '2025-09-07 09:54:02',
    NULL,
    0.00,
    38.64,
    12,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    22,
    18,
    8,
    'REPUESTO4',
    0.10,
    4250.00,
    3520.00,
    73.00,
    425.00,
    '2025-09-07 11:42:18',
    '2025-09-07 11:42:18',
    NULL,
    0.00,
    38.64,
    12,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    23,
    19,
    8,
    'REPUESTO4',
    0.10,
    4250.00,
    3520.00,
    73.00,
    425.00,
    '2025-09-07 11:42:44',
    '2025-09-07 11:42:44',
    NULL,
    0.00,
    38.64,
    12,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    24,
    20,
    8,
    'REPUESTO4',
    0.10,
    4250.00,
    3520.00,
    73.00,
    425.00,
    '2025-09-07 11:43:03',
    '2025-09-07 11:43:03',
    NULL,
    0.00,
    38.64,
    12,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    25,
    21,
    8,
    'REPUESTO4',
    0.10,
    4250.00,
    3520.00,
    73.00,
    425.00,
    '2025-09-07 11:43:16',
    '2025-09-07 11:43:16',
    NULL,
    0.00,
    38.64,
    12,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    26,
    22,
    8,
    'REPUESTO4',
    0.20,
    4250.00,
    3520.00,
    146.00,
    850.00,
    '2025-09-07 11:44:54',
    '2025-09-07 11:44:54',
    NULL,
    0.00,
    77.27,
    12,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    27,
    23,
    8,
    'REPUESTO4',
    0.20,
    4250.00,
    3520.00,
    146.00,
    850.00,
    '2025-09-07 11:46:16',
    '2025-09-07 11:46:16',
    NULL,
    0.00,
    77.27,
    12,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    28,
    23,
    7,
    'REPUESTO3',
    1.00,
    4500.00,
    3500.00,
    1000.00,
    4500.00,
    '2025-09-07 11:46:16',
    '2025-09-07 11:46:16',
    NULL,
    214.29,
    0.00,
    11,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    29,
    24,
    7,
    'REPUESTO3',
    3.00,
    4500.00,
    3500.00,
    3000.00,
    13500.00,
    '2025-09-07 15:27:31',
    '2025-09-07 15:27:31',
    NULL,
    642.86,
    0.00,
    11,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    30,
    24,
    8,
    'REPUESTO4',
    0.20,
    4250.00,
    3520.00,
    146.00,
    850.00,
    '2025-09-07 15:27:31',
    '2025-09-07 15:27:31',
    NULL,
    0.00,
    77.27,
    12,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    31,
    25,
    8,
    'REPUESTO4',
    0.10,
    4250.00,
    3520.00,
    73.00,
    425.00,
    '2025-09-07 15:29:03',
    '2025-09-07 15:29:03',
    NULL,
    0.00,
    38.64,
    12,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    32,
    26,
    7,
    'REPUESTO3',
    2.00,
    4500.00,
    3500.00,
    2000.00,
    9000.00,
    '2025-09-07 15:53:29',
    '2025-09-07 15:53:29',
    NULL,
    428.57,
    0.00,
    11,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    33,
    26,
    8,
    'REPUESTO4',
    0.10,
    4250.00,
    3520.00,
    73.00,
    425.00,
    '2025-09-07 15:53:29',
    '2025-09-07 15:53:29',
    NULL,
    0.00,
    38.64,
    12,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    34,
    27,
    7,
    'REPUESTO3',
    2.00,
    4500.00,
    3500.00,
    2000.00,
    9000.00,
    '2025-09-07 15:54:21',
    '2025-09-07 15:54:21',
    NULL,
    428.57,
    0.00,
    11,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    35,
    28,
    7,
    'REPUESTO3',
    1.00,
    4500.00,
    3500.00,
    1000.00,
    4500.00,
    '2025-09-07 15:59:53',
    '2025-09-07 15:59:53',
    NULL,
    214.29,
    0.00,
    11,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    36,
    29,
    7,
    'REPUESTO3',
    1.00,
    4500.00,
    3500.00,
    1000.00,
    4500.00,
    '2025-09-07 16:09:55',
    '2025-09-07 16:09:55',
    NULL,
    214.29,
    0.00,
    11,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    37,
    29,
    8,
    'REPUESTO4',
    0.10,
    4250.00,
    3520.00,
    73.00,
    425.00,
    '2025-09-07 16:09:55',
    '2025-09-07 16:09:55',
    NULL,
    0.00,
    38.64,
    12,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    38,
    30,
    7,
    'REPUESTO3',
    2.00,
    4500.00,
    3500.00,
    2000.00,
    9000.00,
    '2025-09-07 16:19:03',
    '2025-09-07 16:19:03',
    NULL,
    428.57,
    0.00,
    11,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    39,
    30,
    8,
    'REPUESTO4',
    0.10,
    4250.00,
    3520.00,
    73.00,
    425.00,
    '2025-09-07 16:19:03',
    '2025-09-07 16:19:03',
    NULL,
    0.00,
    38.64,
    12,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    40,
    31,
    7,
    'REPUESTO3',
    1.00,
    4500.00,
    3500.00,
    1000.00,
    4500.00,
    '2025-09-07 16:28:43',
    '2025-09-07 16:28:43',
    NULL,
    214.29,
    0.00,
    11,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    41,
    32,
    7,
    'REPUESTO3',
    1.00,
    4500.00,
    3500.00,
    1000.00,
    4500.00,
    '2025-09-07 16:46:26',
    '2025-09-07 16:46:26',
    NULL,
    214.29,
    0.00,
    11,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    42,
    32,
    8,
    'REPUESTO4',
    0.10,
    4250.00,
    3520.00,
    73.00,
    425.00,
    '2025-09-07 16:46:26',
    '2025-09-07 16:46:26',
    NULL,
    0.00,
    38.64,
    12,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    43,
    33,
    7,
    'REPUESTO3',
    1.00,
    4500.00,
    3500.00,
    1000.00,
    4500.00,
    '2025-09-07 16:51:53',
    '2025-09-07 16:51:53',
    NULL,
    214.29,
    0.00,
    11,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    44,
    33,
    8,
    'REPUESTO4',
    0.10,
    4250.00,
    3520.00,
    73.00,
    425.00,
    '2025-09-07 16:51:53',
    '2025-09-07 16:51:53',
    NULL,
    0.00,
    38.64,
    12,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    45,
    34,
    7,
    'REPUESTO3',
    1.00,
    4500.00,
    3500.00,
    1000.00,
    4500.00,
    '2025-09-07 16:54:03',
    '2025-09-07 16:54:03',
    NULL,
    214.29,
    0.00,
    11,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    46,
    35,
    7,
    'REPUESTO3',
    1.00,
    4500.00,
    3500.00,
    1000.00,
    4500.00,
    '2025-09-07 16:59:11',
    '2025-09-07 16:59:11',
    NULL,
    214.29,
    0.00,
    11,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    47,
    36,
    8,
    'REPUESTO4',
    0.10,
    4250.00,
    3520.00,
    73.00,
    425.00,
    '2025-09-07 18:30:33',
    '2025-09-07 18:30:33',
    NULL,
    0.00,
    38.64,
    12,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    48,
    36,
    7,
    'REPUESTO3',
    1.00,
    4500.00,
    3500.00,
    1000.00,
    4500.00,
    '2025-09-07 18:30:33',
    '2025-09-07 18:30:33',
    NULL,
    214.29,
    0.00,
    11,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    49,
    37,
    7,
    'REPUESTO3',
    1.00,
    4500.00,
    3500.00,
    1000.00,
    4500.00,
    '2025-09-07 18:42:09',
    '2025-09-07 18:42:09',
    NULL,
    214.29,
    0.00,
    11,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    50,
    38,
    7,
    'REPUESTO3',
    1.00,
    4500.00,
    3500.00,
    1000.00,
    4500.00,
    '2025-09-07 18:49:04',
    '2025-09-07 18:49:04',
    NULL,
    214.29,
    0.00,
    11,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    51,
    38,
    8,
    'REPUESTO4',
    0.10,
    4250.00,
    3520.00,
    73.00,
    425.00,
    '2025-09-07 18:49:04',
    '2025-09-07 18:49:04',
    NULL,
    0.00,
    38.64,
    12,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    52,
    41,
    7,
    'REPUESTO3',
    1.00,
    4500.00,
    3500.00,
    1000.00,
    4500.00,
    '2025-09-07 19:29:27',
    '2025-09-07 19:29:27',
    NULL,
    214.29,
    0.00,
    11,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    53,
    42,
    7,
    'REPUESTO3',
    1.00,
    4500.00,
    3500.00,
    1000.00,
    4500.00,
    '2025-09-07 19:30:12',
    '2025-09-07 19:30:12',
    NULL,
    214.29,
    0.00,
    11,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    54,
    43,
    7,
    'REPUESTO3',
    1.00,
    4500.00,
    3500.00,
    1000.00,
    4500.00,
    '2025-09-07 19:35:26',
    '2025-09-07 19:35:26',
    NULL,
    214.29,
    0.00,
    11,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    55,
    44,
    7,
    'REPUESTO3',
    1.00,
    4500.00,
    3500.00,
    1000.00,
    4500.00,
    '2025-09-07 19:42:49',
    '2025-09-07 19:42:49',
    NULL,
    214.29,
    0.00,
    11,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    56,
    45,
    7,
    'REPUESTO3',
    1.00,
    4500.00,
    3500.00,
    1000.00,
    4500.00,
    '2025-09-07 19:53:01',
    '2025-09-07 19:53:01',
    NULL,
    214.29,
    0.00,
    11,
    1000.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    57,
    46,
    7,
    'REPUESTO3',
    1.00,
    4500.00,
    3500.00,
    0.00,
    3500.00,
    '2025-09-07 20:33:30',
    '2025-09-07 20:33:30',
    NULL,
    166.67,
    0.00,
    11,
    1000.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    58,
    47,
    8,
    'REPUESTO4',
    0.20,
    4250.00,
    3520.00,
    134.00,
    838.00,
    '2025-09-07 20:37:15',
    '2025-09-07 20:37:15',
    NULL,
    0.00,
    76.18,
    12,
    12.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    59,
    47,
    5,
    'REPUESTO2',
    1.00,
    3500.00,
    2500.00,
    0.00,
    2500.00,
    '2025-09-07 20:37:15',
    '2025-09-07 20:37:15',
    NULL,
    0.00,
    227.27,
    10,
    1000.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    60,
    48,
    5,
    'REPUESTO2',
    1.00,
    3500.00,
    2500.00,
    500.00,
    3000.00,
    '2025-09-07 20:59:36',
    '2025-09-07 20:59:36',
    NULL,
    0.00,
    272.73,
    10,
    500.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    61,
    49,
    5,
    'REPUESTO2',
    1.00,
    3500.00,
    2500.00,
    -70.06,
    2429.94,
    '2025-09-07 21:13:22',
    '2025-09-07 21:13:22',
    NULL,
    0.00,
    220.90,
    10,
    1070.06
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    62,
    49,
    8,
    'REPUESTO4',
    0.10,
    4250.00,
    3520.00,
    -56.94,
    295.06,
    '2025-09-07 21:13:22',
    '2025-09-07 21:13:22',
    NULL,
    0.00,
    26.82,
    12,
    129.94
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    63,
    50,
    5,
    'REPUESTO2',
    1.00,
    3500.00,
    2500.00,
    800.00,
    3300.00,
    '2025-09-07 23:44:02',
    '2025-09-07 23:44:02',
    NULL,
    0.00,
    300.00,
    10,
    200.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    64,
    51,
    5,
    'REPUESTO2',
    1.00,
    3500.00,
    2500.00,
    800.00,
    3300.00,
    '2025-09-07 23:44:26',
    '2025-09-07 23:44:26',
    NULL,
    0.00,
    300.00,
    10,
    200.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    65,
    52,
    5,
    'REPUESTO2',
    1.00,
    3500.00,
    2500.00,
    980.00,
    3480.00,
    '2025-09-07 23:44:54',
    '2025-09-07 23:44:54',
    NULL,
    0.00,
    316.36,
    10,
    20.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    66,
    53,
    5,
    'REPUESTO2',
    1.00,
    3500.00,
    2500.00,
    980.00,
    3480.00,
    '2025-09-07 23:45:47',
    '2025-09-07 23:45:47',
    NULL,
    0.00,
    316.36,
    10,
    20.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    67,
    54,
    5,
    'REPUESTO2',
    1.00,
    3500.00,
    2500.00,
    980.00,
    3480.00,
    '2025-09-07 23:55:53',
    '2025-09-07 23:55:53',
    NULL,
    0.00,
    316.36,
    10,
    20.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    68,
    55,
    8,
    'REPUESTO4',
    0.10,
    4250.00,
    3520.00,
    63.00,
    415.00,
    '2025-09-08 21:18:51',
    '2025-09-08 21:18:51',
    NULL,
    0.00,
    37.73,
    12,
    10.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    69,
    56,
    8,
    'REPUESTO4',
    0.10,
    4250.00,
    3520.00,
    63.00,
    415.00,
    '2025-09-08 22:17:45',
    '2025-09-08 22:17:45',
    NULL,
    0.00,
    37.73,
    12,
    10.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    70,
    57,
    8,
    'REPUESTO4',
    0.10,
    4250.00,
    3520.00,
    73.00,
    425.00,
    '2025-09-08 22:24:45',
    '2025-09-08 22:24:45',
    NULL,
    0.00,
    38.64,
    12,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    71,
    58,
    5,
    'REPUESTO2',
    1.00,
    3500.00,
    2500.00,
    1000.00,
    3500.00,
    '2025-09-08 22:38:05',
    '2025-09-08 22:38:05',
    NULL,
    0.00,
    318.18,
    10,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    72,
    59,
    8,
    'REPUESTO4',
    0.10,
    4250.00,
    3520.00,
    73.00,
    425.00,
    '2025-09-08 22:48:19',
    '2025-09-08 22:48:19',
    NULL,
    0.00,
    38.64,
    12,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    73,
    60,
    8,
    'REPUESTO4',
    0.10,
    4250.00,
    3520.00,
    73.00,
    425.00,
    '2025-09-08 22:48:47',
    '2025-09-08 22:48:47',
    NULL,
    0.00,
    38.64,
    12,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    74,
    61,
    8,
    'REPUESTO4',
    0.10,
    4250.00,
    3520.00,
    63.00,
    415.00,
    '2025-09-08 22:50:18',
    '2025-09-08 22:50:18',
    NULL,
    0.00,
    37.73,
    12,
    10.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    75,
    62,
    5,
    'REPUESTO2',
    1.00,
    3500.00,
    2500.00,
    1000.00,
    3500.00,
    '2025-09-10 19:44:59',
    '2025-09-10 19:44:59',
    NULL,
    0.00,
    318.18,
    10,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    76,
    63,
    5,
    'REPUESTO2',
    2.00,
    3500.00,
    2500.00,
    1000.00,
    6000.00,
    '2025-09-13 10:34:09',
    '2025-09-13 10:34:09',
    NULL,
    0.00,
    545.45,
    10,
    1000.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    77,
    64,
    5,
    'REPUESTO2',
    1.00,
    3500.00,
    2500.00,
    0.00,
    2500.00,
    '2025-09-13 10:51:11',
    '2025-09-13 10:51:11',
    NULL,
    0.00,
    227.27,
    10,
    1000.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    78,
    65,
    8,
    'REPUESTO4',
    1.00,
    4250.00,
    3520.00,
    0.00,
    4250.00,
    '2025-09-15 00:00:00',
    '2025-09-15 00:00:00',
    NULL,
    0.00,
    386.36,
    12,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    79,
    66,
    10,
    'TEST',
    1.00,
    4500.00,
    3424.00,
    1076.00,
    4500.00,
    '2025-09-16 18:38:45',
    '2025-09-16 18:38:45',
    NULL,
    0.00,
    409.09,
    15,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    80,
    67,
    1,
    'TESTPRODUCT2',
    1.00,
    3500.00,
    2500.00,
    0.00,
    3500.00,
    '2025-09-18 00:00:00',
    '2025-09-18 00:00:00',
    NULL,
    0.00,
    318.18,
    1,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    81,
    68,
    2,
    'TEST1',
    1.00,
    4500.00,
    3200.00,
    0.00,
    4500.00,
    '2025-09-21 17:43:30',
    '2025-09-21 17:43:30',
    NULL,
    0.00,
    409.09,
    3,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    82,
    69,
    2,
    'TEST1',
    1.00,
    4500.00,
    3200.00,
    0.00,
    4500.00,
    '2025-09-21 17:43:33',
    '2025-09-21 17:43:33',
    NULL,
    0.00,
    409.09,
    3,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    83,
    70,
    5,
    'REPUESTO2',
    1.00,
    3500.00,
    2500.00,
    0.00,
    3500.00,
    '2025-09-21 17:43:35',
    '2025-09-21 17:43:35',
    NULL,
    0.00,
    318.18,
    10,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    84,
    71,
    11,
    'DSAFASDF',
    1.00,
    4500.00,
    3500.00,
    1000.00,
    4500.00,
    '2025-09-23 08:56:12',
    '2025-09-23 08:56:12',
    NULL,
    0.00,
    409.09,
    16,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    85,
    72,
    14,
    'TESASDFASDF',
    5.00,
    3000.00,
    2000.00,
    5000.00,
    15000.00,
    '2025-09-24 18:31:00',
    '2025-09-24 18:31:00',
    NULL,
    0.00,
    1363.64,
    19,
    0.00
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
    `iddetalle_compra`,
    `descuento`
  )
VALUES
  (
    86,
    73,
    14,
    'TESASDFASDF',
    1.00,
    3000.00,
    2000.00,
    0.00,
    3000.00,
    '2025-09-24 18:34:30',
    '2025-09-24 18:34:30',
    NULL,
    0.00,
    272.73,
    19,
    0.00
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
    10.00,
    2490.00,
    'pendiente',
    '2025-08-11',
    NULL,
    '2025-08-11 17:56:42',
    '2025-09-13 15:18:22',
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
    1001.00,
    2499.00,
    'pendiente',
    '2025-08-18',
    '2025-09-12 21:50:37',
    2500.00,
    -1499.00,
    '2025-08-18 20:35:30',
    '2025-09-12 21:50:37',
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
    3,
    65,
    2,
    4250.00,
    0.00,
    4250.00,
    'pendiente',
    '2025-09-15',
    NULL,
    3520.00,
    -3520.00,
    '2025-09-15 00:00:00',
    '2025-09-15 00:00:00',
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
    4,
    67,
    1,
    3500.00,
    0.00,
    3500.00,
    'pendiente',
    '2025-09-18',
    NULL,
    2500.00,
    -2500.00,
    '2025-09-18 00:00:00',
    '2025-09-18 00:00:00',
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
    5,
    68,
    2,
    4500.00,
    0.00,
    4500.00,
    'pendiente',
    '2025-09-21',
    NULL,
    3200.00,
    -3200.00,
    '2025-09-21 17:43:30',
    '2025-09-21 17:43:30',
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
    6,
    69,
    2,
    4500.00,
    0.00,
    4500.00,
    'pendiente',
    '2025-09-21',
    NULL,
    3200.00,
    -3200.00,
    '2025-09-21 17:43:33',
    '2025-09-21 17:43:33',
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
    7,
    70,
    2,
    3500.00,
    0.00,
    3500.00,
    'pendiente',
    '2025-09-21',
    NULL,
    2500.00,
    -2500.00,
    '2025-09-21 17:43:35',
    '2025-09-21 17:43:35',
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
    8,
    73,
    9,
    3000.00,
    0.00,
    3000.00,
    'pendiente',
    '2025-09-24',
    NULL,
    2000.00,
    -2000.00,
    '2025-09-24 18:34:30',
    '2025-09-24 18:34:30',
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
    11,
    1,
    1,
    10,
    NULL,
    NULL,
    NULL,
    '2025-09-07',
    NULL,
    75000.00,
    'Egreso por compra ID 10',
    'Compra ID 10: REPUESTO2x 30',
    4,
    1,
    '2025-09-07 08:32:53',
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
    12,
    1,
    1,
    11,
    NULL,
    NULL,
    NULL,
    '2025-09-07',
    NULL,
    105000.00,
    'Egreso por compra ID 11',
    'Compra ID 11: REPUESTO3x 30',
    4,
    1,
    '2025-09-07 08:33:55',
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
    13,
    1,
    1,
    12,
    NULL,
    NULL,
    NULL,
    '2025-09-07',
    NULL,
    70400.00,
    'Egreso por compra ID 12',
    'Compra ID 12: REPUESTO4x 20',
    4,
    1,
    '2025-09-07 08:34:22',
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
    14,
    1,
    1,
    13,
    NULL,
    NULL,
    NULL,
    '2025-09-10',
    NULL,
    3520.00,
    'Egreso por compra ID 13',
    'Compra ID 13: REPUESTO4x 1',
    4,
    2,
    '2025-09-10 20:12:49',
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
    15,
    2,
    NULL,
    2,
    2,
    NULL,
    NULL,
    '2025-09-13',
    NULL,
    9.00,
    'Egreso por pago de deuda de compra ID 1',
    '---',
    4,
    1,
    '2025-09-13 15:18:22',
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
    16,
    1,
    1,
    14,
    NULL,
    NULL,
    NULL,
    '2025-09-13',
    NULL,
    5082.00,
    'Egreso por compra ID 14',
    'Compra ID 14: sdfdsfx 22',
    4,
    2,
    '2025-09-13 19:56:20',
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
    17,
    1,
    1,
    15,
    NULL,
    NULL,
    NULL,
    '2025-09-13',
    NULL,
    191744.00,
    'Egreso por compra ID 15',
    'Compra ID 15: testx 56',
    4,
    2,
    '2025-09-13 20:34:09',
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
    18,
    1,
    1,
    16,
    NULL,
    NULL,
    NULL,
    '2025-09-13',
    NULL,
    157500.00,
    'Egreso por compra ID 16',
    'Compra ID 16: dsafasdfx 45',
    4,
    2,
    '2025-09-13 20:37:07',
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
    19,
    1,
    1,
    17,
    NULL,
    NULL,
    NULL,
    '2025-09-13',
    NULL,
    65000.00,
    'Egreso por compra ID 17',
    'Compra ID 17: testidusex 20',
    4,
    2,
    '2025-09-13 20:45:05',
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
    20,
    14,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    '2025-09-21',
    NULL,
    2500.00,
    'test',
    'fsdfasdf',
    4,
    2,
    '2025-09-21 19:24:14',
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
    21,
    14,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    '2025-09-23',
    NULL,
    1500.00,
    'test',
    'test',
    4,
    1,
    '2025-09-23 08:18:31',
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
    22,
    15,
    NULL,
    NULL,
    NULL,
    NULL,
    NULL,
    '2025-09-23',
    NULL,
    12500.00,
    'fdsvcxv',
    'eqwewqe',
    4,
    1,
    '2025-09-23 08:30:00',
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
    23,
    1,
    1,
    18,
    NULL,
    NULL,
    NULL,
    '2025-09-24',
    NULL,
    50000.00,
    'Egreso por compra ID 18',
    'Compra ID 18: TestProductox 20',
    4,
    1,
    '2025-09-24 18:27:56',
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
    24,
    1,
    1,
    19,
    NULL,
    NULL,
    NULL,
    '2025-09-24',
    NULL,
    40000.00,
    'Egreso por compra ID 19',
    'Compra ID 19: tesasdfasdfx 20',
    4,
    1,
    '2025-09-24 18:28:47',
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
    25,
    1,
    1,
    20,
    NULL,
    NULL,
    NULL,
    '2025-09-24',
    NULL,
    12000.00,
    'Egreso por compra ID 20',
    'Compra ID 20: TESASDFASDFx 6',
    4,
    1,
    '2025-09-24 18:29:17',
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
    '2025-09-07 11:43:16',
    NULL,
    0,
    4,
    '001-001-0000005'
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
    15,
    '2025-09-07',
    NULL,
    850.00,
    'Ingreso por venta contado ID 14',
    1,
    'Venta contado ID 14: 0.2x REPUESTO4',
    4,
    1,
    '2025-09-07 08:34:54',
    NULL,
    NULL,
    14,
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
    16,
    '2025-09-07',
    NULL,
    4925.00,
    'Ingreso por venta contado ID 15',
    1,
    'Venta contado ID 15: 0.1x REPUESTO4, 1x REPUESTO3',
    4,
    1,
    '2025-09-07 08:55:10',
    NULL,
    NULL,
    15,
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
    17,
    '2025-09-07',
    NULL,
    4925.00,
    'Ingreso por venta contado ID 16',
    1,
    'Venta contado ID 16: 0.1x REPUESTO4, 1x REPUESTO3',
    4,
    1,
    '2025-09-07 09:08:16',
    NULL,
    NULL,
    16,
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
    18,
    '2025-09-07',
    NULL,
    425.00,
    'Ingreso por venta contado ID 17',
    1,
    'Venta contado ID 17: 0.1x REPUESTO4',
    4,
    1,
    '2025-09-07 09:54:02',
    NULL,
    NULL,
    17,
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
    19,
    '2025-09-07',
    NULL,
    425.00,
    'Ingreso por venta contado ID 18',
    1,
    'Venta contado ID 18: 0.1x REPUESTO4',
    4,
    1,
    '2025-09-07 11:42:18',
    NULL,
    NULL,
    18,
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
    20,
    '2025-09-07',
    NULL,
    425.00,
    'Ingreso por venta contado ID 19',
    1,
    'Venta contado ID 19: 0.1x REPUESTO4',
    4,
    1,
    '2025-09-07 11:42:44',
    NULL,
    NULL,
    19,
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
    21,
    '2025-09-07',
    NULL,
    425.00,
    'Ingreso por venta contado ID 20',
    1,
    'Venta contado ID 20: 0.1x REPUESTO4',
    4,
    1,
    '2025-09-07 11:43:03',
    NULL,
    NULL,
    20,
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
    22,
    '2025-09-07',
    NULL,
    425.00,
    'Ingreso por venta contado ID 21',
    1,
    'Venta contado ID 21: 0.1x REPUESTO4',
    4,
    1,
    '2025-09-07 11:43:16',
    NULL,
    NULL,
    21,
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
    23,
    '2025-09-07',
    NULL,
    850.00,
    'Ingreso por venta contado ID 22',
    1,
    'Venta contado ID 22: 0.2x REPUESTO4',
    4,
    1,
    '2025-09-07 11:44:54',
    NULL,
    NULL,
    22,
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
    24,
    '2025-09-07',
    NULL,
    5350.00,
    'Ingreso por venta contado ID 23',
    1,
    'Venta contado ID 23: 0.2x REPUESTO4, 1x REPUESTO3',
    4,
    1,
    '2025-09-07 11:46:16',
    NULL,
    NULL,
    23,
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
    25,
    '2025-09-07',
    NULL,
    14350.00,
    'Ingreso por venta contado ID 24',
    1,
    'Venta contado ID 24: 3x REPUESTO3, 0.2x REPUESTO4',
    4,
    1,
    '2025-09-07 15:27:31',
    NULL,
    NULL,
    24,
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
    26,
    '2025-09-07',
    NULL,
    425.00,
    'Ingreso por venta contado ID 25',
    1,
    'Venta contado ID 25: 0.1x REPUESTO4',
    4,
    1,
    '2025-09-07 15:29:03',
    NULL,
    NULL,
    25,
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
    27,
    '2025-09-07',
    NULL,
    9425.00,
    'Ingreso por venta contado ID 26',
    1,
    'Venta contado ID 26: 2x REPUESTO3, 0.1x REPUESTO4',
    4,
    1,
    '2025-09-07 15:53:29',
    NULL,
    NULL,
    26,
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
    28,
    '2025-09-07',
    NULL,
    9000.00,
    'Ingreso por venta contado ID 27',
    1,
    'Venta contado ID 27: 2x REPUESTO3',
    4,
    1,
    '2025-09-07 15:54:21',
    NULL,
    NULL,
    27,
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
    29,
    '2025-09-07',
    NULL,
    4500.00,
    'Ingreso por venta contado ID 28',
    1,
    'Venta contado ID 28: 1x REPUESTO3',
    4,
    1,
    '2025-09-07 15:59:53',
    NULL,
    NULL,
    28,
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
    30,
    '2025-09-07',
    NULL,
    4925.00,
    'Ingreso por venta contado ID 29',
    1,
    'Venta contado ID 29: 1x REPUESTO3, 0.1x REPUESTO4',
    4,
    1,
    '2025-09-07 16:09:55',
    NULL,
    NULL,
    29,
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
    31,
    '2025-09-07',
    NULL,
    9425.00,
    'Ingreso por venta contado ID 30',
    1,
    'Venta contado ID 30: 2x REPUESTO3, 0.1x REPUESTO4',
    4,
    1,
    '2025-09-07 16:19:03',
    NULL,
    NULL,
    30,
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
    32,
    '2025-09-07',
    NULL,
    4500.00,
    'Ingreso por venta contado ID 31',
    1,
    'Venta contado ID 31: 1x REPUESTO3',
    4,
    1,
    '2025-09-07 16:28:43',
    NULL,
    NULL,
    31,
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
    33,
    '2025-09-07',
    NULL,
    4925.00,
    'Ingreso por venta contado ID 32',
    1,
    'Venta contado ID 32: 1x REPUESTO3, 0.1x REPUESTO4',
    4,
    1,
    '2025-09-07 16:46:26',
    NULL,
    NULL,
    32,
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
    34,
    '2025-09-07',
    NULL,
    4925.00,
    'Ingreso por venta contado ID 33',
    1,
    'Venta contado ID 33: 1x REPUESTO3, 0.1x REPUESTO4',
    4,
    1,
    '2025-09-07 16:51:53',
    NULL,
    NULL,
    33,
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
    35,
    '2025-09-07',
    NULL,
    4500.00,
    'Ingreso por venta contado ID 34',
    1,
    'Venta contado ID 34: 1x REPUESTO3',
    4,
    1,
    '2025-09-07 16:54:03',
    NULL,
    NULL,
    34,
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
    36,
    '2025-09-07',
    NULL,
    4500.00,
    'Ingreso por venta contado ID 35',
    1,
    'Venta contado ID 35: 1x REPUESTO3',
    4,
    1,
    '2025-09-07 16:59:11',
    NULL,
    NULL,
    35,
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
    37,
    '2025-09-07',
    NULL,
    4925.00,
    'Ingreso por venta contado ID 36',
    1,
    'Venta contado ID 36: 0.1x REPUESTO4, 1x REPUESTO3',
    4,
    1,
    '2025-09-07 18:30:33',
    NULL,
    NULL,
    36,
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
    38,
    '2025-09-07',
    NULL,
    4500.00,
    'Ingreso por venta contado ID 37',
    1,
    'Venta contado ID 37: 1x REPUESTO3',
    4,
    1,
    '2025-09-07 18:42:09',
    NULL,
    NULL,
    37,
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
    39,
    '2025-09-07',
    NULL,
    4925.00,
    'Ingreso por venta contado ID 38',
    1,
    'Venta contado ID 38: 1x REPUESTO3, 0.1x REPUESTO4',
    4,
    1,
    '2025-09-07 18:49:04',
    NULL,
    NULL,
    38,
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
    40,
    '2025-09-07',
    NULL,
    4500.00,
    'Ingreso por venta contado ID 41',
    1,
    'Venta contado ID 41: 1x REPUESTO3',
    4,
    1,
    '2025-09-07 19:29:27',
    NULL,
    NULL,
    41,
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
    41,
    '2025-09-07',
    NULL,
    4500.00,
    'Ingreso por venta contado ID 42',
    1,
    'Venta contado ID 42: 1x REPUESTO3',
    4,
    1,
    '2025-09-07 19:30:12',
    NULL,
    NULL,
    42,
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
    42,
    '2025-09-07',
    NULL,
    2500.00,
    'Ingreso por venta contado ID 43',
    1,
    'Venta contado ID 43: 1x REPUESTO3 (Desc: 2000)',
    4,
    1,
    '2025-09-07 19:35:26',
    NULL,
    NULL,
    43,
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
    43,
    '2025-09-07',
    NULL,
    0.00,
    'Ingreso por venta contado ID 44',
    1,
    'Venta contado ID 44: 1x REPUESTO3',
    4,
    1,
    '2025-09-07 19:42:49',
    NULL,
    NULL,
    44,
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
    44,
    '2025-09-07',
    NULL,
    3500.00,
    'Ingreso por venta contado ID 45',
    1,
    'Venta contado ID 45: 1x REPUESTO3 (Desc. Productos: 1000)',
    4,
    1,
    '2025-09-07 19:53:01',
    NULL,
    NULL,
    45,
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
    45,
    '2025-09-07',
    NULL,
    3500.00,
    'Ingreso por venta contado ID 46',
    1,
    'Venta contado ID 46: 1x REPUESTO3 (Desc. Total: 1000)',
    4,
    1,
    '2025-09-07 20:33:30',
    NULL,
    NULL,
    46,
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
    46,
    '2025-09-07',
    NULL,
    3338.00,
    'Ingreso por venta contado ID 47',
    1,
    'Venta contado ID 47: 0.2x REPUESTO4, 1x REPUESTO2 (Desc. Productos: 1012)',
    4,
    1,
    '2025-09-07 20:37:15',
    NULL,
    NULL,
    47,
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
    47,
    '2025-09-07',
    NULL,
    3000.00,
    'Ingreso por venta contado ID 48',
    1,
    'Venta contado ID 48: 1x REPUESTO2 (Desc. Productos: 500)',
    4,
    1,
    '2025-09-07 20:59:36',
    NULL,
    NULL,
    48,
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
    48,
    '2025-09-07',
    NULL,
    2725.00,
    'Ingreso por venta contado ID 49',
    1,
    'Venta contado ID 49: 1x REPUESTO2, 0.1x REPUESTO4 (Desc. Total: 1200)',
    4,
    1,
    '2025-09-07 21:13:22',
    NULL,
    NULL,
    49,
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
    49,
    '2025-09-07',
    NULL,
    3300.00,
    'Ingreso por venta contado ID 50',
    1,
    'Venta contado ID 50: 1x REPUESTO2 (Desc. Productos: 200)',
    4,
    1,
    '2025-09-07 23:44:02',
    NULL,
    NULL,
    50,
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
    50,
    '2025-09-07',
    NULL,
    3300.00,
    'Ingreso por venta contado ID 51',
    1,
    'Venta contado ID 51: 1x REPUESTO2 (Desc. Productos: 200)',
    4,
    1,
    '2025-09-07 23:44:26',
    NULL,
    NULL,
    51,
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
    51,
    '2025-09-07',
    NULL,
    3480.00,
    'Ingreso por venta contado ID 52',
    1,
    'Venta contado ID 52: 1x REPUESTO2 (Desc. Total: 20)',
    4,
    1,
    '2025-09-07 23:44:54',
    NULL,
    NULL,
    52,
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
    52,
    '2025-09-07',
    NULL,
    3480.00,
    'Ingreso por venta contado ID 53',
    1,
    'Venta contado ID 53: 1x REPUESTO2 (Desc. Productos: 20)',
    4,
    1,
    '2025-09-07 23:45:47',
    NULL,
    NULL,
    53,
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
    53,
    '2025-09-07',
    NULL,
    3480.00,
    'Ingreso por venta contado ID 54',
    1,
    'Venta contado ID 54: 1x REPUESTO2 (Desc. Total: 20)',
    4,
    1,
    '2025-09-07 23:55:53',
    NULL,
    NULL,
    54,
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
    54,
    '2025-09-09',
    NULL,
    415.00,
    'Ingreso por venta contado ID 55',
    1,
    'Venta contado ID 55: 0.1x REPUESTO4 (Desc. Total: 10)',
    4,
    1,
    '2025-09-08 21:18:51',
    NULL,
    NULL,
    55,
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
    55,
    '2025-09-09',
    NULL,
    415.00,
    'Ingreso por venta contado ID 56',
    1,
    'Venta contado ID 56: 0.1x REPUESTO4 (Desc. Total: 10)',
    4,
    1,
    '2025-09-08 22:17:45',
    NULL,
    NULL,
    56,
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
    56,
    '2025-09-09',
    NULL,
    425.00,
    'Ingreso por venta contado ID 57',
    1,
    'Venta contado ID 57: 0.1x REPUESTO4',
    4,
    1,
    '2025-09-08 22:24:45',
    NULL,
    NULL,
    57,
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
    57,
    '2025-09-08',
    NULL,
    3500.00,
    'Ingreso por venta contado ID 58',
    1,
    'Venta contado ID 58: 1x REPUESTO2',
    4,
    1,
    '2025-09-08 22:38:05',
    NULL,
    NULL,
    58,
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
    58,
    '2025-09-09',
    NULL,
    425.00,
    'Ingreso por venta contado ID 59',
    1,
    'Venta contado ID 59: 0.1x REPUESTO4',
    4,
    1,
    '2025-09-08 22:48:19',
    NULL,
    NULL,
    59,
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
    59,
    '2025-09-09',
    NULL,
    425.00,
    'Ingreso por venta contado ID 60',
    1,
    'Venta contado ID 60: 0.1x REPUESTO4',
    4,
    1,
    '2025-09-08 22:48:47',
    NULL,
    NULL,
    60,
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
    60,
    '2025-09-09',
    NULL,
    415.00,
    'Ingreso por venta contado ID 61',
    1,
    'Venta contado ID 61: 0.1x REPUESTO4 (Desc. Total: 10)',
    4,
    1,
    '2025-09-08 22:50:18',
    NULL,
    NULL,
    61,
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
    61,
    '2025-09-10',
    NULL,
    3500.00,
    'Ingreso por venta contado ID 62',
    1,
    'Venta contado ID 62: 1x REPUESTO2',
    4,
    2,
    '2025-09-10 19:44:59',
    NULL,
    NULL,
    62,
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
    62,
    '2025-09-12',
    NULL,
    1000.00,
    'Cobro de deuda de venta ID 2',
    2,
    '---',
    4,
    1,
    '2025-09-12 21:50:37',
    NULL,
    NULL,
    NULL,
    3,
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
    63,
    '2025-09-13',
    NULL,
    6000.00,
    'Ingreso por venta contado ID 63',
    1,
    'Venta contado ID 63: 2x REPUESTO2 (Desc. Productos: 1000)',
    4,
    1,
    '2025-09-13 10:34:09',
    NULL,
    NULL,
    63,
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
    64,
    '2025-09-13',
    NULL,
    2500.00,
    'Ingreso por venta contado ID 64',
    1,
    'Venta contado ID 64: 1x REPUESTO2 (Desc. Productos: 1000)',
    4,
    1,
    '2025-09-13 10:51:11',
    NULL,
    NULL,
    64,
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
    65,
    '2025-09-16',
    NULL,
    4500.00,
    'Ingreso por venta contado ID 66',
    1,
    'Venta contado ID 66: 1x TEST',
    4,
    1,
    '2025-09-16 18:38:45',
    NULL,
    NULL,
    66,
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
    66,
    '2025-09-21',
    NULL,
    323231.00,
    'etesdf',
    9,
    'dasfafd',
    4,
    2,
    '2025-09-21 19:44:13',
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
    67,
    '2025-09-23',
    NULL,
    4500.00,
    'Ingreso por venta contado ID 71',
    1,
    'Venta contado ID 71: 1x DSAFASDF',
    4,
    1,
    '2025-09-23 08:56:12',
    NULL,
    NULL,
    71,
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
    68,
    '2025-09-24',
    NULL,
    15000.00,
    'Ingreso por venta contado ID 72',
    1,
    'Venta contado ID 72: 5x TESASDFASDF',
    4,
    1,
    '2025-09-24 18:31:00',
    NULL,
    NULL,
    72,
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
    '2025-09-06 20:29:25',
    300000.00,
    231701.00,
    0.00,
    0.00,
    1.00,
    47150.00,
    47151.00,
    162601.00,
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
    4,
    1,
    2,
    '2025-09-06 23:30:06',
    NULL,
    250000.00,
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
    7,
    5,
    1,
    2500.00,
    '2025-09-07 08:32:53',
    '2025-09-07 08:32:53'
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
    8,
    7,
    1,
    3500.00,
    '2025-09-07 08:33:55',
    '2025-09-07 08:33:55'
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
    9,
    8,
    1,
    3520.00,
    '2025-09-07 08:34:22',
    '2025-09-07 08:34:22'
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
    10,
    8,
    2,
    3520.00,
    '2025-09-10 20:12:49',
    '2025-09-10 20:12:49'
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
    11,
    9,
    1,
    231.00,
    '2025-09-13 19:56:20',
    '2025-09-13 19:56:20'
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
    12,
    10,
    1,
    3424.00,
    '2025-09-13 20:34:09',
    '2025-09-13 20:34:09'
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
    13,
    11,
    1,
    3500.00,
    '2025-09-13 20:37:07',
    '2025-09-13 20:37:07'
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
    14,
    12,
    1,
    3250.00,
    '2025-09-13 20:45:05',
    '2025-09-13 20:45:05'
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
    15,
    13,
    1,
    2500.00,
    '2025-09-24 18:27:56',
    '2025-09-24 18:27:56'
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
    16,
    14,
    1,
    2000.00,
    '2025-09-24 18:28:47',
    '2025-09-24 18:28:47'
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
    17,
    14,
    4,
    2000.00,
    '2025-09-24 18:29:17',
    '2025-09-24 18:29:17'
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
    `updated_at`,
    `idusuario`
  )
VALUES
  (
    1,
    'TESTPRODUCT2',
    '1321321',
    2500.00,
    16.00,
    1,
    NULL,
    3500.00,
    'TestUbication',
    10.00,
    'activo',
    'UNIDAD',
    NULL,
    '2025-08-11 15:43:11',
    '2025-09-18 00:00:00',
    1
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
    `updated_at`,
    `idusuario`
  )
VALUES
  (
    2,
    'TEST1',
    '5615',
    3200.00,
    4.00,
    8,
    NULL,
    4500.00,
    'test',
    10.00,
    'activo',
    'UNIDAD',
    NULL,
    '2025-08-23 20:19:22',
    '2025-09-21 17:43:33',
    1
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
    `updated_at`,
    `idusuario`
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
    '2025-09-13 19:23:45',
    1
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
    `updated_at`,
    `idusuario`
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
    '2025-09-13 19:23:48',
    1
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
    `updated_at`,
    `idusuario`
  )
VALUES
  (
    5,
    'REPUESTO2',
    '001',
    2500.00,
    16.00,
    8,
    NULL,
    3500.00,
    'TEST',
    10.00,
    'activo',
    'UNIDAD',
    NULL,
    '2025-09-07 08:32:53',
    '2025-09-21 17:43:35',
    1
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
    `updated_at`,
    `idusuario`
  )
VALUES
  (
    7,
    'REPUESTO3',
    NULL,
    3500.00,
    0.00,
    8,
    NULL,
    4500.00,
    'TEST',
    5.00,
    'activo',
    'UNIDAD',
    NULL,
    '2025-09-07 08:33:55',
    '2025-09-13 19:23:53',
    1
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
    `updated_at`,
    `idusuario`
  )
VALUES
  (
    8,
    'REPUESTO4',
    NULL,
    3520.00,
    16.80,
    8,
    NULL,
    4250.00,
    'TEST',
    10.00,
    'activo',
    'KG',
    NULL,
    '2025-09-07 08:34:22',
    '2025-09-15 00:00:00',
    1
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
    `updated_at`,
    `idusuario`
  )
VALUES
  (
    9,
    'SDFDSF',
    '4123124',
    231.00,
    22.00,
    8,
    NULL,
    234234.00,
    'fsdf',
    10.00,
    'activo',
    'UNIDAD',
    NULL,
    '2025-09-13 19:56:20',
    '2025-09-13 20:33:20',
    1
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
    `updated_at`,
    `idusuario`
  )
VALUES
  (
    10,
    'TEST',
    '434234',
    3424.00,
    55.00,
    8,
    NULL,
    4500.00,
    'test',
    10.00,
    'activo',
    'UNIDAD',
    NULL,
    '2025-09-13 20:34:09',
    '2025-09-16 18:38:45',
    1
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
    `updated_at`,
    `idusuario`
  )
VALUES
  (
    11,
    'DSAFASDF',
    '434234',
    3500.00,
    44.00,
    8,
    NULL,
    4500.00,
    'dfasdf',
    10.00,
    'activo',
    'UNIDAD',
    NULL,
    '2025-09-13 20:37:07',
    '2025-09-23 08:56:12',
    2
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
    `updated_at`,
    `idusuario`
  )
VALUES
  (
    12,
    'TESTIDUSE',
    '5616531',
    3250.00,
    20.00,
    8,
    NULL,
    4850.00,
    'testubication',
    10.00,
    'activo',
    'UNIDAD',
    NULL,
    '2025-09-13 20:45:05',
    '2025-09-13 20:45:05',
    2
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
    `updated_at`,
    `idusuario`
  )
VALUES
  (
    13,
    'TESTPRODUCTO',
    NULL,
    2500.00,
    20.00,
    8,
    NULL,
    4500.00,
    'gondola a',
    10.00,
    'activo',
    'UNIDAD',
    NULL,
    '2025-09-24 18:27:56',
    '2025-09-24 18:27:56',
    1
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
    `updated_at`,
    `idusuario`
  )
VALUES
  (
    14,
    'TESASDFASDF',
    NULL,
    2000.00,
    20.00,
    8,
    NULL,
    3000.00,
    'sdfsdaf',
    10.00,
    'activo',
    'UNIDAD',
    NULL,
    '2025-09-24 18:28:47',
    '2025-09-24 18:34:30',
    1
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
    `deleted_at`,
    `idusuario`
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
    '2025-09-13 21:38:25',
    NULL,
    1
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
    `deleted_at`,
    `idusuario`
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
    '2025-09-13 21:38:32',
    NULL,
    1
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
    `deleted_at`,
    `idusuario`
  )
VALUES
  (
    3,
    'testetwet',
    'tesfasdf',
    'asdfasdf',
    '3123132',
    'ttets',
    'activo',
    '2025-09-13 22:13:44',
    '2025-09-13 22:13:44',
    NULL,
    2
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
    `deleted_at`,
    `idusuario`
  )
VALUES
  (
    4,
    'TestProvider1',
    '123123',
    'sanjuannepomuceno',
    '23123',
    'testrazon',
    'activo',
    '2025-09-24 18:26:49',
    '2025-09-24 18:26:49',
    NULL,
    1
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
    `deleted_at`,
    `idusuario`
  )
VALUES
  (
    1,
    'Egresos Varios',
    '2025-07-29 21:12:13',
    '2025-09-17 22:35:46',
    NULL,
    1
  );
INSERT INTO
  `tipo_egreso` (
    `idtipo_egreso`,
    `descripcion`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idusuario`
  )
VALUES
  (
    2,
    'Pago de compras',
    '2025-07-29 23:46:22',
    '2025-09-17 22:35:50',
    NULL,
    1
  );
INSERT INTO
  `tipo_egreso` (
    `idtipo_egreso`,
    `descripcion`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idusuario`
  )
VALUES
  (
    3,
    'Egreso por ajuste',
    '2025-07-29 23:46:22',
    '2025-09-17 22:35:54',
    NULL,
    1
  );
INSERT INTO
  `tipo_egreso` (
    `idtipo_egreso`,
    `descripcion`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idusuario`
  )
VALUES
  (
    4,
    'Egreso extra',
    '2025-07-29 23:46:22',
    '2025-09-17 22:35:57',
    NULL,
    1
  );
INSERT INTO
  `tipo_egreso` (
    `idtipo_egreso`,
    `descripcion`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idusuario`
  )
VALUES
  (
    5,
    'Donación',
    '2025-07-29 23:46:22',
    '2025-09-17 22:36:00',
    NULL,
    1
  );
INSERT INTO
  `tipo_egreso` (
    `idtipo_egreso`,
    `descripcion`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idusuario`
  )
VALUES
  (
    13,
    'test1',
    '2025-09-21 19:07:31',
    '2025-09-21 19:07:31',
    NULL,
    2
  );
INSERT INTO
  `tipo_egreso` (
    `idtipo_egreso`,
    `descripcion`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idusuario`
  )
VALUES
  (
    14,
    'test2',
    '2025-09-21 19:08:54',
    '2025-09-21 19:08:54',
    NULL,
    2
  );
INSERT INTO
  `tipo_egreso` (
    `idtipo_egreso`,
    `descripcion`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idusuario`
  )
VALUES
  (
    15,
    'asdfasdf',
    '2025-09-23 08:18:39',
    '2025-09-23 08:18:39',
    NULL,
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
    `deleted_at`,
    `idusuario`
  )
VALUES
  (
    1,
    'Ingresos Varios',
    '2025-07-13 00:13:16',
    '2025-07-13 00:13:16',
    NULL,
    1
  );
INSERT INTO
  `tipo_ingreso` (
    `idtipo_ingreso`,
    `descripcion`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idusuario`
  )
VALUES
  (
    2,
    'Pago de deuda',
    '2025-07-26 16:18:01',
    NULL,
    NULL,
    1
  );
INSERT INTO
  `tipo_ingreso` (
    `idtipo_ingreso`,
    `descripcion`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idusuario`
  )
VALUES
  (
    3,
    'Ingreso por ajuste',
    '2025-07-26 16:18:01',
    NULL,
    NULL,
    1
  );
INSERT INTO
  `tipo_ingreso` (
    `idtipo_ingreso`,
    `descripcion`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idusuario`
  )
VALUES
  (
    4,
    'Ingreso extra',
    '2025-07-26 16:18:01',
    NULL,
    NULL,
    1
  );
INSERT INTO
  `tipo_ingreso` (
    `idtipo_ingreso`,
    `descripcion`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idusuario`
  )
VALUES
  (5, 'Donación', '2025-07-26 16:18:01', NULL, NULL, 1);
INSERT INTO
  `tipo_ingreso` (
    `idtipo_ingreso`,
    `descripcion`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idusuario`
  )
VALUES
  (6, 'TestType', '2025-07-26 16:18:01', NULL, NULL, 1);
INSERT INTO
  `tipo_ingreso` (
    `idtipo_ingreso`,
    `descripcion`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idusuario`
  )
VALUES
  (7, 'TestType2', '2025-07-26 16:18:01', NULL, NULL, 1);
INSERT INTO
  `tipo_ingreso` (
    `idtipo_ingreso`,
    `descripcion`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idusuario`
  )
VALUES
  (8, 'test1', '2025-07-26 16:18:01', NULL, NULL, 1);
INSERT INTO
  `tipo_ingreso` (
    `idtipo_ingreso`,
    `descripcion`,
    `created_at`,
    `updated_at`,
    `deleted_at`,
    `idusuario`
  )
VALUES
  (
    9,
    'TestIngreso2',
    '2025-09-01 12:19:45',
    '2025-09-01 12:19:45',
    NULL,
    1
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
    2,
    'Test3',
    'Test3',
    '098333333',
    'Administrador',
    'test3',
    '$2b$10$5UlFssSaqkW7WZXvim.mBON6bJeQARbjDH3Qdq0HSRXbzFlnXilk6',
    'activo',
    '2025-09-10 19:37:59',
    '2025-09-10 19:37:59',
    NULL
  );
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
    3,
    'Juan',
    'Test',
    '0983312082',
    'Administrador',
    'usuarioAdmin4',
    '$2b$10$3nU6nmSNBfOtj3RgUwOmNuAf7WVGmA7fNmhYsGHBdnesJak/qg8NK',
    'activo',
    '2025-09-17 22:03:52',
    '2025-09-17 22:03:52',
    NULL
  );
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
    4,
    'Cliente',
    'Test',
    '98789789',
    'Administrador',
    'usuarioTest1',
    '$2b$10$s22J24ITSDRyqsVP6DbHUe7l.AbH0QohWbjoqKxJymJYrUJaslsD2',
    'activo',
    '2025-09-24 18:25:58',
    '2025-09-24 18:25:58',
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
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
    'sin_descuento',
    3500.00,
    0.00,
    'ticket',
    0.00,
    318.18,
    318.18,
    'Tres Mil Quinientos guaraníes',
    NULL,
    '2025-08-11 17:50:14',
    '2025-09-07 19:18:22',
    NULL,
    1,
    'Test S.A',
    '3333333-2',
    '5555555',
    '2025-08-11',
    '2026-08-11',
    NULL,
    0.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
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
    'sin_descuento',
    3500.00,
    0.00,
    'ticket',
    0.00,
    318.18,
    318.18,
    'Tres Mil Quinientos guaraníes',
    NULL,
    '2025-08-11 17:57:12',
    '2025-09-07 19:18:22',
    NULL,
    1,
    'Test S.A',
    '3333333-2',
    '5555555',
    '2025-08-11',
    '2026-08-11',
    NULL,
    0.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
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
    'sin_descuento',
    3500.00,
    0.00,
    'ticket',
    0.00,
    318.18,
    318.18,
    'Tres Mil Quinientos guaraníes',
    NULL,
    '2025-08-18 20:35:30',
    '2025-09-07 19:18:22',
    NULL,
    1,
    'Test S.A',
    '3333333-2',
    '5555555',
    '2025-08-11',
    '2026-08-11',
    NULL,
    0.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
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
    'sin_descuento',
    4500.00,
    0.00,
    'ticket',
    0.00,
    409.09,
    409.09,
    'Cuatro Mil Quinientos guaraníes',
    NULL,
    '2025-09-03 08:01:40',
    '2025-09-07 19:18:22',
    NULL,
    2,
    'test',
    '564',
    '56565465',
    '2025-02-05',
    '2026-02-01',
    NULL,
    0.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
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
    'sin_descuento',
    4500.00,
    0.00,
    'ticket',
    0.00,
    409.09,
    409.09,
    'Cuatro Mil Quinientos guaraníes',
    NULL,
    '2025-09-03 08:12:46',
    '2025-09-07 19:18:22',
    NULL,
    2,
    'test',
    '564',
    '56565465',
    '2025-02-05',
    '2026-02-01',
    NULL,
    0.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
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
    'sin_descuento',
    4500.00,
    0.00,
    'ticket',
    0.00,
    409.09,
    409.09,
    'Cuatro Mil Quinientos guaraníes',
    NULL,
    '2025-09-03 09:14:55',
    '2025-09-07 19:18:22',
    NULL,
    2,
    'test',
    '564',
    '56565465',
    '2025-02-05',
    '2026-02-01',
    NULL,
    0.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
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
    'sin_descuento',
    4500.00,
    0.00,
    'ticket',
    0.00,
    409.09,
    409.09,
    'Cuatro Mil Quinientos guaraníes',
    NULL,
    '2025-09-03 09:30:01',
    '2025-09-07 19:18:22',
    NULL,
    2,
    'test',
    '564',
    '56565465',
    '2025-02-05',
    '2026-02-01',
    NULL,
    0.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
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
    'sin_descuento',
    4500.00,
    0.00,
    'ticket',
    0.00,
    409.09,
    409.09,
    'Cuatro Mil Quinientos guaraníes',
    NULL,
    '2025-09-03 09:52:52',
    '2025-09-07 19:18:22',
    NULL,
    2,
    'test',
    '564',
    '56565465',
    '2025-02-05',
    '2026-02-01',
    NULL,
    0.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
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
    'sin_descuento',
    8000.00,
    0.00,
    'ticket',
    0.00,
    727.27,
    727.27,
    'Ocho Mil guaraníes',
    NULL,
    '2025-09-03 10:11:16',
    '2025-09-07 19:18:22',
    NULL,
    2,
    'test',
    '564',
    '56565465',
    '2025-02-05',
    '2026-02-01',
    NULL,
    0.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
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
    'sin_descuento',
    7200.00,
    0.00,
    'ticket',
    0.00,
    654.54,
    654.54,
    'Siete Mil Doscientos guaraníes',
    NULL,
    '2025-09-06 15:22:59',
    '2025-09-07 19:18:22',
    NULL,
    2,
    'test',
    '564',
    '56565465',
    '2025-02-05',
    '2026-02-01',
    NULL,
    0.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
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
    'sin_descuento',
    450.00,
    0.00,
    'factura',
    0.00,
    40.91,
    40.91,
    'Cuatrocientos Cincuenta guaraníes',
    NULL,
    '2025-09-06 15:26:59',
    '2025-09-07 19:18:22',
    NULL,
    2,
    'test',
    '564',
    '56565465',
    '2025-02-05',
    '2026-02-01',
    NULL,
    0.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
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
    'sin_descuento',
    4500.00,
    0.00,
    'ticket',
    0.00,
    409.09,
    409.09,
    'Cuatro Mil Quinientos guaraníes',
    NULL,
    '2025-09-06 20:21:48',
    '2025-09-07 19:18:22',
    NULL,
    2,
    'test',
    '564',
    '56565465',
    '2025-02-05',
    '2026-02-01',
    NULL,
    0.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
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
    'sin_descuento',
    4500.00,
    0.00,
    'factura',
    0.00,
    409.09,
    409.09,
    'Cuatro Mil Quinientos guaraníes',
    NULL,
    '2025-09-06 20:25:15',
    '2025-09-07 19:18:22',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    0.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    14,
    1,
    2,
    850.00,
    '2025-09-07',
    '08:34:54',
    '',
    14,
    'contado',
    'activo',
    1,
    NULL,
    4,
    0.00,
    'sin_descuento',
    850.00,
    0.00,
    'ticket',
    0.00,
    77.27,
    77.27,
    'Ochocientos Cincuenta guaraníes',
    NULL,
    '2025-09-07 08:34:54',
    '2025-09-07 19:18:22',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    0.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    15,
    1,
    2,
    4925.00,
    '2025-09-07',
    '08:55:10',
    '',
    15,
    'contado',
    'activo',
    1,
    NULL,
    4,
    0.00,
    'sin_descuento',
    4925.00,
    0.00,
    'ticket',
    214.29,
    38.64,
    252.93,
    'Cuatro Mil Novecientos Veinticinco guaraníes',
    NULL,
    '2025-09-07 08:55:10',
    '2025-09-07 19:18:22',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    0.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    16,
    1,
    1,
    4925.00,
    '2025-09-07',
    '09:08:16',
    '',
    16,
    'contado',
    'activo',
    1,
    NULL,
    4,
    0.00,
    'sin_descuento',
    4925.00,
    0.00,
    'ticket',
    214.29,
    38.64,
    252.93,
    'Cuatro Mil Novecientos Veinticinco guaraníes',
    NULL,
    '2025-09-07 09:08:16',
    '2025-09-07 19:18:22',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    1073.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    17,
    1,
    2,
    425.00,
    '2025-09-07',
    '09:54:02',
    '',
    17,
    'contado',
    'activo',
    1,
    NULL,
    4,
    0.00,
    'sin_descuento',
    425.00,
    0.00,
    'ticket',
    0.00,
    38.64,
    38.64,
    'Cuatrocientos Veinticinco guaraníes',
    NULL,
    '2025-09-07 09:54:02',
    '2025-09-07 19:18:22',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    73.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    18,
    1,
    2,
    425.00,
    '2025-09-07',
    '11:42:18',
    '',
    18,
    'contado',
    'activo',
    1,
    NULL,
    4,
    NULL,
    'sin_descuento',
    425.00,
    0.00,
    'ticket',
    0.00,
    38.64,
    38.64,
    'Cuatrocientos Veinticinco guaraníes',
    NULL,
    '2025-09-07 11:42:18',
    '2025-09-07 19:18:22',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    73.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    19,
    1,
    2,
    425.00,
    '2025-09-07',
    '11:42:43',
    '001-001-0000003',
    19,
    'contado',
    'activo',
    1,
    NULL,
    4,
    0.00,
    'sin_descuento',
    425.00,
    0.00,
    'factura',
    0.00,
    38.64,
    38.64,
    'Cuatrocientos Veinticinco guaraníes',
    NULL,
    '2025-09-07 11:42:43',
    '2025-09-07 19:18:22',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    73.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    20,
    1,
    2,
    425.00,
    '2025-09-07',
    '11:43:03',
    '',
    20,
    'contado',
    'activo',
    1,
    NULL,
    4,
    0.00,
    'sin_descuento',
    425.00,
    0.00,
    'ticket',
    0.00,
    38.64,
    38.64,
    'Cuatrocientos Veinticinco guaraníes',
    NULL,
    '2025-09-07 11:43:03',
    '2025-09-07 19:18:22',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    73.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    21,
    1,
    2,
    425.00,
    '2025-09-07',
    '11:43:16',
    '001-001-0000004',
    21,
    'contado',
    'activo',
    1,
    NULL,
    4,
    0.00,
    'sin_descuento',
    425.00,
    0.00,
    'factura',
    0.00,
    38.64,
    38.64,
    'Cuatrocientos Veinticinco guaraníes',
    NULL,
    '2025-09-07 11:43:16',
    '2025-09-07 19:18:22',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    73.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    22,
    1,
    2,
    850.00,
    '2025-09-07',
    '11:44:54',
    '',
    22,
    'contado',
    'activo',
    1,
    NULL,
    4,
    NULL,
    'sin_descuento',
    850.00,
    0.00,
    'ticket',
    0.00,
    77.27,
    77.27,
    'Ochocientos Cincuenta guaraníes',
    NULL,
    '2025-09-07 11:44:54',
    '2025-09-07 19:18:22',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    146.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    23,
    1,
    2,
    5350.00,
    '2025-09-07',
    '11:46:16',
    '',
    23,
    'contado',
    'activo',
    1,
    NULL,
    4,
    NULL,
    'sin_descuento',
    5350.00,
    0.00,
    'ticket',
    214.29,
    77.27,
    291.56,
    'Cinco Mil Trescientos Cincuenta guaraníes',
    NULL,
    '2025-09-07 11:46:16',
    '2025-09-07 19:18:22',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    1146.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    24,
    1,
    2,
    14350.00,
    '2025-09-07',
    '15:27:31',
    '',
    24,
    'contado',
    'activo',
    1,
    NULL,
    4,
    2500.00,
    'descuento_total',
    14350.00,
    0.00,
    'ticket',
    642.86,
    77.27,
    720.13,
    'Catorce Mil Trescientos Cincuenta guaraníes',
    NULL,
    '2025-09-07 15:27:31',
    '2025-09-07 19:18:23',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    3146.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    25,
    1,
    2,
    425.00,
    '2025-09-07',
    '15:29:03',
    '',
    25,
    'contado',
    'activo',
    1,
    NULL,
    4,
    1.00,
    'descuento_total',
    425.00,
    0.00,
    'ticket',
    0.00,
    38.64,
    38.64,
    'Cuatrocientos Veinticinco guaraníes',
    NULL,
    '2025-09-07 15:29:03',
    '2025-09-07 19:18:23',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    73.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    26,
    1,
    2,
    9425.00,
    '2025-09-07',
    '15:53:29',
    '',
    26,
    'contado',
    'activo',
    1,
    NULL,
    4,
    0.00,
    'sin_descuento',
    9425.00,
    0.00,
    'ticket',
    428.57,
    38.64,
    467.21,
    'Nueve Mil Cuatrocientos Veinticinco guaraníes',
    NULL,
    '2025-09-07 15:53:29',
    '2025-09-07 19:18:22',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    2073.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    27,
    1,
    2,
    9000.00,
    '2025-09-07',
    '15:54:21',
    '',
    27,
    'contado',
    'activo',
    1,
    NULL,
    4,
    0.00,
    'sin_descuento',
    9000.00,
    0.00,
    'ticket',
    428.57,
    0.00,
    428.57,
    'Nueve Mil guaraníes',
    NULL,
    '2025-09-07 15:54:21',
    '2025-09-07 19:18:22',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    2000.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    28,
    1,
    2,
    4500.00,
    '2025-09-07',
    '15:59:53',
    '',
    28,
    'contado',
    'activo',
    1,
    NULL,
    4,
    0.00,
    'sin_descuento',
    4500.00,
    0.00,
    'ticket',
    214.29,
    0.00,
    214.29,
    'Cuatro Mil Quinientos guaraníes',
    NULL,
    '2025-09-07 15:59:53',
    '2025-09-07 19:18:22',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    1000.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    29,
    1,
    2,
    4925.00,
    '2025-09-07',
    '16:09:55',
    '',
    29,
    'contado',
    'activo',
    1,
    NULL,
    4,
    0.00,
    'sin_descuento',
    4925.00,
    0.00,
    'ticket',
    214.29,
    38.64,
    252.93,
    'Cuatro Mil Novecientos Veinticinco guaraníes',
    NULL,
    '2025-09-07 16:09:55',
    '2025-09-07 19:18:22',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    1073.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    30,
    1,
    2,
    9425.00,
    '2025-09-07',
    '16:19:03',
    '',
    30,
    'contado',
    'activo',
    1,
    NULL,
    4,
    1242.00,
    'descuento_total',
    9425.00,
    0.00,
    'ticket',
    428.57,
    38.64,
    467.21,
    'Nueve Mil Cuatrocientos Veinticinco guaraníes',
    NULL,
    '2025-09-07 16:19:03',
    '2025-09-07 19:18:23',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    2073.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    31,
    1,
    2,
    4500.00,
    '2025-09-07',
    '16:28:43',
    '',
    31,
    'contado',
    'activo',
    1,
    NULL,
    4,
    1200.00,
    'descuento_total',
    4500.00,
    0.00,
    'ticket',
    214.29,
    0.00,
    214.29,
    'Cuatro Mil Quinientos guaraníes',
    NULL,
    '2025-09-07 16:28:43',
    '2025-09-07 19:18:23',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    1000.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    32,
    1,
    2,
    4925.00,
    '2025-09-07',
    '16:46:26',
    '',
    32,
    'contado',
    'activo',
    1,
    NULL,
    4,
    1240.00,
    'descuento_total',
    4925.00,
    0.00,
    'ticket',
    214.29,
    38.64,
    252.93,
    'Cuatro Mil Novecientos Veinticinco guaraníes',
    NULL,
    '2025-09-07 16:46:26',
    '2025-09-07 19:18:23',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    1073.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    33,
    1,
    2,
    4925.00,
    '2025-09-07',
    '16:51:53',
    '',
    33,
    'contado',
    'activo',
    1,
    NULL,
    4,
    1200.00,
    'descuento_total',
    4925.00,
    0.00,
    'ticket',
    214.29,
    38.64,
    252.93,
    'Cuatro Mil Novecientos Veinticinco guaraníes',
    NULL,
    '2025-09-07 16:51:53',
    '2025-09-07 19:18:23',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    1073.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    34,
    1,
    2,
    4500.00,
    '2025-09-07',
    '16:54:03',
    '',
    34,
    'contado',
    'activo',
    1,
    NULL,
    4,
    23.00,
    'descuento_total',
    4500.00,
    0.00,
    'ticket',
    214.29,
    0.00,
    214.29,
    'Cuatro Mil Quinientos guaraníes',
    NULL,
    '2025-09-07 16:54:03',
    '2025-09-07 19:18:23',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    1000.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    35,
    1,
    2,
    4500.00,
    '2025-09-07',
    '16:59:11',
    '',
    35,
    'contado',
    'activo',
    1,
    NULL,
    4,
    1200.00,
    'descuento_total',
    4500.00,
    0.00,
    'ticket',
    214.29,
    0.00,
    214.29,
    'Cuatro Mil Quinientos guaraníes',
    NULL,
    '2025-09-07 16:59:11',
    '2025-09-07 19:18:23',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    1000.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    36,
    1,
    2,
    4925.00,
    '2025-09-07',
    '18:30:33',
    '',
    36,
    'contado',
    'activo',
    1,
    NULL,
    4,
    1200.00,
    'descuento_total',
    4925.00,
    0.00,
    'ticket',
    214.29,
    38.64,
    252.93,
    'Cuatro Mil Novecientos Veinticinco guaraníes',
    NULL,
    '2025-09-07 18:30:33',
    '2025-09-07 19:18:23',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    1073.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    37,
    1,
    2,
    4500.00,
    '2025-09-07',
    '18:42:09',
    '',
    37,
    'contado',
    'activo',
    1,
    NULL,
    4,
    1200.00,
    'descuento_total',
    4500.00,
    0.00,
    'ticket',
    214.29,
    0.00,
    214.29,
    'Cuatro Mil Quinientos guaraníes',
    NULL,
    '2025-09-07 18:42:09',
    '2025-09-07 19:18:23',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    1000.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    38,
    1,
    2,
    4925.00,
    '2025-09-07',
    '18:49:04',
    '',
    38,
    'contado',
    'activo',
    1,
    NULL,
    4,
    1212.00,
    'descuento_total',
    4925.00,
    0.00,
    'ticket',
    214.29,
    38.64,
    252.93,
    'Cuatro Mil Novecientos Veinticinco guaraníes',
    NULL,
    '2025-09-07 18:49:04',
    '2025-09-07 19:18:23',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    1073.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    39,
    1,
    2,
    4500.00,
    '2025-09-07',
    '19:03:32',
    '',
    39,
    'contado',
    'activo',
    1,
    NULL,
    4,
    1200.00,
    'descuento_total',
    4500.00,
    0.00,
    'ticket',
    0.00,
    0.00,
    0.00,
    'Cuatro Mil Quinientos guaraníes',
    NULL,
    '2025-09-07 19:03:32',
    '2025-09-07 19:18:23',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    0.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    40,
    1,
    2,
    4500.00,
    '2025-09-07',
    '19:26:49',
    '',
    40,
    'contado',
    'activo',
    1,
    NULL,
    4,
    1200.00,
    'descuento_producto',
    4500.00,
    0.00,
    'ticket',
    0.00,
    0.00,
    0.00,
    'Cuatro Mil Quinientos guaraníes',
    NULL,
    '2025-09-07 19:26:49',
    '2025-09-07 19:26:49',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    0.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    41,
    1,
    2,
    4500.00,
    '2025-09-07',
    '19:29:27',
    '',
    41,
    'contado',
    'activo',
    1,
    NULL,
    4,
    1200.00,
    'descuento_producto',
    4500.00,
    0.00,
    'ticket',
    214.29,
    0.00,
    214.29,
    'Cuatro Mil Quinientos guaraníes',
    NULL,
    '2025-09-07 19:29:27',
    '2025-09-07 19:29:27',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    1000.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    42,
    1,
    2,
    4500.00,
    '2025-09-07',
    '19:30:12',
    '',
    42,
    'contado',
    'activo',
    1,
    NULL,
    4,
    2000.00,
    'descuento_producto',
    4500.00,
    0.00,
    'ticket',
    214.29,
    0.00,
    214.29,
    'Cuatro Mil Quinientos guaraníes',
    NULL,
    '2025-09-07 19:30:12',
    '2025-09-07 19:30:12',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    1000.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    43,
    1,
    2,
    2500.00,
    '2025-09-07',
    '19:35:26',
    '',
    43,
    'contado',
    'activo',
    1,
    NULL,
    4,
    2000.00,
    'descuento_total',
    4500.00,
    0.00,
    'ticket',
    214.29,
    0.00,
    214.29,
    'Dos Mil Quinientos guaraníes',
    NULL,
    '2025-09-07 19:35:26',
    '2025-09-07 19:35:26',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    1000.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    44,
    1,
    2,
    0.00,
    '2025-09-07',
    '19:42:49',
    '',
    44,
    'contado',
    'activo',
    1,
    NULL,
    4,
    0.00,
    'descuento_producto',
    4500.00,
    0.00,
    'ticket',
    214.29,
    0.00,
    214.29,
    'Cero guaraníes',
    NULL,
    '2025-09-07 19:42:49',
    '2025-09-07 19:42:49',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    1000.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    45,
    1,
    2,
    3500.00,
    '2025-09-07',
    '19:53:01',
    '',
    45,
    'contado',
    'activo',
    1,
    NULL,
    4,
    1000.00,
    'descuento_producto',
    4500.00,
    0.00,
    'ticket',
    214.29,
    0.00,
    214.29,
    'Tres Mil Quinientos guaraníes',
    NULL,
    '2025-09-07 19:53:01',
    '2025-09-07 19:53:01',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    1000.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    46,
    1,
    1,
    3500.00,
    '2025-09-07',
    '20:33:30',
    '',
    46,
    'contado',
    'activo',
    1,
    NULL,
    4,
    1000.00,
    'descuento_total',
    4500.00,
    0.00,
    'ticket',
    166.67,
    0.00,
    166.67,
    'Tres Mil Quinientos guaraníes',
    NULL,
    '2025-09-07 20:33:30',
    '2025-09-07 20:33:30',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    0.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    47,
    1,
    2,
    3338.00,
    '2025-09-07',
    '20:37:15',
    '',
    47,
    'contado',
    'activo',
    1,
    NULL,
    4,
    1012.00,
    'descuento_producto',
    4350.00,
    0.00,
    'ticket',
    0.00,
    303.45,
    303.45,
    'Tres Mil Trescientos Treinta Y Ocho guaraníes',
    NULL,
    '2025-09-07 20:37:15',
    '2025-09-07 20:37:15',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    134.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    48,
    1,
    2,
    3000.00,
    '2025-09-07',
    '20:59:36',
    '',
    48,
    'contado',
    'activo',
    1,
    NULL,
    4,
    500.00,
    'descuento_producto',
    3500.00,
    0.00,
    'ticket',
    0.00,
    272.73,
    272.73,
    'Tres Mil guaraníes',
    NULL,
    '2025-09-07 20:59:36',
    '2025-09-07 20:59:36',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    500.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    49,
    1,
    2,
    2725.00,
    '2025-09-07',
    '21:13:22',
    '',
    49,
    'contado',
    'activo',
    1,
    NULL,
    4,
    1200.00,
    'descuento_total',
    3925.00,
    0.00,
    'ticket',
    0.00,
    247.72,
    247.72,
    'Dos Mil Setecientos Veinticinco guaraníes',
    NULL,
    '2025-09-07 21:13:22',
    '2025-09-07 21:13:22',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    -127.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    50,
    1,
    2,
    3300.00,
    '2025-09-07',
    '23:44:02',
    '',
    50,
    'contado',
    'activo',
    1,
    NULL,
    4,
    200.00,
    'descuento_producto',
    3500.00,
    0.00,
    'ticket',
    0.00,
    300.00,
    300.00,
    'Tres Mil Trescientos guaraníes',
    NULL,
    '2025-09-07 23:44:02',
    '2025-09-07 23:44:02',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    800.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    51,
    1,
    2,
    3300.00,
    '2025-09-07',
    '23:44:26',
    '',
    51,
    'contado',
    'activo',
    1,
    NULL,
    4,
    200.00,
    'descuento_producto',
    3500.00,
    0.00,
    'ticket',
    0.00,
    300.00,
    300.00,
    'Tres Mil Trescientos guaraníes',
    NULL,
    '2025-09-07 23:44:26',
    '2025-09-07 23:44:26',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    800.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    52,
    1,
    1,
    3480.00,
    '2025-09-07',
    '23:44:54',
    '',
    52,
    'contado',
    'activo',
    1,
    NULL,
    4,
    20.00,
    'descuento_total',
    3500.00,
    0.00,
    'ticket',
    0.00,
    316.36,
    316.36,
    'Tres Mil Cuatrocientos Ochenta guaraníes',
    NULL,
    '2025-09-07 23:44:54',
    '2025-09-07 23:44:54',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    980.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    53,
    1,
    1,
    3480.00,
    '2025-09-07',
    '23:45:47',
    '',
    53,
    'contado',
    'activo',
    1,
    NULL,
    4,
    20.00,
    'descuento_producto',
    3500.00,
    0.00,
    'ticket',
    0.00,
    316.36,
    316.36,
    'Tres Mil Cuatrocientos Ochenta guaraníes',
    NULL,
    '2025-09-07 23:45:47',
    '2025-09-07 23:45:47',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    980.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    54,
    1,
    1,
    3480.00,
    '2025-09-07',
    '23:55:53',
    '',
    54,
    'contado',
    'activo',
    1,
    NULL,
    4,
    20.00,
    'descuento_total',
    3500.00,
    0.00,
    'ticket',
    0.00,
    316.36,
    316.36,
    'Tres Mil Cuatrocientos Ochenta guaraníes',
    NULL,
    '2025-09-07 23:55:53',
    '2025-09-07 23:55:53',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    980.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    55,
    1,
    2,
    415.00,
    '2025-09-09',
    '21:18:51',
    '',
    55,
    'contado',
    'activo',
    1,
    NULL,
    4,
    10.00,
    'descuento_total',
    425.00,
    0.00,
    'ticket',
    0.00,
    37.73,
    37.73,
    'Cuatrocientos Quince guaraníes',
    NULL,
    '2025-09-08 21:18:51',
    '2025-09-08 21:18:51',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    63.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    56,
    1,
    2,
    415.00,
    '2025-09-09',
    '22:17:45',
    '',
    56,
    'contado',
    'activo',
    1,
    NULL,
    4,
    10.00,
    'descuento_total',
    425.00,
    0.00,
    'ticket',
    0.00,
    37.73,
    37.73,
    'Cuatrocientos Quince guaraníes',
    NULL,
    '2025-09-08 22:17:45',
    '2025-09-08 22:17:45',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    63.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    57,
    1,
    2,
    425.00,
    '2025-09-09',
    '22:24:45',
    '',
    57,
    'contado',
    'activo',
    1,
    NULL,
    4,
    0.00,
    'descuento_total',
    425.00,
    0.00,
    'ticket',
    0.00,
    38.64,
    38.64,
    'Cuatrocientos Veinticinco guaraníes',
    NULL,
    '2025-09-08 22:24:45',
    '2025-09-08 22:24:45',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    73.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    58,
    1,
    2,
    3500.00,
    '2025-09-08',
    '22:38:05',
    '',
    58,
    'contado',
    'activo',
    1,
    NULL,
    4,
    0.00,
    'sin_descuento',
    3500.00,
    0.00,
    'ticket',
    0.00,
    318.18,
    318.18,
    'Tres Mil Quinientos guaraníes',
    NULL,
    '2025-09-08 22:38:05',
    '2025-09-08 22:38:05',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    1000.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    59,
    1,
    2,
    425.00,
    '2025-09-09',
    '22:48:19',
    '',
    59,
    'contado',
    'activo',
    1,
    NULL,
    4,
    0.00,
    'sin_descuento',
    425.00,
    0.00,
    'ticket',
    0.00,
    38.64,
    38.64,
    'Cuatrocientos Veinticinco guaraníes',
    NULL,
    '2025-09-08 22:48:19',
    '2025-09-08 22:48:19',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    73.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    60,
    1,
    2,
    425.00,
    '2025-09-09',
    '22:48:47',
    '',
    60,
    'contado',
    'activo',
    1,
    NULL,
    4,
    0.00,
    'sin_descuento',
    425.00,
    0.00,
    'ticket',
    0.00,
    38.64,
    38.64,
    'Cuatrocientos Veinticinco guaraníes',
    NULL,
    '2025-09-08 22:48:47',
    '2025-09-08 22:48:47',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    73.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    61,
    1,
    2,
    415.00,
    '2025-09-09',
    '22:50:18',
    '',
    61,
    'contado',
    'activo',
    1,
    NULL,
    4,
    10.00,
    'descuento_total',
    425.00,
    0.00,
    'ticket',
    0.00,
    37.73,
    37.73,
    'Cuatrocientos Quince guaraníes',
    NULL,
    '2025-09-08 22:50:18',
    '2025-09-08 22:50:18',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    63.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    62,
    2,
    2,
    3500.00,
    '2025-09-10',
    '19:44:59',
    '',
    62,
    'contado',
    'activo',
    1,
    NULL,
    4,
    0.00,
    'sin_descuento',
    3500.00,
    0.00,
    'ticket',
    0.00,
    318.18,
    318.18,
    'Tres Mil Quinientos guaraníes',
    NULL,
    '2025-09-10 19:44:59',
    '2025-09-10 19:44:59',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    1000.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    63,
    1,
    2,
    6000.00,
    '2025-09-13',
    '10:34:09',
    '',
    63,
    'contado',
    'activo',
    1,
    NULL,
    4,
    1000.00,
    'descuento_producto',
    7000.00,
    0.00,
    'ticket',
    0.00,
    545.45,
    545.45,
    'Seis Mil guaraníes',
    NULL,
    '2025-09-13 10:34:09',
    '2025-09-13 10:34:09',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    1000.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    64,
    1,
    2,
    2500.00,
    '2025-09-13',
    '10:51:11',
    '',
    64,
    'contado',
    'activo',
    1,
    NULL,
    4,
    1000.00,
    'descuento_producto',
    3500.00,
    0.00,
    'ticket',
    0.00,
    227.27,
    227.27,
    'Dos Mil Quinientos guaraníes',
    NULL,
    '2025-09-13 10:51:11',
    '2025-09-13 10:51:11',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    0.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    65,
    1,
    2,
    4250.00,
    '2025-09-15',
    '00:00:00',
    '',
    65,
    'credito',
    'activo',
    NULL,
    NULL,
    4,
    0.00,
    'sin_descuento',
    4250.00,
    0.00,
    'ticket',
    0.00,
    386.36,
    386.36,
    'Cuatro Mil Doscientos Cincuenta guaraníes',
    NULL,
    '2025-09-15 00:00:00',
    '2025-09-15 00:00:00',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    0.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    66,
    1,
    8,
    4500.00,
    '2025-09-16',
    '18:38:45',
    '',
    66,
    'contado',
    'activo',
    1,
    NULL,
    4,
    0.00,
    'sin_descuento',
    4500.00,
    0.00,
    'ticket',
    0.00,
    409.09,
    409.09,
    'Cuatro Mil Quinientos guaraníes',
    NULL,
    '2025-09-16 18:38:45',
    '2025-09-16 18:38:45',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    1076.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    67,
    1,
    1,
    3500.00,
    '2025-09-18',
    '00:00:00',
    '',
    67,
    'credito',
    'activo',
    NULL,
    NULL,
    4,
    0.00,
    'sin_descuento',
    3500.00,
    0.00,
    'ticket',
    0.00,
    318.18,
    318.18,
    'Tres Mil Quinientos guaraníes',
    NULL,
    '2025-09-18 00:00:00',
    '2025-09-18 00:00:00',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    0.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    68,
    1,
    2,
    4500.00,
    '2025-09-21',
    '17:43:30',
    '',
    68,
    'credito',
    'activo',
    NULL,
    NULL,
    4,
    0.00,
    'sin_descuento',
    4500.00,
    0.00,
    'ticket',
    0.00,
    409.09,
    409.09,
    'Cuatro Mil Quinientos guaraníes',
    NULL,
    '2025-09-21 17:43:30',
    '2025-09-21 17:43:30',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    0.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    69,
    1,
    2,
    4500.00,
    '2025-09-21',
    '17:43:33',
    '',
    69,
    'credito',
    'activo',
    NULL,
    NULL,
    4,
    0.00,
    'sin_descuento',
    4500.00,
    0.00,
    'ticket',
    0.00,
    409.09,
    409.09,
    'Cuatro Mil Quinientos guaraníes',
    NULL,
    '2025-09-21 17:43:33',
    '2025-09-21 17:43:33',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    0.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    70,
    2,
    2,
    3500.00,
    '2025-09-21',
    '17:43:35',
    '',
    70,
    'credito',
    'activo',
    NULL,
    NULL,
    4,
    0.00,
    'sin_descuento',
    3500.00,
    0.00,
    'ticket',
    0.00,
    318.18,
    318.18,
    'Tres Mil Quinientos guaraníes',
    NULL,
    '2025-09-21 17:43:35',
    '2025-09-21 17:43:35',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    0.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    71,
    1,
    8,
    4500.00,
    '2025-09-23',
    '08:56:12',
    '',
    71,
    'contado',
    'activo',
    1,
    NULL,
    4,
    0.00,
    'sin_descuento',
    4500.00,
    0.00,
    'ticket',
    0.00,
    409.09,
    409.09,
    'Cuatro Mil Quinientos guaraníes',
    NULL,
    '2025-09-23 08:56:12',
    '2025-09-23 08:56:12',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    1000.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    72,
    1,
    1,
    15000.00,
    '2025-09-24',
    '18:31:00',
    '',
    72,
    'contado',
    'activo',
    1,
    NULL,
    4,
    0.00,
    'sin_descuento',
    15000.00,
    0.00,
    'ticket',
    0.00,
    1363.64,
    1363.64,
    'Quince Mil guaraníes',
    NULL,
    '2025-09-24 18:31:00',
    '2025-09-24 18:31:00',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    5000.00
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
    `total_descuento`,
    `tipo_descuento`,
    `total_original`,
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
    `iddetalle_cheque_venta`,
    `total_ganancia`
  )
VALUES
  (
    73,
    1,
    9,
    3000.00,
    '2025-09-24',
    '18:34:30',
    '',
    73,
    'credito',
    'activo',
    NULL,
    NULL,
    4,
    0.00,
    'sin_descuento',
    3000.00,
    0.00,
    'ticket',
    0.00,
    272.73,
    272.73,
    'Tres Mil guaraníes',
    NULL,
    '2025-09-24 18:34:30',
    '2025-09-24 18:34:30',
    NULL,
    3,
    'REPUESTOS S.A',
    '55555-5',
    '2132123',
    '2025-09-05',
    '2025-09-18',
    NULL,
    0.00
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
    '2025-09-18',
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
    '2025-09-21',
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
    '2025-09-21',
    'activa',
    1,
    'test',
    '2025-09-02 11:32:04',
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
    4,
    2,
    8,
    1.00,
    '2025-09-11',
    15,
    '2025-09-15',
    'activa',
    1,
    'test',
    '2025-09-10 21:45:29',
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
    5,
    2,
    5,
    1.00,
    '2025-09-11',
    20,
    '2025-09-21',
    'activa',
    2,
    '',
    '2025-09-10 21:49:22',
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
    6,
    9,
    14,
    1.00,
    '2025-09-24',
    24,
    '2025-09-24',
    'activa',
    1,
    'test',
    '2025-09-24 18:34:22',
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
# TRIGGER DUMP FOR: actualizar_ganancia_insert
# ------------------------------------------------------------

DROP TRIGGER IF EXISTS actualizar_ganancia_insert;
DELIMITER ;;
CREATE TRIGGER actualizar_ganancia_insert
AFTER INSERT ON detalle_venta
FOR EACH ROW
BEGIN
  UPDATE ventas
  SET total_ganancia = (SELECT IFNULL(SUM(ganancia), 0) FROM detalle_venta WHERE idventa = NEW.idventa)
  WHERE idventa = NEW.idventa;
END;;
DELIMITER ;

# ------------------------------------------------------------
# TRIGGER DUMP FOR: actualizar_ganancia_update
# ------------------------------------------------------------

DROP TRIGGER IF EXISTS actualizar_ganancia_update;
DELIMITER ;;
CREATE TRIGGER actualizar_ganancia_update
AFTER UPDATE ON detalle_venta
FOR EACH ROW
BEGIN
  UPDATE ventas
  SET total_ganancia = (SELECT IFNULL(SUM(ganancia), 0) FROM detalle_venta WHERE idventa = NEW.idventa)
  WHERE idventa = NEW.idventa;
END;;
DELIMITER ;

# ------------------------------------------------------------
# TRIGGER DUMP FOR: actualizar_ganancia_delete
# ------------------------------------------------------------

DROP TRIGGER IF EXISTS actualizar_ganancia_delete;
DELIMITER ;;
CREATE TRIGGER actualizar_ganancia_delete
AFTER DELETE ON detalle_venta
FOR EACH ROW
BEGIN
  UPDATE ventas
  SET total_ganancia = (SELECT IFNULL(SUM(ganancia), 0) FROM detalle_venta WHERE idventa = OLD.idventa)
  WHERE idventa = OLD.idventa;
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
