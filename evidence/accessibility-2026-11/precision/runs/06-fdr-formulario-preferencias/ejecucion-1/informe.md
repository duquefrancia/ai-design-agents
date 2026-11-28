Tengo los contrastes calculados y la versión del plugin. Escribo el informe.

# Auditoría de accesibilidad · Preferencias de búsqueda (agente de empleo)

## 1. Estado de aprobación
**No apto** · 🔴 4 · Crítico: 1 · 🟠 3 · Mayor: 4 · 🟡 2 · Moderado: 1 · ⚪ 1 · Leve: 0

**Motivo:** 6 incumplimientos A/AA confirmados y 3 líneas rojas.

**Líneas rojas:**
- **Error comunicado solo con color.** `#rol.invalido` solo cambia el borde a rojo. No hay texto ni `aria-invalid`.
- **Estado comunicado solo con color.** El interruptor `.sw` no tiene pulgar. Activado y desactivado solo se distinguen por el color.
- **Datos borrados sin deshacer.** `button[type=reset]` borra el formulario entero sin confirmación ni opción de deshacer.

**Resumen:** quien usa lector de pantalla no sabe que «Rol que buscas» tiene un error, ni oye la etiqueta del campo de salario. El interruptor y el botón de información son demasiado pequeños para tocarlos con fiabilidad. El botón «Restablecer» tiene un contraste de 2,06:1.

## 2. Entrada, alcance y trazabilidad
- **Tipo de entrada:** HTML + CSS en línea, sin JavaScript.
- **Plataforma:** web.
- **Alcance:** 1 pantalla, en estado inicial y con el campo «Rol» marcado como erróneo.
- **Trazabilidad:** fecha 2026-11-20 · skill auditing-accessibility 0.8.0 · objeto evaluado `pantallas/06-fdr-formulario-preferencias.html` · responsable de la revisión: pendiente de asignar.

## 3. Hallazgos
| # | Criterio WCAG | Elemento | Evidencia | Severidad | Arreglo |
|---|---|---|---|---|---|
| 1 | 1.4.1 Uso del color · 3.3.1 Identificación de errores · 3.3.2 Etiquetas o instrucciones | `input#rol.invalido` | El error solo se ve en el borde (`2px solid #a8221a` en lugar de `1px #858585`). No hay mensaje, `aria-invalid` ni `aria-describedby`. Tampoco se indica que el campo sea obligatorio. Línea roja. | 🔴 4 · Crítico | Añadir un mensaje de texto bajo el campo, por ejemplo «Escribe el rol que buscas», con icono. Vincularlo con `aria-describedby` y poner `aria-invalid="true"`. Indicar «(obligatorio)» en la etiqueta y añadir `required`. [rápido] |
| 2 | 1.3.1 Información y relaciones · 4.1.2 Nombre, función, valor | `input#salario` | La etiqueta visible es `<p class="etiqueta">`, no un `<label>`. El campo no tiene nombre accesible: solo tiene la descripción (`aria-describedby`). El lector anuncia «campo de texto», sin etiqueta. | 🟠 3 · Mayor | Cambiar el `<p class="etiqueta">` por `<label for="salario">`. [rápido] |
| 3 | 1.4.3 Contraste mínimo | `.btn-secundario` «Restablecer» | El texto `#f29bbf` sobre `#ffffff` da 2,06:1. Es texto de 14 px, que cuenta como texto normal y necesita 4,5:1. | 🟠 3 · Mayor | Usar el token `--fdr-color-text-accent` (`#b51f64`), que da 6,28:1, o el token de texto de la acción secundaria si existe. Quitar el hex suelto. [rápido] |
| 4 | 1.4.1 Uso del color · 1.4.11 Contraste sin texto | `button.sw[role=switch]` | El estado solo se distingue por el color: `#858585` cuando está desactivado y `#b51f64` cuando está activado. Entre los dos estados hay 1,70:1. No hay pulgar ni texto de estado. Línea roja. | 🟠 3 · Mayor | Usar el componente de interruptor del sistema, con pulgar desplazado según el estado y, a ser posible, el texto «Sí/No» visible. Si no existe, especificarlo con el design system. [medio] |
| 5 | 2.5.8 Tamaño del objetivo (mínimo) | `button.sw` | Mide 16×10 px y está a 2 px de `.info`. No cumple la excepción de espaciado: entre los centros hay 18 px y harían falta 24. Es el control principal de la sección «Modalidad». | 🟠 3 · Mayor | Área táctil de ≥ 24×24 px. Recomendado 44×44 px, en línea con iOS/Android. [rápido] |
| 6 | 2.5.8 Tamaño del objetivo (mínimo) | `button.info` «Qué cuenta como remoto» | Mide 16×16 px con 2 px de separación respecto al interruptor. Es fácil activar uno en lugar del otro. | 🟡 2 · Moderado | Área de ≥ 24×24 px y separación de ≥ 8 px respecto al interruptor. [rápido] |

**Comprobado sin problemas (🟢 0):**
- Foco visible en controles y botones: 2 px de `#b51f64` con desplazamiento de 2 px sobre blanco, 6,28:1.
- Contrastes que pasan:
  - Texto de ayuda `#6b6b6b`: 5,33:1.
  - Sobrelínea `#b51f64`: 6,28:1.
  - Botón primario `#f2f2f0` sobre `#111111`: 16,85:1.
  - Borde de los controles `#858585`: 3,69:1.
  - Borde de error `#a8221a`: 7,22:1.
  - Icono de información `#111111`: 18,88:1.
- Estructura de la página:
  - `lang="es"` y `<title>` descriptivo.
  - Un solo `h1` y landmark `main`.
  - `label` asociados en «Rol» y «País».
  - `fieldset`/`legend` en «Modalidad».
  - El interruptor toma su nombre de `aria-labelledby`.
  - El icono SVG lleva `aria-hidden`.

**No aplica:** 1.2.x (no hay audio ni vídeo), 2.2.x (no hay límites de tiempo en el código), 3.3.8 (no hay autenticación).

## 4. Riesgos de producto (fuera de WCAG)
No son incumplimientos WCAG y no cambian el estado de aprobación. Si deben bloquear la aprobación general lo decide el orquestador o el quality gate de producto.

| # | Lente | Elemento | Evidencia | Severidad | Categoría de riesgo | Arreglo |
|---|---|---|---|---|---|---|
| R1 | Pérdida de datos | `button[type=reset]` «Restablecer» | Borra todos los campos sin confirmar ni deshacer. Está junto a «Guardar», con el mismo tamaño. Línea roja de la skill. | 🟡 2 · Moderado | Operativo | Quitar el reset o pedir confirmación. Alternativa: ofrecer «Deshacer» tras restablecer. Separarlo visualmente de la acción primaria. [medio] |
| R2 | Filtro automático | `input#salario` | «El agente descarta las ofertas que publiquen un salario menor». No se indica el formato esperado: separador de miles, si «30k» vale, ni si es bruto mensual o anual más allá de la etiqueta. Hipótesis: si la cifra se interpreta mal, se descartan ofertas válidas sin aviso. | 🟡 2 · Moderado | Operativo | Indicar el formato en la ayuda, por ejemplo «Ej.: 30000», y validarlo. Pregunta abierta para negocio: ¿se avisa de cuántas ofertas se descartan? [medio] |

## 5. No verificable
- **Comportamiento del interruptor.** No hay JavaScript, así que `aria-checked` no cambia al activarlo. Si es un prototipo, hay que comprobar que el estado se actualiza y se anuncia (4.1.2). Si es el código final, el control no funciona para nadie.
- **Botón `.info`.** No hay contenido asociado ni `aria-expanded`/`aria-controls`. Falta comprobar qué muestra y si se puede cerrar con teclado (1.4.13, 2.1.2).
- **Resultado de «Guardar preferencias».** No hay mensaje de éxito ni de error en la entrada (4.1.3). Falta la pantalla o el estado posterior.
- **Reflow a 320 px y zoom al 200 %.** El CSS lo hace probable (`max-width` y `flex-wrap`), pero hay que comprobarlo en el navegador (1.4.10, 1.4.4).
- **Anuncio real con NVDA/VoiceOver.** Requiere una prueba en vivo.

## 6. Prueba con personas usuarias de tecnologías de apoyo
- **Con lector de pantalla:** rellenar el formulario y enviarlo. ¿Se entera de que «Rol» tiene un error y de cómo corregirlo? ¿Oye «Salario mínimo bruto anual» al llegar al campo?
- **Solo con teclado:** activar y desactivar «Solo ofertas en remoto». ¿El estado cambia y se anuncia?
- **Con táctil y temblor o poca precisión:** pulsar el interruptor sin activar el botón de información.
- **Con visión cromática alterada o baja visión:** distinguir si el interruptor está activado y leer «Restablecer».

## 7. Evidencia necesaria
| Qué falta exactamente | Criterio A/AA que permite decidir | Cómo resolverlo |
|---|---|---|
| El script del interruptor y del botón de información | 4.1.2, 2.1.1, 1.4.13 | Entregar el JavaScript o el prototipo funcional. |
| El estado tras enviar, de éxito y de error | 4.1.3, 3.3.1 | Entregar las pantallas o el marcado del resultado. |
| Una prueba en el navegador a 320 px y al 200 % | 1.4.10, 1.4.4 | Probar en Chrome/Safari y adjuntar capturas. |

## 8. Observaciones
- **Texto «Solo ofertas en remoto»:** es un `<span>` y no activa el interruptor al pulsarlo. Recomiendo que todo el texto sea área de activación.
- **Botones:** usan `text-transform: uppercase` y `letter-spacing: .08em`. Pasan, pero en minúsculas se leen mejor.

---

Un incumplimiento es 🔴 4 · Crítico y no se arregla en un minuto, pero los arreglos 1, 2, 3, 5 y 6 son [rápido]. Lo que más trabajo requiere es el interruptor (#4) y la decisión sobre «Restablecer» (R1).
