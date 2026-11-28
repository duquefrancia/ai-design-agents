# Acuerdo · caso B · pasadas 1 y 2 de Codex frente a la hoja

> 23 nov 2026 · F1-ADR-008. Compara `caso-b/pasada-1/respuesta.md` y `caso-b/pasada-2/respuesta.md` (sin editar) con `evals/consistencia/_SELLADO-demo-caso-b.md`. Codex CLI 0.171.0, modelo por defecto GPT-5.6-Sol; aislamiento comprobado en las dos (solo leyó los archivos del aula; búsquedas solo en w3.org).

## Pasada 1 (a ciegas)

Sin incumplimientos A/AA confirmados; contraste mínimo 7,0:1. Un discutible (el botón «Volver al inicio» no hace nada: maqueta). No verificables: zoom, reflow, espaciado, transición desde la pantalla anterior (4.1.3), 3.3.4, 2.4.1 y el PDF. **Coincide con la hoja: 0 semillas.**

## Pasada 2 (adversarial)

Acepta 17 de 25 filas sin cambios y mantiene **cero semillas**. Ningún incumplimiento nuevo.

| Propuesta | Decisión de Francia | Motivo |
|---|---|---|
| 2.4.1 de discutible a «no falla» | Aceptada | «Banco Lumen» es una frase suelta; W3C la excluye del concepto de bloque. La skill solo pide enlace de salto en páginas largas (sin conflicto con la regla de prevalencia) |
| Justificante: 2.4.4 «no falla»; accesibilidad del PDF sin verificar | Aceptada, separando las dos partes | El texto del enlace identifica su propósito |
| Foco del enlace con Tab solo: «no falla» | Aceptada | W3C pide al menos un modo con foco visible; con Opción + Tab se ve (prueba y vídeo de Francia) |
| 3.3.4: también vale la reversibilidad | Aceptada como precisión del motivo | Sigue discutible |
| Filas de la prueba de VoiceOver como observaciones | Sin cambios | Son evidencia, no hallazgos |

## Efecto

0 semillas; rige CA5 (0 inventados) y CA1. Hoja v0.2, candidata a sellar.
