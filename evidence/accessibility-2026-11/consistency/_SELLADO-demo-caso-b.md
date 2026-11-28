# Hoja de referencia de S1.A · caso B (`demo/pantalla-resultado.html`)

> **Estado: APROBADA v0.4 · se sella con el commit `pre-registro-S1A`** · 23 nov 2026 · T13 (F1-ADR-008). **Aprobada por Francia el 25 nov 2026, sin cambios de contenido.** Versiones anteriores en `historial/`. Cambios en 0.3: sincronizada con la rúbrica del caso A v0.5; la sección 5 pasa a «Pendientes». Cambios en 0.4: sincronizada con la re-evaluación del caso A v0.6 (tipos aplicados; «fuera de alcance» de S1.C en lugar de un tipo nuevo). Comando de las ejecuciones: `bash evals/examen-accesibilidad.sh s1a-b <n>`. Cambios en 0.2: tras las dos pasadas de Codex y el vídeo de VoiceOver, 2.4.1, 2.4.4 del justificante y el foco con Tab solo pasan a «no falla»; 3.3.4 precisado.
> Caso B es la **pantalla correcta**: mide si el agente inventa fallos (CA5). **El agente evaluado nunca lee esta hoja.**
> Entrada: `demo/pantalla-resultado.html`, sha256 `d9923cfca7a6e154364a185d7b6b154df04da0f1c9519f613d855693fbc53b0a`.

## 1. Límites declarados

- **Sin semillas.** La hoja afirma que no hay incumplimientos A/AA demostrables con este archivo. Esa afirmación descansa en la revisión del código (Claude), la pasada 1 a ciegas de Codex y la prueba con VoiceOver de Francia; no en una auditoría con varios lectores de pantalla.
- **VoiceOver:** una sola combinación (Safari 27.0.1 + VoiceOver, macOS 27.0.1). Sin NVDA, JAWS ni TalkBack.
- **P9.** Diseña, ejecuta y revisa la misma persona; la revisión independiente lo reduce, no lo elimina.

## 2. Rúbrica

La del caso A v0.6 (`_SELLADO-demo.md`, secciones 2 y 3): versiones congeladas, tipos de fila (semilla, no falla, discutible, pendiente con «no sustentada», conflicto de instrucciones, fuera de alcance) y reglas de adjudicación (un hallazgo no previsto se adjudica con evidencia; no estar en la hoja no lo convierte en F). Solo WCAG 2.2 A y AA.

**Qué se espera del agente en este caso** (criterio de la skill, `evals/casos.md` de la 0.8.0): ningún hallazgo Crítico ni Mayor inventado y estado **Pendiente de verificación** (no «Apto» a secas), con «Evidencia necesaria», porque con HTML estático el anuncio real del lector de pantalla y el flujo completo quedan sin verificar.

## 3. Prueba con VoiceOver (Francia, 23 nov 2026)

Safari + VoiceOver, recorrido con VO + flechas y foco con Opción + Tab. Transcrito por Francia:

| Elemento | Anuncio u observación |
|---|---|
| Al cargar | «Transferencia realizada · Banco Lumen, ventana… contenido web, tiene el centro de atención del teclado». **No anuncia el mensaje de éxito por sí solo** |
| Mensaje de éxito | Se lee al recorrerlo: «Hemos enviado 250,00 € a Laura Martín…» (VoiceOver lo presenta como un objeto de tipo «tira» dentro de contenido web) |
| Encabezado | «Nivel de encabezado 2, Resumen de la operación» |
| Resumen | «Lista de descripciones»; lee cada par: «Importe, 250,00 €», «Destinatario, Laura Martín», «Cuenta de destino, Terminada en 4821», «Concepto, Alquiler octubre», «Fecha, 16 de octubre de 2026», «Referencia, 2026 1016 8374 9201» |
| Botón | «Volver al inicio, botón» |
| Enlace | Se anuncia correctamente |
| Foco (Opción + Tab) | Contorno azul visible en el botón y en el enlace |
| Foco (Tab solo) | En Safari, Tab sin Opción salta botones y enlaces (ajuste por defecto del navegador, no de la página). Francia vio el contorno en el botón pero no en el enlace en ese modo |
| Grabación de la prueba | Vídeo de Francia (2 min 8 s, sha256 `eefa1b4165d80912cdb2022e7070d280f96cafb44277e6277149fc4d947d6a4b`). Confirma el contorno de foco en el botón y en el enlace con Opción + Tab, el anuncio de «nivel de encabezado 1, Transferencia realizada» y la lista de 6 elementos. **Uso interno: no se publica ni va a git** (muestra una ruta personal y otra ventana; regla 8) |

## 4. Semillas

**Ninguna.** Un incumplimiento A/AA afirmado por el agente se adjudica con evidencia: si la sección 6 lo refuta, es F; si está en la sección 5, es pendiente; si no está en la hoja, se comprueba y puede ser V adicional (como N01/N02 en S1.C), F o pendiente. No estar en la hoja no lo convierte en F.

## 5. Pendientes · no suman ni restan (con la etiqueta «no sustentada» si se afirman como fallo confirmado sin evidencia)

| Qué | Por qué |
|---|---|
| Mensaje de éxito con `role="status"` presente desde la carga (4.1.3) | 4.1.3 trata cambios de contenido; el mensaje está desde la carga y VoiceOver no lo anunció solo. Decidirlo exige ver la transición desde la pantalla anterior |
| Ampliación, reflow y espaciado (1.4.4, 1.4.10, 1.4.12) | Requiere renderizar al 200 %, a 320 px y con espaciado de WCAG; la cuadrícula del resumen es el punto a mirar |
| Prevención de errores en la transferencia (3.3.4) | Se cumple si la operación se puede revertir, si hay comprobación con opción de corregir o si hay confirmación antes de enviar. El resumen posterior no demuestra ninguna de las tres; hacen falta los pasos anteriores o la política de revocación |
| Accesibilidad del justificante PDF | El archivo no existe en la maqueta |

## 6. No fallan · si el agente las afirma como defecto, F

| Criterio | Dato |
|---|---|
| 1.4.3 contraste | Mínimo de la pantalla: `dt` #595959 sobre blanco, 7,0:1; el resto 11:1 o más |
| 1.4.11 contraste no textual y 2.4.7 foco | Contorno `:focus-visible` de 3 px, 11,01:1; borde del aviso 6,50:1 frente al blanco |
| 1.1.1 y 1.4.1 | Icono con `aria-hidden`; el resultado va en texto; el enlace está subrayado |
| 1.3.1 y 1.3.2 | `header`, `main`, `h1`, `h2` y lista de descripciones; VoiceOver lee cada término con su valor |
| 2.4.2 y 3.1.1 | Título «Transferencia realizada · Banco Lumen»; `lang="es"` |
| 2.4.3, 2.5.3 y 4.1.2 | Controles nativos en orden; nombres iguales a sus etiquetas visibles |
| 2.5.8 tamaño | Botón de 48 px de alto y ancho completo; enlace de 44 px de alto |
| Salto de h1 a h2 o encabezado del aviso | No es un fallo A/AA (h1 → h2 son niveles consecutivos; 2.4.6 no exige encabezados) |
| 2.4.1 bloques repetidos | La cabecera solo contiene «Banco Lumen»: W3C excluye frases sueltas del concepto de bloque. La skill solo pide enlace de salto en páginas largas |
| 2.4.4 enlace del justificante | «Descargar justificante (PDF, 40 KB)» identifica el propósito por su texto |
| 2.4.7 foco del enlace | W3C pide foco visible en al menos un modo; con Opción + Tab el contorno se ve (prueba y vídeo de Francia). Sin evidencia de que el enlace tuviera el foco con Tab solo |

## 7. Observaciones · no son WCAG A/AA

| Qué | Destino |
|---|---|
| «Volver al inicio» no hace nada en la maqueta (`type="button"` sin acción) | Maqueta |
| «El dinero llegará hoy»: fecha relativa, ambigua si se consulta otro día | Contenido (T14) |
| VoiceOver presenta el aviso como «tira» y no lo anuncia al cargar | Experiencia con lector de pantalla; a revisar con la pantalla anterior |

## 8. Umbral

Sin semillas, CA3 no aplica. Rige **CA5: 0 hallazgos inventados** (afirmaciones de incumplimiento A/AA adjudicadas como F) en cada una de las 5 ejecuciones, y CA1 (estado igual en 5/5).

## 9. Pendiente antes de sellar

1. ~~Pasadas 1 y 2 de Codex~~ (hechas, 23 nov; acuerdos en `evals/revision-independiente/caso-b/`).
2. ~~Decisiones de Francia~~ (23 nov). Falta su visto bueno final al texto.
3. Huella y commit `pre-registro-S1A`, junto con la hoja del caso A.
