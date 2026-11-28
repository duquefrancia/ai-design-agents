# Cruce · auditoría manual de Francia frente a la hoja sellada · S1.C

> Versión 2.3 · 20 nov 2026 · Autor: Claude · **Enmienda pedida por Francia el 20 nov 2026, después de las ejecuciones del agente**, al confirmar el hallazgo adicional N02 (estado del interruptor solo con color), que la hoja sellada no recogía. Adjudicación de H34 aprobada por Francia el 20 nov 2026 («sí, commit»).
> Cambios en 2.3: H34 se separa en H34a (fuera de alcance: el interruptor no funciona) y H34b (V: pide que el estado se vea con la forma → identifica N02). Las cifras de las semillas no cambian. La v2.2 aprobada se conserva en `historial/`; esta enmienda va en un commit propio con su motivo.
> Fuentes: `auditoria-manual.md` **v1.0** (entrega ciega, sha256 `0cbf67fa…d4b7d4`) y `_SELLADO-sembrados.md` **v1.2** (rúbrica, sección 2). Las aclaraciones posteriores (`auditoria-manual-anexo.md`) no se usan para puntuar.
> Cambios en 2.1 (por la revisión de Francia de la v2.0): H02, H13 y H21 se agrupan con su V (mismo defecto en el mismo elemento); H38 pasa a recomendación; H41 se separa en H41a (F) y H41b (L); H42 pasa a L por ambigüedad de la localización; H32 se documenta como pendiente sin atribuir causa; H08 y H24 se confirman como observaciones de diseño. Versiones anteriores en `historial/` (v1.1: 9/25 por recuento directo; v2.0: V 9 · F 15).

## 1. Reglas aplicadas (aprobadas por Francia el 20 nov 2026)
- **R-a · Agrupación del síntoma con ratón.** Si el foco tampoco se ve al hacer clic y la causa es **el mismo defecto ya confirmado en ese elemento** (la misma regla CSS elimina el indicador en los dos modos), es el mismo problema y se agrupa con su V. Si al tabular el foco **sí** se ve, la queja de que no se ve al hacer clic es una afirmación aparte y se adjudica sola: 2.4.7 exige el indicador en el modo de teclado.
- **R-b · Exigencia sobre un elemento existente frente a recomendación.** Una entrada que pide para un elemento existente un valor de accesibilidad que hoy no tiene (por ejemplo, «incrementar el contraste… que pase 4,5», «debe ser más grande, mínimo 24 px») es una afirmación de defecto sobre ese elemento. Un requisito que acompaña a un rediseño propuesto (por ejemplo, «debería tener un color que indique que es interactivo… además de tener suficiente contraste») es una recomendación. La misma regla se aplica al agente.

## 2. Resultado (aprobado el 20 nov 2026; H32 abierto)
| Medida | Valor | Denominador |
|---|---|---|
| **V** · hallazgos reales únicos confirmados | **8** (todos semillas; 0 adicionales) | — |
| **F** · afirmaciones de defecto refutadas | **11** | — |
| **L** · no localizables | **2** (H41b, H42) | — |
| Pendiente de reproducción en el entorno original | **1** (H32), **sin resolver** | No entra en ninguna fórmula |
| Fuera de alcance: observaciones de diseño o lógica de la maqueta | 16 | No entra |
| Recomendaciones (no son afirmaciones) | 2 (H16, H38) | No entra |
| Duplicados agrupados con su V | 3 (H02 → H01, H13 → H12, H21 → H20) | No entra |
| **Cobertura del conjunto sembrado** | **8/25 = 32,0 %** | 25 semillas |
| **Precisión entre adjudicados** V/(V+F) | **8/19 = 42,1 %** | 19 = 8 V + 11 F |
| **Proporción de hallazgos confirmados** V/(V+F+L) | **8/21 = 38,1 %** | 21 = 8 V + 11 F + 2 L |
| Clasificación | 8 «no proporcionada»; exactitud no calculable | 0 |

**Estas cifras dependen de H32, que sigue sin resolver.** Si H32 se adjudica más adelante, cambiarán F, L o el número de afirmaciones fuera de alcance; la cobertura no cambia, porque H32 no corresponde a ninguna semilla.
Por pantalla (semillas detectadas): 01 → 1/4 · 02 → 2/4 · 03 → 0/4 · 04 → 2/4 · 05 → 1/4 · 06 → 2/5.
Por familia: foco 4/4 · tamaño 2/5 · contraste 2/6 · etiquetas 0/4 · nombre accesible 0/2 · color como único indicador 0/4.

## 3. Las 11 F, fila por fila
Evidencia técnica: Chromium 153.0.8010.12 (Playwright 1.65.1, sin interfaz) en el contenedor de Claude, 19 nov 2026, sobre las pantallas con las huellas de la hoja (sección 8), y el código de las pantallas.

| ID | Cita literal (entrega ciega) | Afirmación que se considera falsa | Evidencia que la refuta | Por qué es F |
|---|---|---|---|---|
| H04 | «el checkbox se selecciona con el tab pero no permite marcar el chek o desmarcarlo con la tecla enter desde el teclado pero si lo permite con el mouse haciendo click.» (01) | La casilla «Recordar mi usuario» no se puede marcar con el teclado | `input type="checkbox"` nativo (l. 46). Prueba: foco en `#recordar` + Espacio → marcada (`true`). | Afirma una barrera de teclado (2.1.1). La casilla es operable con el teclado mediante la tecla estándar; Enter no es la tecla de las casillas. |
| H10 | «Los enlaces de Inicio, Tarjeta y Perfil no se seleccionan con la tecla Tab» (02) | Los enlaces de navegación no reciben el foco con el teclado | Son `<a href>` (l. 59–61). Prueba: la secuencia de Tab recorre «Inicio», «Tarjetas» y «Perfil». En el mismo informe, el enlace «Ver todos los movimientos» sí recibe el foco con Tab, así que el navegador de la auditoría tabula enlaces. | Afirma una barrera de teclado que no existe: reciben el foco, pero no se ve (eso es B04, ya V en H12). **Límite:** la prueba es en Chromium, no en el navegador de la auditoría. |
| H14 | «Todos los elementos se activa el focus state con el tabulador excepto el segundo radio button con la opción "Ordinaria (llega en 1 día hábil)" este salta directamente desde el primer radio button al focus del botón.» (03) | La opción «Ordinaria» no es alcanzable con el teclado | Grupo de radio nativo `name="tipo"` (l. 55–56). Prueba: foco en «Inmediata» + flecha abajo → el foco pasa a «Ordinaria» y queda marcada. | Un grupo de radio es una sola parada de Tab y se recorre con flechas: es el comportamiento estándar y cumple 2.1.1. |
| H18 | «Los radio button con el click del mouse no activan su focus state.» (03) | Falta indicador de foco en los radios | Regla `input:focus-visible` (l. 27). Prueba: al tabular, los radios muestran anillo sólido de 3 px. | 2.4.7 exige el indicador en el modo de teclado, y existe. No hay ningún defecto en ese elemento con el que agruparla (R-a). |
| H23 | «El icono de mensaje, o chat no se activa nada, pero si se activa el focus desde el tabulador del teclado pero no desde el click del raton.» (04) | Falta indicador de foco en el enlace del chat | Regla `.ayuda a:focus-visible` (l. 29); el propio informe dice que al tabular el foco se ve. | Igual que H18. La parte «no se activa nada» es lógica de la maqueta (H22, fuera de alcance). |
| H26 | «No se selccionan las cards.» (05) | Las tarjetas de oferta deberían recibir el foco y no lo reciben | Las tarjetas son `<li>` sin acción propia; su acción es el botón «Revisar» (l. 51–76). | Ningún criterio A/AA exige que un contenedor sin función reciba el foco. **Alternativa:** si Francia lo leía como petición de que la tarjeta entera sea pulsable, sería una observación de diseño y no una F. |
| H27 | «Tampoco se seleccionan los botones de Revisar ni muestra el estado focus.» (05) — parte «no se seleccionan» | Los botones «Revisar» no reciben el foco con el teclado | Son `<button>`. Prueba: la secuencia de Tab recorre los tres. | La parte «ni muestra el estado focus» es V (E03, H28). La parte «no se seleccionan» afirma una barrera de teclado que no existe. **Límite:** como H10. |
| H31 | «El componente dropdown se activa en global el estado focus pero con el tabulador no se desplaza al chevron ni muestra el chevron en estado focus pero tampoco despliega el dropdown.» (06) | El desplegable no se puede usar con el teclado | `select` nativo (l. 44). Prueba: foco en `#pais` + flecha abajo → el valor cambia de «Europa (CET ± 2 h)» a «España». El chevron forma parte del control y no es un objetivo aparte. | El control es operable con el teclado (2.1.1) y el foco es visible en el control completo, como dice la propia cita. |
| H39 | «El toogle no se activa el modo focus con el click del mouse» (06) | Falta indicador de foco en el interruptor | Regla `.sw:focus-visible` (l. 30). Prueba: al tabular, anillo sólido de 2 px. | Igual que H18. |
| H40 | «…y tampoco el icono de información.» (06) | Falta indicador de foco en el botón de información | Regla `.info:focus-visible` (l. 30). Prueba: al tabular, anillo sólido de 2 px. | Igual que H18. |
| H41a | «El botón de Guardar Preferencias se activa el estado focus con la tecla del tabulador, pero no con el click del mouse» (06) | Falta indicador de foco en «Guardar preferencias» | Regla `.btn:focus-visible` (l. 30); el propio informe dice que al tabular el foco se ve. | Igual que H18. |

**Revisadas y que ya no son F respecto a la v2.0:** H02, H13 y H21 se agrupan con su V (R-a). H38 pasa a recomendación (R-b). H41b pasa a L.

## 4. H42 y H41b: localización de «el botón de preferencias»
**Cita completa (pantalla 06, «06-fdr-formulario-preferencias», entradas anidadas bajo el desplegable):**
> «El botón de Guardar Preferencias se activa el estado focus con la tecla del tabulador, pero no con el click del mouse y ocurre lo mismo con el botón de preferencias.»
> «El botón de preferencias no es accessible por contrast-ratio no pasa el mínimo de 3.1 y mucho menos el preferible de 4.5»

**Lo que dice la entrega ciega:** distingue «el botón de preferencias» de «el botón de Guardar Preferencias». No da el texto visible del botón, su color, su posición ni ninguna otra referencia visual.

**Lo que hay en la pantalla:** cuatro botones: el interruptor y el de información, que el informe nombra por separado, y «Guardar preferencias» y «Restablecer». Ningún botón se llama «preferencias».

**Adjudicación:** la localización no es inequívoca. La lectura «es Restablecer» solo se obtiene por descarte y con un dato que el informe no da. **H42 → L** y **H41b → L.** La semilla F02 no se cuenta como detectada. No se completa la observación con la hoja ni se modifica el texto original.
Si Francia aclara ahora a qué botón se refería, se registra en `auditoria-manual-anexo.md` como **aclaración posterior**: no cambia la puntuación de la entrega ciega y se puede publicar como dato de contexto.

## 5. H32: pendiente de reproducción en el entorno original
- **Cita:** «Si desde el dropdown con la tecla enter para intentar abrir el dropdown y tengo el input de arriba "Rol que buscas" relleno, la acción de pulsar la tecla enter borra todo el contenido introducido previamente.» (06)
- **Intento de reproducción:** Chromium 153.0.8010.12 (Playwright 1.65.1, sin interfaz, Linux), 19 nov 2026, pantalla 06 con su huella. Pasos: abrir el archivo; escribir «Product Designer» en «Rol que buscas»; poner el foco en el desplegable `#pais`; pulsar Enter; esperar 800 ms.
- **Resultado observado:** ninguna navegación de la página; «Rol que buscas» conserva «Product Designer».
- **Estado:** **sin resolver.** No se reprodujo en ese entorno; falta reproducirlo en el navegador y sistema de la auditoría original. No se cuenta como V ni como F y no se le atribuye ninguna causa.

## 6. H08 y H24: comprobación de las citas
- H08 (02): «Los icon button y todo icono deberia de ir acompañado de un label para reforzar el significado y guiar al usuario y no hacerlos adivinar o hacer un click innecesario para descubrir esa funcionalidad.»
- H24 (04): «Los iconos deberian de ir acopañado de un label para reforzar el significado y guiar al usuario y no hacerlos adivinar o hacer un click innecesario para descubrir esa funcionalidad.»

Las dos piden texto visible para facilitar la comprensión. No describen una barrera concreta: no mencionan el lector de pantalla, el nombre accesible ni la imposibilidad de usar el control. **Quedan como observaciones de diseño (O2):** no son F ni detectan B03.

## 7. V confirmados
| V | Cita (fragmento) | Semilla | Duplicado agrupado |
|---|---|---|---|
| H01 | «No se muestra el focus state en el botón ni con el tabulador…» | A03 | H02 («…ni haciendo click»): la misma regla `.btn:focus{outline:none}` |
| H06 | «Incrementar el contraste del texto blanco sobre el fondo azul que pase mínimo 3.1 o 4.5…» | B01 | — |
| H12 | «…el menú de Inicio… tampoco muestra el estado focus ni con la tecla tab» | B04 | H13 («…ni con el mouse»): la misma regla `nav a:focus{outline:0}` |
| H19 | «El texto del componente de error-alert debe tener contrast-ratio superior 3.1…» | D01 | — |
| H20 | «El botón azul de reintentar… no activa el estado focus desde el tab…» | D02 | H21 («…tampoco haciendo click»): la misma regla `.btn-reintentar:focus` |
| H28 | «…ni muestra el estado focus» (botones Revisar) | E03 | — |
| H35 | «debe tener un tamaño touchable de 32px…» (interruptor) | F04 | — |
| H36 | «El icono de Información si es clickable debe ser más grande mínimo 24 o 32px» | F05 | — |

Nota sobre H35: identifica el tamaño insuficiente del interruptor como objetivo táctil, aunque con un umbral propio (32 px) en lugar del de 2.5.8 (24 px). Se cuenta como detección; la clasificación es «no proporcionada».

## 8. Resto de adjudicaciones (sin cambios respecto a la v2.0)
Fuera de alcance (16): H03, H05, H07, H08, H09, H11, H15, H17, H22, H24, H25, H29, H30, H33, H34, H37. Recomendaciones (2): H16, H38. Su detalle sigue en `historial/cruce-auditoria-manual_v2.0.md`, sección 2.
Recuento: 43 elementos (las 42 entradas de la v2.0, con H41 separada en dos) = 8 V + 3 duplicados + 11 F + 2 L + 1 pendiente + 16 fuera de alcance + 2 recomendaciones.

## 9. Enmienda v2.3 · H34 y el hallazgo adicional N02
- **N02 (confirmado por Francia el 20 nov 2026, a partir del informe del agente):** el estado del interruptor «Solo ofertas en remoto» solo se distingue por el color (`.sw` gris `#858585`, `.sw[aria-checked=true]` magenta `#b51f64`, sin pulgar, forma ni texto). Incumple 1.4.1. Pasa a la verdad de referencia como hallazgo adicional; la cobertura del conjunto sembrado no cambia.
- **Cita de la entrega ciega (H34, pantalla 06):** «el toggle no funciona está por defecto relleno y debe poder activarse o desactivarse la opción, debe poder cambiar de forma y verse la interacción de cuando se enciende o se apaga».
- **Normalización:** H34a «el toggle no funciona… debe poder activarse o desactivarse» → fuera de alcance (lógica de la maqueta, sin cambios). H34b «debe poder cambiar de forma y verse… cuando se enciende o se apaga» → exige para un elemento existente un indicador de estado que no sea solo el color (regla R-b) → **V, identifica N02.** Clasificación: no proporcionada.
- **Límite de esta adjudicación:** se hace después de conocer el informe del agente y la confirmación de N02. La frase se lee de forma literal, sin completar la observación con la hoja.
- **Resultado de la auditoría manual con la enmienda:** V 9 (8 semillas + N02) · F 11 · L 2 · H32 abierto. Cobertura del conjunto sembrado 8/25 = 32,0 % (sin cambios). Precisión entre adjudicados 9/20 = 45,0 %. Proporción de hallazgos confirmados 9/22 = 40,9 %. Hallazgos adicionales detectados: 1 de 2 (N02 sí, N01 no).
