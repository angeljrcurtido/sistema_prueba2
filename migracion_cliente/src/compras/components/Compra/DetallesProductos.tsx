import type { FC } from 'react';
import { NumericFormat } from 'react-number-format';

interface Props {
  detalles: any[];
  setDetalles: (data: any[]) => void;
}

const DetallesProductos: FC<Props> = ({ detalles, setDetalles }) => {
  const updateDetalle = (index: number, field: string, value: string) => {
    const updated = [...detalles];
    updated[index][field] = value;

    // Si es un producto con unidad_medida CAJA, calcular precio automáticamente
    if (updated[index].unidad_medida === 'CAJA') {
      const precioCaja = parseFloat(updated[index].precio_compra_caja || '0');
      const cantCajas = parseFloat(updated[index].cant_p_caja || '1');

      // Calcular precio unitario automáticamente
      if (cantCajas > 0) {
        updated[index].precio = (precioCaja / cantCajas).toString();
      }
    }

    setDetalles(updated);
  };
  const removeDetalle = (index: number) => {
    setDetalles(detalles.filter((_, i) => i !== index));
  };

  if (!detalles.length) return null;
  console.log("Datos de detalles", detalles)

  const hayProductosCaja = detalles.some(p => p.unidad_medida === 'CAJA');

  return (
    <div className="overflow-x-auto rounded-lg border mt-4 max-h-[170px]">
      <table className="min-w-full text-sm text-left">
        <thead className="bg-blue-100 text-blue-800">
          <tr>
            <th className="px-4 py-2 border">Producto</th>
            <th className="px-4 py-2 border text-center">Cant</th>
            <th className="px-4 py-2 border text-center">Cant x cja</th>
            <th className="px-4 py-2 border text-center">Fec. Vencimiento</th>
            <th className="border text-center">{hayProductosCaja ? "Precio Compra por Unidad" : "Precio Compra"}</th>
            <th className="border text-center">Precio Compra por Caja</th>
            <th className="px-4 py-2 border text-right">Subtotal</th>
            <th className="px-4 py-2 border text-center">Acción</th>
          </tr>
        </thead>
        <tbody>
          {detalles.map((d, idx) => (
            <tr key={idx}>
              <td className="px-4 py-2 border">{d.nombre_producto}</td>
              <td className="px-4 py-2 border text-center">
                <input
                  type="number"
                  value={d.cantidad}
                  onChange={e => updateDetalle(idx, 'cantidad', e.target.value)}
                  className="w-20 text-center border rounded"
                />
              </td>
              <td className="px-4 py-2 border text-center">
                {d.unidad_medida === 'CAJA' ? <input
                  type="number"
                  value={d.cant_p_caja}
                  onChange={e => updateDetalle(idx, 'cant_p_caja', e.target.value)}
                  className="w-20 text-center border rounded"
                /> : "N/A"}

              </td>
              <td className="px-4 py-2 border text-center">
                <input
                  type="date"
                  value={d.fecha_vencimiento || ''}
                  onChange={e => updateDetalle(idx, 'fecha_vencimiento', e.target.value)}
                  className="w-full text-center border rounded"
                />
              </td>
              <td className="border text-center">
                <NumericFormat
                  value={d.unidad_medida === "CAJA"
                    ? parseFloat(d.precio_compra_caja || '0') / parseFloat(d.cant_p_caja || '1')
                    : d.precio}
                  thousandSeparator="."
                  decimalSeparator=","
                  disabled={d.unidad_medida === "CAJA"}
                  decimalScale={0}
                  fixedDecimalScale={false}
                  allowNegative={false}
                  onValueChange={(values) => updateDetalle(idx, 'precio', values.value)}
                  className="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-yellow-500 focus:outline-none disabled:bg-gray-100 disabled:cursor-not-allowed"
                  placeholder="Ej: 500.000"
                />

              </td>
              <td className="border text-center">
                {d.unidad_medida === 'CAJA' ? <NumericFormat
                  value={d.precio_compra_caja}
                  thousandSeparator="."
                  decimalSeparator=","
                  decimalScale={0}
                  fixedDecimalScale={false}
                  allowNegative={false}
                  onValueChange={(values) => updateDetalle(idx, 'precio_compra_caja', values.value)}
                  className="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-yellow-500 focus:outline-none"
                  placeholder="Ej: 500.000"
                /> : "N/A"}

              </td>
              <td className="px-4 py-2 border text-right">
                {d.unidad_medida === 'CAJA'
                  ? (parseFloat(d.precio_compra_caja || '0') * parseFloat(d.cantidad || '0')).toLocaleString()
                  : (parseFloat(d.precio || '0') * parseFloat(d.cantidad || '0')).toLocaleString()
                } Gs
              </td>
              <td className="px-4 py-2 border text-center">
                <button onClick={() => removeDetalle(idx)} className="text-red-500 hover:text-red-700">🗑</button>
              </td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
};

export default DetallesProductos;
