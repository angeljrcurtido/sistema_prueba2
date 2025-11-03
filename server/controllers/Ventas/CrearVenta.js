// controllers/Ventas/CrearVenta.js
import Venta from '../../models/Venta/Ventas.js';
import DetalleVenta from '../../models/Venta/DetalleVenta.js';
import DetalleCompra from '../../models/Compra/DetalleCompra.js';
import MovimientoCaja from '../../models/MovimientoCaja.js';
import Producto from '../../models/Producto/Producto.js';
import Facturador from '../../models/facturadorModel.js';
import DeudaVenta from '../../models/Venta/DeudaVenta.js';
import Ingreso from '../../models/Movimiento/Ingreso.js';
import Cliente from '../../models/Cliente.js';
import DatosTransferenciaVenta from '../../models/DatosBancarios/DatosTransferenciaVenta.js';
import DetalleChequeVenta from '../../models/Venta/DetalleChequeVenta.js';
import DetalleTarjetaVenta from '../../models/Venta/DetalleTarjetaVenta.js';
import { generarFacturaEmbebida } from '../../report/reportFactura.js';
import { restarStockDirecto } from './helpers/restarStockDirecto.js';
import { ToWords } from 'to-words';

const incrementarNroFactura = (nroActual) => {
  const partes = nroActual.split('-');
  const numero = parseInt(partes[2], 10) + 1;
  return `${partes[0]}-${partes[1]}-${numero.toString().padStart(7, '0')}`;
};

const talonarioAgotado = (actual, final) => {
  const numActual = parseInt(actual.split('-')[2]);
  const numFinal = parseInt(final.split('-')[2]);
  return numActual > numFinal;
};

export const createVenta = (req, res) => {
  const { venta, detalles, sistema_venta_por_lote, tipoDescuento } = req.body;

  // ✅ Aplicar descuento total si corresponde
  let ventaConDescuento = { ...venta };
  let detallesConDescuento = [...detalles];

  if (tipoDescuento === 'descuento_total' && venta.total_descuento) {
    const totalOriginal = parseFloat(venta.total);
    const descuento = parseFloat(venta.total_descuento);
    const totalConDescuento = totalOriginal - descuento;

    // Validar que el total no sea negativo
    if (totalConDescuento < 0) {
      return res.status(400).json({
        error: `⚠️ El descuento (${descuento}) no puede ser mayor al total (${totalOriginal})`
      });
    }

    ventaConDescuento.total = totalConDescuento;

    // ✅ NUEVO: Distribuir el descuento proporcionalmente entre productos
    detallesConDescuento = detalles.map(item => {
      const cantidad = parseFloat(item.cantidad);
      const precioVenta = parseFloat(item.precio_venta);
      const subtotalOriginal = precioVenta * cantidad;

      // Calcular proporción de este producto respecto al total
      const proporcion = subtotalOriginal / totalOriginal;
      const descuentoProporcional = descuento * proporcion;

      return {
        ...item,
        descuento_calculado: descuentoProporcional,
        subtotal_con_descuento: subtotalOriginal - descuentoProporcional
      };
    });

    console.log(`📊 Descuento total distribuido proporcionalmente: ${totalOriginal} - ${descuento} = ${totalConDescuento}`);

  } else if (tipoDescuento === 'descuento_producto' && venta.total_descuento) {
    const totalOriginal = parseFloat(venta.total);
    const descuento = parseFloat(venta.total_descuento);
    const totalConDescuento = totalOriginal - descuento;

    // Validar que el total no sea negativo
    if (totalConDescuento < 0) {
      return res.status(400).json({
        error: `⚠️ El descuento (${descuento}) no puede ser mayor al total (${totalOriginal})`
      });
    }

    ventaConDescuento.total = totalConDescuento;

    // ✅ Para descuento_producto, usar los descuentos que ya vienen en el payload
    detallesConDescuento = detalles.map(item => ({
      ...item,
      descuento_calculado: parseFloat(item.descuento || 0)
    }));

    console.log(`📊 Descuento por producto aplicado: ${totalOriginal} - ${descuento} = ${totalConDescuento}`);
  }

  MovimientoCaja.getMovimientoAbierto((errMov, movimientoResult) => {
    if (errMov) return res.status(500).json({ error: '❌ Error al buscar movimiento de caja' });
    if (!movimientoResult.length) return res.status(400).json({ error: '⚠️ No hay movimiento abierto' });

    const idmovimiento = movimientoResult[0].idmovimiento;

    Venta.getLastTicket((errTicket, ultimoTicketResult) => {
      if (errTicket) return res.status(500).json({ error: '❌ Error al obtener último ticket' });

      const nuevoTicket = (ultimoTicketResult || 0) + 1;

      Facturador.findActivo((errFactAlt, factAltResult) => {
        if (errFactAlt || !factAltResult.length) {
          return res.status(400).json({ error: '⚠️ No hay facturador activo disponible' });
        }

        const facturador = factAltResult[0];
        const nroDisponible = facturador.nro_factura_disponible || facturador.nro_factura_inicial_habilitada;

        Cliente.findById(ventaConDescuento.idcliente, (errCliente, results) => {
          if (errCliente || !results || !results.length) {
            return res.status(400).json({ error: '⚠️ No se encontró el cliente' });
          }

          const clienteData = results[0];
          ventaConDescuento.nombre_cliente = `${clienteData.nombre} ${clienteData.apellido}`;
          ventaConDescuento.documento_cliente = clienteData.numDocumento;

          console.log("Cliente encontrado:", clienteData);
          if (ventaConDescuento.tipo_comprobante === 'F') {
            if (talonarioAgotado(nroDisponible, facturador.nro_factura_final_habilitada)) {
              return res.status(400).json({ error: '⚠️ Se ha alcanzado el límite del talonario.' });
            }

            const nroFacturaGenerado = nroDisponible;
            const siguienteNro = incrementarNroFactura(nroFacturaGenerado);
            const nuevasUtilizadas = (facturador.facturas_utilizadas || 0) + 1;

            Facturador.actualizarNumeroFactura(facturador.idfacturador, siguienteNro, nuevasUtilizadas, (errUpdate) => {
              if (errUpdate) return res.status(500).json({ error: '❌ Error al actualizar número de factura' });
              continuarProceso(facturador, nroFacturaGenerado, nuevoTicket);
            });
          } else {
            continuarProceso(facturador, null, nuevoTicket);
          }

          async function continuarProceso(facturador, nroFactura, nroTicket) {
            const toWords = new ToWords({
              localeCode: 'es-ES',
              converterOptions: {
                currency: true,
                ignoreDecimal: false,
                ignoreZeroCurrency: false,
                doNotAddOnly: false,
                currencyOptions: {
                  name: 'guaraní',
                  plural: 'guaraníes',
                  symbol: '₲',
                  fractionalUnit: {
                    name: 'céntimo',
                    plural: 'céntimos',
                    symbol: '',
                  },
                },
              },
            });

            const idusuario = req.user?.idusuario;
            if (!idusuario) return res.status(401).json({ error: 'Usuario no autenticado' });

            const ventaConDatos = {
              ...ventaConDescuento, // ✅ Usar la venta con descuento aplicado
              idmovimiento,
              idusuarios: idusuario,
              nro_factura: ventaConDescuento.tipo_comprobante === 'F' ? nroFactura : '',
              nro_ticket: nroTicket,
              tipo_comprobante: ventaConDescuento.tipo_comprobante === 'F' ? 'Factura' : 'Ticket',
              idfacturador: facturador.idfacturador,
              idformapago: ventaConDescuento.idformapago || null,
              nombre_fantasia_facturador: facturador.nombre_fantasia,
              ruc_facturador: facturador.ruc,
              timbrado_nro_facturador: facturador.timbrado_nro,
              fecha_inicio_vigente_facturador: facturador.fecha_inicio_vigente,
              fecha_fin_vigente_facturador: facturador.fecha_fin_vigente,
              totalletras: toWords.convert(ventaConDescuento.total || 0), // ✅ Usar total con descuento
              estado: 'activo',
              // ✅ Agregar campos de descuento para guardar en BD
              tipo_descuento: tipoDescuento || 'sin_descuento',
              total_descuento: ventaConDescuento.total_descuento || 0,
              total_original: venta.total, // Guardar el total original
            };

            try {
              if (sistema_venta_por_lote) {
                for (const item of detallesConDescuento) {
                  const isOk = await new Promise((resolve, reject) => {
                    DetalleCompra.verificarStockSuficiente(item.iddetalle, item.cantidad, (err, result) => {
                      if (err) return reject(err);
                      resolve(result);
                    });
                  });

                  if (!isOk) {
                    return res.status(400).json({ error: `❌ Stock insuficiente para el lote ${item.iddetalle}` });
                  }
                }
              }

              Venta.create(ventaConDatos, async (errVenta, ventaResult) => {
                if (errVenta) return res.status(500).json({ error: '❌ Error al crear venta' });

                const idventa = ventaResult.insertId;

                if (ventaConDescuento.idformapago === 2 && ventaConDescuento.datos_bancarios) {
                  const datosTransferencia = {
                    idventa,
                    banco_origen: ventaConDescuento.datos_bancarios.banco_origen,
                    numero_cuenta: ventaConDescuento.datos_bancarios.numero_cuenta,
                    tipo_cuenta: ventaConDescuento.datos_bancarios.tipo_cuenta,
                    titular_cuenta: ventaConDescuento.datos_bancarios.titular_cuenta,
                    observacion: ventaConDescuento.datos_bancarios.observacion || '',
                  };

                  const iddato_transferencia_venta = await new Promise((resolve, reject) => {
                    DatosTransferenciaVenta.create(datosTransferencia, (err, result) => {
                      if (err) return reject(err);
                      resolve(result.insertId);
                    });
                  });

                  await new Promise((resolve, reject) => {
                    Venta.updateDatoTransferencia(idventa, iddato_transferencia_venta, (err) => {
                      if (err) return reject(err);
                      resolve();
                    });
                  });
                }

                if (ventaConDescuento.idformapago === 3 && ventaConDescuento.detalle_cheque) {
                  console.log('📌 detalle_cheque recibido:', ventaConDescuento.detalle_cheque);
                  const detalle_cheque_venta = {
                    idventa,
                    banco: ventaConDescuento.detalle_cheque.banco,
                    nro_cheque: ventaConDescuento.detalle_cheque.nro_cheque,
                    monto: ventaConDescuento.detalle_cheque.monto,
                    fecha_emision: ventaConDescuento.detalle_cheque.fecha_emision,
                    fecha_vencimiento: ventaConDescuento.detalle_cheque.fecha_vencimiento || '',
                    titular: ventaConDescuento.detalle_cheque.titular
                  };

                  const iddetalle_cheque_venta = await new Promise((resolve, reject) => {
                    DetalleChequeVenta.create(detalle_cheque_venta, (err, result) => {
                      if (err) return reject(err);
                      resolve(result.insertId);
                    });
                  });

                  await new Promise((resolve, reject) => {
                    Venta.updateDetalleCheque(idventa, iddetalle_cheque_venta, (err) => {
                      if (err) return reject(err);
                      resolve();
                    });
                  });
                }

                if (ventaConDescuento.idformapago === 4 && ventaConDescuento.detalle_tarjeta) {
                  const datosTarjeta = {
                    idventa,
                    tipo_tarjeta: ventaConDescuento.detalle_tarjeta.tipo_tarjeta,
                    entidad: ventaConDescuento.detalle_tarjeta.entidad || '',
                    monto: ventaConDescuento.detalle_tarjeta.monto,
                  };

                  const iddetalle_tarjeta_venta = await new Promise((resolve, reject) => {
                    DetalleTarjetaVenta.create(datosTarjeta, (err, result) => {
                      if (err) return reject(err);
                      resolve(result.insertId);
                    });
                  });

                  await new Promise((resolve, reject) => {
                    Venta.updateDetalleCheque(idventa, iddetalle_tarjeta_venta, (err) => {
                      if (err) return reject(err);
                      resolve();
                    });
                  });
                }

                try {
                  for (const item of detallesConDescuento) {
                    const cantidad = parseFloat(item.cantidad);

                    // ✅ Calcular subtotal según tipo de producto
                    let subtotalItem = 0;
                    if (item.unidad_medida === 'CAJA') {
                      const cajasVender = parseFloat(item.cant_cajas_vender || 0);
                      const unidadesSueltas = parseFloat(item.cant_unidades_sueltas || 0);
                      const precioVentaCaja = parseFloat(item.precio_venta_caja || 0);
                      const precioVentaUnitario = parseFloat(item.precio_venta || 0);

                      subtotalItem = (cajasVender * precioVentaCaja) + (unidadesSueltas * precioVentaUnitario);
                    } else {
                      subtotalItem = parseFloat(item.precio_venta || 0) * cantidad;
                    }

                    if (sistema_venta_por_lote && item.iddetalle) {
                      const detalle = {
                        idventa,
                        idproducto: item.idproducto,
                        nombre_producto: item.nombre_producto,
                        cantidad,
                        precio_venta: item.precio_venta,
                        precio_compra: item.precio_compra || 0,
                        descuento: item.descuento_calculado || 0,
                        ganancia: ventaConDescuento.tipo.toLowerCase() === 'credito'
                          ? 0
                          : subtotalItem - (parseFloat(item.precio_compra || 0) * cantidad) - (item.descuento_calculado || 0),
                        sub_total: tipoDescuento === 'descuento_total'
                          ? item.subtotal_con_descuento
                          : subtotalItem - parseFloat(item.descuento_calculado || 0),
                        iddetalle_compra: item.iddetalle,
                        // ✅ NUEVOS CAMPOS para productos CAJA
                        unidad_medida: item.unidad_medida,
                        precio_venta_caja: item.precio_venta_caja || null,
                        cant_p_caja: item.cant_p_caja || null,
                        cant_cajas_vender: item.cant_cajas_vender || null,
                        cant_unidades_sueltas: item.cant_unidades_sueltas || null,
                      };

                      await new Promise((resolve) => {
                        DetalleVenta.create(detalle, () => resolve());
                      });

                      await new Promise((resolve) => {
                        DetalleCompra.restarStockLote(item.iddetalle, item.cantidad, () => resolve());
                      });

                      await new Promise((resolve) => {
                        Producto.restarStock(item.idproducto, item.cantidad, () => resolve());
                      });

                    } else if (!sistema_venta_por_lote) {
                      const resultado = await restarStockDirecto(item.idproducto, cantidad);
                      const totalDescontado = resultado.reduce((acc, r) => acc + r.descontado, 0);

                      if (totalDescontado < cantidad) {
                        return res.status(400).json({ error: `Stock insuficiente para ${item.nombre_producto}` });
                      }

                      for (const afectado of resultado) {
                        const proporcionLote = afectado.descontado / cantidad;
                        let descuentoProporcional = 0;
                        let subtotalConDescuento = 0;

                        // ✅ Calcular subtotal proporcional para productos CAJA
                        let subtotalLote = 0;
                        if (item.unidad_medida === 'CAJA') {
                          const cajasVender = parseFloat(item.cant_cajas_vender || 0);
                          const unidadesSueltas = parseFloat(item.cant_unidades_sueltas || 0);
                          const precioVentaCaja = parseFloat(item.precio_venta_caja || 0);
                          const precioVentaUnitario = parseFloat(item.precio_venta || 0);

                          const subtotalTotal = (cajasVender * precioVentaCaja) + (unidadesSueltas * precioVentaUnitario);
                          subtotalLote = subtotalTotal * proporcionLote;
                        } else {
                          subtotalLote = parseFloat(item.precio_venta || 0) * afectado.descontado;
                        }

                        if (tipoDescuento === 'descuento_total') {
                          descuentoProporcional = (item.descuento_calculado || 0) * proporcionLote;
                          subtotalConDescuento = subtotalLote - descuentoProporcional;
                        } else if (tipoDescuento === 'descuento_producto') {
                          descuentoProporcional = parseFloat(item.descuento || 0) * proporcionLote;
                          subtotalConDescuento = subtotalLote - descuentoProporcional;
                        } else {
                          subtotalConDescuento = subtotalLote;
                        }

                        const detalle = {
                          idventa,
                          idproducto: item.idproducto,
                          nombre_producto: item.nombre_producto,
                          cantidad: afectado.descontado,
                          precio_venta: item.precio_venta,
                          precio_compra: item.precio_compra || 0,
                          descuento: descuentoProporcional,
                          ganancia: ventaConDescuento.tipo.toLowerCase() === 'credito'
                            ? 0
                            : subtotalLote - (parseFloat(item.precio_compra || 0) * afectado.descontado) - descuentoProporcional,
                          sub_total: subtotalConDescuento,
                          iddetalle_compra: afectado.iddetalle,
                          // ✅ NUEVOS CAMPOS para productos CAJA
                          unidad_medida: item.unidad_medida,
                          precio_venta_caja: item.precio_venta_caja || null,
                          cant_p_caja: item.cant_p_caja || null,
                          // Proporcional al lote
                          cant_cajas_vender: item.cant_cajas_vender ? (item.cant_cajas_vender * proporcionLote) : null,
                          cant_unidades_sueltas: item.cant_unidades_sueltas ? (item.cant_unidades_sueltas * proporcionLote) : null,
                        };

                        await new Promise((resolve, reject) => {
                          DetalleVenta.create(detalle, (err) => {
                            if (err) return reject(err);
                            resolve();
                          });
                        });
                      }
                    }
                  }

                  // Luego de procesar todos los detalles:
                  if (ventaConDescuento.tipo.toLowerCase() === 'credito') {
                    DetalleVenta.findByVentaId(idventa, (errDetalles, detallesVenta) => {
                      if (errDetalles) return console.error('❌ Error al obtener detalles para deuda:', errDetalles);

                      const costoEmpresa = detallesVenta.reduce((acc, det) => {
                        return acc + parseFloat(det.precio_compra || 0) * parseFloat(det.cantidad || 0);
                      }, 0);

                      const nuevaDeuda = {
                        idventa,
                        idcliente: ventaConDescuento.idcliente,
                        total_deuda: ventaConDescuento.total, // ✅ Usar total con descuento
                        total_pagado: 0,
                        saldo: ventaConDescuento.total, // ✅ Usar total con descuento
                        estado: 'pendiente',
                        fecha_deuda: ventaConDescuento.fecha,
                        fecha_pago: null,
                        costo_empresa: costoEmpresa,
                        ganancia_credito: 0,
                      };

                      DeudaVenta.create(nuevaDeuda, (errDeuda) => {
                        if (errDeuda) return console.error('❌ Error al crear deuda_venta:', errDeuda);
                        console.log('✅ Deuda de venta registrada correctamente');
                      });
                    });
                  }

                  const OBS_MAX = 255;

                  const resumenProductos = detallesConDescuento
                    .map(item => `${parseFloat(item.cantidad)}x ${item.nombre_producto}`)
                    .join(', ');

                  // ✅ Incluir información del descuento en la observación
                  let observacionBase = `Venta contado ID ${idventa}: ${resumenProductos}`;
                  if (tipoDescuento === 'descuento_total' && venta.total_descuento) {
                    observacionBase += ` (Desc. Total: ${venta.total_descuento})`;
                  } else if (tipoDescuento === 'descuento_producto' && venta.total_descuento) {
                    observacionBase += ` (Desc. Productos: ${venta.total_descuento})`;
                  }

                  const observacionFinal = observacionBase.slice(0, OBS_MAX);

                  if (ventaConDescuento.tipo.toLowerCase() === 'contado') {
                    const ingresoVentaContado = {
                      idventa: idventa,
                      fecha: ventaConDescuento.fecha,
                      hora: ventaConDescuento.hora || null,
                      monto: ventaConDescuento.total, // ✅ Usar total con descuento
                      concepto: `Ingreso por venta contado ID ${idventa}`,
                      idtipo_ingreso: 1,
                      idformapago: ventaConDescuento.idformapago,
                      observacion: observacionFinal,
                      idmovimiento: idmovimiento,
                      creado_por: idusuario || 'sistema',
                    };

                    Ingreso.create(ingresoVentaContado, (errIngreso) => {
                      console.log(ingresoVentaContado)
                      if (errIngreso) console.error('❌ Error al registrar ingreso de contado:', errIngreso);
                      else console.log('✅ Ingreso por venta contado registrado.');
                    });
                  }

                  // Obtener totales IVA y generar factura PDF
                  DetalleVenta.findByVentaId(idventa, (errDetallesVenta, detallesDesdeDB) => {
                    if (errDetallesVenta) {
                      console.error('❌ Error al obtener detalles con IVA:', errDetallesVenta);
                      return res.status(500).json({ error: '❌ Error al obtener detalles de venta' });
                    }

                    Venta.getTotalesIVA(idventa, async (errTotales, totalesIVA) => {
                      if (errTotales) {
                        console.error('❌ Error al obtener IVA:', errTotales);
                        return res.status(500).json({ error: '❌ Error al obtener totales de IVA' });
                      }

                      const formatDate = (date) => {
                        if (!date) return '';
                        const d = new Date(date);
                        const day = String(d.getDate()).padStart(2, '0');
                        const month = String(d.getMonth() + 1).padStart(2, '0');
                        const year = d.getFullYear();
                        return `${day}-${month}-${year}`;
                      };

                      const datosFactura = {
                        nombre_fantasia: facturador.nombre_fantasia,
                        ruc: facturador.ruc,
                        timbrado_nro: facturador.timbrado_nro,
                        fecha_inicio_vigente: formatDate(facturador.fecha_inicio_vigente),
                        fecha_fin_vigente: formatDate(facturador.fecha_fin_vigente),
                        nro_factura: ventaConDatos.nro_factura,
                        nro_ticket: ventaConDatos.nro_ticket,
                        fecha: ventaConDescuento.fecha,
                        cliente: ventaConDescuento.nombre_cliente,
                        nro_documento: ventaConDescuento.documento_cliente,
                        total: ventaConDescuento.total, // ✅ Usar total con descuento
                        totalletras: ventaConDatos.totalletras,
                        subtotal_exento: ventaConDescuento.subtotal_exento || 0,
                        subtotal_iva5: totalesIVA.iva5 || 0,
                        subtotal_iva10: totalesIVA.iva10 || 0,
                        total_iva: totalesIVA.totaliva || 0,
                        logo_base64: ventaConDescuento.logo_base64 || '',
                        // ✅ Agregar datos del descuento para la factura
                        total_descuento: venta.total_descuento || 0,
                        tipo_descuento: tipoDescuento || null,
                        total_original: venta.total,
                        detalles: detallesDesdeDB.map((item) => ({
                          nombre_producto: item.nombre_producto,
                          cantidad: item.cantidad,
                          precio_venta: item.precio_venta,
                          sub_total: item.sub_total,
                          iva5: item.iva5 || 0,
                          iva10: item.iva10 || 0,
                        })),
                      };

                      const facturaPDFBase64 = await generarFacturaEmbebida(datosFactura);

                      return res.status(201).json({
                        message: '✅ Venta registrada correctamente',
                        idventa,
                        nro_factura: ventaConDatos.nro_factura,
                        nro_ticket: ventaConDatos.nro_ticket,
                        total_original: venta.total,
                        total_descuento: venta.total_descuento || 0,
                        total_final: ventaConDescuento.total,
                        tipo_descuento: tipoDescuento,
                        facturaPDFBase64,
                      });
                    });
                  });
                } catch (error) {
                  console.error('❌ Error procesando detalles:', error);
                  return res.status(500).json({ error: '❌ Error procesando detalles de venta' });
                }
              });

            } catch (error) {
              console.error('❌ Error al validar stock:', error);
              return res.status(500).json({ error: '❌ Error al validar stock por lote' });
            }
          }
        });
      });
    });
  });
};