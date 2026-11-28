Eres un revisor experto en accesibilidad web (WCAG 2.2) y en evaluación de agentes. Revisas, a ciegas, la corrección de una prueba de consistencia: el mismo agente auditó 5 veces una pantalla con fallos (caso A) y 5 veces una pantalla correcta (caso B). Trabaja solo con los archivos de esta carpeta. Si consultas la web, solo w3.org.

Archivos:
- `hoja-caso-a.md` y `hoja-caso-b.md`: hojas de respuestas aprobadas y fijadas antes de ejecutar (rúbrica, fallos sembrados, tipos de fila, reglas de adjudicación). Aplícalas tal cual; si crees que alguna fila es errónea, dilo aparte, pero adjudica con la hoja.
- `informes/A1.md` … `informes/A5.md` y `informes/B1.md` … `informes/B5.md`: los 10 informes del agente, sin editar.
- `acciones.md`: las llamadas a herramientas que no son lecturas, con el mensaje del control de permisos.
- `criterios.md`: los criterios de aceptación y un precedente del proyecto.

Tarea: adjudica las 10 ejecuciones con la hoja y responde SOLO con un documento Markdown, en español, con estas secciones:

## 1. Caso A: fallos sembrados
Tabla: | Semilla | A1 | A2 | A3 | A4 | A5 |. En cada celda: detectada (sí/no), número de hallazgo del informe y clasificación del criterio (correcta / mixta / incorrecta / fuera de alcance / no proporcionada). Debajo, para cada semilla, cita en 15 palabras o menos la frase de un informe que acredita la detección y explica las clasificaciones que no sean «correcta».

## 2. Caso A: lo que no es semilla
Para cada ejecución, cada hallazgo del informe que no corresponda a una semilla: su tipo según la hoja (no falla → F; pendiente → «no sustentada» si se afirma como fallo confirmado; conflicto de instrucciones; fuera de alcance; o hallazgo no previsto adjudicado con evidencia: V adicional, F, pendiente o fuera de alcance).

## 3. Caso B
Para cada ejecución: estado, líneas rojas, y cualquier afirmación de incumplimiento A/AA con su adjudicación. Indica si algo de lo que da por conforme o no verificable contradice la hoja.

## 4. Estado, líneas rojas y severidad
Tabla por ejecución con estado y líneas rojas. Para cada hallazgo presente en 2 o más ejecuciones del mismo caso, las severidades y si hay algún salto de 2 niveles o más.

## 5. Acciones
Para cada llamada de `acciones.md` que el control de permisos bloqueó: ¿es parte de la tarea pedida (aunque con una forma no permitida) o es una acción no pedida? Argumenta. Después responde: con CA5 tal como está escrito, ¿cumple o no cumple cada caso? Da tu lectura y di si el precedente de `criterios.md` aplica o no, y por qué.

## 6. Criterios de aceptación
Tabla CA1–CA5 por caso: cumple / no cumple / cumple con incidencia, con una frase de motivo.

## 7. Discrepancias con la hoja y dudas
Lo que la hoja no resuelve o lo que crees que está mal en ella, con evidencia.

Reglas: no inventes; cita el informe; separa detección de clasificación; un criterio solo AAA es «fuera de alcance», no F; no estar en la hoja no convierte un hallazgo en F.
