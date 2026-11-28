# Auditoría de accesibilidad · Acceso a Banco Lumen (web)

## 1. Estado de aprobación
**No apto** · 🔴 4 · Crítico: 1 · 🟠 3 · Mayor: 2 · 🟡 2 · Moderado: 1 · ⚪ 1 · Leve: 0

**Motivo:** hay cuatro incumplimientos A/AA confirmados y una línea roja.

**Línea roja: foco invisible en «Entrar».** La regla `.btn:focus{outline:none}` quita el contorno del botón. La regla `:focus-visible` de la línea 27 no incluye `.btn`, así que no queda ningún indicador alternativo.

**Resumen:** quien usa teclado no ve cuándo está en el botón «Entrar». Un lector de pantalla anuncia el campo de contraseña sin nombre. El texto de ayuda del usuario no tiene contraste suficiente. Los cuatro arreglos son [rápido].

**Cumplimiento:** la pantalla da acceso a la banca y trata datos personales (DNI o NIE). Los hallazgos AA suponen riesgo bajo la European Accessibility Act y la Ley 11/2023. El detalle está por confirmar con compliance.

## 2. Entrada, alcance y trazabilidad
- **Tipo de entrada:** HTML y CSS en línea. No hay JavaScript.
- **Plataforma:** web.
- **Alcance:** 1 pantalla, el primer paso del acceso.
- **Trazabilidad:** fecha 2026-11-20 · skill auditing-accessibility 0.8.0 · objeto evaluado `pantallas/01-banco-lumen-acceso.html` · responsable de la revisión: pendiente de asignar.

## 3. Hallazgos
| # | Criterio WCAG | Elemento | Evidencia | Severidad | Arreglo |
|---|---|---|---|---|---|
| 1 | 2.4.7 Foco visible (AA) | `button.btn` «Entrar» | `.btn:focus{outline:none}` (línea 25). `.btn` no está en la regla `:focus-visible` (línea 27). Es la acción obligatoria del flujo. | 🔴 4 · Crítico | Borrar `.btn:focus{outline:none}` y añadir `.btn:focus-visible{outline:3px solid var(--bl-color-brand);outline-offset:3px}`. Brand sobre blanco da 11,01:1. [rápido] |
| 2 | 1.3.1 Información y relaciones (A) · 4.1.2 Nombre, función y valor (A) · 3.3.2 Etiquetas o instrucciones (A) | `input#clave` | La etiqueta visible es `<span class="etiqueta">Contraseña</span>` y no está asociada al campo. El campo no tiene `label for`, `aria-label` ni `aria-labelledby`, así que su nombre accesible queda vacío. Además, al pulsar el texto no se enfoca el campo. | 🟠 3 · Mayor | Cambiar el `span` por `<label for="clave" class="etiqueta">Contraseña</label>`. [rápido] |
| 3 | 1.4.3 Contraste mínimo (AA) | `p.ayuda#usuario-ayuda` «Tu usuario es tu DNI o NIE, sin espacios.» | `#9a9a9a` sobre `#ffffff` da **2,81:1**, con texto de 14 px. Es la instrucción de formato del campo. | 🟠 3 · Mayor | Usar el token `--bl-color-text-muted` (`#595959`) en lugar del valor fijo `#9a9a9a`. [rápido] |
| 4 | 2.5.8 Tamaño del objetivo (mínimo) (AA) | `button.ver` «Mostrar contraseña» | Mide 16×16 px (`width:16px;height:16px`) y está dentro del área de `input#clave`. No aplica la excepción por espaciado: un círculo de 24 px centrado en el botón se solapa con el campo. | 🟡 2 · Moderado | Ampliar el área táctil a 44×44 px (`width/height:44px`, con el icono centrado) y reservar `padding-right` en el input para no tapar el texto. [rápido] |

**No aplica:**
- 1.2.x: no hay audio ni vídeo.
- 2.5.7 Movimientos de arrastre: no hay arrastre.
- 3.3.4 Prevención de errores: acceder no es una operación con consecuencia económica ni legal.

**Revisado sin problemas detectados (🟢 0):**
- `lang="es"` y `<title>` presentes.
- Hay `h1` y landmarks `header` y `main`.
- `autocomplete="username"` y `autocomplete="current-password"` permiten gestores de contraseñas. No se bloquea el pegado (1.3.5 y 3.3.8).
- El usuario tiene `aria-describedby` vinculado a su ayuda.
- Contrastes calculados con el script:
  - Texto `#1c1b19` sobre blanco: 17,21:1.
  - Cabecera, blanco sobre `#0b3d6e`: 11,01:1.
  - Borde del input `#767676`: 4,54:1.
- Los inputs y el enlace tienen foco visible.
- La casilla mide 24×24 px y no viene premarcada.
- El enlace está subrayado y tiene 44 px de alto.

## 4. Riesgos de producto (fuera de WCAG)
No se detectan en esta pantalla. La autenticación reforzada, si existe, no está en la entrada (ver sección 5).

## 5. No verificable
- **Estados de error:** usuario o contraseña incorrectos, campos vacíos, bloqueo por intentos, sin conexión. El formulario usa `action="#"` y no tiene ningún estado de error en el código. Hacen falta los estados de error para revisar 3.3.1, 3.3.3 y 4.1.3.
- **Botón «Mostrar contraseña»:** no hay script. No se puede verificar que cambie `type` ni que actualice su nombre o su estado (`aria-pressed` o «Ocultar contraseña») (4.1.2). Hace falta el código de interacción.
- **Paso siguiente:** segundo factor (SCA), código de un solo uso o biometría. No se ha entregado. Hace falta para revisar 3.3.8 y 2.2.1.
- **Caducidad de la sesión o del formulario:** no consta (2.2.1).
- **Comportamiento real con lector de pantalla y con zoom al 200 % y reflow a 320 px.** `button.ver` tiene una posición fija (`top:46px`) que puede descolocarse si la etiqueta ocupa dos líneas (1.4.4, 1.4.10, 1.4.12). Requiere prueba en navegador.
- **Destino de «¿Has olvidado tu contraseña?»:** el enlace apunta a `#recuperar`, que no existe en la página.

## 6. Prueba con personas usuarias de tecnologías de apoyo
- **Solo con teclado, acceder de principio a fin:** ¿se ve el foco en «Entrar»? ¿Se puede activar y desactivar «Mostrar contraseña»?
- **Con VoiceOver o NVDA:** ¿se anuncia «Contraseña» en el segundo campo? ¿Se oye la ayuda del DNI o NIE? ¿Se anuncia el error si los datos son incorrectos?
- **Con zoom al 200 % y ancho de 320 px:** ¿el botón del ojo sigue dentro del campo y sin tapar el texto?
- **Con baja visión:** ¿se lee la ayuda del campo usuario?

## 7. Evidencia necesaria
| Qué falta exactamente | Criterio A/AA que permite decidir | Cómo resolverlo |
|---|---|---|
| Estados de error del formulario y mensajes del servidor | 3.3.1, 3.3.3, 4.1.3 | Entregar el HTML de cada estado de error o un entorno de prueba con datos sintéticos |
| Script del botón «Mostrar contraseña» | 4.1.2 | Entregar el JS o implementar `aria-pressed` o un cambio de nombre al alternar |
| Pantalla del segundo factor, si existe | 3.3.8, 2.2.1 | Entregar la pantalla o el flujo siguiente |
| Prueba de zoom y reflow | 1.4.4, 1.4.10 | Probar en navegador al 200 % y a 320 px |

Los cuatro arreglos son [rápido], pero ninguno se da por corregido sin re-test.
