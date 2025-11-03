"use client";

import { useEffect, useState } from "react";
import { CubeIcon } from "@heroicons/react/24/outline";
import ModalCrearVenta from "../ModalsVenta/ModalCrearVenta";
import ModalDetalleVenta from "../ModalsVenta/ModalDetalleVenta";
import { deleteVenta, getVentasPaginated, getReporteVentasData, generateReporteVentasPDF } from '../../../services/ventas';
import { getCargoUsuario } from "../../../services/usuarios";
import ModalError from "../../../components/ModalError";
import { ReportListVentas } from '../ReportListVentas';
import type { ReporteVentasResponse } from '../../../types/reporte.types';

const ListarVentas = () => {
  const [ventas, setVentas] = useState<any[]>([]);
  const [search, setSearch] = useState("");
  const [modalCrearVentaOpen, setModalCrearVentaOpen] = useState(false);
  const [selectedVenta, setSelectedVenta] = useState<any | null>(null);

  const [page, setPage] = useState(1);
  const [limit, setLimit] = useState(5);
  const [totalPages, setTotalPages] = useState(1);
  const [errorMessage, setErrorMessage] = useState("");
  const [datosReporte, setDatosReporte] = useState<ReporteVentasResponse | null>(null);
  const [mostrarReporte, setMostrarReporte] = useState(false);

  const [cargo, setCargo] = useState("");
  const fetchCargo = async () => {
    const { data } = await getCargoUsuario();
    setCargo(data.acceso)
  };
  useEffect(() => {
    fetchCargo()
  }, [])
  const isAdmin = cargo === "Administrador"

  const fetchVentas = async () => {
    try {

      const res = await getVentasPaginated({ page, limit, search });
      setVentas(res.data.data);
      setTotalPages(res.data.totalPages);
    } catch (error) {
      console.error("Error al obtener ventas:", error);
    }
  };

  useEffect(() => {
    fetchVentas();
  }, [page, limit, search]);

  const handleDelete = async (id: number) => {
    const confirmDelete = confirm('¿Estás seguro de que deseas eliminar este producto?');
    if (!confirmDelete) return;

    try {
      await deleteVenta(id);
      fetchVentas();
    } catch (error) {
      setErrorMessage('❌ No se pudo eliminar el compras');
    }
  };

  const handleGenerateReporteList = async () => {
    try {
      // Calcular fechas por defecto (año actual)
      const fechaInicio = new Date(new Date().getFullYear(), 0, 1).toISOString().split('T')[0];
      const fechaFin = new Date().toISOString().split('T')[0];

      const res = await getReporteVentasData({ search, fecha_inicio: fechaInicio, fecha_fin: fechaFin, tipo: '' });
      console.log("📊 Respuesta del servidor:", res.data);

      // Transformar la respuesta al formato esperado
      const ventas = res.data.data || res.data;
      const filtros = res.data.filtros || {};
      const estadisticas = res.data.estadisticas || {};

      // Calcular estadísticas
      const totalVentas = estadisticas.total_ventas || ventas.length;
      const ventasContado = estadisticas.ventas_contado || ventas.filter((v: any) => v.tipo.toLowerCase() === 'contado').length;
      const ventasCredito = estadisticas.ventas_credito || ventas.filter((v: any) => v.tipo.toLowerCase() === 'credito').length;

      // Crear estructura de datos esperada
      const reporteTransformado: ReporteVentasResponse = {
        message: '✅ Reporte de ventas generado correctamente',
        datosReporte: {
          empresa: {
            nombre_fantasia: '',
            ruc: '',
            timbrado_nro: '',
            fecha_inicio_vigente: '',
            fecha_fin_vigente: '',
            fecha_emision: new Date().toLocaleDateString('es-PY')
          },
          reporte: {
            titulo: 'Reporte de Ventas',
            fecha_inicio: filtros.fecha_inicio,
            fecha_fin: filtros.fecha_fin,
            total_ventas: totalVentas,
            ventas_contado: ventasContado,
            ventas_credito: ventasCredito,
            monto_total_ventas: estadisticas.monto_total_ventas || '0',
            monto_total_descuentos: estadisticas.monto_total_descuentos || '0',
            ganancia_total: estadisticas.ganancia_total || '0',
            cantidad_total_productos: estadisticas.cantidad_total_productos || 0,
            ventas: ventas
          }
        }
      };

      setDatosReporte(reporteTransformado);
      setMostrarReporte(true);
    } catch (error) {
      console.error("❌ Error al generar reporte de ventas:", error);
      setErrorMessage("❌ Error al generar el reporte");
    }
  };

  const handleDownloadPDF = async (tipoFiltro: string) => {
    try {
      // Calcular fechas por defecto (año actual)
      const fechaInicio = new Date(new Date().getFullYear(), 0, 1).toISOString().split('T')[0];
      const fechaFin = new Date().toISOString().split('T')[0];

      const res = await generateReporteVentasPDF({ search, fecha_inicio: fechaInicio, fecha_fin: fechaFin, tipo: tipoFiltro });
      const base64PDF = res.data.pdf;
      const link = document.createElement("a");
      link.href = `data:application/pdf;base64,${base64PDF}`;
      link.download = `Reporte-Ventas-${new Date().toLocaleDateString()}.pdf`;
      link.click();
    } catch (error) {
      console.error("❌ Error al generar PDF de ventas:", error);
      setErrorMessage("❌ Error al generar el PDF");
    }
  };

  return (
    <div className="min-h-screen bg-gradient-to-br from-blue-50 to-white py-10 px-6">
      <div className="max-w-6xl mx-auto bg-white rounded-3xl shadow-xl p-8">
        <div className="flex items-center justify-between mb-6 border-b pb-6">
          <div className="flex items-center gap-3">
            <CubeIcon className="h-8 w-8 text-blue-600" />
            <h1 className="text-3xl font-bold text-gray-800">Ventas</h1>
          </div>
          <select
            className="text-sm px-4 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
            value={limit}
            onChange={(e) => {
              setLimit(parseInt(e.target.value));
              setPage(1);
            }}
          >
            <option value={5}>5 por página</option>
            <option value={10}>10 por página</option>
            <option value={20}>20 por página</option>
          </select>
        </div>
        <div className="mb-6 flex flex-col sm:flex-row items-center justify-between gap-4">
          <div className="mb-6">
            <input
              type="text"
              placeholder="🔍 Buscar por cliente o documento..."
              value={search}
              onChange={(e) => {
                setSearch(e.target.value);
                setPage(1);
              }}
              className="w-full sm:w-[380px] pl-10 pr-4 py-2 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-400"
            />
          </div>

          <div className="flex gap-2">
            <button
              onClick={handleGenerateReporteList}
              className="flex items-center gap-2 bg-purple-600 hover:bg-purple-700 text-white px-5 py-2 rounded-lg shadow transition"
            >
              <svg className="h-5 w-5" fill="none" stroke="currentColor" strokeWidth="2" viewBox="0 0 24 24">
                <path strokeLinecap="round" strokeLinejoin="round" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
              </svg>
              Reporte
            </button>
            <button
              onClick={() => setModalCrearVentaOpen(true)}
              className="flex items-center gap-2 bg-green-600 hover:bg-green-700 text-white px-5 py-2 rounded-lg shadow transition"
            >
              <svg className="h-5 w-5" fill="none" stroke="currentColor" strokeWidth="2" viewBox="0 0 24 24">
                <path strokeLinecap="round" strokeLinejoin="round" d="M12 4v16m8-8H4" />
              </svg>
              Crear Venta
            </button>
          </div>
        </div>
        <div className="overflow-x-auto rounded-xl shadow-sm">
          <table className="min-w-full text-sm bg-white border border-gray-200">
            <thead className="bg-blue-100 text-blue-800 uppercase text-xs font-semibold">
              <tr>
                <th className="px-6 py-3 text-left border-b">#</th>
                <th className="px-6 py-3 text-left border-b">Cliente</th>
                <th className="px-6 py-3 text-left border-b">Documento</th>
                <th className="px-6 py-3 text-left border-b">Fecha</th>
                <th className="px-6 py-3 text-left border-b">Total</th>
                <th className="px-6 py-3 text-left border-b">Total Ganancia</th>
                <th className="px-6 py-3 text-left border-b">Tipo</th>
                <th className="px-6 py-3 text-left border-b">Estado</th>
                <th className="px-6 py-3 text-center border-b">Acciones</th>
              </tr>
            </thead>
            <tbody className="text-gray-700">
              {ventas.map((venta: any, idx: number) => (
                <tr key={venta.idventa} className="hover:bg-gray-50 transition">
                  <td className="px-6 py-4 border-b">{(page - 1) * limit + idx + 1}</td>
                  <td className="px-6 py-4 border-b">{venta.nombre_cliente}</td>
                  <td className="px-6 py-4 border-b">{venta.documento_cliente}</td>
                  <td className="px-6 py-4 border-b">{new Date(venta.fecha).toLocaleDateString()}</td>
                  <td className="px-6 py-4 border-b">₲ {parseInt(venta.total).toLocaleString("es-PY")}</td>
                  <td className="px-6 py-4 border-b">₲ {parseInt(venta.total_ganancia).toLocaleString("es-PY")}</td>
                  <td className="px-6 py-4 border-b">{venta.tipo.toUpperCase()}</td>
                  <td className="px-6 py-4 border-b">{venta.estado.toUpperCase()}</td>
                  <td className="px-6 py-4 border-b text-center">
                    <div className="flex justify-center gap-2">
                      <button
                        onClick={() => {
                          setSelectedVenta(venta);
                   
                        
                        }}
                        className="bg-blue-500 hover:bg-blue-600 text-white px-3 py-1 rounded-full text-xs shadow"
                      >
                        🔍 Ver
                      </button>
                      {isAdmin && (
                        <button
                          onClick={() => handleDelete(venta.idventa)}
                          className="bg-red-500 hover:bg-red-600 text-white px-3 py-1 rounded-full text-xs shadow"
                        >
                          🗑 Eliminar
                        </button>
                      )}
                    </div>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>


        <div className="flex justify-between items-center mt-6">
          <button
            onClick={() => setPage((prev) => Math.max(prev - 1, 1))}
            disabled={page === 1}
            className="bg-blue-500 hover:bg-blue-600 text-white px-5 py-2 rounded-md shadow disabled:opacity-50"
          >
            ⬅ Anterior
          </button>
          <span className="text-sm text-gray-600">
            Página <strong>{page}</strong> de <strong>{totalPages}</strong>
          </span>
          <button
            onClick={() => setPage((prev) => prev + 1)}
            disabled={page >= totalPages}
            className="bg-blue-500 hover:bg-blue-600 text-white px-5 py-2 rounded-md shadow disabled:opacity-50"
          >
            Siguiente ➡
          </button>
        </div>
      </div>
      <ModalCrearVenta
        isOpen={modalCrearVentaOpen}
        onClose={() => setModalCrearVentaOpen(false)}
        onSuccess={() => {
          fetchVentas();
        }}
      />
      <ModalError isOpen={!!errorMessage} onClose={()=>setErrorMessage("")} message={errorMessage}/>
      <ModalDetalleVenta
          isOpen={true}
          venta={selectedVenta}
          onClose={() => {
            setSelectedVenta(null);
          }}
        />

      {mostrarReporte && datosReporte && (
        <ReportListVentas
          reporte={datosReporte.datosReporte.reporte}
          onClose={() => setMostrarReporte(false)}
          onDownloadPDF={handleDownloadPDF}
        />
      )}

    </div>
  );
};

export default ListarVentas;
