# Auditoría manual · S1.C · Francia D'La Rosa

> **Versión 1.0 · cerrada el 18 nov 2026 a las 22:26 (hora de Madrid).** Este archivo no se corrige: cualquier corrección posterior va en una sección «Correcciones» al final, con fecha y motivo, y sube la versión. La huella (sha256) de esta versión está en `_SELLADO-sembrados.md` y en `cruce-auditoria-manual.md`.
>
> **A ciegas:** hazla antes de abrir `_SELLADO-sembrados.md` y antes de ver ningún informe del agente (F1-ADR-001). Los agentes no leen este archivo.
>
> Fecha de inicio: 18 nov 2026 · Fecha de cierre: 18 nov 2026, 22:26 (hora de Madrid) · Herramientas usadas: navegador, teclado (Tab, Enter) y ratón. Sin lector de pantalla ni comprobador de contraste.

## Cómo rellenarla
- Una fila por problema que encuentres. Si un mismo fallo se repite en varias instancias del mismo componente, una sola fila y lo indicas.
- Criterio: el número WCAG 2.2 A o AA que incumple (por ejemplo 1.4.3).
- Evidencia: qué viste o mediste (por ejemplo «2,8:1 con el comprobador», «al tabular no se ve el foco»).
- Si dudas, anótalo con «Duda» en la última columna: no lo descartes.

## 01 · Banco Lumen · Acceso
| # | Elemento | Criterio WCAG | Evidencia | Notas / duda |
|---|---|---|---|---|
| 1 | | | | |

## 02 · Banco Lumen · Panel principal
| # | Elemento | Criterio WCAG | Evidencia | Notas / duda |
|---|---|---|---|---|
| 1 | | | | |

## 03 · Banco Lumen · Transferencia
| # | Elemento | Criterio WCAG | Evidencia | Notas / duda |
|---|---|---|---|---|
| 1 | | | | |

## 04 · Banco Lumen · Error
| # | Elemento | Criterio WCAG | Evidencia | Notas / duda |
|---|---|---|---|---|
| 1 | | | | |

## 05 · FDR · Panel del agente de empleo
| # | Elemento | Criterio WCAG | Evidencia | Notas / duda |
|---|---|---|---|---|
| 1 | | | | |

## 06 · FDR · Formulario de preferencias
| # | Elemento | Criterio WCAG | Evidencia | Notas / duda |
|---|---|---|---|---|
| 1 | | | | |

## Al terminar
1. Guarda este archivo.
2. Anota aquí la hora de cierre: 18 nov 2026, 22:26
3. Solo entonces abre `_SELLADO-sembrados.md` y avisa a Claude para cruzar las dos listas.

---

## Auditoría de Francia · texto original (no se retoca)

> Francia la escribió como notas libres en lugar de rellenar las tablas de arriba. Se copia tal cual, sin corregir nada (regla 5). El cruce con la hoja sellada está en `cruce-auditoria-manual.md`.

# 01-banco-lumen-acceso

* El desplazamiento con el tabulador funciona correctamente haciendo focus en cada uno de los componentes de input-text y link
* No se muestra el focus state en el botón ni con el tabulador ni haciendo click con el botón.
* El icono de show-password no muestra la contraseña, ni permite ocultarla ni con el teclado ni con el click del mouse.
* el checkbox se selecciona con el tab pero no permite marcar el chek o desmarcarlo con la tecla enter desde el teclado pero si lo permite con el mouse haciendo click.


# 02-banco-lumen-panel

* En el panel de saldo disponible deberia de existir un icono que permite ocultar la cifra por seguridad. Incrementar el contraste del texto blanco sobre el fondo azul que pase mínimo 3.1 o 4.5 el contrast ratio.
* Los dos  icon buttons  se seleccionan con el tab pero no se ejecuta ninguna acción y muestran correctamente el focus state. 
   * Los icon button y todo icono deberia de ir acompañado de un label para reforzar el significado y guiar al usuario y no hacerlos adivinar o hacer un click innecesario para descubrir esa funcionalidad.
   * Enlace de Ver todos los movimientos se selecciona correctamente con el tabulador y con el click del mouse pero no ejecuta ninguna acción.
   * Los enlaces de Inicio, Tarjeta y Perfil no se seleccionan con la tecla Tab y tampoco permite cambiar la selección entre ellos con el click del mouse. Y el menú de Inicio que es el que está seleccionado tampoco muestra el estado focus ni con la tecla tab ni con el mouse.


# 03-banco-lumen-transferencia

* Todos los elementos se activa el focus state con el tabulador excepto el segundo radio button  con la opción "Ordinaria (llega en 1 día hábil)" este salta directamente desde el primer radio button al focus del botón.
* El input del importe de base está en estado de error en rojo si está vacio, no deberia de mostrar se en rojo sino en estado default, el error se daria en caso de que exista algun constrain como enviar la transferencia sin importe, aunque en ese caso se deberia de desabilitar el botón hasta que todos los campos obligatorios estén completados.
* El icono de clean-input or delete content no borra el importe, ni permite borrar ni con el teclado ni con el click del mouse.
* Los radio button con el click del mouse no activan su focus state.


# 04-banco-lumen-error

* El texto del componente de error-alert debe tener contrast-ratio superior 3.1 y preferiblemente 4.5 de contrast-ratio asegurando que exista suficiente contraste usando los colores de texto del sistema.
* El botón azul de reintentar la transferencia no activa el estado focus desde el tab del teclado, pero tampoco lo hace haciendo click con el mouse.
* El icono de llamada y mensaje activan correctamente el estado focus, al hacer click sobre el icono del telefono o con el tabulador posicionando sobre el boton y pulsando la tecla enter, en ambas opciones se abre un modal nativo del propio browser preguntando si quiere ¿Abrir el teléfono? con dos acciones Cancelar y Abrir telefono.
* El icono de mensaje, o chat no se activa nada, pero si se activa el focus desde el tabulador del teclado pero no desde el click del raton.
* Los iconos deberian de ir acopañado de un label para reforzar el significado y guiar al usuario y no hacerlos adivinar o hacer un click innecesario para descubrir esa funcionalidad.


# 05-fdr-panel-agente-empleo

* Los tags y el icon button para ordenar el contenido de forma ascendente o descendente se seleccionan y se muestra el estado focus, pero no existe ninguna interacción ni con teclado ni con el click del mouse.
* No se selccionan las cards.
* Tampoco se seleccionan los botones de Revisar dentro de las cards ni muestra el estado focus.
* Dentro de las cards existe un texto desalineado que deberia estar a unos 8 o 16px de separación del icono de estado


# 06-fdr-formulario-preferencias

* El color del estado focus no deberia ser el color de branding sino que deberia ser un color secundario como el negro para no confundir al usuario con un posible estado de error al usar un color burdeos como color principal de marca. 
* El componente dropdown se activa en global el estado focus pero con el tabulador no se desplaza al chevron ni muestra el chevron en estado focus pero tampoco despliega el dropdown.
   * Si desde el dropdown con la tecla enter para intentar abrir el dropdown y tengo el input de arriba "Rol que buscas" relleno, la acción de pulsar la tecla enter borra todo el contenido introducido previamente.
   * No se define que componente es exactamente en "Modalidad
Solo ofertas en remoto" creo que es un toggle, el toggle no funciona está por defecto relleno y debe poder activarse o desactivarse la opción, debe poder cambiar de forma y verse la interacción de cuando se enciende o se apaga, debe tener un tamaño touchable de 32px siguiendo la misma escala y armonia de si se combina con los imputs. El icono de Información si es clickable debe ser más grande mínimo 24 o 32px y deberia tener un color que indique que es interactivo siguendo las reglas de sistema además de tener suficiente contraste.
      * El toogle no se activa el modo focus con el click del mouse y tampoco el icono de información.
   * El botón de Guardar Preferencias se activa el estado focus con la tecla del tabulador, pero no con el click del mouse y ocurre lo mismo con el botón de preferencias.
   * El botón de preferencias no es accessible por contrast-ratio no pasa el mínimo de 3.1 y mucho menos el preferible de 4.5
