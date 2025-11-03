import { NumericFormat } from "react-number-format";
import { useEffect } from "react";

interface Props {
  productos: any[];
  onEditProducto: (index: number, field: string, value: string) => void;
  onDeleteProducto: (index: number) => void;
}

const TablaProductos = ({ productos, onEditProducto, onDeleteProducto }: Props) => {

  // Función para calcular campos automáticamente cuando se edita en la tabla
  const handleEditWithCalculation = (index: number, field: string, value: string) => {
    const producto = productos[index];

    // Si no es producto tipo CAJA, solo actualizar el campo
    if (producto.unidad_medida !== 'CAJA') {
      onEditProducto(index, field, value);
      return;
    }

    // Aplicar la lógica de cálculo para productos tipo CAJA
    const cant_cajas = parseFloat(field === 'cant_cajas' ? value : producto.cant_cajas || '0');
    const cant_p_caja = parseFloat(field === 'cant_p_caja' ? value : producto.cant_p_caja || '0');
    const cantidad = parseFloat(field === 'cantidad' ? value : producto.cantidad || '0');
    const precio_compra = parseFloat(field === 'precio_compra' ? value : producto.precio_compra || '0');
    const precio_compra_caja = parseFloat(field === 'precio_compra_caja' ? value : producto.precio_compra_caja || '0');
    const precio_venta = parseFloat(field === 'precio_venta' ? value : producto.precio_venta || '0');
    const precio_venta_caja = parseFloat(field === 'precio_venta_caja' ? value : producto.precio_venta_caja || '0');

    // Primero actualizar el campo que se editó
    onEditProducto(index, field, value);

    // Luego calcular y actualizar campos relacionados
    setTimeout(() => {
      // Calcular cantidad de cajas cuando se modifica cantidad total o unidades por caja
      if (field === 'cantidad' && cant_p_caja > 0 && cantidad > 0) {
        const nuevasCajas = (cantidad / cant_p_caja).toFixed(2);
        onEditProducto(index, 'cant_cajas', nuevasCajas);
      }
      else if (field === 'cant_p_caja' && cant_p_caja > 0 && cantidad > 0) {
        const nuevasCajas = (cantidad / cant_p_caja).toFixed(2);
        onEditProducto(index, 'cant_cajas', nuevasCajas);
      }
      // Calcular cantidad total cuando se modifica cantidad de cajas
      else if (field === 'cant_cajas' && cant_cajas > 0 && cant_p_caja > 0) {
        const nuevaCantidad = (cant_cajas * cant_p_caja).toString();
        onEditProducto(index, 'cantidad', nuevaCantidad);
      }

      // ✅ Calcular precios de COMPRA automáticamente
      if (field === 'precio_compra' && precio_compra > 0 && cant_p_caja > 0) {
        const nuevoPrecioCaja = (precio_compra * cant_p_caja).toFixed(2);
        onEditProducto(index, 'precio_compra_caja', nuevoPrecioCaja);
      }
      else if (field === 'precio_compra_caja' && precio_compra_caja > 0 && cant_p_caja > 0) {
        const nuevoPrecioUnitario = (precio_compra_caja / cant_p_caja).toFixed(4);
        onEditProducto(index, 'precio_compra', nuevoPrecioUnitario);
      }

      // ✅ NUEVO: Calcular precios de VENTA automáticamente
      if (field === 'precio_venta' && precio_venta > 0 && cant_p_caja > 0) {
        const nuevoPrecioVentaCaja = (precio_venta * cant_p_caja).toFixed(2);
        onEditProducto(index, 'precio_venta_caja', nuevoPrecioVentaCaja);
      }
      else if (field === 'precio_venta_caja' && precio_venta_caja > 0 && cant_p_caja > 0) {
        const nuevoPrecioVentaUnitario = (precio_venta_caja / cant_p_caja).toFixed(4);
        onEditProducto(index, 'precio_venta', nuevoPrecioVentaUnitario);
      }
      
      // ✅ NUEVO: Si cambia cant_p_caja, recalcular ambos precios por caja
      if (field === 'cant_p_caja' && cant_p_caja > 0) {
        if (precio_compra > 0) {
          const nuevoPrecioCaja = (precio_compra * cant_p_caja).toFixed(2);
          onEditProducto(index, 'precio_compra_caja', nuevoPrecioCaja);
        }
        if (precio_venta > 0) {
          const nuevoPrecioVentaCaja = (precio_venta * cant_p_caja).toFixed(2);
          onEditProducto(index, 'precio_venta_caja', nuevoPrecioVentaCaja);
        }
      }
    }, 0);
  };

  useEffect(() => {
    console.log(productos)
  }, [productos])

  if (productos.length === 0) return null;
  
  // Determinar si hay productos tipo CAJA en la lista
  const hayProductosCaja = productos.some(p => p.unidad_medida === 'CAJA');
  
  return (
    <div className="overflow-x-auto rounded-lg border mt-6">
      <table className="min-w-full text-sm text-left">
        <thead className="bg-blue-100 text-blue-800">
          <tr>
            <th className="px-4 py-2 border">Producto</th>
            <th className="px-4 py-2 border">Cant.</th>
            {hayProductosCaja && <th className="px-4 py-2 border">Cant de Cajas</th>}
            {hayProductosCaja && <th className="px-4 py-2 border">Cant por Cajas</th>}
            <th className="px-4 py-2 border">Precio Compra</th>
            {hayProductosCaja && <th className="px-4 py-2 border">Precio Compra por Caja</th>}
            <th className="px-4 py-2 border">Precio Venta</th>
            {hayProductosCaja && <th className="px-4 py-2 border">Precio Venta por Caja</th>}
            <th className="px-4 py-2 border">Cod Barra</th>
            <th className="px-4 py-2 border">Unidad</th>
            <th className="px-4 py-2 border">Ubicación</th>
            <th className="px-4 py-2 border">IVA</th>
            <th className="px-4 py-2 border">Categoría</th>
            <th className="px-4 py-2 border text-center">Acciones</th>
          </tr>
        </thead>
        <tbody>
          {productos.map((prod, idx) => (
            <tr key={idx} className={prod.unidad_medida === 'CAJA' ? 'bg-orange-50' : ''}>
              <td className="px-4 py-2 border">
                <input
                  type="text"
                  value={prod.nombre_producto}
                  onChange={(e) => onEditProducto(idx, 'nombre_producto', e.target.value)}
                  className="w-20 border rounded text-center"
                />
              </td>

              <td className="px-4 py-2 border">
                <input
                  type="number"
                  value={prod.cantidad}
                  onChange={(e) => handleEditWithCalculation(idx, 'cantidad', e.target.value)}
                  className="w-20 border rounded text-center"
                  title={prod.unidad_medida === 'CAJA' ? 'Cantidad comprada (se calculan cajas automáticamente)' : 'Cantidad en stock'}
                />
                {prod.unidad_medida === 'CAJA' && (
                  <span className="text-xs text-orange-600 block mt-1">Comprada</span>
                )}
              </td>

              {hayProductosCaja && (
                <td className="px-4 py-2 border">
                  {prod.unidad_medida === 'CAJA' ? (
                    <>
                      <input
                        type="number"
                        step="0.01"
                        value={prod.cant_cajas}
                        onChange={(e) => handleEditWithCalculation(idx, 'cant_cajas', e.target.value)}
                        className="w-20 border rounded text-center bg-green-50"
                        title="Se calcula automáticamente (cantidad ÷ unidades por caja)"
                      />
                      <span className="text-xs text-green-600 block mt-1">Auto calc.</span>
                    </>
                  ) : (
                    <span className="text-gray-400">N/A</span>
                  )}
                </td>
              )}

              {hayProductosCaja && (
                <td className="px-4 py-2 border">
                  {prod.unidad_medida === 'CAJA' ? (
                    <>
                      <input
                        type="number"
                        step="1"
                        min="1"
                        value={prod.cant_p_caja}
                        onChange={(e) => handleEditWithCalculation(idx, 'cant_p_caja', e.target.value)}
                        className="w-20 border rounded text-center"
                        title="Unidades que contiene cada caja (referencial)"
                      />
                      <span className="text-xs text-blue-600 block mt-1">Referencial</span>
                    </>
                  ) : (
                    <span className="text-gray-400">N/A</span>
                  )}
                </td>
              )}

              <td className="px-4 py-2 border">
                <NumericFormat
                  value={prod.precio_compra}
                  thousandSeparator="."
                  decimalSeparator=","
                  decimalScale={0}
                  fixedDecimalScale={false}
                  allowNegative={false}
                  onValueChange={(values) => handleEditWithCalculation(idx, 'precio_compra', values.value || '')}
                  className="w-24 border rounded text-center"
                  title="Precio de compra por unidad"
                />
              </td>

              {hayProductosCaja && (
                <td className="px-4 py-2 border">
                  {prod.unidad_medida === 'CAJA' ? (
                    <>
                      <NumericFormat
                        value={prod.precio_compra_caja}
                        thousandSeparator="."
                        decimalSeparator=","
                        decimalScale={0}
                        fixedDecimalScale={false}
                        allowNegative={false}
                        onValueChange={(values) => handleEditWithCalculation(idx, 'precio_compra_caja', values.value || '')}
                        className="w-24 border rounded text-center bg-blue-50"
                        title="Precio por caja completa"
                      />
                      <span className="text-xs text-blue-600 block mt-1">Por caja</span>
                    </>
                  ) : (
                    <span className="text-gray-400">N/A</span>
                  )}
                </td>
              )}

              <td className="px-4 py-2 border">
                <NumericFormat
                  value={prod.precio_venta}
                  thousandSeparator="."
                  decimalSeparator=","
                  decimalScale={0}
                  fixedDecimalScale={false}
                  allowNegative={false}
                  onValueChange={(values) => handleEditWithCalculation(idx, 'precio_venta', values.value || '')} 
                  className="w-24 border rounded text-center"
                  title="Precio de venta por unidad"
                />
              </td>

              {/* ✅ NUEVA COLUMNA: Precio Venta por Caja */}
              {hayProductosCaja && (
                <td className="px-4 py-2 border">
                  {prod.unidad_medida === 'CAJA' ? (
                    <>
                      <NumericFormat
                        value={prod.precio_venta_caja}
                        thousandSeparator="."
                        decimalSeparator=","
                        decimalScale={0}
                        fixedDecimalScale={false}
                        allowNegative={false}
                        onValueChange={(values) => handleEditWithCalculation(idx, 'precio_venta_caja', values.value || '')}
                        className="w-24 border rounded text-center bg-green-50"
                        title="Precio de venta por caja completa"
                      />
                      <span className="text-xs text-green-600 block mt-1">Por caja</span>
                    </>
                  ) : (
                    <span className="text-gray-400">N/A</span>
                  )}
                </td>
              )}

              <td className="px-4 py-2 border">{prod.cod_barra}</td>
              <td className="px-4 py-2 border">
                <span className={`px-2 py-1 rounded text-xs font-medium ${prod.unidad_medida === 'CAJA'
                  ? 'bg-orange-100 text-orange-700'
                  : 'bg-gray-100 text-gray-700'
                  }`}>
                  {prod.unidad_medida}
                </span>
              </td>
              <td className="px-4 py-2 border">{prod.ubicacion}</td>
              <td className="px-4 py-2 border">{prod.iva}%</td>
              <td className="px-4 py-2 border">{prod.idcategoria}</td>
              <td className="px-4 py-2 border text-center">
                <button
                  type="button"
                  onClick={() => onDeleteProducto(idx)}
                  className="text-red-600 hover:text-red-800"
                  title="Eliminar producto"
                >
                  🗑️
                </button>
              </td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
};

export default TablaProductos;