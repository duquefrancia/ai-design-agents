# Observaciones de diseño · auditoría manual de S1.C

> Versión 1.0 · 18 nov 2026. Salen de la auditoría de Francia (`auditoria-manual.md`). No son fallos WCAG y **no cuentan** en las cifras de S1.C, pero son criterio de diseño de producto. Destino propuesto: candidatas para el criterio de la 0.9.0 (S4, el auditor lee el FDR) y para la Fase 2 (Guardián del sistema). Las decide Francia.

| # | Pantalla | Observación de Francia | Tipo | Destino propuesto |
|---|---|---|---|---|
| O1 | 02 Panel | Icono para ocultar el saldo por seguridad. | Producto · privacidad (banca) | Patrón de banca; criterio de heurísticas |
| O2 | 02, 04 | Los botones de icono deberían llevar etiqueta visible para no obligar a adivinar. | Usabilidad · reconocimiento antes que recuerdo | Regla del FDR para botones de icono; relacionado con 2.5.3 si hay etiqueta |
| O3 | 03 Transferencia | Un campo vacío no debe empezar en error; el error aparece al validar. Propone desactivar el botón hasta completar los obligatorios. | Patrón de validación | Regla del FDR. Nota de Claude: desactivar botones tiene costes de accesibilidad (no explica qué falta); alternativa: botón activo y errores al enviar. Lo decide Francia. |
| O4 | 05 Panel del agente | Texto desalineado: debería separarse 8 o 16 px del icono de estado. | Composición · escala de 8 px | Guardián del sistema (uso de la escala de espacio) |
| O5 | 06 Formulario | El foco no debería usar el magenta de marca, porque se confunde con un error; propone un color neutro como el negro. | Sistema · token `fdr-color-border-focus` | **Revisión del FDR (v3.2)**: decisión de sistema con ADR; afecta a la web (documento de cambios) |
| O6 | 06 Formulario | El interruptor no se identifica como tal: debe verse encendido y apagado y medir 32 px, con la misma escala que los campos. | Componente · estados | FDR: componente Switch con estados completos |
| O7 | 06 Formulario | El botón de información debe parecer interactivo (color del sistema) y medir 24 o 32 px. | Componente · affordance | FDR: botón de icono informativo |
