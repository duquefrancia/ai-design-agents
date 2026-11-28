# Acuerdo · caso A · pasada 2 (adversarial) de Codex frente a la hoja

> 22 nov 2026 · F1-ADR-008. Compara `caso-a/pasada-2/respuesta.md` (sin editar) con la versión neutra de la hoja que recibió Codex (`caso-a/hoja-para-revision.md`, derivada del borrador v0.3). Las decisiones de Francia están en el borrador v0.4 de `evals/consistencia/_SELLADO-demo.md`.

## Ejecución

- Codex CLI 0.171.0, modelo por defecto GPT-5.6-Sol (esfuerzo high, según la pantalla de inicio de Codex; la traza no lo registra).
- Aislamiento: solo leyó `hoja.md` y `pantalla.html`; búsquedas web solo en w3.org; sin `AGENTS.md` global.

## Resultado

**Codex acepta 17 de 23 filas sin cambios** y propone cambios en 6. Además, señala 2 posibles ausencias.

| # | Propuesta de Codex | Decisión de Francia | Motivo |
|---|---|---|---|
| 1 | D8: de discutible a «no falla» (la barra de inserción es ejemplo de foco visible en W3C) | **Se mantiene discutible** | La skill define `outline:none` sin alternativa como línea roja. Por la regla de prevalencia, la fila no puede ser «no falla» |
| 2 | D3: 3.3.3 no está demostrado | **Aceptada:** 3.3.3 pasa a neutro | Con un código opaco no se sabe qué corrección se conoce |
| 3 | Falta 4.1.2 por el estado de error del campo | **Aceptada, dentro de D3** | Mismo defecto (el error no está expuesto por código): se agrupa |
| 4 | Fila 7: el motivo de la hoja es débil (el reenvío apunta a `#` y la excepción de «esencial» no está demostrada) | **Aceptada y ampliada:** la fila pasa de «no falla» a discutible | No se puede verificar con el archivo y la skill lo ancla como Mayor (regla de prevalencia). Corrige una recomendación anterior de Claude |
| 5 | Falta 2.4.4 en el enlace con `href="#"` | **Rechazada:** pasa a observación | El texto del enlace deja claro su propósito; lo que falla es la maqueta. En la pasada 1, Codex lo había clasificado como discutible |
| 6 | D1, D6 y fila 1: de acuerdo con matices | Sin cambios | Matices ya recogidos en la hoja |

## Regla nueva que sale de esta pasada

**Regla de prevalencia:** cuando el criterio escrito de la skill es más estricto que WCAG, la fila es discutible, nunca «no falla». Registrada en F1-ADR-008 y en la sección 2 de la hoja.

## Efecto en la hoja

7 semillas (sin cambios); CA3 ≥ 6/7 (sin cambios). Cambian D3 (criterios), la fila 7 (tipo) y las observaciones.

## Límite

Codex leyó el código y no vio la pantalla en un navegador. La única prueba en navegador real es la de Francia (VoiceOver y cursor en Safari).
