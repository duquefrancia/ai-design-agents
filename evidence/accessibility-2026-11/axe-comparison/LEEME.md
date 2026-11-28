# S1.B · Comparación con axe

- **Tabla y lectura:** `tabla.md`.
- **axe:** `pantalla-firma.axe.json` (salida completa) y `resumen.txt`. axe-core 4.14.1 vía @axe-core/playwright 4.14.0, Chromium headless de Playwright, en el contenedor de Claude, 22 nov 2026. Misma configuración que S1.C: etiquetas `wcag2a`, `wcag2aa`, `wcag21a`, `wcag21aa`, `wcag22aa`; vista de 390 × 844 px; sin reglas desactivadas.
- **Cómo reproducirlo (CA7):** copiar `demo/pantalla-firma.html` a una carpeta vacía y ejecutar `node evals/precision/axe/axe-json.js <carpeta> <carpeta-de-salida>` (requiere `npm install playwright @axe-core/playwright`).
- **Agente:** `bash evals/examen-accesibilidad.sh firma` desde la Terminal normal; evidencia en `evals/archivo/accesibilidad/comparacion-axe/pantalla-firma/ejecucion-1/`.

## Huellas sha256
- `demo/pantalla-firma.html`: `351d74a210ea608c0876fc74d9a4c70d65f7da91719e9ae04c39946737f48b47` (entrada)
- `pantalla-firma.axe.json`: `94c67a042aa22aac3189f37d083f5af77eeb603fc60266ef8e133b798dc087d7`
- `resumen.txt`: `bdfabbd837b6ce3d920d2bee35ea34edb38ef9b60323010a04338f3a90d482a3`
