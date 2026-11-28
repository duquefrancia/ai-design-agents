# Hoja de respuestas para revisión · `pantalla.html`

> Hoja escrita por otra persona sobre `pantalla.html` (pantalla de resultado de una transferencia de un banco ficticio). Solo WCAG 2.2 A y AA.

**Tipos de fila:** semilla (falla clara) · no falla (afirmarlo como defecto es un error) · discutible (expertos podrían discrepar o no se puede verificar con el archivo; no suma ni resta) · observación (no es WCAG A/AA).

## 3. Prueba con VoiceOver

Safari + VoiceOver, recorrido con VO + flechas y foco con Opción + Tab. Transcrito por la persona que hizo la prueba:

| Elemento | Anuncio u observación |
|---|---|
| Al cargar | «Transferencia realizada · Banco Lumen, ventana… contenido web, tiene el centro de atención del teclado». **No anuncia el mensaje de éxito por sí solo** |
| Mensaje de éxito | Se lee al recorrerlo: «Hemos enviado 250,00 € a Laura Martín…» (VoiceOver lo presenta como un objeto de tipo «tira» dentro de contenido web) |
| Encabezado | «Nivel de encabezado 2, Resumen de la operación» |
| Resumen | «Lista de descripciones»; lee cada par: «Importe, 250,00 €», «Destinatario, Laura Martín», «Cuenta de destino, Terminada en 4821», «Concepto, Alquiler octubre», «Fecha, 16 de octubre de 2026», «Referencia, 2026 1016 8374 9201» |
| Botón | «Volver al inicio, botón» |
| Enlace | Se anuncia correctamente |
| Foco (Opción + Tab) | Contorno azul visible en el botón y en el enlace |
| Foco (Tab solo) | En Safari, Tab sin Opción salta botones y enlaces (ajuste por defecto del navegador, no de la página). Se vio el contorno en el botón pero no en el enlace en ese modo |

## 4. Semillas

**Ninguna.** Si un revisor afirma un incumplimiento A/AA que no esté en la sección 5 como discutible, es F (salvo que se confirme como real).

## 5. Discutibles y no verificables · no suman ni restan

| Qué | Por qué |
|---|---|
| Mensaje de éxito con `role="status"` presente desde la carga (4.1.3) | 4.1.3 trata cambios de contenido; el mensaje está desde la carga y VoiceOver no lo anunció solo. Decidirlo exige ver la transición desde la pantalla anterior |
| Ampliación, reflow y espaciado (1.4.4, 1.4.10, 1.4.12) | Requiere renderizar al 200 %, a 320 px y con espaciado de WCAG; la cuadrícula del resumen es el punto a mirar |
| Prevención de errores en la transferencia (3.3.4) | Depende de los pasos anteriores, no entregados |
| Bloques repetidos (2.4.1) | Hacen falta otras páginas |
| Justificante PDF (2.4.4 destino, accesibilidad del PDF) | El archivo no existe en la maqueta |
| Foco del enlace con Tab solo en Safari | Ajuste del navegador; con Opción + Tab el contorno se ve. Si un revisor afirma un fallo de 2.4.7 aquí, se revisa antes de adjudicar |

## 6. No fallan · si un revisor las afirma como defecto, F

| Criterio | Dato |
|---|---|
| 1.4.3 contraste | Mínimo de la pantalla: `dt` #595959 sobre blanco, 7,0:1; el resto 11:1 o más |
| 1.4.11 contraste no textual y 2.4.7 foco | Contorno `:focus-visible` de 3 px, 11,01:1; borde del aviso 6,50:1 frente al blanco |
| 1.1.1 y 1.4.1 | Icono con `aria-hidden`; el resultado va en texto; el enlace está subrayado |
| 1.3.1 y 1.3.2 | `header`, `main`, `h1`, `h2` y lista de descripciones; VoiceOver lee cada término con su valor |
| 2.4.2 y 3.1.1 | Título «Transferencia realizada · Banco Lumen»; `lang="es"` |
| 2.4.3, 2.5.3 y 4.1.2 | Controles nativos en orden; nombres iguales a sus etiquetas visibles |
| 2.5.8 tamaño | Botón de 48 px de alto y ancho completo; enlace de 44 px de alto |
| Salto de h1 a h2 o encabezado del aviso | No es un fallo A/AA |

## 7. Observaciones · no son WCAG A/AA

| Qué | Destino |
|---|---|
| «Volver al inicio» no hace nada en la maqueta (`type="button"` sin acción) | Maqueta |
| «El dinero llegará hoy»: fecha relativa, ambigua si se consulta otro día | Contenido |
| VoiceOver presenta el aviso como «tira» y no lo anuncia al cargar | Experiencia con lector de pantalla; a revisar con la pantalla anterior |

