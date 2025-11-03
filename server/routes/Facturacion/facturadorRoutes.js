import express from 'express';
import {
  createFacturador,
  getAllFacturadores,
  getFacturadorById,
  updateFacturador,
  culminarFacturador,
  deleteFacturador,
  getReporteFacturadoresData,
  generateReporteFacturadoresPDF
} from '../../controllers/facturadorController.js';

const router = express.Router();

// ✅ Endpoints de reportes (deben ir antes de las rutas con parámetros)
router.get('/reporte/data', getReporteFacturadoresData);
router.get('/reporte/pdf', generateReporteFacturadoresPDF);

// ✅ Endpoints CRUD
router.post('/', createFacturador);
router.get('/', getAllFacturadores);
router.get('/:id', getFacturadorById);
router.put('/:id', updateFacturador);
router.put('/culminar/:id', culminarFacturador);
router.delete('/:id', deleteFacturador);

export default router;
