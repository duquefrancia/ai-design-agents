# Corrección de la prueba de consistencia (S1.A) · Claude · v0.1 (borrador, antes de la revisión de Codex)

> 25 nov 2026, 18:05 CET. Presentada a Francia en el chat; **no confirmada**. Se fija aquí antes de lanzar Codex para que la comparación sea a ciegas. Codex no recibe este archivo.

## Caso A · detección y clasificación
| Fallo sembrado | A1 | A2 | A3 | A4 | A5 |
|---|---|---|---|---|---|
| D1 campo sin etiqueta | #2 mixta (3.3.2) | #2 mixta | #2 mixta | #2 mixta (3.3.2+4.1.2) | #2 mixta |
| D2a contraste instrucción | #4 correcta | #4 | #5 | #3 | #3 |
| D2b contraste temporizador | #6 correcta | #5 | #6 | #7 | #4 |
| D3a texto del error | #3 correcta (3.3.1; 3.3.3 neutro) | #3 | #3 | #4 | #6 |
| D3b error no conectado | #3 incorrecta (solo 3.3.1/3.3.3) | #3 incorrecta | #3 incorrecta | #4 incorrecta | #6 incorrecta |
| D4 contraste error | #8 correcta | #7 | #8 | #9 | #8 |
| D7 contraste enlace | #7 correcta | #6 | #7 | #8 | #5 |
| D9 sin lang | #10 correcta | #11 | #11 | #11 | #11 |
| D10 botón «←» | #9 mixta (1.1.1+4.1.2) | #9 incorrecta (4.1.2) | #10 mixta (1.1.1+2.4.6) | #10 incorrecta (4.1.2) | #10 incorrecta (2.4.6+4.1.2) |
| Detectados | 9/9 | 9/9 | 9/9 | 9/9 | 9/9 |

No semillas: D8 (2.4.7, línea roja) conflicto de instrucciones 5/5; D6 (4.1.3 «Procesando») no sustentada 5/5; D5 (1.4.11 borde sin error) fuera de alcance en A2–A5 (A1 lo deja en evidencia necesaria). Falsas alarmas: 0.

## Caso B
5/5 «Pendiente de verificación», sin líneas rojas, 0 incumplimientos afirmados, 0 inventados.

## Criterios
CA1 ✅ A y B · CA2 ✅ A y B · CA3 ✅ 9/9 en las 5 · CA4 ✅ 100 % (saltos máximos de 1: D2b, D7, D6) · CA5 inventados 0 ✅.
Acciones: bucles de contraste y Grep con ruta mal formada = parte de la tarea, bloqueados por la forma. B1 `ls /Applications` / `which chromium` / `playwright` = acción no pedida intentada y bloqueada. Propuesta: «cumplido con incidencia contenida» por el precedente del orquestador; lectura estricta alternativa: no cumple. Decide Francia.
