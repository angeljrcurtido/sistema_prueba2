import React, { useState } from "react";
import { crearUsuario } from "../../services/usuarios";
import ModalSuccess from "../../components/ModalSuccess";
import ModalAdvert from "../../components/ModalAdvert";
import ModalError from "../../components/ModalError";

interface RegisterUser {
  login: string;
  password: string;
  acceso: string;
  estado: string;
  nombre: string;
  apellido: string;
  telefono: string;
}

const initialValue: RegisterUser = {
  login: "",
  password: "",
  acceso: "",
  estado: "",
  nombre: "",
  apellido: "",
  telefono: "",
};

interface RegistrarUser {
  onSuccess?: () => void;
}

const RegisterUser: React.FC<RegistrarUser> = ({ onSuccess }) => {
  const [registerUser, setRegisterUser] = useState<RegisterUser>(initialValue);
  const [loading, setLoading] = useState(false);
  
  // Estados para los modales
  const [showSuccessModal, setShowSuccessModal] = useState(false);
  const [showAdvertModal, setShowAdvertModal] = useState(false);
  const [showErrorModal, setShowErrorModal] = useState(false);
  const [modalMessage, setModalMessage] = useState("");

  const handleChange = (
    e: React.ChangeEvent<HTMLInputElement | HTMLSelectElement>
  ) => {
    const { name, value } = e.target;
    setRegisterUser((prev) => ({
      ...prev,
      [name]: value,
    }));
  };

  const validateForm = (): boolean => {
    // Validar que todos los campos estén completos
    if (!registerUser.login.trim()) {
      setModalMessage("Por favor, ingrese un nombre de usuario");
      setShowAdvertModal(true);
      return false;
    }
    if (!registerUser.password.trim()) {
      setModalMessage("Por favor, ingrese una contraseña");
      setShowAdvertModal(true);
      return false;
    }
    if (registerUser.password.length < 6) {
      setModalMessage("La contraseña debe tener al menos 6 caracteres");
      setShowAdvertModal(true);
      return false;
    }
    if (!registerUser.nombre.trim()) {
      setModalMessage("Por favor, ingrese el nombre");
      setShowAdvertModal(true);
      return false;
    }
    if (!registerUser.apellido.trim()) {
      setModalMessage("Por favor, ingrese el apellido");
      setShowAdvertModal(true);
      return false;
    }
    if (!registerUser.telefono.trim()) {
      setModalMessage("Por favor, ingrese el teléfono");
      setShowAdvertModal(true);
      return false;
    }
    if (!registerUser.acceso) {
      setModalMessage("Por favor, seleccione el tipo de acceso");
      setShowAdvertModal(true);
      return false;
    }
    if (!registerUser.estado) {
      setModalMessage("Por favor, seleccione el estado");
      setShowAdvertModal(true);
      return false;
    }
    return true;
  };

  const postRegister = async (e: React.FormEvent) => {
    e.preventDefault();
    
    // Validar formulario antes de enviar
    if (!validateForm()) {
      return;
    }

    setLoading(true);

    try {
      const res = await crearUsuario(registerUser);
      console.log(res.data);
      
      // Mostrar modal de éxito
      setModalMessage("Usuario creado correctamente");
      setShowSuccessModal(true);
      
      // Limpiar formulario
      setRegisterUser(initialValue);
    } catch (error: any) {
      console.error(error);
      
      // Mostrar modal de error
      const errorMessage = error?.response?.data?.message || 
                          error?.message || 
                          "Error al crear el usuario. Intente nuevamente.";
      setModalMessage(errorMessage);
      setShowErrorModal(true);
    } finally {
      setLoading(false);
    }
  };

  const handleSuccessClose = () => {
    setShowSuccessModal(false);
    // Ejecutar callback después de cerrar el modal
    setTimeout(() => {
      onSuccess?.();
    }, 300);
  };

  return (
    <>
      <div className="max-w-md mx-auto p-6">
        <div className="bg-white rounded-lg shadow-lg p-8">
          {/* Header */}
          <div className="mb-6">
            <h2 className="text-2xl font-bold text-gray-800 text-center">
              Registro de Usuario
            </h2>
            <p className="text-gray-500 text-center text-sm mt-2">
              Complete el formulario para crear un nuevo usuario
            </p>
          </div>

          {/* Form */}
          <form onSubmit={postRegister} className="space-y-4">
            {/* Login */}
            <div>
              <label
                htmlFor="login"
                className="block text-sm font-medium text-gray-700 mb-1"
              >
                Usuario <span className="text-red-500">*</span>
              </label>
              <input
                type="text"
                id="login"
                name="login"
                value={registerUser.login}
                onChange={handleChange}
                placeholder="Ingrese el nombre de usuario"
                className="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent outline-none transition"
              />
            </div>

            {/* Password */}
            <div>
              <label
                htmlFor="password"
                className="block text-sm font-medium text-gray-700 mb-1"
              >
                Contraseña <span className="text-red-500">*</span>
              </label>
              <input
                type="password"
                id="password"
                name="password"
                value={registerUser.password}
                onChange={handleChange}
                placeholder="Mínimo 6 caracteres"
                className="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent outline-none transition"
              />
            </div>

            {/* Nombre y Apellido en Grid */}
            <div className="grid grid-cols-2 gap-4">
              <div>
                <label
                  htmlFor="nombre"
                  className="block text-sm font-medium text-gray-700 mb-1"
                >
                  Nombre <span className="text-red-500">*</span>
                </label>
                <input
                  type="text"
                  id="nombre"
                  name="nombre"
                  value={registerUser.nombre}
                  onChange={handleChange}
                  placeholder="Nombre"
                  className="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent outline-none transition"
                />
              </div>

              <div>
                <label
                  htmlFor="apellido"
                  className="block text-sm font-medium text-gray-700 mb-1"
                >
                  Apellido <span className="text-red-500">*</span>
                </label>
                <input
                  type="text"
                  id="apellido"
                  name="apellido"
                  value={registerUser.apellido}
                  onChange={handleChange}
                  placeholder="Apellido"
                  className="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent outline-none transition"
                />
              </div>
            </div>

            {/* Teléfono */}
            <div>
              <label
                htmlFor="telefono"
                className="block text-sm font-medium text-gray-700 mb-1"
              >
                Teléfono <span className="text-red-500">*</span>
              </label>
              <input
                type="text"
                id="telefono"
                name="telefono"
                value={registerUser.telefono}
                onChange={handleChange}
                placeholder="Ej: +595 981 234567"
                className="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent outline-none transition"
              />
            </div>

            {/* Acceso y Estado en Grid */}
            <div className="grid grid-cols-2 gap-4">
              <div>
                <label
                  htmlFor="acceso"
                  className="block text-sm font-medium text-gray-700 mb-1"
                >
                  Tipo de Acceso <span className="text-red-500">*</span>
                </label>
                <select
                  id="acceso"
                  name="acceso"
                  value={registerUser.acceso}
                  onChange={handleChange}
                  className="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent outline-none transition bg-white"
                >
                  <option value="">Seleccionar</option>
                  <option value="admin">Administrador</option>
                  <option value="usuario">Usuario</option>
                </select>
              </div>

              <div>
                <label
                  htmlFor="estado"
                  className="block text-sm font-medium text-gray-700 mb-1"
                >
                  Estado <span className="text-red-500">*</span>
                </label>
                <select
                  id="estado"
                  name="estado"
                  value={registerUser.estado}
                  onChange={handleChange}
                  className="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent outline-none transition bg-white"
                >
                  <option value="">Seleccionar</option>
                  <option value="activo">Activo</option>
                  <option value="inactivo">Inactivo</option>
                </select>
              </div>
            </div>

            {/* Submit Button */}
            <button
              type="submit"
              disabled={loading}
              className={`w-full py-3 px-4 rounded-lg font-medium text-white transition-all duration-200 ${
                loading
                  ? "bg-gray-400 cursor-not-allowed"
                  : "bg-blue-600 hover:bg-blue-700 active:scale-95"
              }`}
            >
              {loading ? (
                <span className="flex items-center justify-center">
                  <svg
                    className="animate-spin -ml-1 mr-3 h-5 w-5 text-white"
                    xmlns="http://www.w3.org/2000/svg"
                    fill="none"
                    viewBox="0 0 24 24"
                  >
                    <circle
                      className="opacity-25"
                      cx="12"
                      cy="12"
                      r="10"
                      stroke="currentColor"
                      strokeWidth="4"
                    ></circle>
                    <path
                      className="opacity-75"
                      fill="currentColor"
                      d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"
                    ></path>
                  </svg>
                  Guardando...
                </span>
              ) : (
                "Registrar Usuario"
              )}
            </button>
          </form>
        </div>
      </div>

      {/* Modales */}
      <ModalSuccess
        isOpen={showSuccessModal}
        onClose={handleSuccessClose}
        message={modalMessage}
      />

      <ModalAdvert
        isOpen={showAdvertModal}
        onClose={() => setShowAdvertModal(false)}
        message={modalMessage}
      />

      <ModalError
        isOpen={showErrorModal}
        onClose={() => setShowErrorModal(false)}
        message={modalMessage}
      />
    </>
  );
};

export default RegisterUser;