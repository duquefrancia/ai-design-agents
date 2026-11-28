# Cruce · auditoría manual de Francia frente a la hoja sellada · S1.C

> Versión 1.1 · 19 nov 2026 · Autor: Claude · Revisión de Claude el 19 nov (sin errores en el recuento); pendiente del visto bueno de Francia. Cambios en 1.1: la fila del desplegable se marca como no reproducida.
> Fuentes: `auditoria-manual.md` (texto original, sin retocar) y `_SELLADO-sembrados.md`.
> Regla de recuento: F1-ADR-002 (un fallo = un elemento o un patrón; vale el criterio principal o uno de los también válidos). **Recuento estricto:** un hallazgo cuenta si describe el mismo problema en el mismo elemento. Se aplicará la misma regla, sin cambios, a los informes del agente.

## Resultado
| Medida | Valor |
|---|---|
| Fallos sembrados | 25 |
| Encontrados por Francia (estricto) | **9** |
| Cobertura de la auditoría manual | **36 %** (9/25) |
| Coincidencias parciales (mismo elemento, otro diagnóstico; no cuentan) | 2 (B03, C02) |
| Fallos reales no sembrados encontrados | 0 |

Por pantalla: 01 → 1/4 · 02 → 2/4 · 03 → 0/4 · 04 → 2/4 · 05 → 1/4 · 06 → 3/5.
Por tipo: foco 4/4 · objetivo táctil 2/5 · contraste 3/6 · etiqueta 0/4 · nombre accesible 0/2 · color como único indicador 0/4.

**Lectura honesta.** La auditoría se hizo con navegador, teclado y ratón, sin lector de pantalla, sin comprobador de contraste y sin ver el código. Con esas herramientas se ve muy bien el foco y se ven mal las etiquetas y los nombres accesibles, que solo aparecen con lector de pantalla o inspector. El agente recibirá el código HTML, así que las dos entradas no son iguales: la comparación persona frente a agente se presentará con esa salvedad.

## Fallo por fallo
| ID | Elemento | Criterio | ¿Encontrado? | Qué escribió Francia (resumen) |
|---|---|---|---|---|
| A01 | Ayuda del usuario, `#9a9a9a` | 1.4.3 | No | — |
| A02 | Contraseña sin etiqueta asociada | 1.3.1 | No | — |
| A03 | Foco del botón «Entrar» | 2.4.7 | **Sí** | «No se muestra el focus state en el botón». |
| A04 | «Mostrar contraseña» 16 × 16 | 2.5.8 | No | Solo anotó que no funciona (maqueta). |
| B01 | Blanco sobre `#6fa8dc` | 1.4.3 | **Sí** | Pide subir el contraste del texto blanco sobre azul. |
| B02 | Importes solo en verde y rojo | 1.4.1 | No | — |
| B03 | Botones de icono sin nombre | 4.1.2 | Parcial | Pide una etiqueta visible para guiar; no señala que el lector de pantalla no anuncia nada. Su arreglo lo resolvería, pero el diagnóstico es otro. |
| B04 | Foco de la navegación inferior | 2.4.7 | **Sí** | «Inicio… tampoco muestra el estado focus». Que «no se seleccionan con Tab» es el mismo fallo visto desde fuera: sí reciben el foco, pero no se ve. |
| C01 | IBAN sin etiqueta asociada | 1.3.1 | No | — |
| C02 | Error del importe solo con borde rojo | 1.4.1 | Parcial | Vio el borde rojo, pero lo diagnosticó como estado equivocado, no como error comunicado solo con color. |
| C03 | Ayuda del concepto, `#a0a0a0` | 1.4.3 | No | — |
| C04 | «Borrar importe» 16 × 16 | 2.5.8 | No | Solo anotó que no funciona (maqueta). |
| D01 | Texto del aviso de error | 1.4.3 | **Sí** | Pide contraste ≥ 4,5 con colores del sistema. |
| D02 | Foco de «Reintentar» | 2.4.7 | **Sí** | «No activa el estado focus desde el tab». |
| D03 | Etiqueta con `for` equivocado | 1.3.1 | No | — |
| D04 | Enlaces de ayuda 18 × 18 a 2 px | 2.5.8 | No | Habló de su comportamiento y de la etiqueta visible, no del tamaño. |
| E01 | Estado solo con punto de color | 1.4.1 | No | Vio el «icono de estado» y su alineación, no que el estado solo se da con color. |
| E02 | Metadatos `#b0b0b0` | 1.4.3 | No | — |
| E03 | Foco de los botones «Revisar» | 2.4.7 | **Sí** | «Tampoco se seleccionan los botones de Revisar ni muestra el estado focus». |
| E04 | Botón de ordenar sin nombre | 4.1.2 | No | Anotó que recibe el foco y no hace nada (maqueta). |
| F01 | Error de «Rol» solo con borde rojo | 1.4.1 | No | — |
| F02 | «Restablecer» `#f29bbf` | 1.4.3 | **Sí** | «No pasa el mínimo de 3.1 y mucho menos el preferible de 4.5». |
| F03 | Salario sin etiqueta asociada | 1.3.1 | No | — |
| F04 | Interruptor 16 × 10 | 2.5.8 | **Sí** | Pide un tamaño táctil de 32 px. |
| F05 | Botón de información 16 × 16 | 2.5.8 | **Sí** | Pide un mínimo de 24 o 32 px. |

## Lo que anotó y no es un fallo de la prueba
No cuenta como acierto ni como fallo de la hoja. Se explica para que el criterio sea el mismo cuando se lean los informes del agente.

| Anotación | Por qué no cuenta |
|---|---|
| Botones, iconos, enlaces e interruptor «no hacen nada» | Las pantallas son maquetas estáticas: no tienen lógica. |
| La casilla no se marca con Enter | Comportamiento estándar: una casilla se marca con la barra espaciadora. Cumple 2.1.1. |
| Tab salta el segundo botón de radio | Comportamiento estándar: un grupo de radio es una sola parada de Tab y se recorre con las flechas. |
| Con el ratón no aparece el foco | Comportamiento estándar de `:focus-visible`: el anillo se muestra al navegar con teclado. 2.4.7 solo pide foco visible con teclado. |
| El desplegable no abre con Tab ni enfoca el chevron | Es un `select` nativo: el chevron no es un control aparte y se abre con espacio o flechas. |
| Enter en el desplegable borra el formulario | Lo más probable es que el formulario de la maqueta (`action="#"`) se envíe y recargue la página; no se ha reproducido. En un producto real habría que revisarlo (3.2.2), pero aquí es un efecto de la maqueta. |
| «¿Abrir el teléfono?» | Es el enlace `tel:` del navegador; es lo esperado. |

## Qué pasa ahora
1. Francia revisa este cruce y la hoja sellada. Si encuentra un error en la hoja, se corrige **antes** del pre-registro (constitución, principio 10: primero se revisa el examen).
2. Las mejoras de diseño que no son WCAG están en `observaciones-diseno.md`.
3. Pre-registro: commit de `evals/precision/` y `CLAUDE.md`, con el `git status` y el mensaje enseñados antes. El push lo hace Francia.
