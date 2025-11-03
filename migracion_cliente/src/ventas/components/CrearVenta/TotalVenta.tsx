import { type FC, useState } from 'react';
import { NumericFormat } from 'react-number-format';

interface TotalVentaProps {
  total: number;
  descuento_total: number;
}

const TotalVenta: FC<TotalVentaProps> = ({ total, descuento_total }) => {
  const [montoCliente, setMontoCliente] = useState<number>(0);
  
  const totalConDescuento = total - descuento_total;
  const vuelto = Math.max(0, montoCliente - totalConDescuento);
  const tieneDescuento = descuento_total > 0;

  return (
    <div className="w-auto bg-gradient-to-r from-gray-50 to-gray-100 border border-gray-200 rounded-xl p-6 shadow-lg mt-6">
      {/* Header */}
      <div className="flex items-center justify-between mb-6">
        <h3 className="text-xl font-semibold text-gray-800 flex items-center gap-2">
          <span className="bg-blue-500 text-white rounded-full w-8 h-8 flex items-center justify-center text-sm">💰</span>
          Resumen de Venta
        </h3>
      </div>

      {/* Contenido principal */}
      <div className="space-y-4">
        {/* Total sin descuento */}
        <div className="flex justify-between items-center p-3 bg-white rounded-lg shadow-sm border">
          <span className="text-gray-600 font-medium">
            {tieneDescuento ? "Subtotal (sin descuento)" : "Total"}
          </span>
          <span className="text-lg font-bold text-gray-800">
            {total.toLocaleString("es-PY")} Gs.
          </span>
        </div>

        {/* Sección de descuentos - solo si hay descuento */}
        {tieneDescuento && (
          <>
            <div className="flex justify-between items-center p-3 bg-red-50 rounded-lg shadow-sm border border-red-100">
              <span className="text-red-600 font-medium flex items-center gap-2">
                <span className="text-red-500">🏷️</span>
                Descuento aplicado
              </span>
              <span className="text-lg font-bold text-red-600">
                -{descuento_total.toLocaleString("es-PY")} Gs.
              </span>
            </div>

            <div className="flex justify-between items-center p-4 bg-green-50 rounded-lg shadow-sm border-2 border-green-200">
              <span className="text-green-700 font-semibold flex items-center gap-2">
                <span className="text-green-600">✅</span>
                Total a pagar
              </span>
              <span className="text-2xl font-bold text-green-700">
                {totalConDescuento.toLocaleString("es-PY")} Gs.
              </span>
            </div>
          </>
        )}

        {/* Monto del cliente */}
        <div className="bg-blue-50 rounded-lg p-1 border-2 border-blue-200 w-full">
          <div className="flex flex-col gap-1">
            <label className="text-blue-700 font-semibold flex items-center gap-2">
              <span className="text-blue-600">💳</span>
              Monto recibido del cliente:
            </label>
            <div className="flex items-center gap-3">
              <NumericFormat
                value={montoCliente}
                thousandSeparator="."
                decimalSeparator=","
                decimalScale={0}
                fixedDecimalScale={false}
                allowNegative={false}
                onValueChange={(values) => {
                  setMontoCliente(values.floatValue || 0);
                }}
                className="w-40 px-4 py-2 text-right text-lg font-semibold border-2 border-blue-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500 bg-white shadow-sm"
                placeholder="0"
              />
              <span className="text-blue-700 font-medium">Gs.</span>
            </div>
          </div>
        </div>

        {/* Vuelto - solo se muestra si hay monto del cliente */}
        {montoCliente > 0 && (
          <div className={`p-4 rounded-lg shadow-sm border-2 ${
            vuelto > 0 
              ? 'bg-yellow-50 border-yellow-200' 
              : montoCliente >= totalConDescuento 
                ? 'bg-green-50 border-green-200' 
                : 'bg-red-50 border-red-200'
          }`}>
            <div className="flex flex-col">
              <span className={`font-semibold flex items-center gap-2 ${
                vuelto > 0 
                  ? 'text-yellow-700' 
                  : montoCliente >= totalConDescuento 
                    ? 'text-green-700' 
                    : 'text-red-700'
              }`}>
                <span>
                  {vuelto > 0 ? '💵' : montoCliente >= totalConDescuento ? '✅' : '⚠️'}
                </span>
                {vuelto > 0 ? 'Vuelto a entregar' : montoCliente >= totalConDescuento ? 'Pago exacto' : 'Monto insuficiente'}
              </span>
              <span className={`text-xl font-bold ${
                vuelto > 0 
                  ? 'text-yellow-700' 
                  : montoCliente >= totalConDescuento 
                    ? 'text-green-700' 
                    : 'text-red-700'
              }`}>
                {vuelto > 0 
                  ? `${vuelto.toLocaleString("es-PY")} Gs.` 
                  : montoCliente >= totalConDescuento 
                    ? '0 Gs.' 
                    : `Faltan ${(totalConDescuento - montoCliente).toLocaleString("es-PY")} Gs.`
                }
              </span>
            </div>
          </div>
        )}

        {/* Estado del pago - Diseño profesional mejorado */}
        {montoCliente > 0 && (
          <div className="relative">
            {/* Línea decorativa */}
            <div className="flex items-center justify-center mb-1">
              <div className="flex-grow h-px bg-gradient-to-r from-transparent via-gray-300 to-transparent"></div>
              <div className="mx-4 text-xs text-gray-500 font-medium tracking-wider uppercase">Estado del pago</div>
              <div className="flex-grow h-px bg-gradient-to-r from-transparent via-gray-300 to-transparent"></div>
            </div>

            {/* Card de estado principal */}
            <div className={`relative overflow-hidden rounded-2xl shadow-lg border-2 transition-all duration-300 ${
              montoCliente >= totalConDescuento 
                ? 'bg-gradient-to-br from-green-50 to-emerald-100 border-green-300 shadow-green-200/50' 
                : 'bg-gradient-to-br from-red-50 to-rose-100 border-red-300 shadow-red-200/50'
            }`}>
              {/* Patrón de fondo sutil */}
              <div className="absolute inset-0 opacity-5">
                <div className={`w-full h-full ${
                  montoCliente >= totalConDescuento ? 'bg-green-600' : 'bg-red-600'
                }`} style={{
                  backgroundImage: 'radial-gradient(circle at 1px 1px, currentColor 1px, transparent 0)',
                  backgroundSize: '20px 20px'
                }}></div>
              </div>

              <div className="relative p-6">
                <div className="flex flex-col gap-3">
                  {/* Icono y estado */}
                  <div className="flex items-center gap-4">
                    <div className={`relative flex items-center justify-center w-[70px] h-[30px] rounded-full ${
                      montoCliente >= totalConDescuento 
                        ? 'bg-green-500 shadow-lg shadow-green-500/30' 
                        : 'bg-red-500 shadow-lg shadow-red-500/30'
                    }`}>
                      {/* Animación de pulso */}
                      <div className={`absolute inset-0 rounded-full animate-ping ${
                        montoCliente >= totalConDescuento ? 'bg-green-400' : 'bg-red-400'
                      } opacity-30`}></div>
                      
                      <span className="relative text-xl text-white">
                        {montoCliente >= totalConDescuento ? '✓' : '⚠'}
                      </span>
                    </div>

                    <div>
                      <h4 className={`text-sm font-bold ${
                        montoCliente >= totalConDescuento ? 'text-green-800' : 'text-red-800'
                      }`}>
                        {montoCliente >= totalConDescuento ? 'Pago Confirmado' : 'Pago Pendiente'}
                      </h4>
                      <p className={`text-sm ${
                        montoCliente >= totalConDescuento ? 'text-green-600' : 'text-red-600'
                      }`}>
                       
                      </p>
                    </div>
                  </div>

                  {/* Badge de estado */}
                  <div className={`w-auto px-4 py-2 rounded-full text-xs font-bold tracking-wider uppercase border-2 ${
                    montoCliente >= totalConDescuento 
                      ? 'bg-green-600 text-white border-green-500 shadow-lg shadow-green-600/30' 
                      : 'bg-red-600 text-white border-red-500 shadow-lg shadow-red-600/30'
                  }`}>
                    {montoCliente >= totalConDescuento ? 'Aprobado' : 'Insuficiente'}
                  </div>
                </div>

                {/* Barra de progreso */}
                <div className="mt-6">
                  <div className="flex justify-between items-center mb-2">
                    <span className="text-xs font-medium text-gray-600">Progreso del pago</span>
                    <span className="text-xs font-bold text-gray-800">
                      {Math.min(100, Math.round((montoCliente / totalConDescuento) * 100))}%
                    </span>
                  </div>
                  <div className="w-auto bg-gray-200 rounded-full h-3 shadow-inner">
                    <div 
                      className={`h-3 rounded-full transition-all duration-500 ease-out ${
                        montoCliente >= totalConDescuento 
                          ? 'bg-gradient-to-r from-green-500 to-emerald-600' 
                          : 'bg-gradient-to-r from-red-500 to-rose-600'
                      } shadow-lg ${
                        montoCliente >= totalConDescuento ? 'shadow-green-500/50' : 'shadow-red-500/50'
                      }`}
                      style={{ 
                        width: `${Math.min(100, (montoCliente / totalConDescuento) * 100)}%` 
                      }}
                    ></div>
                  </div>
                </div>

                {/* Información adicional */}
                {montoCliente < totalConDescuento && (
                  <div className="mt-2 p-1 bg-white/60 rounded-lg border border-red-200">
                    <div className="flex items-center gap-2 text-red-700">

                      <span className="text-sm font-medium">
                        Faltan <strong>{(totalConDescuento - montoCliente).toLocaleString("es-PY")} Gs.</strong>
                      </span>
                    </div>
                  </div>
                )}

                {vuelto > 0 && (
                  <div className="mt-2 p-1 bg-white/60 rounded-lg border border-green-200">
                    <div className="flex items-center gap-2 text-green-700">
                    
                      <span className="text-sm font-medium">
                        Entregar <strong>{vuelto.toLocaleString("es-PY")} Gs.</strong>
                      </span>
                    </div>
                  </div>
                )}
              </div>
            </div>
          </div>
        )}
      </div>
    </div>
  );
};

export default TotalVenta;