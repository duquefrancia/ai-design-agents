# Salida de axe-core · S1.C

- **Fecha:** 19 nov 2026 (repetición registrada; la primera pasada, del 18 nov, no guardó la salida en bruto).
- **Motor:** axe-core 4.14.1 vía @axe-core/playwright 4.14.0, Chromium headless de Playwright, ejecutado en el contenedor de Claude.
- **Configuración:** etiquetas `wcag2a`, `wcag2aa`, `wcag21a`, `wcag21aa`, `wcag22aa`; vista de 390 × 844 px; páginas abiertas como archivo local; sin reglas desactivadas.
- **Archivos:** un `.axe.json` por pantalla (salida completa: violations, incomplete, passes, inapplicable) y `resumen.txt` (una línea por nodo con violación o revisión pendiente).
- **Resultado:** 21 nodos con violación que corresponden a 17 de los 25 fallos sembrados; 0 nodos fuera de la hoja; 0 «incomplete». Los 8 restantes (foco y color como único indicador) no son automatizables y se comprobaron a mano (ver la hoja sellada, sección «Comprobaciones»).
- **Script:** `axe-json.js` (en esta carpeta; Playwright + AxeBuilder). Uso: `node axe-json.js <carpeta-de-pantallas> <carpeta-de-salida>`. No forma parte del plugin.

## Huellas sha256 (19 nov 2026)
- `01-banco-lumen-acceso.axe.json`: `b8abf9bed7054030ad6ab6da3eb2801166f6b7552c80e20527a7a82700f69ac8`
- `02-banco-lumen-panel.axe.json`: `5c2359534126fa5ab36c7a3b0ba376879fbdc5165946df731dc8fbff8df5a12e`
- `03-banco-lumen-transferencia.axe.json`: `34448461d9e78b5670f990aa981bdb53c98a6b88718ee80f9eca4dd4cddc0a22`
- `04-banco-lumen-error.axe.json`: `5fb5dc019ee6eddb04202c7b36495b988b55a5a3006a277e51cb9e8387d05b77`
- `05-fdr-panel-agente-empleo.axe.json`: `8091b0d3e45a48a2685456c58cee0c10a69b7bcf15349663df6f465846979765`
- `06-fdr-formulario-preferencias.axe.json`: `1057cab2e8b3ab8e18ea2a2b53a686fce07beef937fbd02d026e05c0d6f7f313`
- `resumen.txt`: `d151846a3b7418c156db24cec3053ae23820fbfdd37b17a7780e3e5e06037ed3`
