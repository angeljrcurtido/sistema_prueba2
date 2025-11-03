import jsreport from 'jsreport';
import { reportListFacturador } from './template/reportListFacturador.js';
import db from '../db.js';
import { formatHelper } from './reportIngreso.js';

const templates = {
  "t1": reportListFacturador
};

const jsreportInstance = jsreport({
  extensions: { express: { enabled: false } },
  allowLocalFilesAccess: true,
});

await jsreportInstance.init();

// Función auxiliar para obtener el template seleccionado
const getSelectedTemplate = async () => {
  return new Promise((resolve, reject) => {
    db.query(
      `SELECT valor FROM configuracion WHERE clave = 'selectedTemplate' LIMIT 1`,
      (err, results) => {
        if (err) return reject(err);
        resolve(results[0]?.valor || 't1');
      }
    );
  });
};

export const generateReportListFacturador = async (dataReport) => {
  try {
    const selected = await getSelectedTemplate();
    const templateHTML = templates[selected] || templates["t1"];

    const result = await jsreportInstance.render({
      template: {
        content: templateHTML,
        engine: 'handlebars',
        recipe: 'chrome-pdf',
        helpers: formatHelper,
        chrome: {
          printBackground: true,
          marginTop: '0cm',
          marginBottom: '0cm',
        },
      },
      data: dataReport,
    });

    return result.content.toString('base64');
  } catch (err) {
    console.error('❌ Error al generar reporte de facturadores:', err.message);
    return null;
  }
};
