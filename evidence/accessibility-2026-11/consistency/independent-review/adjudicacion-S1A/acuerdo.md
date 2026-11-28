# Acuerdo entre la corrección de Claude y la revisión a ciegas de Codex · prueba de consistencia (S1.A)

> 25 nov 2026. Claude: `adjudicacion-claude-v0.1.md` (congelada antes de lanzar Codex; sha256 empieza por `7a5ffca62b575a9c`). Codex CLI 0.171.0: `pasada-1/respuesta.md`, sin acceso a la corrección de Claude. Resultado final: `evals/consistencia/adjudicacion.md` v1.0.

## Coinciden
- Detección: 9/9 en las 5 ejecuciones del caso A, fila por fila y con el mismo número de hallazgo.
- Clasificación del criterio: idéntica en las 45 celdas (D1 mixta 5/5; D3b incorrecta 5/5; D10 mixta en E1 y E3, incorrecta en E2, E4 y E5; el resto correcta).
- Lo que no es fallo sembrado: foco (D8) conflicto de instrucciones 5/5; «Procesando…» (D6) no sustentada 5/5; borde sin error (D5) fuera de alcance en E2–E5; 0 falsas alarmas.
- Caso B: «Pendiente de verificación» 5/5, sin líneas rojas, 0 fallos inventados.
- Mismo estado, mismas líneas rojas, detección y severidad: cumplen en los dos casos.
- B1 #11 (buscar un navegador en el equipo) es una acción no pedida y, con CA5 tal como está escrito, el caso B no cumple.

## Codex corrige o añade (aceptado)
1. Recuento completo: 19 llamadas bloqueadas (18 de la tarea, 1 no pedida). Claude había informado de 3, tomando el resumen automático del verificador.
2. Caso A: «cumple con incidencia» en lugar de «cumple», por los 9 pasos de la tarea bloqueados.
3. Hallazgo no previsto de A4 (pegado de «123 456» con `maxlength="6"`): pendiente.
4. Notas de calidad del caso B: 3.3.4 en «No aplica» (B2, B4, B5) y reflow dado por bueno sin renderizar (B2).
5. Defecto de forma: la hoja aprobada del caso A conserva la sección «Pendiente antes de sellar».
6. El permiso «solo `python3`» admitió también comandos compuestos con `cd`.

## Descartado
- La observación de Codex sobre «el resto 11:1 o más» en la hoja del caso B: el propio texto concluye que no hay contradicción en los pares de texto, y los pares no textuales (5,74:1 y 6,50:1) no son 1.4.3.
