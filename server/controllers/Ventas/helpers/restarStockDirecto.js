// controllers/Ventas/helpers/restarStockDirecto.js
import DetalleCompra from '../../../models/Compra/DetalleCompra.js';
import Producto from '../../../models/Producto/Producto.js';

export const restarStockDirecto = async (idproducto, cantidadSolicitada) => {
  return new Promise((resolve, reject) => {
    // Primero verificar el stock del producto
    Producto.findById(idproducto, (errProd, productos) => {
      if (errProd) return reject(`❌ Error al obtener producto: ${errProd}`);
      if (!productos || !productos.length) {
        return reject(`❌ Producto ${idproducto} no encontrado`);
      }

      const producto = productos[0];
      console.log(`🔍 Producto ${idproducto} encontrado: Stock=${producto.stock}, Unidad=${producto.unidad_medida}`);

      DetalleCompra.findByProducto(idproducto, async (err, lotes) => {
        if (err) return reject(`❌ Error al obtener lotes: ${err}`);

        console.log(`📦 Lotes encontrados para producto ${idproducto}:`, lotes.length);

        if (lotes.length === 0) {
          console.error(`❌ No hay lotes de compra para este producto. El producto existe con stock ${producto.stock} pero no tiene registros en detalle_compra.`);
          console.error(`💡 Solución: Este producto necesita ser comprado primero para generar lotes.`);
        }

        console.log(`📊 Stock disponible por lote:`, lotes.map(l => ({
          iddetalle: l.iddetalle,
          stock: l.stock_restante,
          unidad_medida: l.unidad_medida
        })));

        let cantidadRestante = parseFloat(cantidadSolicitada);
        const resultados = [];

      for (const lote of lotes) {
        if (cantidadRestante <= 0) break;

        const stockDisponible = parseFloat(lote.stock_restante);
        const aDescontar = Math.min(cantidadRestante, stockDisponible);

        console.log(`🔄 Lote ${lote.iddetalle}: Disponible=${stockDisponible}, A descontar=${aDescontar}`);

        try {
          await new Promise((res) =>
            DetalleCompra.restarStockLote(lote.iddetalle, aDescontar, (e) => res())
          );

          await new Promise((res) =>
            Producto.restarStock(idproducto, aDescontar, (e) => res())
          );

          resultados.push({
            iddetalle: lote.iddetalle,
            descontado: aDescontar,
          });

          cantidadRestante -= aDescontar;
        } catch (error) {
          console.error(`❌ Error en lote ${lote.iddetalle}`, error);
        }
      }

      if (cantidadRestante > 0) {
        console.warn(`⚠️ Stock insuficiente para producto ${idproducto}. Faltante: ${cantidadRestante} de ${cantidadSolicitada}`);
      }

        console.log(`✅ Resultado final: ${resultados.length} lotes procesados, total descontado: ${resultados.reduce((acc, r) => acc + r.descontado, 0)}`);
        resolve(resultados);
      });
    });
  });
};
