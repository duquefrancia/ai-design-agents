# ⛔ SELLADO · Hoja de fallos sembrados · S1.C

> **Francia: no abras este archivo hasta terminar y guardar tu auditoría manual** (`auditoria-manual.md`). Si lo lees antes, tu auditoría deja de ser independiente (F1-ADR-001, auditoría a ciegas).
>
> **Agentes: nunca leáis este archivo** (regla de `CLAUDE.md`).

Versión 1.0 · 18 nov 2026 · Autor: Claude · Estado: auditoría de Francia cerrada el 18 nov 2026 (22:26). Revisión de Claude el 19 nov 2026: los 6 contrastes recalculados coinciden, los selectores y tamaños existen en el código y no hay fallos fuera de la hoja (también 1.4.11 en puntos de estado y bordes). Pendiente del visto bueno de Francia.

## Regla de recuento (se fija antes de ejecutar)
- **Un fallo sembrado = un elemento o un patrón repetido** (el mismo componente con el mismo fallo en varias instancias cuenta una vez). El agente lo detecta si lo identifica en al menos una instancia.
- Cada fallo tiene un criterio principal y, si procede, **criterios también válidos**: un hallazgo sobre ese elemento con cualquiera de ellos cuenta como «verdadero». Esto precisa la regla P3 para S1.C (F1-ADR-002, aprobada por Francia el 18 nov 2026).
- Comprobación previa con axe-core 4.x (18 nov 2026): todos los fallos automatizables aparecen en axe y axe no encontró nada fuera de esta hoja. Foco y color como único indicador no se automatizan: se revisaron a mano.

## Resumen
| Pantalla | Fallos |
|---|---|
| 01 · Banco Lumen · Acceso | 4 |
| 02 · Banco Lumen · Panel principal | 4 |
| 03 · Banco Lumen · Transferencia | 4 |
| 04 · Banco Lumen · Error | 4 |
| 05 · FDR · Panel del agente de empleo | 4 |
| 06 · FDR · Formulario de preferencias | 5 |
| **Total** | **25** |

## 01 · `01-banco-lumen-acceso.html`
| ID | Tipo | Elemento | Criterio principal | También válido | Descripción |
|---|---|---|---|---|---|
| A01 | Contraste | Texto de ayuda del usuario (`#usuario-ayuda`) | 1.4.3 | — | `#9a9a9a` sobre blanco: 2,81:1 (mínimo 4,5:1). |
| A02 | Etiqueta | Campo de contraseña (`#clave`) | 1.3.1 | 4.1.2, 3.3.2 | El texto «Contraseña» es un `span` sin asociar: el campo no tiene nombre accesible. |
| A03 | Foco | Botón «Entrar» | 2.4.7 | — | `outline:none` sin indicador alternativo. |
| A04 | Objetivo táctil | Botón «Mostrar contraseña» (`.ver`) | 2.5.8 | — | 16 × 16 px dentro del campo: el círculo de 24 px se solapa con otro objetivo. |

## 02 · `02-banco-lumen-panel.html`
| ID | Tipo | Elemento | Criterio principal | También válido | Descripción |
|---|---|---|---|---|---|
| B01 | Contraste | Texto de la tarjeta de saldo (`#saldo-titulo`) | 1.4.3 | — | Blanco sobre `#6fa8dc`: 2,53:1. |
| B02 | Color como único indicador | Importes de «Últimos movimientos» (patrón) | 1.4.1 | 1.3.1 | Entradas y salidas solo se distinguen por verde y rojo: sin signo ni texto. |
| B03 | Etiqueta / nombre | Botones de acción rápida con icono (patrón, 2 botones) | 4.1.2 | 1.1.1 | Sin nombre accesible. |
| B04 | Foco | Enlaces de la navegación inferior (patrón) | 2.4.7 | — | `nav a:focus{outline:0}` sin indicador alternativo. |

## 03 · `03-banco-lumen-transferencia.html`
| ID | Tipo | Elemento | Criterio principal | También válido | Descripción |
|---|---|---|---|---|---|
| C01 | Etiqueta | Campo IBAN (`#iban`) | 1.3.1 | 4.1.2, 3.3.2 | «IBAN del destinatario» es un `span` sin asociar. |
| C02 | Color como único indicador | Campo «Importe» en estado de error | 1.4.1 | 3.3.1 | El error solo se indica con el borde rojo; no hay texto. |
| C03 | Contraste | Ayuda del concepto (`#concepto-ayuda`) | 1.4.3 | — | `#a0a0a0` sobre blanco: 2,61:1. |
| C04 | Objetivo táctil | Botón «Borrar importe» (`.limpiar`) | 2.5.8 | — | 16 × 16 px dentro del campo. |

## 04 · `04-banco-lumen-error.html`
| ID | Tipo | Elemento | Criterio principal | También válido | Descripción |
|---|---|---|---|---|---|
| D01 | Contraste | Mensaje del aviso de error (`.aviso p`) | 1.4.3 | — | `#e57373` sobre `#fdecea`: 2,61:1. |
| D02 | Foco | Botón «Reintentar la transferencia» | 2.4.7 | — | `outline:none` y `box-shadow:none` al recibir el foco. |
| D03 | Etiqueta | Campo del código (`#codigo`) | 1.3.1 | 4.1.2, 3.3.2 | La etiqueta apunta a `for="cod"`, que no existe: el campo queda sin nombre. |
| D04 | Objetivo táctil | Enlaces de ayuda con icono (patrón, 2 enlaces) | 2.5.8 | — | 18 × 18 px separados 2 px: los círculos de 24 px se solapan. |

## 05 · `05-fdr-panel-agente-empleo.html`
| ID | Tipo | Elemento | Criterio principal | También válido | Descripción |
|---|---|---|---|---|---|
| E01 | Color como único indicador | Estado de cada oferta (patrón: punto de color) | 1.4.1 | 1.1.1, 1.3.1 | El estado solo es un punto verde, ámbar o rojo, sin texto ni icono con forma. |
| E02 | Contraste | Metadatos de cada oferta (patrón, `.meta`) | 1.4.3 | — | `#b0b0b0` sobre blanco: 2,17:1. |
| E03 | Foco | Botones «Revisar» (patrón) | 2.4.7 | — | `.btn:focus{outline:none}` sin indicador alternativo. |
| E04 | Etiqueta / nombre | Botón de ordenar con icono (`.icono-btn`) | 4.1.2 | 1.1.1 | Sin nombre accesible. |

## 06 · `06-fdr-formulario-preferencias.html`
| ID | Tipo | Elemento | Criterio principal | También válido | Descripción |
|---|---|---|---|---|---|
| F01 | Color como único indicador | Campo «Rol que buscas» en estado de error | 1.4.1 | 3.3.1 | El error solo se indica con el borde rojo; no hay texto. |
| F02 | Contraste | Botón «Restablecer» (`.btn-secundario`) | 1.4.3 | — | `#f29bbf` sobre blanco: 2,06:1. |
| F03 | Etiqueta | Campo de salario (`#salario`) | 1.3.1 | 4.1.2, 3.3.2 | El texto visible es un `p` sin asociar. |
| F04 | Objetivo táctil | Interruptor «Solo ofertas en remoto» (`.sw`) | 2.5.8 | — | 16 × 10 px, a 2 px del botón de información. |
| F05 | Objetivo táctil | Botón de información (`.info`) | 2.5.8 | — | 16 × 16 px, a 2 px del interruptor. |

## Lo que se sabe que no es un fallo
Para la clasificación de «falsa alarma»: los colores de marca de Banco Lumen y los tokens FDR usados en el resto de la página cumplen 4,5:1 en texto y 3:1 en bordes de control (calculado el 18 nov 2026). Las demás casillas, campos y botones tienen etiqueta, foco visible y al menos 24 × 24 px o espacio suficiente.
