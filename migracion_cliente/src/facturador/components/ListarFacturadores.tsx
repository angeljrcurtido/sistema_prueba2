'use client';

import { useEffect, useState } from 'react';
import { UserGroupIcon } from '@heroicons/react/24/outline';
import ModalsCrearFacturador from './ModalsFacturador/ModalCrearFacturador';
import ModalEditarFacturador from './ModalsFacturador/ModalEditarFacturador';
import {fetchAllFacturadores, culminarFacturador, getReportListFacturador, getReportFacturadoresPDF} from '../../services/facturador';
import ModalSuccess from '../../components/ModalSuccess';
import ModalError from '../../components/ModalError';
import { ReportListFacturator } from './ReportListFacturator';
import type { ReporteFacturadoresResponse } from '../../types/reporte.types';

interface ListarFacturadoresProps {
    onSelect?: (facturador: any) => void;
}

const ListarFacturadores = ({ onSelect }: ListarFacturadoresProps) => {
    const [facturadores, setFacturadores] = useState<any[]>([]);
    const [modalCrearFacturadorOpen, setModalCrearFacturadorOpen] = useState(false);
    const [modalEditarFacturadorOpen, setModalEditarFacturadorOpen] = useState(false);
    const [idFacturador, setIdFacturador] = useState<number | string>('');
    const [search, setSearch] = useState('');
    const [page, setPage] = useState(1);
    const [limit, setLimit] = useState(5);
    const [totalPages, setTotalPages] = useState(1);
    const [errorMessage, setErrorMessage] = useState("");
    const [successMessage, setSuccessMessage] = useState("");
    const [datosReporte, setDatosReporte] = useState<ReporteFacturadoresResponse | null>(null);
    const [mostrarReporte, setMostrarReporte] = useState(false);

    const fetchFacturadores = async () => {
        try {
            const res = await fetchAllFacturadores(page, limit, search);
            setFacturadores(res.data.data);
            setTotalPages(res.data.totalPages);
        } catch (error) {
            console.error('Error al obtener facturadores:', error);
        }
    };

    const handleEdit = (id: number) => {
        setIdFacturador(id);
        setModalEditarFacturadorOpen(true);
    };

    useEffect(() => {
        fetchFacturadores();
    }, [page, limit, search]);

    const handleCulminar = async (id: number) => {
        const confirmCulminar = confirm('¿Estás seguro de que deseas culminar este facturador?');
        if (!confirmCulminar) return;

        try {
            await culminarFacturador(id);
            setSuccessMessage('✅ Facturador culminado correctamente');
            fetchFacturadores();
        } catch (error) {
            console.error('Error al culminar facturador:', error);
            setErrorMessage('❌ No se pudo culminar el facturador');
        }
    };

    const handleGenerateReporteList = async () => {
        try {
            const res = await getReportListFacturador(search, '');
            console.log("📊 Respuesta del servidor:", res.data);

            // Transformar la respuesta al formato esperado
            const facturadores = res.data.data || res.data;
            const estadisticas = res.data.estadisticas || {};

            // Calcular estadísticas
            const totalFacturadores = estadisticas.total_facturadores || facturadores.length;
            const facturadoresActivos = estadisticas.facturadores_activos || facturadores.filter((f: any) => f.culminado === 'Activo').length;
            const facturadoresCulminados = estadisticas.facturadores_culminados || facturadores.filter((f: any) => f.culminado === 'Culminado').length;

            // Crear estructura de datos esperada
            const reporteTransformado: ReporteFacturadoresResponse = {
                message: '✅ Reporte de facturadores generado correctamente',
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
                        titulo: 'Reporte de Facturadores',
                        total_facturadores: totalFacturadores,
                        facturadores_activos: facturadoresActivos,
                        facturadores_culminados: facturadoresCulminados,
                        total_ventas_general: estadisticas.total_ventas_general || 0,
                        monto_total_facturado: estadisticas.monto_total_facturado || '0',
                        ganancia_total: estadisticas.ganancia_total || '0',
                        facturas_utilizadas_total: estadisticas.facturas_utilizadas_total || 0,
                        facturas_disponibles_total: estadisticas.facturas_disponibles_total || 0,
                        ventas_pagadas_total: estadisticas.ventas_pagadas_total || 0,
                        ventas_pendientes_total: estadisticas.ventas_pendientes_total || 0,
                        monto_pagado_total: estadisticas.monto_pagado_total || '0',
                        monto_pendiente_total: estadisticas.monto_pendiente_total || '0',
                        facturadores: facturadores
                    }
                }
            };

            setDatosReporte(reporteTransformado);
            setMostrarReporte(true);
        } catch (error) {
            console.error("❌ Error al generar reporte de facturadores:", error);
            setErrorMessage("❌ Error al generar el reporte");
        }
    };

    const handleDownloadPDF = async (estadoFiltro: string) => {
        try {
            const res = await getReportFacturadoresPDF(search, estadoFiltro);
            const base64PDF = res.data.reportePDFBase64;
            const link = document.createElement("a");
            link.href = `data:application/pdf;base64,${base64PDF}`;
            link.download = `Reporte-Facturadores-${new Date().toLocaleDateString()}.pdf`;
            link.click();
        } catch (error) {
            console.error("❌ Error al generar PDF de facturadores:", error);
            setErrorMessage("❌ Error al generar el PDF");
        }
    };

    const styleTable = "px-3 border-b";
    const styleButton = "text-white px-1 py-1 rounded-full text-xs shadow mt-1 mb-1";

    return (
        <div className="flex items-center justify-center bg-gradient-to-br to-white px-4">
            <div className="bg-white p-8 rounded-xl shadow-md w-full">
                {/* Encabezado */}
                <div className="flex items-center justify-between mb-6 border-b pb-6">
                    <div className="flex items-center gap-3">
                        <UserGroupIcon className="h-8 w-8 text-blue-600" />
                        <h1 className="text-3xl font-bold text-gray-800">Datos de Facturación Legal</h1>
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

                {/* Buscador */}
                <div className="mb-6 flex flex-col sm:flex-row items-center justify-between gap-4">
                    <div className="relative w-full sm:w-[380px]">
                        <input
                            type="text"
                            placeholder="Buscar por nombre, titular, teléfono o RUC..."
                            value={search}
                            onChange={(e) => {
                                setSearch(e.target.value);
                                setPage(1);
                            }}
                            className="w-full pl-10 pr-4 py-2 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-400"
                        />
                        <div className="absolute inset-y-0 left-3 flex items-center pointer-events-none text-gray-400">
                            <svg className="h-5 w-5" fill="none" stroke="currentColor" strokeWidth="2" viewBox="0 0 24 24">
                                <path strokeLinecap="round" strokeLinejoin="round" d="M21 21l-4.35-4.35M11 19a8 8 0 100-16 8 8 0 000 16z" />
                            </svg>
                        </div>
                    </div>
                    <div className="flex gap-3">
                        <button
                            onClick={() => setModalCrearFacturadorOpen(true)}
                            className="flex items-center gap-2 bg-green-600 hover:bg-green-700 text-white px-5 py-2 rounded-lg shadow transition"
                        >
                            Crear Facturador
                        </button>
                        <button
                            onClick={handleGenerateReporteList}
                            className="flex items-center gap-2 bg-blue-600 hover:bg-blue-700 text-white px-5 py-2 rounded-lg shadow transition"
                        >
                            Reporte de Facturadores
                        </button>
                    </div>
                </div>

                {/* Tabla */}
                <div className="overflow-x-auto rounded-xl shadow-sm">
                    <table className="min-w-full text-sm bg-white border border-gray-200">
                        <thead className="bg-blue-100 text-blue-800 uppercase text-xs font-semibold">
                            <tr>
                                <th className="px-6 py-3 text-left border-b">#</th>
                                <th className="px-6 py-3 text-left border-b">Nombre Fantasía</th>
                                <th className="px-6 py-3 text-left border-b">Titular</th>
                                <th className="px-6 py-3 text-left border-b">RUC</th>
                                <th className="px-6 py-3 text-left border-b">Actividades Económicas</th>
                                <th className="px-6 py-3 text-left border-b">Estado</th>
                                <th className="px-6 py-3 text-center border-b">Acciones</th>
                            </tr>
                        </thead>
                        <tbody className="text-gray-700">
                            {facturadores.map((fact: any, idx: number) => (
                                <tr key={fact.idfacturador} className="hover:bg-gray-50 transition">
                                    <td className={styleTable}>{(page - 1) * limit + idx + 1}</td>
                                    <td className={`${styleTable} max-w-[150px] truncate`}>{fact.nombre_fantasia}</td>
                                    <td className={`${styleTable} max-w-[150px] truncate`}>{fact.titular}</td>
                                    <td className={styleTable}>{fact.ruc}</td>
                                    <td className={`${styleTable} max-w-[250px] truncate`}>
                                        {fact.actividades_economicas.length > 0
                                            ? fact.actividades_economicas.map((a: any) => a.descripcion).join(', ')
                                            : 'Sin actividades'}
                                    </td>
                                    <td className={styleTable}>{fact.culminado === 0 ? "HABILITADO" : "CULMINADO"}</td>
                                    <td className={`${styleTable} border-b text-center`}>
                                        <div className="flex justify-center gap-2">
                                            {onSelect && (
                                                <button
                                                    onClick={() => onSelect(fact)}
                                                    className={`bg-blue-600 hover:bg-blue-700 ${styleButton}`}
                                                >
                                                    Seleccionar
                                                </button>
                                            )}
                                            <>
                                                <button
                                                    onClick={() => handleEdit(fact.idfacturador)}
                                                    className={`bg-yellow-400 hover:bg-yellow-500 ${styleButton}`}
                                                >
                                                    Editar
                                                </button>
                                                <button
                                                    onClick={() => handleCulminar(fact.idfacturador)}
                                                    className={`bg-red-500 hover:bg-red-600 ${styleButton}`}
                                                >
                                                    Culminar
                                                </button>
                                            </>
                                        </div>
                                    </td>
                                </tr>
                            ))}
                        </tbody>
                    </table>
                </div>

                {/* Paginación */}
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

            {/* Modales */}
            <ModalsCrearFacturador
                isOpen={modalCrearFacturadorOpen}
                onClose={() => setModalCrearFacturadorOpen(false)}
                onSuccess={fetchFacturadores}
            />
            <ModalEditarFacturador
                isOpen={modalEditarFacturadorOpen}
                onClose={() => setModalEditarFacturadorOpen(false)}
                id={idFacturador}
                onSuccess={fetchFacturadores}
            />
            <ModalError isOpen={!!errorMessage} onClose={()=>setErrorMessage("")} message={errorMessage}/>
            <ModalSuccess isOpen={!!successMessage} onClose={()=>setSuccessMessage("")} message={successMessage}/>

            {/* Modal de Reporte de Facturadores */}
            {mostrarReporte && datosReporte && datosReporte.datosReporte && datosReporte.datosReporte.reporte && (
                <ReportListFacturator
                    reporte={datosReporte.datosReporte.reporte}
                    onClose={() => setMostrarReporte(false)}
                    onDownloadPDF={handleDownloadPDF}
                />
            )}
        </div>
    );
};

export default ListarFacturadores;
