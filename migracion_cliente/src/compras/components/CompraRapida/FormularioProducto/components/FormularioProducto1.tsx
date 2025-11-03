'use client';

import { useState } from 'react';
import { NumericFormat } from "react-number-format";
import ModalSeleccionarCategoria from '../../../../../productos/components/ModalsProductos/ModalSeleccionarCategoria';

interface FormData {
    nombre_producto: string;
    precio_compra: string;
    precio_compra_caja: string;
    cod_barra: string;
    precio_venta: string;
    precio_venta_caja: string;
    unidad_medida: string;
    iva: string;
    idcategoria: string;
    cantidad: string;
    cant_p_caja: string;
    cant_cajas: string;
    fecha_vencimiento: string;
    ubicacion: string;
}

interface Props {
    optionSelectedByBox?: string;
    setOpcionSeleccionada: (value: string) => void;
    setModalShowOptionCostBuy: (value: string) => void;
    form: FormData;
    onFormChange: (form: FormData, campo?: string) => void;
    categoriaSeleccionada: any;
    onCategoriaSelect: (categoria: any) => void;
}

const FormularioProducto1 = ({ setOpcionSeleccionada, optionSelectedByBox, setModalShowOptionCostBuy, form, onFormChange, categoriaSeleccionada, onCategoriaSelect }: Props) => {
    const [showCategoriaModal, setShowCategoriaModal] = useState(false);

    const handleChange = (e: any) => {
        const { name, value } = e.target;

        if (name === 'unidad_medida' && value === 'CAJA') {
            setModalShowOptionCostBuy("CAJA");
        } else if (name === 'unidad_medida' && value !== 'CAJA') {
            setModalShowOptionCostBuy("");
            setOpcionSeleccionada("");
        }

        let formActualizado = {
            ...form,
            [name]: value
        };

        // Limpiar campos específicos de cajas cuando no sea CAJA
        if (name === 'unidad_medida' && value !== 'CAJA') {
            formActualizado = {
                ...formActualizado,
                cant_cajas: '',
                cant_p_caja: '',
                precio_venta_caja: ''
            };
        }

        onFormChange(formActualizado);
    };

const handleNumericChange = (field: keyof FormData, value: string) => {
    const formActualizado = {
        ...form,
        [field]: value
    };
    // ✅ IMPORTANTE: Pasar el campo modificado como segundo parámetro
    onFormChange(formActualizado, field);
};
    return (
        <>
            {/* Header */}
            <div className="mb-6 border-b border-gray-200 pb-4">
                <h3 className="text-lg font-semibold text-gray-900">Agregar Nuevo Producto</h3>
                <p className="text-sm text-gray-600 mt-1">Complete la información del producto a registrar</p>
            </div>

            {/* Información Básica */}
            <div className="mb-6">
                <h4 className="text-md font-medium text-gray-800 mb-4 flex items-center">
                    <span className="bg-blue-100 text-blue-700 rounded-full w-6 h-6 flex items-center justify-center text-sm font-bold mr-2">1</span>
                    Información Básica
                </h4>
                <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
                    <div className="lg:col-span-2">
                        <label className="block text-sm font-medium text-gray-700 mb-2">
                            Nombre del Producto <span className="text-red-500">*</span>
                        </label>
                        <input
                            type="text"
                            name="nombre_producto"
                            value={form.nombre_producto}
                            onChange={handleChange}
                            placeholder="Ej: Producto X"
                            className="w-full border border-gray-300 rounded-lg px-4 py-2.5 focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                        />
                    </div>

                    <div>
                        <label className="block text-sm font-medium text-gray-700 mb-2">
                            Código de Barras
                        </label>
                        <input
                            type="text"
                            name="cod_barra"
                            value={form.cod_barra}
                            onChange={handleChange}
                            placeholder="7891000053508"
                            className="w-full border border-gray-300 rounded-lg px-4 py-2.5 focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                        />
                    </div>

                    <div>
                        <label className="block text-sm font-medium text-gray-700 mb-2">
                            Categoría <span className="text-red-500">*</span>
                        </label>
                        <button
                            type="button"
                            onClick={() => setShowCategoriaModal(true)}
                            className="w-full border border-gray-300 rounded-lg px-4 py-2.5 bg-white hover:bg-gray-50 text-left focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                        >
                            {categoriaSeleccionada ? categoriaSeleccionada.categoria : 'Seleccionar Categoría'}
                        </button>
                    </div>

                    <div>
                        <label className="block text-sm font-medium text-gray-700 mb-2">
                            Ubicación
                        </label>
                        <input
                            type="text"
                            name="ubicacion"
                            value={form.ubicacion}
                            onChange={handleChange}
                            placeholder="Estante A1"
                            className="w-full border border-gray-300 rounded-lg px-4 py-2.5 focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                        />
                    </div>
                </div>
            </div>

            {/* Precios y Configuración */}
            <div className="mb-1">
                <h4 className="text-md font-medium text-gray-800 mb-4 flex items-center">
                    <span className="bg-green-100 text-green-700 rounded-full w-6 h-6 flex items-center justify-center text-sm font-bold mr-2">2</span>
                    Precios y Configuración
                </h4>
                <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-5 gap-4">
                    {/* Unidad de Medida */}
                    <div>
                        <label className="block text-sm font-medium text-gray-700 mb-2">
                            Unidad de Medida <span className="text-red-500">*</span>
                        </label>
                        <select
                            name="unidad_medida"
                            value={form.unidad_medida}
                            onChange={handleChange}
                            className="w-full border border-gray-300 rounded-lg px-4 py-2.5 bg-white focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                        >
                            <option value="">Seleccionar</option>
                            <option value="KG">Kilogramo (KG)</option>
                            <option value="UNIDAD">Unidad</option>
                            <option value="PAQUETE">Paquete</option>
                            <option value="CAJA">Caja</option>
                            <option value="LITRO">Litro (L)</option>
                        </select>
                    </div>

                    {/* IVA */}
                    <div>
                        <label className="block text-sm font-medium text-gray-700 mb-2">
                            IVA <span className="text-red-500">*</span>
                        </label>
                        <select
                            name="iva"
                            value={form.iva}
                            onChange={handleChange}
                            className="w-full border border-gray-300 rounded-lg px-4 py-2.5 bg-white focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                        >
                            <option value="">Seleccionar</option>
                            <option value="0">Exenta</option>
                            <option value="5">5%</option>
                            <option value="10">10%</option>
                        </select>
                    </div>

                    {/* Precio de Compra */}
                    <div>
                        <label className="block text-sm font-medium text-gray-700 mb-2">
                            {optionSelectedByBox === "caja_total" ? "Precio Compra Caja*" : "Precio Compra und.*"}
                        </label>
                        <NumericFormat
                            value={optionSelectedByBox === "caja_total" ? form.precio_compra_caja : form.precio_compra}
                            thousandSeparator="."
                            decimalSeparator=","
                            decimalScale={2}
                            fixedDecimalScale={false}
                            allowNegative={false}
                            onValueChange={(values) => {
                                handleNumericChange(optionSelectedByBox === "caja_total" ? 'precio_compra_caja' : 'precio_compra', values.value || '');
                            }}
                            placeholder="0,00"
                            className="w-full border border-gray-300 rounded-lg px-4 py-2.5 focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                        />
                    </div>

                    {/* Precio de Venta Unitario */}
                    <div>
                        <label className="block text-sm font-medium text-gray-700 mb-2">
                            {form.unidad_medida === 'CAJA' ? 'Precio Venta und.*' : 'Precio Venta*'}
                        </label>
                        <NumericFormat
                            value={form.precio_venta}
                            thousandSeparator="."
                            decimalSeparator=","
                            decimalScale={2}
                            fixedDecimalScale={false}
                            allowNegative={false}
                            onValueChange={(values) => {
                                handleNumericChange('precio_venta', values.value || ''); console.log(values.value);
                            }}
                            placeholder="0,00"
                            className="w-full border border-gray-300 rounded-lg px-4 py-2.5 focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                        />
                    </div>

                    {/* Precio de Venta por Caja - Solo visible cuando es CAJA */}
                    {form.unidad_medida === 'CAJA' ? (
                        <div>
                            <label className="block text-sm font-medium text-gray-700 mb-2">
                                Precio Venta Caja
                            </label>
                            <NumericFormat
                                value={form.precio_venta_caja}
                                thousandSeparator="."
                                decimalSeparator=","
                                decimalScale={2}
                                fixedDecimalScale={false}
                                allowNegative={false}
                                onValueChange={(values) => {
                                    handleNumericChange('precio_venta_caja', values.value || '');
                                }}
                                placeholder="0,00"
                                className="w-full border border-gray-300 rounded-lg px-4 py-2.5 focus:ring-2 focus:ring-green-500 focus:border-green-500"
                            />
                            <p className="text-xs text-gray-500 mt-1">Calc. automático</p>
                        </div>
                    ) : (
                        // Espacio vacío cuando no es CAJA para mantener el grid balanceado
                        <div></div>
                    )}
                </div>
            </div>

            {/* Modal de Categoría */}
            <ModalSeleccionarCategoria
                isOpen={showCategoriaModal}
                onClose={() => setShowCategoriaModal(false)}
                onSelect={(categoria: any) => {
                    onCategoriaSelect(categoria);
                    setShowCategoriaModal(false);
                }}
            />
        </>
    );
};

export default FormularioProducto1;