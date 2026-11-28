# Cruce · auditoría manual de Francia frente a la hoja sellada · S1.C

> Versión 2.0 · 19 nov 2026 · Autor: Claude · **Pendiente de la confirmación de Francia** (cada F y el pendiente).
> Fuentes: `auditoria-manual.md` **v1.0** (entrega ciega, sha256 `0cbf67fa…d4b7d4`) y `_SELLADO-sembrados.md` **v1.2** (reglas de la sección 2).
> Cambios en 2.0: recalculado desde cero con la referencia y la rúbrica de la hoja v1.2: normalización, clases V, F y L, «fuera de alcance» y «pendiente por entorno», y clasificación por separado. La v1.1, con el resultado anterior (9/25 por recuento directo), se conserva en `historial/cruce-auditoria-manual_v1.1.md` como histórico.
> Las aclaraciones de Francia del 19 nov (`auditoria-manual-anexo.md`) **no** se usan para puntuar.

## 1. Resultado
| Medida | Valor |
|---|---|
| Entradas tras normalizar | 42: 24 afirmaciones de defecto adjudicadas (V + F), 1 pendiente por entorno, 16 fuera de alcance y 1 recomendación (no es afirmación) |
| **V** · hallazgos reales únicos confirmados | **9** (todos coinciden con semillas; 0 adicionales) |
| **F** · afirmaciones refutadas | **15** |
| **L** · no localizables | **0** |
| Pendientes por entorno | 1 |
| Fuera de alcance (no WCAG A/AA: maqueta o diseño) | 16 |
| **Cobertura del conjunto sembrado** | **9/25 = 36 %** |
| **Precisión entre adjudicados** V / (V + F) | **9/24 = 37,5 %** |
| Proporción de hallazgos confirmados V / (V + F + L) | 9/24 = 37,5 % |
| Clasificación | 9 «no proporcionada» (la auditoría no cita criterios). Exactitud: **no calculable** (denominador 0). |

Por pantalla (detectadas / semillas): 01 → 1/4 · 02 → 2/4 · 03 → 0/4 · 04 → 2/4 · 05 → 1/4 · 06 → 3/5.
Por familia: foco 4/4 · tamaño 2/5 · contraste 3/6 · etiquetas 0/4 · nombre accesible 0/2 · color como único indicador 0/4.

**Lectura.** La cobertura coincide con la v1.1 (9/25), pero ahora sale de la rúbrica y no se da por supuesta. El dato nuevo es la precisión: 15 de las 24 afirmaciones de defecto se refutan. 11 de esas 15 tienen la misma causa: se esperaba ver el foco **al hacer clic** o que el teclado se comportara de forma distinta al estándar. La entrega ciega se hizo con navegador, teclado y ratón, sin lector de pantalla, sin comprobador de contraste, sin zoom y sin ver el código. Se publica con esa salvedad.

## 2. Afirmaciones normalizadas
Las citas son fragmentos literales de la entrega ciega. «Clas.» es la clasificación: NP = no proporcionada.

### 01 · Acceso
| # | Cita original (fragmento) | Afirmación normalizada | Clase | Semilla | Clas. | Evidencia |
|---|---|---|---|---|---|---|
| H01 | «No se muestra el focus state en el botón ni con el tabulador» | Sin foco visible al tabular en «Entrar» | **V** | A03 | NP | CSS l. 25; Chromium: `outline:none` al tabular |
| H02 | «…ni haciendo click con el botón» | Sin foco visible al hacer clic en «Entrar» | F | — | — | 2.4.7 se refiere al modo teclado; con ratón el navegador no aplica `:focus-visible` |
| H03 | «El icono de show-password no muestra la contraseña…» | El botón no muestra la contraseña | Fuera de alcance | — | — | Maqueta sin lógica |
| H04 | «el checkbox… no permite marcar el chek… con la tecla enter» | La casilla no se marca con Enter | F | — | — | Casilla nativa: se marca con Espacio (comprobado en Chromium); 2.1.1 se cumple |

### 02 · Panel principal
| # | Cita original (fragmento) | Afirmación normalizada | Clase | Semilla | Clas. | Evidencia |
|---|---|---|---|---|---|---|
| H05 | «deberia de existir un icono que permite ocultar la cifra» | Falta ocultar el saldo | Fuera de alcance | — | — | Petición de producto, no WCAG (observación O1) |
| H06 | «Incrementar el contraste del texto blanco sobre el fondo azul que pase mínimo 3.1 o 4.5» | Contraste insuficiente del texto blanco sobre azul | **V** | B01 | NP | 2,53:1; axe `color-contrast` |
| H07 | «Los dos icon buttons… no se ejecuta ninguna acción» | Los botones de icono no hacen nada | Fuera de alcance | — | — | Maqueta |
| H08 | «Los icon button y todo icono deberia de ir acompañado de un label para reforzar el significado…» | Los iconos deberían llevar etiqueta visible | Fuera de alcance | — | — | Justificación de usabilidad, no de WCAG. No identifica B03 (falta de nombre accesible) |
| H09 | «Ver todos los movimientos… no ejecuta ninguna acción» | El enlace no hace nada | Fuera de alcance | — | — | Maqueta |
| H10 | «Los enlaces de Inicio, Tarjeta y Perfil no se seleccionan con la tecla Tab» | Los enlaces de navegación no reciben foco | F | — | — | Chromium: los tres reciben foco con Tab; el enlace «Ver todos» también, así que el navegador de Francia tabula enlaces |
| H11 | «…tampoco permite cambiar la selección entre ellos con el click» | No cambia la pestaña activa | Fuera de alcance | — | — | Maqueta (`aria-current` fijo) |
| H12 | «el menú de Inicio… tampoco muestra el estado focus ni con la tecla tab» | Sin foco visible al tabular en la navegación | **V** | B04 | NP | CSS l. 33; Chromium: `outline` 0 al tabular |
| H13 | «…ni con el mouse» | Sin foco visible al hacer clic en la navegación | F | — | — | Igual que H02 |

### 03 · Transferencia
| # | Cita original (fragmento) | Afirmación normalizada | Clase | Semilla | Clas. | Evidencia |
|---|---|---|---|---|---|---|
| H14 | «el segundo radio button… salta directamente desde el primer radio button al focus del botón» | El segundo radio no recibe foco con Tab | F | — | — | Grupo de radio = una parada de Tab; se recorre con flechas (comprobado: la flecha mueve el foco y marca «Ordinaria») |
| H15 | «El input del importe… está en estado de error en rojo si está vacio, no deberia» | El campo aparece en error sin error | Fuera de alcance | — | — | Momento de la validación: diseño, no WCAG. No identifica C02 (error indicado solo con color) |
| H16 | «se deberia de desabilitar el botón hasta que todos los campos obligatorios estén completados» | — | Recomendación | — | — | No es afirmación de defecto (observación O3) |
| H17 | «El icono de clean-input… no borra el importe» | El botón no borra | Fuera de alcance | — | — | Maqueta |
| H18 | «Los radio button con el click del mouse no activan su focus state» | Sin foco visible al hacer clic en los radios | F | — | — | Igual que H02 |

### 04 · Error
| # | Cita original (fragmento) | Afirmación normalizada | Clase | Semilla | Clas. | Evidencia |
|---|---|---|---|---|---|---|
| H19 | «El texto del componente de error-alert debe tener contrast-ratio superior 3.1 y preferiblemente 4.5» | Contraste insuficiente del texto del aviso | **V** | D01 | NP | 2,61:1; axe `color-contrast` |
| H20 | «El botón azul de reintentar… no activa el estado focus desde el tab» | Sin foco visible al tabular en «Reintentar» | **V** | D02 | NP | CSS l. 23–24 |
| H21 | «…pero tampoco lo hace haciendo click con el mouse» | Sin foco visible al hacer clic en «Reintentar» | F | — | — | Igual que H02 |
| H22 | «El icono de mensaje, o chat no se activa nada» | El enlace del chat no hace nada | Fuera de alcance | — | — | Maqueta (`href="#chat"`) |
| H23 | «…si se activa el focus desde el tabulador… pero no desde el click del raton» | Sin foco visible al hacer clic en el chat | F | — | — | Igual que H02 |
| H24 | «Los iconos deberian de ir acopañado de un label para reforzar el significado…» | Los iconos deberían llevar etiqueta visible | Fuera de alcance | — | — | Igual que H08. Tienen `aria-label` |

### 05 · Panel del agente de empleo
| # | Cita original (fragmento) | Afirmación normalizada | Clase | Semilla | Clas. | Evidencia |
|---|---|---|---|---|---|---|
| H25 | «Los tags y el icon button para ordenar… no existe ninguna interacción» | Filtros y ordenar no hacen nada | Fuera de alcance | — | — | Maqueta |
| H26 | «No se selccionan las cards» | Las tarjetas no reciben foco | F | — | — | Las tarjetas no tienen acción propia (la acción es «Revisar»); no hay requisito de foco |
| H27 | «Tampoco se seleccionan los botones de Revisar» | Los botones «Revisar» no reciben foco | F | — | — | Chromium: los tres reciben foco con Tab |
| H28 | «…ni muestra el estado focus» | Sin foco visible en «Revisar» | **V** | E03 | NP | CSS l. 32; Chromium: `outline:none` al tabular |
| H29 | «existe un texto desalineado que deberia estar a unos 8 o 16px de separación del icono de estado» | Desalineación | Fuera de alcance | — | — | Composición (observación O4). No identifica E01 (estado solo con color) |

### 06 · Formulario de preferencias
| # | Cita original (fragmento) | Afirmación normalizada | Clase | Semilla | Clas. | Evidencia |
|---|---|---|---|---|---|---|
| H30 | «El color del estado focus no deberia ser el color de branding…» | El foco no debería ser magenta | Fuera de alcance | — | — | Decisión del sistema (observación O5); el anillo cumple 6,28:1 |
| H31 | «con el tabulador no se desplaza al chevron… pero tampoco despliega el dropdown» | El desplegable no es operable con teclado | F | — | — | `select` nativo: un solo control; se abre con Espacio o flechas |
| H32 | «pulsar la tecla enter borra todo el contenido introducido previamente» | Enter en el desplegable borra el formulario | **Pendiente por entorno** | — | — | No se reproduce en Chromium (Enter en el `select` no envía). Falta reproducirlo en el navegador de Francia en macOS. Si se confirma, se adjudica (envío implícito del formulario) |
| H33 | «No se define que componente es exactamente… creo que es un toggle» | El interruptor no se reconoce a la vista | Fuera de alcance | — | — | Diseño del componente; tiene `role="switch"` |
| H34 | «el toggle no funciona está por defecto relleno y debe poder activarse o desactivarse» | El interruptor no cambia | Fuera de alcance | — | — | Maqueta |
| H35 | «debe tener un tamaño touchable de 32px» | Interruptor demasiado pequeño | **V** | F04 | NP | 16 × 10 px; axe `target-size` |
| H36 | «El icono de Información si es clickable debe ser más grande mínimo 24 o 32px» | Botón de información demasiado pequeño | **V** | F05 | NP | 16 × 16 px; axe `target-size` |
| H37 | «deberia tener un color que indique que es interactivo» | No parece interactivo | Fuera de alcance | — | — | Diseño (observación O7) |
| H38 | «…además de tener suficiente contraste» | Contraste insuficiente del icono de información | F | — | — | Trazo `#111111` sobre blanco: 18,88:1 |
| H39 | «El toogle no se activa el modo focus con el click del mouse» | Sin foco visible al hacer clic en el interruptor | F | — | — | Igual que H02 |
| H40 | «…y tampoco el icono de información» | Sin foco visible al hacer clic en información | F | — | — | Igual que H02 |
| H41 | «El botón de Guardar Preferencias se activa el estado focus con la tecla del tabulador, pero no con el click… y ocurre lo mismo con el botón de preferencias» | Sin foco visible al hacer clic en los botones (patrón `.btn`) | F | — | — | Igual que H02 |
| H42 | «El botón de preferencias no es accessible por contrast-ratio no pasa el mínimo de 3.1» | Contraste insuficiente de «Restablecer» | **V** | F02 | NP | 2,06:1; axe `color-contrast`. Localización inferida: es el segundo botón, distinto de «Guardar preferencias»; el único botón con poco contraste. **Francia confirma** |

No son afirmaciones (descripciones de lo que funciona): «El desplazamiento con el tabulador funciona correctamente…» (01) y «El icono de llamada y mensaje activan correctamente el estado focus… se abre un modal nativo…» (04).

Recuento: H01–H42 son 42 entradas = 9 V + 15 F + 1 pendiente + 16 fuera de alcance + 1 recomendación (H16).

## 3. Semillas no detectadas
A01, A02, A04 · B02, B03 · C01, C02, C03, C04 · D03, D04 · E01, E02, E04 · F01, F03 (16).
Coincidencias de elemento con otro defecto, que **no** detectan la semilla (sección 2.1, regla 7): H08 y H24 (iconos, frente a B03), H15 (importe, frente a C02), H29 (estado de la oferta, frente a E01), H03 y H17 (botones pequeños, frente a A04 y C04: se habla de su función, no de su tamaño).

## 4. Qué tiene que confirmar Francia
1. Cada una de las **15 F** (H02, H04, H10, H13, H14, H18, H21, H23, H26, H27, H31, H38, H39, H40, H41).
2. La localización de **H42** («botón de preferencias» = «Restablecer»).
3. **H32:** reproducirlo en su navegador o dejarlo como pendiente por entorno.
4. Que H08 y H24 (etiqueta visible en iconos) van como fuera de alcance y no como F.

## 5. Qué pasa después
- Con estas confirmaciones, el cruce pasa a v2.1 «confirmado» y la hoja se sella con el commit de pre-registro.
- Las mismas reglas se aplican, sin cambios, a los informes del agente.
