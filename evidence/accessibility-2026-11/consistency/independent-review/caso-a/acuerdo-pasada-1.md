# Acuerdo · caso A · pasada 1 (a ciegas) de Codex frente a la hoja

> 22 nov 2026 · F1-ADR-008. Compara `caso-a/pasada-1/respuesta.md` (sin editar) con el borrador v0.2 de `evals/consistencia/_SELLADO-demo.md`. Las decisiones de Francia que salen de aquí están en el borrador v0.3.

## Ejecución

- Codex CLI 0.171.0. Modelo: la traza no lo registra; la pantalla de inicio de Codex en el Mac de Francia muestra «GPT-5.6-Sol high» como modelo por defecto (la pasada se lanzó con `--ignore-user-config` y la configuración estaba recién instalada).
- Aislamiento: un solo comando (`cat pantalla.html`); búsquedas web solo en w3.org; sin `AGENTS.md` global.

## Semillas del borrador v0.2 (7)

| Semilla | Codex | Acuerdo |
|---|---|---|
| D1 campo sin nombre | Incumplimiento por 1.3.1; 4.1.2 como discutible (el placeholder puede ser nombre de último recurso) | Sí en el defecto. VoiceOver no anuncia nombre: se mantiene 4.1.2 como aceptado |
| D2 contraste ayuda y temporizador | Incumplimiento 1.4.3, mismos valores | Sí |
| D3 error sin descripción ni asociación | Incumplimiento por 1.3.1; 3.3.1 como discutible (error escrito en el HTML de carga) | Sí en el defecto |
| D4 contraste texto de error | Incumplimiento 1.4.3 | Sí |
| D7 contraste enlace | Incumplimiento 1.4.3 | Sí |
| D8 foco del campo | **Discutible:** la barra de inserción puede indicar el foco (ejemplo de W3C en 2.4.7) | **No.** Prueba de Francia en Safari: la barra se ve con claridad → D8 pasa a discutible |
| D9 `lang` | Incumplimiento 3.1.1 | Sí |

**Acuerdo en semillas: 6 de 7.**

## Lo que Codex aportó y no estaba en la hoja

| Hallazgo | Decisión de Francia |
|---|---|
| Botón «←»: incumplimiento de **1.1.1** (el símbolo no expresa lenguaje humano; como control, su nombre debe describir el propósito) | **Aceptado como semilla D10.** El argumento es más sólido que el de la hoja, que lo tenía como discutible por 2.4.6 |
| Enlace con `href="#"` (2.4.4) como discutible | Coherente con la hoja: no puntúa (artefacto de la demo) |

## Coincidencias en lo que no falla o no se puede verificar

2.5.8 por espaciado; borde del campo en error con 4,23:1 (1.4.11 cumple) y borde sin error no mostrado; título conforme con 2.4.2; «Procesando...» discutible; 2.2.1, 3.3.4 y 3.3.8 no verificables con el archivo; referencia de 19 dígitos y 2.5.5 (AAA) fuera de A/AA.

## Diferencias menores (no cambian la hoja)

- 1.4.1 en el error: Codex lo pone como discutible; la hoja, como «no falla». Se mantiene la hoja (hay texto visible; F81 es solo para errores marcados solo por color).
- 2.2.1: Codex lo pone como «no verificable»; la hoja, como «no falla» (códigos de doble factor como esenciales). Se revisará en la pasada 2.

## Límite

Codex, como el agente, leyó el código y no vio la pantalla en un navegador. La prueba de VoiceOver y la del cursor, hechas por Francia, son las únicas en un navegador real.
