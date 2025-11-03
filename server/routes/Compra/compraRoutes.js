import express from 'express';
import {
  getComprasPorMes,
  createCompra,
  getCompras,
  getCompraById,
  deleteCompra,
  getResumenComprasDia,
  getComprasCajero,
  getReporteComprasData,
  generateReporteComprasPDF
} from '../../controllers/Compras/compraController.js';
import { authMiddleware, requireRol } from '../../middlewares/authMiddleware.js';

const router = express.Router();
router.use(authMiddleware);

router.use(requireRol(['Administrador', 'Cajero']));

// Rutas de reportes (deben ir antes de las rutas con parámetros)
router.get('/reporte/data', getReporteComprasData);
router.get('/reporte/pdf', generateReporteComprasPDF);

router.get('/listado-por-mes', getComprasPorMes);
router.get('/listadopaginado', getComprasCajero);
router.get('/resumen-dia', getResumenComprasDia);
router.get('/', getCompras);

router.get('/:id', getCompraById);
router.post('/', createCompra);
router.delete('/:id', deleteCompra);


export default router;
