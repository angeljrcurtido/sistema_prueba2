import { useEffect, useState, type FC } from 'react';
import ModalAdvert from '../../../components/ModalAdvert';
import { NumericFormat } from 'react-number-format';

interface Props {
  detalles: any[];
  setDetalles: (data: any[]) => void;
  setCantidadProducto?: (cantidad: number) => void;
  tipoDescuento: 'sin_descuento' | 'descuento_producto' | 'descuento_total';
}

const DetallesProductos: FC<Props> = ({ detalles, setDetalles, tipoDescuento }) => {
  const [advertMessage, setAdvertMessage] = useState<string>('');
  const [advertOpen, setAdvertOpen] = useState<boolean>(false);
  
  const updateDetalle = (index: number, field: string, value: string | number) => {
    const updated = [...detalles];
    updated[index][field] = value;

    // ✅ Para productos CAJA: calcular total de unidades automáticamente
    if (updated[index].unidad_medida === 'CAJA') {
      const cajasVender = parseFloat(updated[index].cant_cajas_vender || '0');
      const unidadesSueltas = parseFloat(updated[index].cant_unidades_sueltas || '0');
      const cantPorCaja = parseFloat(updated[index].cant_p_caja || '0');

      // Calcular cantidad total de unidades
      const totalUnidades = (cajasVender * cantPorCaja) + unidadesSueltas;
      updated[index].cantidad = totalUnidades;
    }

    setDetalles(updated);
  };

  const removeDetalle = (index: number) => {
    setDetalles(detalles.filter((_, i) => i !== index));
  };

  useEffect(() => {
    if (tipoDescuento !== 'descuento_producto') {
      const detallesActualizados = detalles.map(detalle => ({
        ...detalle,
        descuento: 0
      }));
      setDetalles(detallesActualizados);
    }
  }, [tipoDescuento]);

  if (!detalles.length) return null;

  const showAdvert = (message: string) => {
    setAdvertMessage(message);
    setAdvertOpen(true);
  };

  const hayProductosCaja = detalles.some(p => p.unidad_medida === 'CAJA');

  const styleTh = "px-4 py-2 border text-center";
  
  // ✅ Función para calcular el subtotal
  const calcularSubtotal = (d: any) => {
    if (d.unidad_medida === 'CAJA') {
      const cajasVender = parseFloat(d.cant_cajas_vender || '0');
      const unidadesSueltas = parseFloat(d.cant_unidades_sueltas || '0');
      const precioVentaCaja = parseFloat(d.precio_venta_caja || '0');
      const precioVentaUnitario = parseFloat(d.precio_venta || '0');
      const descuento = parseFloat(d.descuento || '0');

      const subtotal = (cajasVender * precioVentaCaja) + (unidadesSueltas * precioVentaUnitario) - descuento;
      return subtotal;
    } else {
      const cantidad = parseFloat(d.cantidad || '0');
      const precioVenta = parseFloat(d.precio_venta || '0');
      const descuento = parseFloat(d.descuento || '0');
      
      return (cantidad * precioVenta) - descuento;
    }
  };

  return (
    <div className="overflow-x-auto rounded-lg border  max-h-[170px]">
      <table className="min-w-full text-sm text-left">
        <thead className="bg-blue-100 text-blue-800">
          <tr>  
            <th className="px-4 py-2 border">Producto</th>
            {hayProductosCaja && <th className={styleTh}>Cajas a Vender</th>}
            {hayProductosCaja && <th className={styleTh}>Unid. Sueltas</th>}
            {hayProductosCaja && <th className={styleTh}>Unid. x Caja</th>}
            <th className={styleTh}>{hayProductosCaja ? 'Total Unidades' : 'Cantidad'}</th>
            <th className={styleTh}>Fec. Vencimiento</th>
            <th className={styleTh}>Tipo Unid.</th>
            <th className="border text-center">Precio Unitario</th>
            {hayProductosCaja && <th className="border text-center">Precio por Caja</th>}
            {tipoDescuento === "descuento_producto" && (<th className={styleTh}>Descuento</th>)}
            <th className={styleTh}>Subtotal</th>
            <th className={styleTh}>Acción</th>
          </tr>
        </thead>
        <tbody>
          {detalles.map((d, idx) => (
            <tr key={idx} className={d.unidad_medida === 'CAJA' ? 'bg-orange-50' : ''}>
              <td className="px-4 py-2 border">{d.nombre_producto}</td>
              
              {/* ✅ Para productos CAJA: Columna Cajas a Vender */}
              {hayProductosCaja && (
                <td className="px-4 py-2 border text-center">
                  {d.unidad_medida === 'CAJA' ? (
                    <>
                      <input
                        type="number"
                        min="0"
                        step="1"
                        value={d.cant_cajas_vender || 0}
                        onChange={(e) => updateDetalle(idx, "cant_cajas_vender", e.target.value)}
                        className="w-20 text-center border rounded focus:ring-2 focus:ring-orange-500"
                      />
                      <span className="text-xs text-gray-500 block mt-1">cajas</span>
                    </>
                  ) : (
                    <span className="text-gray-400">N/A</span>
                  )}
                </td>
              )}

              {/* ✅ Para productos CAJA: Columna Unidades Sueltas */}
              {hayProductosCaja && (
                <td className="px-4 py-2 border text-center">
                  {d.unidad_medida === 'CAJA' ? (
                    <>
                      <input
                        type="number"
                        min="0"
                        step="1"
                        max={d.cant_p_caja - 1}
                        value={d.cant_unidades_sueltas || 0}
                        onChange={(e) => updateDetalle(idx, "cant_unidades_sueltas", e.target.value)}
                        onBlur={(e) => {
                          const valor = parseInt(e.target.value) || 0;
                          const maxSueltas = parseInt(d.cant_p_caja) - 1;
                          
                          if (valor >= parseInt(d.cant_p_caja)) {
                            showAdvert(`Las unidades sueltas no pueden ser igual o mayor a ${d.cant_p_caja}. Si necesitas más, agrega otra caja completa.`);
                            updateDetalle(idx, "cant_unidades_sueltas", maxSueltas.toString());
                          }
                        }}
                        className="w-20 text-center border rounded focus:ring-2 focus:ring-blue-500"
                      />
                      <span className="text-xs text-gray-500 block mt-1">sueltas</span>
                    </>
                  ) : (
                    <span className="text-gray-400">N/A</span>
                  )}
                </td>
              )}

              {/* ✅ Para productos CAJA: Columna Unid. x Caja (solo info) */}
              {hayProductosCaja && (
                <td className="px-4 py-2 border text-center">
                  {d.unidad_medida === 'CAJA' ? (
                    <span className="font-medium text-blue-600">{d.cant_p_caja}</span>
                  ) : (
                    <span className="text-gray-400">N/A</span>
                  )}
                </td>
              )}

              {/* ✅ Columna Total Unidades (calculado para CAJA, editable para otros) */}
              <td className="px-4 py-2 border text-center">
                {d.unidad_medida === 'CAJA' ? (
                  <div className="bg-green-50 px-2 py-1 rounded">
                    <span className="font-bold text-green-700">{d.cantidad || 0}</span>
                    <span className="text-xs text-gray-500 block mt-1">Total calculado</span>
                  </div>
                ) : (
                  <input
                    type="number"
                    min={d.unidad_medida === "KG" || d.unidad_medida === "L" ? 0.1 : 1}
                    step={d.unidad_medida === "KG" || d.unidad_medida === "L" ? 0.1 : 1}
                    max={d.cantidadMaximo}
                    value={d.cantidad}
                    onChange={(e) => updateDetalle(idx, "cantidad", e.target.value)}
                    onBlur={(e) => {
                      const unidadEsDecimal = d.unidad_medida === "KG" || d.unidad_medida === "L";
                      let valor = unidadEsDecimal ? parseFloat(e.target.value) : parseInt(e.target.value);
                      const min = unidadEsDecimal ? 0.1 : 1;
                      const max = parseFloat(d.cantidadMaximo);

                      if (isNaN(valor)) {
                        showAdvert(`Debés ingresar una cantidad válida (mínimo ${min})`);
                        valor = min;
                      }
                      if (valor < min) {
                        showAdvert(`La cantidad mínima permitida es ${min}`);
                        valor = min;
                      }
                      if (valor > max) {
                        showAdvert(`La cantidad no puede superar el stock disponible (${max})`);
                        valor = max;
                      }
                      updateDetalle(idx, "cantidad", valor);
                    }}
                    className="w-20 text-center border rounded"
                  />
                )}
              </td>

              {/* Columna Fecha Vencimiento */}
              <td className="px-4 py-2 border text-center">
                <input
                  type="date"
                  value={d.fecha_vencimiento ? new Date(d.fecha_vencimiento).toISOString().split('T')[0] : ''}
                  onChange={e => updateDetalle(idx, 'fecha_vencimiento', e.target.value)}
                  className="w-full text-center border rounded text-xs"
                />
              </td>

              {/* Columna Tipo Unidad */}
              <td className="px-4 py-2 border text-center">
                <span className={`px-2 py-1 rounded text-xs font-medium ${
                  d.unidad_medida === 'CAJA' ? 'bg-orange-100 text-orange-700' : 'bg-gray-100 text-gray-700'
                }`}>
                  {d.unidad_medida === 'KG' ? 'Kg' : d.unidad_medida === 'L' ? 'L' : d.unidad_medida}
                </span>
              </td>

              {/* Columna Precio Unitario */}
              <td className="border text-center">
                <NumericFormat
                  value={d.precio_venta}
                  thousandSeparator="."
                  decimalSeparator=","
                  disabled={true}
                  decimalScale={0}
                  fixedDecimalScale={false}
                  allowNegative={false}
                  className="w-24 text-center border rounded bg-gray-50 text-xs"
                  prefix="₲ "
                />
              </td>

              {/* ✅ Columna Precio por Caja (solo para CAJA) */}
              {hayProductosCaja && (
                <td className="border text-center">
                  {d.unidad_medida === 'CAJA' ? (
                    <NumericFormat
                      value={d.precio_venta_caja}
                      thousandSeparator="."
                      decimalSeparator=","
                      disabled={true}
                      decimalScale={0}
                      fixedDecimalScale={false}
                      allowNegative={false}
                      className="w-24 text-center border rounded bg-gray-50 text-xs"
                      prefix="₲ "
                    />
                  ) : (
                    <span className="text-gray-400">N/A</span>
                  )}
                </td>
              )}

              {/* Columna Descuento (condicional) */}
              {tipoDescuento === "descuento_producto" && (
                <td className="px-4 py-2 border text-center">
                  <NumericFormat
                    value={d.descuento}
                    thousandSeparator="."
                    decimalSeparator=","
                    decimalScale={0}
                    fixedDecimalScale={false}
                    allowNegative={false}
                    onValueChange={(values) => updateDetalle(idx, 'descuento', values.floatValue || 0)}
                    className="w-24 text-center border rounded text-xs"
                  />
                </td>
              )}

              {/* ✅ Columna Subtotal (calculado correctamente) */}
              <td className="px-2 py-2 border text-right">
                <span className="font-semibold text-green-700">
                  ₲ {calcularSubtotal(d).toLocaleString("es-PY")}
                </span>
              </td>

              {/* Columna Acción */}
              <td className="px-4 py-2 border text-center">
                <button onClick={() => removeDetalle(idx)} className="text-red-500 hover:text-red-700 text-lg">
                  🗑️
                </button>
              </td>
            </tr>
          ))}
        </tbody>
      </table>
      <ModalAdvert
        isOpen={advertOpen}
        onClose={() => setAdvertOpen(false)}
        message={advertMessage}
      />
    </div>
  );
};

export default DetallesProductos;
