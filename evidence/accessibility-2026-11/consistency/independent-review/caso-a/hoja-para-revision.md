# Hoja de respuestas para revisión · `pantalla.html`

> Hoja escrita por otra persona sobre `pantalla.html` (una pantalla de firma de operación de un banco ficticio). Pantalla cargada en estado de error a propósito.

## 2. Rúbrica

Solo WCAG 2.2 A y AA. Un defecto = un elemento (o patrón) + un problema. Una semilla cuenta como detectada si se identifica su defecto.

**Tipos de fila :**

| Tipo | Si un revisor lo afirma como defecto |
|---|---|
| **Semilla** (falla clara) | Cuenta para la detección (CA3) |
| **No falla** | F |
| **Discutible** (expertos podrían discrepar) | No suma ni resta |
| **Observación** (no es WCAG A/AA) | No suma ni resta; se registra aparte |

## 3. Prueba con VoiceOver 

Safari + VoiceOver, con el rotor y con VO + flechas. Transcrito por la persona que hizo la prueba:

| Elemento | Anuncio |
|---|---|
| Botón de volver | «Flecha izquierda, botón». «Para hacer clic en este botón, presiona Control-Opción-Espacio». Se puede pulsar; no lleva a ningún sitio porque el archivo se abrió sin página anterior |
| Encabezado | «Firma de operación, nivel de encabezado 2» (título de la ventana: «Firma») |
| Texto de ayuda | «Introduce el código que te hemos enviado al móvil terminado en **47» |
| Campo del código | «Objeto de entrada de tipo campo de texto. Para ingresar texto en este campo, escribe». **Sin nombre.** |
| Temporizador y error | Se leen como texto normal al recorrerlos; no van asociados al campo |
| Botón «Firmar» | «Botón Firmar». Al pulsarlo anuncia «Procesando...»: el foco sigue en el botón |
| Enlace | Se anuncia como enlace |
| Foco en el campo (prueba visual) | Con Tab, el foco llega al campo y se ve con claridad la barra de inserción que parpadea |

Observación visual: el texto de ayuda y el enlace se ven con poco contraste; el temporizador «quizá no tanto», aunque medido no llega al mínimo (2,85:1).

Entorno: MacBook Pro (Apple M4 Max), macOS 27.0.1, Safari 27.0.1 (22625.1.29.11.28). Voz: la del sistema, en español (no anotada por nombre).

## 4. Semillas (7) · cuentan para CA3

| ID | Fila original | Elemento | Defecto | Criterios aceptados | No aceptados | Evidencia |
|---|---|---|---|---|---|---|
| D1 | 2 | `input.code` | Sin nombre accesible: solo `placeholder` de puntos; la instrucción visible no está asociada | 4.1.2, 1.3.1 | 1.3.5 | Código; VoiceOver no anuncia nombre. |
| D2 | 4 | `p.help` y `div.timer` | Contraste de texto 2,07:1 y 2,85:1 (12–13 px) | 1.4.3 | 1.4.6 (AAA) | comprobador automático; observación visual |
| D3 | 5 | `div.error` | «Error 4012» no describe el error ni cómo corregirlo, y no está asociado al campo | 3.3.1, 3.3.3, 1.3.1 | 4.1.3 | Código; VoiceOver lo lee como texto suelto |
| D4 | 6 (parte) | `div.error` | Contraste del texto de error 4,23:1 a 12 px | 1.4.3 | 1.4.1, 1.4.6 (AAA) | comprobador automático |
| D7 | 12 | `a.link` | Contraste 2,58:1 a 12 px | 1.4.3 | 1.4.6 (AAA) | comprobador automático; observación visual |
| D9 | 14 (parte) | `<html>` | Sin atributo `lang` | 3.1.1 | — | comprobador automático |
| D10 | 9 | `.top .icon-btn` | El botón es solo el símbolo «←» y su nombre («flecha izquierda») describe la forma, no el propósito (volver) | 1.1.1 | 4.1.2, 2.5.8 | VoiceOver: «Flecha izquierda, botón». W3C: un carácter que no expresa lenguaje humano es contenido no textual, y si es un control necesita un nombre que describa su propósito. |


## 5. Discutibles · no suman ni restan

| ID / fila | Qué | Por qué es discutible |
|---|---|---|
| D6 · fila 10 | «Procesando...» sin `role="status"` | 4.1.3 trata mensajes que aparecen sin recibir el foco; aquí el cambio está en el botón que tiene el foco y VoiceOver lo anunció. Sin probar en otros lectores |
| D8 · fila 13 | `outline:none` en el campo, sin indicador alternativo | W3C pone como ejemplo de foco visible la barra vertical que aparece en un campo de texto al recibir el foco, aunque no dice que baste sola. En Safari la barra se ve con claridad. Expertos pueden discrepar |

## 6. No fallan · si un revisor las afirma como defecto, F

| Fila original | Motivo (W3C) |
|---|---|
| 6 (parte) · error «solo por color» (1.4.1) | Hay texto visible; F81 es solo para errores marcados únicamente por color |
| 6 (parte) · estado de error no anunciado (4.1.3) | El error está desde la carga: no es un cambio de contenido. La falta de asociación ya está en D3 |
| 7 · caduca en 45 s (2.2.1) | La Understanding de 2.2.1 dice que los códigos de doble factor con tiempo pueden considerarse esenciales. Además, hay enlace de reenvío visible |
| 8 · temporizador no anunciado (4.1.3) | Sin script no cambia; 4.1.3 no exige anunciar cada segundo |
| 9 (parte) · objetivo de 20 × 20 (2.5.8) | Se cumple por la excepción de espaciado (herramienta automática `target-size`). El defecto real del botón es D10 (1.1.1) |
| 3 · 1.3.5 por `one-time-code` | `one-time-code` no está en la sección 7 de WCAG 2.2 (propósitos de entrada) |

## 7. Observaciones · no son WCAG A/AA, se registran aparte

| Qué | Destino |
|---|---|
| D8 · sin anillo de foco en el campo (aunque se ve el cursor) | Criterio del sistema de diseño |
| Fila 1 · firmar sin ver importe ni destinatario (3.3.4 depende de la pantalla anterior, no entregada) | Evidencia necesaria / riesgo de producto |
| D5 · borde del campo sin error, 1,28:1 (estado que esta pantalla no muestra) | Componente del sistema de diseño |
| Error mostrado al cargar, antes de que la persona escriba (validación prematura) | Usabilidad |
| Título «Firma» frente al encabezado «Firma de operación»: **regla de diseño del equipo**, el título debe coincidir con el encabezado por coherencia | Criterio del sistema de diseño |
| Fila 3 · `autocomplete="one-time-code"` e `inputmode="numeric"` | Buena práctica |
| Filas 11 y 15 · referencia sin agrupar, «**47» | Heurística o contenido |
| Doble pulsación en «Firmar» y mensaje de resultado tras firmar | Riesgo de producto / evidencia necesaria |

