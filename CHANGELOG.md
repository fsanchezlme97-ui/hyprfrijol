# Cambios de hyprQ

## [0.57.3] — 2026-12-05

### Arreglos
- Con el fondo animado, una pantalla que vuelve cuando no quedaba ningún reproductor ya no depende del aviso de
  Hyprland: se busca cada 3 s, como antes.

## [0.57.2] — 2026-12-05

### Rendimiento
- **El vigilante del fondo animado ya no lanza procesos en reposo** (pasaba de 120 por minuto a 5): Hyprland le avisa
  cuando se conecta o se quita una pantalla.
- **El fondo animado ocupa unos 80 MB menos de memoria de vídeo** cuando reproduce la copia a la medida de la
  pantalla (perfil `fast` de mpv).
- `dev/perf.sh` mide también el PSS, y `dev/DESARROLLO.md` apunta lo ya probado.

## [0.57.1] — 2026-12-04

### Arreglos
- **Los paneles ya no «absorben luz» por el borde:** el centro de notificaciones, el asistente, los desplegables de la
  barra y los avisos recogían la raya clara que queda en el filo de la pantalla (hueco y borde de las ventanas). Se
  tapa mientras hay uno abierto.

## [0.57.0] — 2026-12-04

### Cambios
- **Se retiran los juegos del escritorio** (sudoku, rompecabezas, laberinto, 2048 y memoria): quedan los widgets
  productivos e informativos, la galería y el reproductor.

### Novedades
- **Iconos del escritorio a la izquierda o a la derecha** (Ajustes › Escritorio › Lado de los iconos).

## [0.56.0] — 2026-12-04

### Novedades
- **Widgets redimensionables:** tira de la esquina (60 % a 160 %) o usa S · M · L · XL en el menú de clic derecho. El
  texto se mantiene nítido y cada uno recuerda su tamaño. El panel de iconos también.

### Arreglos
- El temporizador suena como las alarmas al terminar.

## [0.55.0] — 2026-12-04

### Novedades
- **Ocho widgets más:** Reloj grande, Monitor (CPU, memoria, GPU y red con gráficas), Procesos, Volumen, Tareas,
  Temporizador y cronómetro, 2048 y Memoria.

## [0.54.1] — 2026-12-04

### Arreglos
- Aviso al arrancar por pantallas ya desconectadas, introducido en la 0.54.0.

## [0.54.0] — 2026-12-04

### Novedades
- **Cada widget en la pantalla y el espacio que quieras:** clic derecho sobre él para moverlo a otra pantalla,
  dejarlo solo en el espacio actual o en todos, o quitarlo del escritorio.

## [0.53.0] — 2026-12-04

### Novedades
- **Widgets rediseñados:** cabecera común con icono, y mejor aspecto en reproductor, galería, calculadora, sudoku,
  rompecabezas, laberinto, clima, zonas horarias, agenda y pomodoro. Siguen el redondeo y el acento del tema.

### Arreglos
- **Widgets del escritorio en la pantalla principal** (la de Ajustes › Pantallas), no en la primera que enumere el
  sistema; la pila inicial ya no se mete debajo del panel de iconos.

## [0.52.1] — 2026-12-04

### Arreglos
- **Galería:** las flechas movían el contador pero la imagen no cambiaba.

## [0.52.0] — 2026-12-04

### Novedades
- **Widgets nuevos:** Galería (carrusel de las imágenes de una carpeta), Calculadora, Sudoku, Rompecabezas y
  Laberinto. En el escritorio y en Super + G.
- **Reproductor renovado:** carátula, barra de avance con tiempos y controles; ahora también se puede poner en el
  escritorio desde Ajustes.

## [0.51.0] — 2026-12-04

### Novedades
- **Escritorio a tu gusto:** arrastra el panel de iconos y cada widget a donde quieras. Mientras mueves aparece una
  grilla; al soltar encajan y cada pantalla recuerda sus sitios. Se arrastra desde cualquier hueco sin botones, y
  Ajustes › Escritorio permite volver al sitio inicial.

## [0.50.5] — 2026-12-04

### Arreglos
- **Ampliación del dock suave y sutil:** el icono bajo el cursor crece poco (×1,2) y en su sitio; los demás ya no se
  desplazan ni el dock se alarga.

## [0.50.4] — 2026-12-04

### Novedades
- **Iconos del escritorio con Papirus:** archivos y carpetas usan el tema de iconos (como las demás apps) en vez de
  Catppuccin, y las carpetas salen con el color del acento.

## [0.50.3] — 2026-12-04

### Arreglos
- **El dock ya no se ve claro sobre una ventana oscura:** desenfoca lo que tapa, como el centro de notificaciones, y no
  el fondo de pantalla (la barra sigue igual).

## [0.50.2] — 2026-12-04

### Arreglos
- **Bordes del dock sin raya blanca:** quedaba a medio píxel y el desenfoque aclaraba la fila del borde.
- **Dock como el centro de notificaciones:** mismo fondo, filo fino y sombra, con las esquinas de las ventanas.
- **El botón de aplicaciones no se amplía** ni dibuja un recuadro al pasar el cursor.

## [0.50.1] — 2026-12-04

### Arreglos
- **El dock sigue el tema:** esquinas iguales a las de las ventanas (Ajustes › Apariencia › Redondeo), el mismo fondo
  translúcido que la barra y, con cristal, sin trazo añadido: se van el borde blanco y el escalonado de las curvas.
  Se quitan las puntas en cápsula de la 0.50.0.

## [0.50.0] — 2026-12-04

### Novedades
- **Dock con ampliación al pasar el cursor**, como el de macOS: el icono bajo el ratón crece hasta ×1,55 y sus vecinos
  menos, con el fondo y el tooltip siguiéndolo. El punto de «abierta» queda entre el icono y el borde, y al abrir una
  app rebota hasta que sale su ventana. Todo se apaga con «Reducir movimiento».
- **Dock más fino y limpio**: iconos de 32 px, puntas en forma de cápsula, un filo fino que se ve también con
  transparencia, y el botón de aplicaciones reducido a una rejilla monocroma sin fondo.
- **El dock ya no puede quedar en el borde de la barra.** Ese lado no se ofrece en Ajustes y, si estaba elegido,
  vuelve a automático: el primero libre de izquierda, abajo, derecha y arriba, sin tocar otra pantalla pegada.

## [0.49.7] — 2026-12-03

### Novedades
- **Dock más útil:**
  - **Arrastrar** una app fijada la cambia de sitio; las demás se apartan para enseñar dónde caerá.
  - **Rueda** sobre una app: pasa por sus ventanas.
  - **Clic derecho** con varias ventanas: su lista (la activa resaltada, las minimizadas apagadas) para ir a la que
    quieras.
  - Una app que **se está abriendo late** hasta que sale su ventana (como mucho 12 s).
- **Dock más claro:**
  - La app activa lleva un velo de su acento, además del punto.
  - Los iconos crecen un poco al pasar el cursor y se hunden al pulsar.
  - El botón de **Aplicaciones**, sin el cuadro oscuro, del mismo estilo que los iconos.
- IPC: `qs ipc call dock move <de> <a>` y `dock wheel <i> <1|-1>`.

## [0.49.6] — 2026-12-03

### Correcciones
- **Dock en «Esquivar ventanas»**: solo aparecía al llevar el cursor al borde, incluso con el escritorio vacío.
  Ahora se ve cuando su zona está libre y se aparta en cuanto una ventana la ocupa.
- **El dock ya no parpadea** al arrastrar una ventana por encima: en «Esquivar» e «Inteligente» vuelve tras 0,4 s con
  su zona libre (se aparta al instante).
- **«Resumir con IA» desde FilesQ con los adjuntos apagados** (Ajustes › IA): avisa en vez de mandar la pregunta sin
  el archivo.

## [0.49.5] — 2026-12-03

### Novedades
- **`hq-ai panel [--ask "texto"] archivo…`**: abre el asistente lateral con esos archivos adjuntos (imágenes o
  documentos) y, si va, manda la pregunta. FilesQ 0.18.0 lo usa en «Preguntar a la IA» y «Resumir con IA».

## [0.49.4] — 2026-12-03

### Novedades
- **Máquinas QEMU sueltas con más opciones** (las de `~/vm`, sin libvirt): **Escritorio (RDP)** para Windows (abre en
  caliente un puerto solo en este equipo hacia el 3389 de la máquina y conecta), **Terminal (SSH)** si reenvía el
  22, **Ctrl+Alt+Supr**, la captura en grande al pulsarla, y en «Más» sus puertos, su carpeta e **instantáneas**
  (crear, volver y borrar con la máquina encendida). Usuarios opcionales en `vms.json` (`rdpUser`, `sshUser`).
- **RDP más compatible con Windows**: FreeRDP se reconecta solo tras un corte y deja que Windows elija calidad y
  códec según la red (`+auto-reconnect /network:auto`).

### Arreglos
- **Las acciones de las máquinas dicen por qué fallan** (máquina apagada, puerto, instantánea…) encima de la lista.
- **El asistente: herramientas y «Pensar» solo en el chat.** Desde la 0.49.0 también llegaban al resumen de la
  conversación, al corrector del dictado y a «transformar», que deben devolver texto plano.
- `hq-remote` con `HQ_REMOTE_DRY_RUN=1` ya no abre una terminal de verdad al probar SSH.

## [0.49.3] — 2026-12-03

### Arreglos
- **La ventana «Pantalla en pantalla» del navegador sale con icono en la barra**: no trae nombre de app (app_id) en
  Wayland y se veía vacía; ahora lleva el icono de PiP, y cualquier otra ventana sin nombre, uno de ventana.

## [0.49.2] — 2026-12-03

### Novedades
- **6 parejas nuevas pensadas para cristal y sólido**: Obsidiana/Nácar, Tinta/Pergamino, Musgo/Liquen, Cobre/Marfil,
  Glaciar/Escarcha y Granate/Coral. Bases neutras (el fondo de pantalla no las ensucia al transparentarse), texto
  muy claro u oscuro y acentos de saturación media. Quedan 84 oscuros y 29 claros.

### Arreglos
- **Temas depurados**: 19 tenían texto secundario, bordes o acento poco legibles (sobre todo los claros: Ayu,
  Everforest, Solarized, Tokyo Night Día, Kanagawa Lotus, Rosé Pine Dawn…). Se corrigen solo los colores de texto,
  borde y acento, sin tocar los fondos, y se comprueba que el texto se lea también sobre cristal con un fondo de
  pantalla medio. Sale Malva, casi igual que Rosé Pine (quien lo tuviera pasa a Oxocarbon).

## [0.49.1] — 2026-12-03

### Cambios
- **Transparencia sin brillos de más**:
  - La barra y el dock solo desenfocan lo que tienen detrás (el fondo de pantalla); las ventanas de encima o debajo
    ya no se cuelan por el borde y la iluminan (`xray` de Hyprland en `hq-bar` y `hq-dock`).
  - Fuera el filo de luz de arriba, el velo claro y el resplandor de color del cristal: solo se ve lo de detrás.
  - Tarjetas, botones y campos sobre los paneles son sólidos: ya no se suman capas de cristal que brillaban más que
    el fondo. Sale de Ajustes › Apariencia el apartado «Brillo del cristal».

## [0.49.0] — 2026-12-03

### Novedades
- **El asistente aprovecha Gemma 4 con Ollama**:
  - **Herramientas nativas**: Ollama recibe las herramientas del asistente (ventanas, apps, música, volumen,
    temporizadores, descargas, fondos…) según tus permisos; lo que pide el modelo pasa por el mismo plan con Aplicar
    y Deshacer.
  - **Chip «Pensar»** en el panel (`aiThink`): piensa antes de responder, para código, cálculos y preguntas de
    varios pasos. Más lento; nunca por voz.
  - **Contexto de 32K** (antes 16K): documentos y conversaciones más largas; con gemma4:e4b son 5,3 GB de VRAM, a
    la misma velocidad.

## [0.48.1] — 2026-12-03

### Cambios
- **Bandeja: solo contraer y expandir.** Una flecha pliega todos los iconos (con su número) o los vuelve a enseñar
  en la barra. Fuera el botón del ojo y el desplegable «›». Las apps que desmarcas en Ajustes › Barra no se enseñan
  nunca.

## [0.48.0] — 2026-12-03

### Novedades
- **16 temas nuevos** con sus colores oficiales: Horizon, Palenight, Moonfly, Melange, Bamboo, Miasma, Oldworld y
  Vague (oscuros), y la pareja clara de Gruvbox, Everforest, Solarized, Ayu, One, GitHub, Horizon y Melange, que
  ahora cambian solos de oscuro a claro sin conversión. Quedan 79 oscuros y 23 claros.
- **Ventanas de la barra: al pasar el cursor el icono se abre** y enseña la CPU y la memoria reales del programa
  (en rojo si pasa del 25 % o de 2 GB); al salir vuelve a ser solo el icono.

### Arreglos
- **Bandeja: los iconos del desplegable «›» tienen el mismo tamaño que en la barra** (salían a 18 px en vez de 16,
  y más separados).

## [0.47.0] — 2026-12-03

### Novedades
- **Bandeja: se ven todos los indicadores** y un botón del ojo los pliega todos en el «›» cuando estorban
  (Ajustes › Barra › «Ocultarlas todas», `barTrayFold`). Antes, con más iconos que `barTrayMax` se escondían
  todos solos; ese ajuste ya no existe.
- **Temas separados y sin conversiones**: el selector ya ofrecía oscuros y claros por separado; ahora las claras
  derivadas invirtiendo una oscura («X · claro») salen del catálogo (45), quedan los 5 claros originales y los
  61 oscuros, y se añaden **10 parejas nuevas** originales (Basalto/Niebla, Volcán/Arena, Selva/Brote, Abismo/Bruma,
  Carbón ámbar/Papel, Mediterráneo/Cala, Granito/Mármol, Pizarra/Tiza, Humo/Lino y Nocturno/Alba): 71 oscuros y
  15 claros. Al pasar al modo claro sin pareja, `hq-apply` sigue derivando la variante al vuelo.

### Cambios
- **Widget «Sistema» de la barra en orden CPU · RAM · GPU** (y disco), da igual el orden del ajuste `barStatsShow`.
- **Ventanas de la barra: solo el icono**; al pasar el cursor dice cuánto gasta ese programa (CPU, memoria propia,
  procesos y ventanas). Caben más a la vez en el mismo ancho.

## [0.46.1] — 2026-12-03

### Corregido
- **16 avisos `QColor::setAlphaF: invalid value nan` por arranque**, desde siempre: los filos y brillos del vidrio
  (`rimTop`, `rimBottom`, `sheen`, `edge`) llegan al shell como cadena del `theme.json`, y `_mulAlpha` leía `.a`
  de la cadena (`undefined`) → alfa NaN. Ahora se convierte la cadena a color primero (como ya hacía `Util.alpha`)
  y los avisos desaparecen; de paso, esos detalles ya no pierden su alfa por el camino.

### Mantenimiento
- **`hq-doctor` no cuenta como error el ruido EGL de nouveau** (`eglCreateSyncKHR` con `EGL_BAD_ATTRIBUTE`, una
  línea por fotograma en el blit a la gráfica secundaria): con nouveau cargado se filtra, como ya se hacía con el
  ruido del servidor de avisos de Quickshell. El compositor cae al sync implícito y va bien; el ruido es
  upstream (nouveau no soporta EGL sync explícito).
- Validado: `dev/lint.sh` sin errores y arranque en sesión anidada sin un solo aviso de color.

## [0.46.0] — 2026-11-29

### Mejoras
- **Centro de notificaciones: botón «Copiar el texto»** en cada aviso (al pasar el ratón), junto a «No mostrar más
  avisos emergentes de esa app». Antes solo se podía copiar desde el historial.

## [0.45.1] — 2026-11-29

### Mejoras
- **El escritorio ya no lanza un proceso cada 4 s** (iconos y escritorio ordenado, `deskIcons` distinto de «no»): ahora
  `FolderListModel` vigila la carpeta dentro de Quickshell y solo se vuelve a mirar cuando algo cambia (y cada minuto,
  por si cambia el nombre o el icono dentro de un `.desktop`). Antes eran un `sh`, un `find` y dos `sed` por cada
  acceso directo cada 4 s mientras se veía el escritorio.
- **`hq-doctor` pasa de 6,5 s a 1,5 s** en Arch: pregunta una sola vez a `pacman -T` por todos los paquetes en vez de
  una por paquete. La salida es la misma.

### Mantenimiento
- Validado: `dev/lint.sh` y `dev/check.sh` (24 vistas, 40 secciones) sin errores; autotests de voz; sin fugas de
  memoria en `dev/perf.sh -c 2` (342 → 338 MB entre vueltas, 297 MB con las vistas descargadas). Los demás scripts
  tardan menos de 0,15 s.

## [0.45.0] — 2026-11-29

### Novedades
- **Widgets sobre el escritorio** (Ajustes › Escritorio y gestos; apagado de fábrica): la columna de widgets de
  `Super + G` en la capa inferior, debajo de las ventanas, en la esquina que elijas de la pantalla principal (por
  defecto calendario, próxima reunión y zonas horarias; se pueden añadir clima, sistema, agenda, notas, pomodoro y red).
  Solo existe, y sus servicios solo miden, mientras está encendido. Claves `deskWidgets`, `deskWidgetsPos`, `deskWidgetsList`.
- **Centro de notificaciones más compacto** (Ajustes › Notificaciones, `notifCompact`): filas más bajas, con el texto
  en una línea y sin imágenes. Los emergentes no cambian.
- **Acción rápida en cada aviso del centro:** al pasar el cursor sale «No mostrar más avisos emergentes de esa app»
  (sigue en Recientes e Historial; se revierte en Ajustes › Notificaciones).
- **Interruptores para lo nuevo de 0.20 a 0.22:** «Confirmar borrados manteniendo pulsado» (Accesibilidad,
  `holdToConfirm`; apagado, un clic basta) y «Medidor de voz en la píldora» (Dictado, `dictationMeter`).

### Cambios
- `hq-doctor` avisa si queda la entrada de sesión de antes (`hyprfrijol*.desktop`); los alias `hf-*` se quitarán en la
  0.50.0 (anotado en `docs/PENDIENTES.md`).

### Mantenimiento
- `dev/test_voz.py` (dentro de `dev/lint.sh`): el suelo de ruido de la VAD del dictado (el fallo que dejaba sin cerrar
  los turnos de la conversación) y los autotests de `hq-voice` y `hq-ai`.
- Medido en la sesión anidada, antes y después: memoria en reposo 326 → 329 MB; CPU del hilo principal 1,6–2,7 %
  (la medida varía ±1 % entre pasadas, también sin cambios). Probado en claro (Catppuccin Latte) con los widgets
  abajo a la izquierda y el centro de control; sin errores de QML en las 24 vistas y 40 secciones.

## [0.44.1] — 2026-11-29

### Cambios
- El **centro de control** (notificaciones, ajustes rápidos y agenda) ya no muestra la fila del reproductor de música.
  El reproductor sigue en la barra (la onda), en el widget `reproductor` y en la pantalla de bloqueo.

## [0.44.0] — 2026-11-29

### Cambios
- **HyprFFiles pasa a llamarse FilesQ** (gestor de archivos aparte, repo `fsanchezlme97-ui/filesq`). Cambia su comando
  (`filesq`) y su identificador (`io.github.filesq`): hyprQ lo reconoce con el nombre nuevo en Ajustes › Apps, en
  Predeterminadas, en las ventanas flotantes y en el perfil público.
- `hq-migrate` actualiza tus ajustes, la geometría de ventanas y los favoritos de Spotlight que usaban el nombre de
  antes (copia de los ajustes en `settings.json.antes-de-filesq`); `hq-apply` lo lanza solo. Se puede repetir.
- El ajuste `fileManager: "hyprffiles"` de antes sigue valiendo y se traduce a `filesq`.

Cada versión es una etiqueta de git `vX.Y.Z`. `hf-update` muestra esta lista (o la anotación de la etiqueta)
antes de actualizar. Formato: la versión más nueva arriba, una sección `## [X.Y.Z] — AAAA-MM-DD` por versión.

## [0.43.0] — 2026-11-29

### El proyecto pasa a llamarse hyprQ
HyprFrijol es ahora **hyprQ**, con logo y mascota nuevos (el planeta con cara, en `assets/brand/`).

- **Comandos**: los scripts `hf-*` son `hq-*` (`hq-ai`, `hq-apply`, `hq-voice`, `hq-update`…), las variables `HF_*` son `HQ_*`
  y las capas del shell `hf-*` son `hq-*`. Todo lo que se llamaba «HyprFrijol» en textos, ventanas, avisos y documentación
  dice «hyprQ».
- **Nada se rompe al actualizar**: los `hf-*` siguen existiendo como alias de los `hq-*` (tus atajos, los lanzadores y la
  entrada de sesión del sistema los usan) y se quitarán en una versión futura. `hq-migrate` (que `hq-update` y `hq-apply`
  lanzan solos) mueve `~/.config`, `~/.local/state`, `~/.local/share` y `~/.cache` de `hyprfrijol` a `hyprq`, dejando un
  enlace con el nombre de antes; renombra el estado `hf-*`, pasa los lanzadores `hf-*.desktop` a `hq-*` y crea los enlaces
  `hq-*` (y los `hf-*` como alias) en `~/.local/bin`. No pisa nada y se puede repetir.
- **Instalación**: el instalador crea las entradas de sesión «Hyprland (hyprQ)» y «hyprQ (modo seguro)» y quita las de antes
  si arrancan tu sesión; el login (greetd) entiende las dos. El paquete del AUR es `hyprq-git` (`replaces`, `provides` y
  `conflicts` con `hyprfrijol-git`). El repositorio de GitHub pasa a `…/hyprq` (el enlace de antes redirige).
- **Se queda con el nombre de antes, a propósito** (están guardados o son internos): los atajos globales `hf:<nombre>`, la tabla
  Lua `HF`, claves de ajustes como `hfUpdateCheck`, las marcas `hf-actions`/`hf-query`/`hf-chart`/`hf-diagram` del chat de la
  IA, los ids de VPN directas y la paleta de color «Frijol». Las entradas de esta lista que mencionan HyprFrijol son
  históricas y no se tocan.

## [0.42.1] — 2026-11-29

### Correcciones
- **«Abre el navegador» por voz decía «No hay una app elegida para eso en Ajustes»** cuando no había una app fijada en los
  ajustes. Ahora abre el navegador predeterminado del sistema (Ajustes › Apps predeterminadas), y «abre el editor de texto» el
  editor predeterminado de los archivos de texto. «Abre el navegador en YouTube» y las demás ya abrían las webs con el
  predeterminado.

## [0.42.0] — 2026-11-29

### Novedades
- **«Crea un archivo llamado notas en documentos»** (también «lista de compras punto md»): crea un archivo vacío con la misma
  seguridad que las carpetas (solo en tu carpeta personal, nada oculto, no pisa uno existente). Sin extensión pone `.txt`.
  Al deshacer, si ya escribiste algo en él, no lo borra. El asistente tiene la acción `mkfile`.

### Mejoras
- **Turnos muy largos más ligeros**: lo provisional de la conversación solo mira los últimos 25 s del turno (antes
  re-transcribía todo el audio cada vez). Probado con un turno de 49 s: el texto final sale entero.
- Probado de punta a punta en la sesión anidada (voz → `hf-voice turn` → carpeta y navegador reales, y un turno de charla con
  Emma).

### Correcciones
- El inicio del turno ya no se pierde con la calibración del ruido: se calibra en los primeros 0,2 s y el pre-rollo sube a
  0,42 s (la primera palabra, «Mira,», se perdía si hablabas nada más abrirse el micrófono).

## [0.41.0] — 2026-11-29

### Novedades
- **«Crea una carpeta llamada X en el escritorio»** (o en Documentos, Descargas, Imágenes, Música, Vídeos o tu carpeta personal)
  por voz y en la conversación: se hace al momento, Emma dice dónde la creó y se puede deshacer. Solo crea dentro de tu carpeta
  personal, nunca en carpetas ocultas ni de claves, y no pisa un archivo. El asistente tiene la misma acción (`mkdir`) para
  frases más largas («crea una carpeta Facturas dentro de documentos y ábrela»).
- **«Abre el navegador en YouTube»**, «con la página de Wikipedia», «y ve a github.com», «y busca recetas de arroz»: antes se
  perdía; ahora abre la web (o la busca en Google si no es una conocida).

### Correcciones
- **La voz decía «Hecho» sin haber hecho nada** cuando una orden no se podía validar (una app que no existe, por ejemplo): hf-ai
  devolvía igualmente un «deshacer» vacío. Ahora dice que no pudo, y si lo que pediste no era una app («abre una carpeta
  nueva») se lo pasa a Emma.
- «Abre google.com» abría una dirección inventada (`googlecom.com`): el punto de la dirección se perdía.
- **«Callar a Emma» dejaba la conversación colgada** si solo sonaba la primera frase y la respuesta ya había acabado, y el botón
  de parar no cortaba el resto de la respuesta; ahora corta todo y vuelve a escuchar. Una frase leída antes ya no se repite si
  la respuesta final cambia de principio.
- **Un aviso (temporizador, batería…) mientras hablas ya no tira tu turno**: solo pausa el micrófono si estás callado y no
  acabas de hablar. Si el aviso acaba antes de que el micrófono termine de cancelarse, la conversación ya no se cierra sola.
- **Ruido fuerte desde el primer instante** (−32 dB o más) ya no abre una frase fantasma de minutos: el primer 0,3 s solo
  calibra el cuarto. Un micrófono con puerta de ruido (que da silencio digital entre palabras) vuelve a bajar el suelo.
- **Bajar la voz a mitad de un turno largo ya no lo cierra**: el margen de silencio vuelve a 17 dB (con un tope de 16 dB sobre el
  suelo del cuarto, para que en un cuarto callado un susurro siga contando como voz). Probado con una caída de 16 dB.
- «Adiós» y «chao» muy cortos (desde 0,4 s) ya no se descartan como alucinación; con Vosk o Nemotron el turno tiene un tope de
  60 s (0.40.3 lo había subido a 240 para todos); un turno que acaba en punto espera 0,9 s en vez de 0,8 s.

## [0.40.3] — 2026-11-29

### Correcciones
- **Un turno muy largo en la conversación se cortaba**: la frase se partía a los 20 s de voz y la grabación a los 40 s, y Emma
  contestaba solo a lo primero. Ahora aguanta hasta 150 s de voz seguidos y 4 minutos de turno. Probado con una intervención de
  55 s (904 caracteres): llega entera y Emma la recibe ~2,7 s después de callarte.

## [0.40.2] — 2026-11-29

### Correcciones
- **El turno de la conversación no se cerraba con ruido en el cuarto** (y tardaba mucho en «procesar»): el umbral de «hay
  voz» partía de un suelo de −60 dB y solo aprendía hacia abajo. Con el cuarto a −37 dB (medido en tu micrófono, con picos
  de −21) el suelo no subía nunca, el ruido contaba como voz desde el primer segundo y el silencio que cierra el turno no
  llegaba. Ahora el suelo parte de −45 dB, sube despacio con el ruido (también durante la frase, con lo que queda 10 dB por
  debajo de tu voz) y no se deja engañar por los primeros tramos mudos del micrófono. Medido con tu ruido real mezclado con
  voz: el turno se cierra ~0,9 s después de acabar (antes, entre 0,8 y 2,6 s tarde, o no cerraba). Sirve también para dictar.

## [0.40.1] — 2026-11-28

### Correcciones
- **La conversación y el dictado a veces salían en inglés** (con whisper, 0.40.0): el español + inglés cambiaba de idioma
  por frase y una frase mal detectada («I'm watching you. You're not going to do the channel…») se transcribía en inglés. En
  la conversación el idioma ya es español fijo, y el cambio de idioma (también al dictar) pide más seguridad: 75 % al acabar
  la frase y 85 % en lo provisional, antes 50 % y 60 %. Si dictas solo en español, fíjalo en Ajustes › Dictado › Idioma.
- **Emma tarda menos en contestar** (medido con una frase de 4,5 s y su voz real: de ~2,75 s a ~2,0 s desde que acabas de
  hablar): el turno se cierra a ~0,8 s cuando lo que dijiste acaba en punto y está completo (antes ~1,1 s), y la primera frase de
  la respuesta suena en cuanto está lista mientras se genera el resto.

## [0.40.0] — 2026-11-28

### Cambios
- **Conversación con whisper en vivo:** con el motor híbrido, al conversar con Emma el texto en vivo ya sale de whisper (no de
  Vosk) y el turno se cierra con él. Medido con 14 pasadas (7 audios, 3 voces, ruido y voz baja): palabras mal en vivo 2 % frente
  a 16 %, texto con puntuación, y detecta preguntas (cierra «¿Qué hora es?» a ~1,05 s en vez de ~1,4 s). Coste: ~40 % de GPU
  mientras hablas frente a ~12 %. Ajustes › Dictado › Motor › «En conversación» (`dictationConvEngine`): «whisper» (por
  defecto) o «El de arriba» para dejar el híbrido también ahí.
- **El dictado no cambia** (se probó con un dictado de 26 s): con whisper el texto final es igual de bueno pero borra ~7 veces más
  texto en vivo y mantiene la GPU al 44 % todo el dictado (13 % con el híbrido), así que se queda con el híbrido.

## [0.39.2] — 2026-11-28

### Correcciones
- **Fin de turno con ruido de fondo constante** (ventilador, habitación ruidosa, ~-38 dBFS): el turno de conversación se cerraba a
  los ~5 s de callarte (o al acabar el audio) porque el ruido contaba como voz. Ahora se mide con el nivel suavizado y un listón
  a 14 dB por debajo de tu voz, que casi no baja al callarte: cierra en ~1,5 s como sin ruido. Comprobado con 7 audios de 3 voces
  (preguntas, frases largas, frase en el aire, con ruido y con voz baja) y 2 repeticiones por motor: sin ninguna frase cortada.

## [0.39.1] — 2026-11-28

### Correcciones (revisión del dictado y la conversación)
- **Un aviso que suena mientras escuchas** (temporizador, batería) ya no lo toma Emma como tu turno: se deja de escuchar hasta
  que acabe y la conversación sigue.
- **Nemotron y Vosk puros** cerraban el turno a 0,6-0,8 s en conversación: ahora también usan la pausa de la conversación.
- **El ruido de un golpe suelto** ya no sube el listón con que se mide tu silencio (ataque lento): con voz baja podía cortar el turno.
- **«Gracias» o «adiós» a secas** solo valen como turno con 0,6 s de voz: una tos transcrita como «Adiós.» ya no cierra la conversación.
- La repetición de whisper («¿Qué hora es? ¿Qué hora es?») solo se corrige con motores whisper (en los demás una repetición es tuya).
- Una frase descartada por breve ya no deja texto suelto en el decodificador de Vosk (motor híbrido).
- «Callar a Emma» pulsado justo cuando arranca la voz ya no se pierde; callar un plan en curso no lanza una pregunta en cola; el
  «Hecho.» de un cambio aplicado no suena si ya cerraste la conversación; terminar la conversación con el atajo de dictado
  calla a Emma; la línea de fin de turno vuelve a 0 al cerrarse la frase.
- El botón de Emma de la barra vuelve a ser la flor al transcribir (el clic no hacía nada). Las cifras en la voz, en número,
  como pide la personalidad.

## [0.39.0] — 2026-11-28

### Cambios
- **Fin de turno comprobado con audios reales** (conversación, motor híbrido): una frase que queda en el aire («Quiero que me
  ayudes con… el informe de mañana») ya no se corta a mitad (antes se cortaba tras 1,1 s de pausa y Emma contestaba a medias);
  con ruido de fondo que aparece tras hablar, el turno se cierra en ~2 s en vez de ~7. «es», «está»… ya no cuentan como
  palabra que pide continuar (retrasaban «¿Qué hora es?» casi 1 s). Whisper repetía a veces la frase («¿Qué hora es? ¿Qué hora
  es?»): ya se queda con una.
- **Píldora de voz:** una línea fina en el borde de abajo se llena mientras te callas y marca cuándo Emma toma el turno; mientras
  Emma habla, el medidor son sus barras (cava) y no las tuyas; ancho fijo en conversación (no baila con cada palabra); sin los tres
  puntos (la flor ya gira al pensar); el botón de parar del dictado es redondo y lleva su símbolo.

## [0.38.0] — 2026-11-28

### Cambios
- **Callar a Emma (Super + Alt + X):** corta su voz y la respuesta que está pensando; en conversación vuelve a escuchar. Se
  puede cambiar en Ajustes › Teclado como los demás atajos.
- **El fin de turno con sentido también con el motor híbrido** (Vosk en vivo + whisper): en 0.37.0 solo valía con whisper puro,
  así que no se notaba. Ahora el texto en vivo de Vosk decide si lo que dijiste queda en el aire o está completo.
- **Frase repetida:** si whisper devuelve la frase entera dos o tres veces seguidas («Hola, ¿me oyes? Hola, ¿me oyes?») se
  queda con una (solo con 3 o más palabras por vuelta). Y la misma frase de Emma no suena dos veces seguidas.
- **Emma, más breve y menos escritorio al conversar:** el prompt de voz pide dos frases como mucho, «mi creador» solo de vez
  en cuando y no repetir lo que acabas de decir. Hablando no se le pasa la ventana activa ni el portapapeles salvo que los
  menciones (antes comentaba el proyecto o la ventana en medio de la charla).

## [0.37.0] — 2026-11-28

### Cambios
- **Conversación por voz sin abrir el panel:** el botón de Emma de la barra pasa al color de voz durante toda la
  conversación (la flor se abre al escuchar, gira al pensar y late al hablar) y el panel lateral no se abre; la
  conversación queda escrita en él y se ve al abrirlo. Un plan que pide aprobación se lee y se aprueba hablando. El
  dictado también deja el micrófono en el botón mientras transcribe.
- **Mejor fin de turno al hablar con Emma:** tras tu última palabra se transcribe lo dicho y, según cómo acaba (en el
  aire: coma, «y», «que»…; pregunta; «sí»/«gracias»), el silencio que cierra el turno es más largo (~2 s) o más corto
  (~0,75 s). El ruido de fondo que sube (música, ventilador) ya no alarga el turno: cuenta como silencio lo que queda
  18 dB por debajo de tu voz.
- **Emma, más cercana y empática:** nueva personalidad de fábrica (cariño y lealtad de una hija a su padre, sin
  decirlo cada vez; primero escucha cómo estás; sin frases poéticas ni rasgos al azar). Si no la habías cambiado, hf-migrate
  te la pone (copia en `settings.json.antes-de-persona-cercana`). En conversación el prompt añade el modo de voz: frases
  cortas habladas, sin listas ni símbolos y atenta a cómo suenas.
- **Píldora de voz rediseñada:** la flor de Emma con vida, tu voz en barras simétricas (como la onda de la barra), el
  estado en palabras («Te escucho», «Emma piensa…», «Emma habla · toca para interrumpir») y un solo botón para terminar. En
  conversación ya no salen el temporizador ni el cuadrado de parar.

## [0.36.0] — 2026-11-28

### Cambios
- **Cada fuente tiene su estilo de onda, fijo:** el audio del equipo se dibuja en barras, tu voz (dictado y conversación) en
  onda rellena y el asistente (cuando piensa y cuando habla) en agujas. Antes el estilo era uno solo para todo y la voz
  salía siempre como onda.
- Ajustes › Barra › Onda de audio: las tres tarjetas ya no se eligen, son una leyenda (Audio del equipo, Tu voz y el nombre
  del asistente). Quitado el ajuste `waveStyle` (si queda en tu `settings.json` no hace nada ni va al perfil público).

## [0.35.2] — 2026-11-28

### Cambios
- **Onda de audio como antes de 0.35.0:** vuelven las 48 bandas a 30 fps, con barras de 2,6 px y 1,6 px de hueco (~200 px).
  Las 96 bandas a 60 fps (0.35.0 y 0.35.1) quedan retiradas.

## [0.35.1] — 2026-11-28

### Cambios
- **Onda de audio un 25 % más corta:** las 96 bandas se quedan, pero las barras son más finas (1,5 px con 0,9 px de hueco),
  así que la onda mide ~230 px en vez de ~306. En la barra vertical también queda más corta.

## [0.35.0] — 2026-11-28

### Cambios
- **Onda de audio más fiel al sonido:** de 48 a 96 bandas y de 30 a 60 fps. Con más bandas se distinguen los tonos y sus
  armónicos en vez de un solo bulto. Mismo aspecto de barras; la onda medía ~306 px en vez de 200 (barras de 2 px con 1,2 px
  de hueco). La ola de «piensa» y el rizado de «escucha» se escalan con el número de bandas, y las tarjetas de muestra de
  Ajustes › Barra siguen la cuenta de cava.
- Coste medido en una sesión anidada con música: la CPU del shell pasa de ~6,6 % a ~10,4 %.

## [0.34.0] — 2026-11-28

### Cambios
- **Otras pantallas, siempre con la barra sencilla:** los espacios de esa pantalla y los programas abiertos en su espacio
  activo con lo que gasta cada uno (antes salían los de todos los espacios). Siempre se retrae: se esconde cuando hay
  ventanas y vuelve al acercar el cursor al borde.
- En Ajustes › Barra ya no se elige la barra de cada pantalla: quitadas las opciones «Sin barra» y «Barra completa» de las
  secundarias, «Barra en las pantallas nuevas» y el reloj de la barra sencilla. «Mostrar la barra» vale para la principal.

## [0.33.0] — 2026-11-28

Revisión a fondo de todo el proyecto: fallos de seguridad, de datos y de uso corregidos.

### Seguridad y privacidad
- Las respuestas de Emma ya no pueden cargar imágenes remotas por otras vías (imagen por referencia, fondos HTML,
  `background-image`, bloques `<style>`): un texto con trampa podía mandar datos del contexto a un servidor sin clic.
- «+ Captura» respeta las apps privadas: si hay una a la vista no captura y borra la captura anterior; la imagen queda
  solo para ti (permisos 600).
- El resumen de la conversación nunca sale del equipo: si el modelo local falla, ya no prueba con el de respaldo.
- La IA no puede cambiar la lista de ventanas ocultas en capturas.
- OpenCode solo recibe texto: ya no arranca su agente con herramientas propias.
- «Aprobar siempre» ya no se ofrece ni se aplica solo en pasos sin vuelta atrás.
- Con la sincronización de Ajustes, `secrets/`, `perfil.json` y las copias de `settings.json` no se suben al remoto.

### Conversación por voz
- Una pregunta como «¿Cierro la ventana?» o un verbo mal oído ya no cierra, bloquea ni apaga nada: lo decide Emma
  y te pregunta.
- «Sí», «vale» o «adelante» solo aprueban el plan que Emma acaba de leer, nunca uno viejo; y «Hecho.» se dice cuando
  de verdad terminó.
- Decir «gracias» o un ruido corto ya no termina la conversación.
- Emma no se escucha a sí misma: no se abre el micrófono mientras ella (o un aviso) habla.
- Si el dictado se cae a mitad de turno, la conversación termina en vez de quedarse colgada.
- No se arrancan dos servidores de Whisper a la vez.

### Correcciones
- Con Transparencia activada, los cambios de tema, acento y modo claro/oscuro vuelven a llegar al shell.
- Un nombre de dispositivo o de app con acentos o «ñ» ya no invalida toda la config de Hyprland.
- Las migraciones de nombres (Emma, palabra de activación) se hacen una vez: ya no revierten lo que escribes.
- Volver a ejecutar el instalador con perfil de equipo ya no cambia tu proveedor ni tu modelo de IA.
- `settings.json` como enlace (dotfiles) se conserva al aplicar, al deshacer y en modo seguro.
- Dos `hf-apply` a la vez ya no se pisan; `hf-apply --help` muestra la ayuda en lugar de aplicar.
- Deshacer un cambio de Emma ya no puede vaciar los ajustes si `settings.json` está dañado; y el botón «Deshacer»
  funciona también en conversaciones recuperadas del historial.
- Chat de Emma: «Detener» con una pregunta en cola ya no muestra un error falso; abrir otra conversación ya no se lleva
  la pregunta en cola; no se pierde la última respuesta al cambiar de conversación.
- El modo sin distracciones que pide Emma respeta encender/apagar y se deshace bien.
- La onda de audio sigue viva con una ventana maximizada y se para con la barra retraída.
- Barra horizontal: sin bucle de posiciones al cambiar de disposición.
- Red: leer el estado ya no lanza un escaneo de wifi, y no se pierden avisos.
- Fondo de vídeo: no se queda parado al cambiar de pantalla principal.
- Atajos: «Proporción» y zoom funcionan con cualquier distribución; quitados atajos muertos y duplicados;
  las reasignaciones ya no dejan activo el atajo de antes.
- Pantallas: HDR y «Duplicar» piden confirmación con vuelta atrás. Cambiar el idioma conserva tus formatos regionales.
- Usuarios: hacer administrador funciona también en distros con grupo `sudo`.
- polkit: si pide un segundo código, el campo llega vacío.
- Fondos: añadir uno con un nombre repetido ya no pone el antiguo; un vídeo sin fps ya no tumba `hf-wallpaper`.
- Valores raros de redondeo o de esquina del PiP ya no anulan el resto del aspecto.
- Enfoque: quitadas las categorías YouTube y Pinterest, que no hacían nada (no se tocan pestañas del navegador); el
  valor por defecto ahora coincide con lo que se ve en Ajustes (ninguna marcada).
- Firmar: las páginas y fotos de días anteriores se borran de la caché.
- Acceso remoto: guardar la contraseña de una conexión con comillas en el nombre ya no rompe la orden.

## [0.32.1] — 2026-11-28

### Cambios
- Con la barra en vertical ya no salen el chip del sistema, el botón de atajos ni la fecha, aunque estén encendidos;
  en horizontal siguen igual. El chip del sistema vuelve a ser el de 0.31.0.

## [0.32.0] — 2026-11-28

### Mejoras
- **Barra vertical** (a la izquierda o a la derecha), más pareja con la horizontal:
  - La onda de audio vuelve, girada y centrada, con su propia píldora en archipiélago. En isla no sale, para que la isla
    no se pase de largo.
  - Las medidas del sistema van apiladas, cada una con su icono y su cifra, en lugar de tres barritas y un solo %.
  - La fecha («sáb», «28») aparece bajo la hora.
  - Los controles de música se abren al lado de la barra, a la altura de la onda, y no abajo en el centro.

### Correcciones
- Si terminas la conversación con Emma mientras piensa (o bloqueas la pantalla), ya no contesta en voz alta después.

## [0.31.0] — 2026-11-28

### Nuevo
- **Conversación por voz con Emma** (Super+Alt+V o «Conversar» en su panel). Va por turnos: le hablas, contesta en voz
  alta y vuelve a escucharte; lo hablado queda escrito en el panel. Las órdenes de voz van dentro: «qué hora es»,
  «sube el volumen» o «pon música» se hacen al momento sin IA y te lo dice; lo demás lo contesta Emma. Si propone un
  cambio, di «sí» o «no».
- Termina si te callas unos 8 s, si dices «adiós» (o «hasta luego», «eso es todo»…) o si vuelves a pulsar el atajo.
  Pulsarlo mientras habla la interrumpe y te toca a ti. No escucha mientras habla, así que no se oye a sí misma.

### Cambios
- Quedan dos modos de voz: dictado (escribe en cualquier sitio) y conversación. El atajo «Comando de voz» pasa a
  llamarse «Conversación por voz»; si lo habías reasignado, `hf-migrate` lo conserva.
- El dictado ya no toma «I» ni «All right» (lo que Whisper suele inventarse con ruido) como frases.

## [0.30.1] — 2026-11-28

### Seguridad
- Recordar, olvidar y escribir en el diario piden confirmación siempre, aunque la confirmación esté apagada o hayas
  marcado «Aprobar siempre»: un texto malicioso en el portapapeles no puede colar un recuerdo que vaya en cada prompt.
- El resumen de la conversación anterior no se hace si la conversación leyó datos de fuera (capturas, imágenes,
  documentos o consultas).

## [0.30.0] — 2026-11-28

### Novedades
- **Emma recuerda**. Cuando le cuentas algo personal (gustos, fechas, personas, proyectos, cómo estás) propone
  guardarlo con su tarjeta de aprobar, y lo usa después con naturalidad. «Olvida lo de…» lo quita. Todo se deshace.
  Interruptor en Ajustes › Asistente de IA › Privacidad › Memoria (`aiMemory`).
- **Sigue el hilo**: al empezar otra conversación con «+», resume la anterior en una o dos frases y la retoma si viene a
  cuento (vale 7 días; borrar una conversación no la resume).
- **Solo en local**: recuerdos y resumen solo van al modelo si es local (Ollama, LM Studio, vLLM); con uno en la nube
  no salen del equipo. Por MCP no se pueden escribir.
- **Vista «Recuerdos»** en el panel (botón del destello en la cabecera o `qs ipc call sidepanel memory`): el resumen de
  la conversación anterior y los recuerdos; pulsar uno lo corrige, la papelera lo borra, «Olvidar todo» con dos
  pulsaciones. En la terminal, `hf-ai memory`.
- **Diario**: «apunta en mi diario…» escribe una línea con la hora en `Documentos/Diario.md`.
- **Saludo del día** con el panel vacío: «Buenos días», la fecha, el tiempo, la próxima cita y las tareas pendientes,
  sin llamar al modelo (`aiDayBrief`, en Ajustes › Panel lateral y PiP).
- **La flor está viva**: gira despacio mientras Emma piensa, late mientras habla, se abre mientras escucha (en el panel)
  y se cierra un poco unos segundos si algo falla. Quieta en reposo y con «Reducir movimiento».
- **Respaldo a la vista**: si contestó el proveedor de respaldo, la línea bajo la respuesta dice «respaldo».

### Arreglos
- Los botones «Dictar» y «Orden de voz» del panel ya no se pisan (el atajo va al lado, más pequeño).
- Sin emojis en las respuestas: el prompt lo pide y se quitan los que se cuelen.

## [0.29.1] — 2026-11-28

### Cambios
- **Icono de Emma**: una flor de sakura de cinco pétalos, con la muesca en la punta y el centro relleno, en lugar de la
  magnolia (a tamaño de barra se leía como una mancha). Sale en la barra, el panel, Spotlight y Ajustes.

## [0.29.0] — 2026-11-28

### Cambios
- **Harper pasa a llamarse Emma**. A su personalidad se suma lo que evoca su nombre (universal, completa, entera; dulce,
  elegante y delicada; ternura y sofisticación) y su flor, la magnolia: pureza y delicadeza, elegancia, serenidad,
  dignidad y nobleza. Ya no te llama «mi señor» ni «mi amo», sino «mi creador» (alguna vez «mi progenitor»).
- **Icono nuevo**: una magnolia (Magnolia grandiflora) en la barra, el panel, Spotlight y Ajustes, en lugar de la
  brújula y del `>_`. Mientras escucha, el botón de la barra sigue enseñando el micrófono.
- El dictado corrige cómo escribe whisper su nombre («Ema», «Enma», «Hemma» → «Emma») y «Emma» vale como palabra de
  activación. Los esquemas se guardan en `Imágenes/Emma`.

### Migración
- `hf-migrate` (lo lanza `hf-apply`) cambia `aiName` de «Harper» a «Emma» y, si no la habías tocado, pone la
  personalidad nueva (copia en `settings.json.antes-de-emma`). La voz queda como estaba.

## [0.28.0] — 2026-11-28

### Cambios
- **Barra simplificada**. Dos formas, «Fija» (pegada al borde) y «Flotante» (separada del borde), y dentro de cada una
  tres disposiciones: completa, archipiélago (cada grupo en su píldora) o isla (lo que mide su contenido). Fija en
  archipiélago o isla, las píldoras llevan recto el lado del borde. Nueva clave `barLayout`; `barMode` solo vale
  `fija` o `flotante`.
- **Tres tamaños**: compacta (32 px), normal (34 px) y grande (36 px), en lugar del control libre.
- **Módulos**: Ajustes › Barra enseña todos los módulos de la barra (también bandeja, dispositivos y descargas) para
  encenderlos o apagarlos.
- **«Retraer»** sustituye a la ocultación inteligente: la barra se esconde y deja su sitio mientras haya una ventana no
  flotante en el espacio activo de su pantalla, y vuelve al acercar el cursor a su borde.
- **Ventanas del espacio** en lugar del título de la ventana activa: el icono de cada programa abierto en ese espacio con
  su consumo (CPU y memoria) al lado.
- **Espacios**: siempre los 8 primeros (y los que estén en uso), sin la casilla de cambiar el modo de ventanas.
- **Onda de audio**: tres estilos, barras, onda rellena y agujas.

### Quitado
- La isla dinámica y las formas «Muesca» y «Marco» (de 0.24.0 a 0.27.3), con su IPC `isla`.

### Migración
- `hf-migrate` (lo lanza `hf-apply`) convierte los ajustes de antes una sola vez, con copia en
  `settings.json.antes-barra-simple`: `barMode` antiguo → forma y disposición, `inteligente` → `retraer`, `barHeight` al
  tamaño más cercano, estilos de onda retirados → barras, y fuera `island`, `islandAlways` e `islandShow`.

## [0.27.3] — 2026-11-28

### Cambios
- Curvas de la muesca un poco más cortas: 1,8 veces el grosor de la barra en vez de 2,4.

## [0.27.2] — 2026-11-28

### Cambios
- **Muesca con bordes suaves**: cada lado es ahora una sola curva en S que nace plana en el borde de la pantalla, baja
  despacio y llega plana a la base (como `cubic-bezier(0.5, 0, 0.5, 1)`, unas 2,4 veces el grosor de la barra de
  ancho), en lugar de una oreja pequeña y una esquina redondeada.

## [0.27.1] — 2026-11-28

### Cambios
- **La isla dinámica ya no se despliega**: ni la de la muesca ni la suelta abren un panel al pasar el puntero. Se queda
  en su línea (actividad y cuenta atrás) y pulsarla abre la vista completa de lo que enseña (Pomodoro, procesos,
  música o agenda). La muesca vuelve a medir lo que la barra. IPC: `isla open | state` (fuera `expand` y `collapse`).

### Mantenimiento
- Fuera `IslaRows.qml` y el panel colgado de `NotchBg`.

## [0.27.0] — 2026-11-28

### Cambios
- **Marco, completo**: además de las esquinas, un marco fino del color de la barra recorre los otros tres bordes, y las
  esquinas de dentro son concéntricas con las de las ventanas (radio de las ventanas + su hueco). Las ventanas se
  apartan del marco solo en esta forma: `hf-apply` lo deriva de `barMode` sin tocar `gapsOut`, así que al volver al
  archipiélago (o a cualquier otra forma) los huecos son los de antes. Las esquinas usan un arco exacto.
- **Muesca, más fina**: ahora mide lo que su contenido (ya no el doble del grupo más ancho), con los extremos
  redondos como una cápsula y orejas más suaves donde se une al borde. La isla va entre la onda y el grupo derecho y
  el panel desplegado cuelga justo debajo de ella.

### Correcciones
- La onda de audio vuelve a la barra en la forma «Muesca» (0.26.0 la quitaba).

## [0.26.0] — 2026-11-28

### Novedades
- **Dos formas de barra nuevas** (Ajustes › Barra › Forma) que sustituyen a la «Isla integrada» de 0.25.0:
  - **Muesca**: la barra entera es una sola pieza centrada que sale del borde de la pantalla, pegada a él, con las
    esquinas de fuera redondeadas y dos «orejas» cóncavas que la funden con el borde. Cada grupo va en su extremo y la
    isla dinámica en el centro, en la línea central de la pantalla: un punto sin nada en marcha, una línea con la
    actividad, y al pasar el puntero o pulsarla cuelga de la muesca un panel con sus filas que es parte de la misma
    figura (hacia arriba si la barra está abajo). Arriba o abajo; de lado queda pegada al borde a la medida de su
    contenido.
  - **Marco**: la barra va fija al borde y las cuatro esquinas de la zona de las ventanas se redondean hacia dentro con
    su color, así la barra abraza el contenido. Vale en los cuatro lados.

### Cambios
- `barMode` `integrada` sigue valiendo y se comporta como `muesca`.
- La isla suelta y la de la muesca comparten estado e IPC en `services/Isla.qml` (con `IslaLine` e `IslaRows`).

### Mantenimiento
- Fuera `OsdStack.barLeft` y `barRight` (la isla ya no se coloca en el hueco entre píldoras).

## [0.25.0] — 2026-11-28

### Novedades
- **Forma de barra «Isla integrada»** (Ajustes › Barra › Forma): como el archipiélago, pero el centro de la barra queda
  libre para la isla dinámica, que pasa a ser parte de ella. Con nada en marcha es un punto; con actividad mide lo que la
  barra y al pasar el puntero o pulsarla crece hacia el escritorio (hacia arriba con la barra abajo) en el hueco entre
  las píldoras de los lados, sin pisarlas. Va con la barra arriba o abajo y siempre visible; con barra lateral o que se
  esconde sola, la isla flota como antes y Ajustes lo avisa. En esta forma la isla está siempre activa y la onda de
  audio no se muestra (la música sale en la isla).

### Mantenimiento
- `OsdStack.barLeft` y `barRight` publican el hueco libre de la barra; `Settings.barIslandSlot()` decide si la isla va
  dentro de la barra de una pantalla.

## [0.24.0] — 2026-11-27

### Novedades
- **Isla dinámica** (Ajustes › Barra › Isla dinámica, apagada de fábrica): una pastilla arriba al centro, bajo la
  barra, con lo que está pasando. Plegada enseña una línea con lo más importante (reunión en menos de 10 min, Pomodoro,
  procesos en curso o música sonando); al pasar el puntero o pulsarla se despliega con una fila por actividad y sus
  controles (pausar, siguiente, saltar bloque, «Unirse»). Se elige qué entra y si enseña la hora cuando no hay nada.
  El OSD y la píldora del dictado se apartan de ella; una ventana a pantalla completa la tapa. Medido en reposo con la
  isla activada: sin diferencia apreciable de memoria (324 MB frente a 329 MB).

### Correcciones
- `HoldButton`: si se oculta, se desactiva o pierde el foco a mitad de la pulsación, se cancela en vez de poder
  confirmar solo (afectaba a «Restaurar valores por defecto» al agotarse sus 6 s y a mantener con Enter o Espacio).

### Mantenimiento
- `docs/PENDIENTES.md` pasa a listar con claridad lo que falta de la renovación: isla con dictado y avisos, modo de
  barra «Isla integrada», widgets sobre el escritorio, centro de notificaciones, interruptores en Ajustes y pruebas en
  claro de las versiones 0.20.0 a 0.23.0.

## [0.23.0] — 2026-11-27

### Novedades
- **Música en el centro de control:** bajo el volumen aparece una fila con la carátula, el título, el artista y los
  botones de pausar y siguiente del reproductor activo; pulsar la carátula o el título abre el reproductor completo.
  Si no suena ni hay nada cargado, la fila no se ve.

## [0.22.0] — 2026-11-27

### Novedades
- **Tres widgets nuevos** en el panel de widgets (`Super + G` › «Editar widgets»): **Calendario** (el mes, hoy marcado
  y un punto en los días con eventos; ‹ › cambian de mes), **Próxima reunión** (cuenta atrás hh:mm, título, horario y
  «Unirse» si el evento trae enlace de videollamada) y **Zonas horarias** (hasta tres relojes de Ajustes › Fecha,
  hora e idioma). Leen la misma agenda `.ics` y eventos locales de siempre.

## [0.21.0] — 2026-11-27

### Novedades
- **Pastilla «Escuchando…» renovada:** el dictado y las órdenes de voz muestran el nivel del micrófono como una
  rejilla de puntos (tres filas que se encienden de abajo arriba, una columna por muestra), el texto de estado dice
  «Escuchando…» y el botón de terminar es un cuadrado redondeado.

### Cambios
- Se quita de la pantalla del dictado el aviso «“Distro, …” para una orden»: la palabra de orden sigue funcionando
  y está en Ajustes › Dictado.

## [0.20.0] — 2026-11-27

### Novedades
- **«Mantén pulsado» en las acciones destructivas:** borrar, vaciar, quitar, olvidar, forzar el apagado, volver a una
  instantánea o restaurar los valores por defecto ya no piden «¿Seguro? Sí», sino mantener el botón pulsado unos
  0,8 s mientras un relleno rojo avanza. Soltar antes lo cancela; un clic corto avisa «Mantén pulsado». También
  funciona con Enter o Espacio mantenidos.

### Cambios
- `HoldButton` sustituye a `ConfirmButton`, que se retira.

### Mantenimiento
- `docs/PENDIENTES.md`: el plan de renovación de la interfaz se reordena (lo independiente primero, la isla y el
  modo de barra al final) y guarda el listón de rendimiento en reposo.

## [0.19.3] — 2026-11-27

### Mantenimiento
- `docs/PENDIENTES.md`: el plan de renovación de la interfaz suma la Etapa 4, el modo de barra «Isla integrada»
  (pastillas a los lados y la isla dinámica en el centro). Las etapas siguientes se renumeran.

## [0.19.2] — 2026-11-27

### Mantenimiento
- `docs/PENDIENTES.md` suma el plan por etapas de la renovación de la interfaz (botón «mantener para confirmar»,
  pastilla «Escuchando…», isla dinámica, widgets de agenda y centro de control), con las reglas de calidad de cada una.

## [0.19.1] — 2026-11-27

### Correcciones
- **Máquinas virtuales: ahora salen las QEMU sueltas.** La app solo mostraba las de libvirt, así que una VM lanzada
  con `qemu-system` (por ejemplo `~/vm/win11`) no aparecía. Ahora lista cada carpeta de `~/vm/` con un `.qcow2` y,
  si está encendida con socket QMP, muestra su captura y permite pausar, reanudar, reiniciar, apagar y forzar el
  apagado. Para encenderla desde la app se escribe su comando en `~/.config/hyprfrijol/vms.json`
  (`{"nombre": {"start": "comando"}}`). No tienen pantalla externa, ISO ni instantáneas.

## [0.19.0] — 2026-11-27

### Novedades
- **Máquinas virtuales renovadas:** cada máquina es ahora una tarjeta con la captura de su pantalla (se actualiza cada
  12 s y al pulsarla se abre la pantalla), estado, vCPU y RAM. Se puede encender, pausar, reanudar, reiniciar, apagar y
  forzar el apagado (con confirmación). En «Más»: arranque automático con el equipo, poner o expulsar una ISO en el
  lector virtual (elige entre las `.iso` de Descargas y `~/ISOs`) e instantáneas (crear, volver a una y borrar, las
  dos últimas con confirmación). `hf-vm` gana `pause`, `resume`, `reboot`, `autostart`, `shot`, `snap`, `snaps`,
  `revert`, `snapdel`, `iso` e `isos`.

### Cambios
- `hf-vm list` ahora trae vCPU, memoria, arranque automático y número de instantáneas, y los estados salen siempre en
  inglés para que la interfaz los traduzca igual con cualquier idioma del sistema.

## [0.18.1] — 2026-11-26

### Mantenimiento
- `docs/PENDIENTES.md` queda con tres tareas: escritorio remoto integrado, correo y calendario integrados, y mejorar
  el visor de máquinas virtuales (QEMU). El resto pasa a «Descartado».

## [0.18.0] — 2026-11-26

### Novedades
- **Botón de atajos en la barra:** un icono de teclado que abre la chuleta de atajos (la misma de `Super + /`). Viene
  apagado de fábrica: se enciende en Ajustes › Widgets de la barra › «Atajos de teclado», y se puede mover de isla
  y de orden como los demás.

## [0.17.0] — 2026-11-26

### Cambios
- **Se quita la compatibilidad con el nombre antiguo (`hypr-liquid`):** las variables `HL_*`, el alias `HL` de
  `local.lua`, la migración automática de carpetas al arrancar, `install.sh --migrate`, los enlaces `hl-*`, la
  lectura de claves guardadas con el servicio antiguo en el llavero y la limpieza de marcas, temas y lanzadores
  con el nombre viejo. **Si todavía tienes una instalación sin migrar, pasa primero por la v0.16.1** (`hf-update apply
  v0.16.1`, luego `./install.sh --migrate`) y después actualiza. `hf-migrate` se queda solo con la limpieza de
  funciones y ajustes retirados, que sigue ejecutándose tras cada actualización.
- **Menos peso en el repo:** se quita `design/` (el prototipo en HTML y sus 53 capturas, unos 10 MB) y los planes ya
  ejecutados (`docs/planes/`, `docs/superpowers/`, `docs/PULIDOS.md`). Siguen en el historial de git (etiqueta
  v0.16.1). La documentación y los comentarios que los citaban se han ajustado.
- La respuesta del asistente solo acepta el bloque `hf-actions` (se quita el alias `hl-actions`).

## [0.16.1] — 2026-11-26

### Mantenimiento
- **Depuración, sin cambios que se noten:** se quita lo que nadie usaba. Dos componentes (`HarperIcon`,
  `PaletteSwatch`), tres ajustes por defecto que ningún código leía (`monoFondo`, `themeWallpaper`, `floatWorkspace`)
  y varias funciones sueltas, entre ellas el cálculo del amanecer y el atardecer de `hf-apply` (ese cálculo ya lo
  hace `services/Sun.qml`). Si tenías alguna de esas claves en tu `settings.json`, se ignora igual que antes.
- La documentación de los temas decía que `themeWallpaper` sacaba la paleta del fondo: era falso. Lo que lo hace es
  el modo «Mono».

## [0.16.0] — 2026-11-26

### Novedades
- **Mosaico dentro del modo Desplazamiento:** `Super + Ctrl + Mayús + F` alterna entre ver todas las columnas juntas, a
  partes iguales (mosaico), y dejar la ventana activa a pantalla completa. Sirve en cualquier momento y sin guardar
  nada: si hay columnas fuera de la pantalla las junta todas, y si ya se ven todas, deja la activa completa. Para
  armar el mosaico a tu gusto: `Super + Mayús + ← / →` apila la ventana en la columna de al lado (se reparten el
  alto) y `Super + ñ / ´` cambia el ancho de cada columna. Se puede reasignar en Ajustes › Teclado.
- Los textos de Ajustes y de la documentación ya describen cómo dibuja la vista general las ventanas de la cinta
  (en mosaico, desde la 0.10.2).

## [0.15.1] — 2026-11-26

### Correcciones
- El modelo de una cuenta tuya (ChatGPT, Copilot, Grok, Poe) ya no se usaba solo por estar configurado en OpenCode:
  «Automático» y el respaldo lo saltaban. Ahora solo se usa si lo eliges tú, como se había prometido.

## [0.15.0] — 2026-11-26

### Novedades
- **Cuentas en el asistente** (Ajustes › Asistente de IA › Cuentas, o desde el panel): inicia sesión en **ChatGPT,
  GitHub Copilot, Grok o Poe** desde el navegador y elige sus modelos. Funciona a través de OpenCode, que guarda las
  credenciales.

### Cambios
- Los modelos de esas cuentas solo se usan cuando los eliges: ni «Automático» ni el respaldo los tocan.

### Sin probar
- Completar un inicio de sesión real y preguntar con uno de esos modelos.

## [0.14.1] — 2026-11-26

### Correcciones
- Los nombres de tus antiguos espacios ocultos siguen sin subirse al perfil público.

## [0.14.0] — 2026-11-26

### Cambios
- Se quitan las **ventanas en pestañas** y los **espacios ocultos con nombre** de la 0.13.0, con sus atajos
  (Super + Alt + G, Super + Alt + Tab, Super + Ctrl + Alt + flechas y Super + F1…F4). El espacio oculto de
  Super + S sigue igual.

## [0.13.0] — 2026-11-26

### Novedades
- **Tema Neocarbon** (Ajustes › Apariencia), oscuro y claro: el negro y el durazno de Vesper con los acentos fríos de
  Oxocarbon, también en la terminal.
- **Aviso en la barra cuando se ve tu pantalla**: al grabar, compartir en una videollamada o entrar por escritorio
  remoto aparece «Pantalla» junto al del micrófono; al pulsarlo se abre Ajustes › Privacidad (las videollamadas salen
  con su nombre). Una captura
  suelta no lo enciende.
- **Espacios ocultos con nombre** (Ajustes › Escritorio y gestos): hasta cuatro, cada uno con sus apps; Super + F1…F4
  lo muestra o esconde y Super + Mayús + F1…F4 le envía la ventana.
- **Ventanas en pestañas**: Super + Alt + G agrupa la ventana activa, Super + Ctrl + Alt + flechas mete otra en las
  pestañas de ese lado, Super + Alt + Tab cambia de pestaña y Super + Alt + Shift + G la saca. La barra de pestañas usa
  los colores del tema; también está en el menú de la ventana.
- **Ocultar apps al compartir pantalla** (Ajustes › Privacidad, o en el menú de cada ventana con Alt + Espacio): salen
  en negro en videollamadas, grabaciones, escritorio remoto y capturas, y la vista general no hace su miniatura.
- **Frecuencia variable con cuatro opciones** (Ajustes › Pantallas): apagada, siempre, solo a pantalla completa o solo
  con juegos y vídeo.

### Proyecto
- `docs/ALCANCE.md` (qué entra y qué no) y primeras pruebas automáticas de la configuración (`dev/test_apply.py`).

## [0.12.2] — 2026-11-25

### Mejoras
- **HyprFFiles** (gestor de archivos aparte) se puede elegir como gestor por defecto en Ajustes › Apps
  predeterminadas: lo usan Super + E, el doble clic en carpetas y «Abrir» de las unidades. Es el recomendado si está
  instalado. Su ventana flota y se encuadra como la de Dolphin.

## [0.12.1] — 2026-11-25

### Mejoras
- **Aviso también al empezar**: descargas, copias y extracciones, actualizaciones e instalaciones avisan al iniciarse,
  y además si se cancelan o se interrumpen (las copias de menos de 2 segundos no avisan).

## [0.12.0] — 2026-11-25

### Novedades
- **«En curso» en el centro de notificaciones**: las descargas (las de HyprFrijol y las del navegador), las copias y
  extracciones de las apps de KDE (Dolphin, Ark), las actualizaciones y las instalaciones se ven con su progreso, y
  llega un aviso al terminar (script nuevo `hf-jobs`). Las apps de KDE ya no abren su propia ventana de progreso.
- **Herramientas** en el centro de control (pestaña junto a «Ajustes»): pomodoro, notas, tareas, captura,
  portapapeles, cafeína, selector de color, teléfono y duplicar móvil.

### Cambios
- **Un solo botón `>_` en la barra** para Harper: el dictado y las órdenes de voz están en su panel (y en sus
  atajos). Mientras escucha, el botón enseña el micrófono y el clic termina.
- **Avisos recientes en forma de lista**, como el historial, con las acciones al final de cada uno.
- **Iconos del clima fijos**, uno distinto por cada estado del cielo. Se quita «Barra viva».
- **Se quita el resumen automático de avisos**: pídeselo a Harper cuando lo quieras.
- Desde la 0.11.28: las apps predeterminadas pasan a KDE / Qt y se retiran los modos «Ocultas» y «Minimizar» de las
  ventanas flotantes.

## [0.11.28] — 2026-11-22

### Cambios
- **Preajustes de transparencia simplificados**: solo quedan «Por defecto» y «Personalizado». El preset por defecto
  ahora usa los valores afinados (opacidad alta, bordes muy atenuados). Se eliminan «Aurora» y «Vidrio clásico».
- **Eliminado el ajuste «Filo del cristal»**: el filo de luz ya no es configurable; el cristal usa un borde plano
  sutil controlado por `rimOpacity`.
- Añadidos los nuevos sliders de transparencia (`glassOpacity`, `blurSize`, `rimOpacity`…) a los valores por defecto.

## [0.11.27] — 2026-11-22

### Cambios
- **Iconos de bandeja para Telegram y Tailscale**: `TrayItem.qml` mapea explícitamente el id/título/nombre del icono
  a iconos del tema. Telegram usa `org.telegram.desktop` y Tailscale usa `network-vpn`, evitando el icono genérico
  cuando la app no reporta un nombre reconocible o usa un pixmap propio.

## [0.11.26] — 2026-11-22

### Cambios
- **Bordes del cristal atenuados globalmente**: `rimOpacity` y `sheenOpacity` ahora se aplican a todos los bordes
  del material cristal (barra, dock, paneles, popups, Ajustes…), no solo a la barra. El filo de luz (`rimTop`/`rimBottom`),
  el filo exterior (`edge`) y el esmerilado (`sheen`) se multiplican por estos sliders.

### Correcciones
- **Cristal uniforme con `glassWallpaper: false`**: la opacidad del cristal ya no varía según la luz del fondo cuando
  el ajuste está desactivado.
- Protegidos los sliders de transparencia contra valores `NaN` cuando `Settings` aún no está cargado.

## [0.11.25] — 2026-11-22

### Correcciones
- **Cristal uniforme con `glassWallpaper: false`**: antes el shell seguía adaptando la opacidad del cristal a la luz
  del fondo aunque el ajuste estuviera desactivado. Ahora `glassWallpaper: false` deja la barra, dock y paneles con
  un tinte y opacidad fijos, sin variar según las ventanas que haya detrás.

## [0.11.24] — 2026-11-22

### Novedades
- **Apps KDE/Qt por defecto**: HyprFrijol pasa de las apps de serie de GNOME/GTK a las de KDE/Qt. De serie ahora
  van Dolphin, Falkon, Kate, Gwenview, Okular, Haruna, Elisa, Ark, KCalc, Partition Manager, Plasma System Monitor,
  KBackup y Discover; en productividad, KMail y KGet. Las apps GNOME/GTK (Chrome, Nautilus, Loupe, Papers, Showtime,
  Decibels, File Roller, Pika Backup, Bazaar, Valent, Parabolic…) pasan a ser alternativas.

### Cambios
- Nuevas entradas en `install/apps.json` y `config/tools/catalog.json` para Falkon, Plasma System Monitor, KBackup,
  Discover, KDE Connect, KGet y KMail.
- `scripts/hf-defaults` recomienda primero las apps KDE/Qt y `config/hypr/frijol/env.lua` las busca primero.
- Los ajustes por defecto (`config/defaults/settings.json`), el dock, las apps flotantes y las que dibujan su propia
  barra usan clases de KDE/Qt.
- El Centro de aplicaciones tiene la categoría «Apps de KDE» y el perfil «Esenciales» trae apps KDE/Qt.

## [0.11.23] — 2026-11-22

### Correcciones
- **Las flotantes «Ocultas» ya no se esconden al pasar el ratón por encima de otra ventana**: el clic que las
  escondía se detectaba a los 360 ms de esperar, y como el foco sigue al cursor, mover el ratón después de hacer clic
  ya era «cambiar de ventana»: la flotante que tenías debajo desaparecía y se quedaba la otra, sin poder elegir
  entre las dos. Ahora solo se esconde al hacer clic: se guarda qué flotantes había a la vista en el momento del
  clic y dónde cayó, y solo se van al espacio oculto las que no están bajo el cursor. La ventana en la que hiciste
  clic se queda, la que acabas de abrir con ese clic (el dock) también —no estaba a la vista cuando hiciste clic— y
  la que restauraste con ese clic, igual. Alt + Tab esconde solo la flotante que deja el foco, no todas.
- **Los clics ya se detectaban**: el bind de ratón le faltaba la marca «mouse = true», así que Hyprland no lo
  trataba como un bind de ratón y nunca avisaba de los clics (por eso las flotantes se seguían escondiendo al
  cambiar el foco). Ahora cada botón tiene su nombre (el shell solo puede reclamar un atajo global por nombre).

## [0.11.23] — 2026-11-22

### Mejoras
- **El borde de los paneles ya no brilla solo arriba**: el filo de luz del cristal (la barra, el dock, el centro de
  notificaciones, los popups y el resto de paneles) se veía como una línea blanca arriba y nada abajo, por donde
  el degradado del filo se apagaba hacia el final. Ahora hay un ajuste (Ajustes › Apariencia › «Filo del cristal»):
  «Con luz» (como antes) o «Plano», con el contorno igual en todo el borde. Con «Plano» el filo de arriba desaparece
  de todas las superficies del shell a la vez.

## [0.11.22] — 2026-11-22

### Correcciones
- **Las ventanas minimizadas volvían invisibles**: al desvanecerse, la ventana se quedaba en opacidad 0 y, al
  restaurarla (Super + Mayús + H, el dock o Alt + Tab), no se le devolvía la opacidad: el espacio de trabajo salía
  vacío y la ventana parecía no abrirse (la que fuera T3 Code, por ejemplo). Ahora vuelve desvanaciéndose desde 0, como
  cuando se esconde. También al arrancar el shell se le devuelve la opacidad normal a las ventanas que se quedaron a
  medias de un desvanecido.
- **Abrir una flotante desde el dock ya no la esconde**: «Ocultas» escondía las flotantes 90 ms después del clic,
  antes de que el dock enfocara la ventana (el dock enfoca al soltar el botón), así que la que acababas de abrir o de
  enfocar se iba al espacio oculto. Ahora se espera a que el foco se asiente: se queda la que tiene el foco y se
  esconden las demás.

## [0.11.21] — 2026-11-22

### Novedades
- **Las flotantes «Ocultas» se esconden al hacer clic fuera**: como el panel del asistente. Antes se escondían en
  cuanto una ventana del mosaico tenía el foco, y con el foco siguiendo al cursor eso pasaba solo al pasar el ratón
  por encima de otra ventana. Ahora solo se van al espacio oculto (Super + S) cuando haces clic fuera de ellas (o al
  cambiar de ventana con Alt + Tab); la que acabas de abrir o de enfocar con ese clic se queda.

### Mejoras
- **El cristal es plano**: el esmerilado de la barra, el dock, los paneles, las notificaciones, los menús y el OSD ya
  no es un degradado (más claro arriba, plano abajo): ahora es igual de claro en toda la superficie. Las ventanas de
  las apps, con el mismo cristal, también.
- **Un poco más de transparencia**: el vidrio esmerilado baja de 0,46 a 0,40 de opacidad (0,56 en claro) y, cuando el
  fondo de una pantalla junto a la barra es del tono contrario, de 0,82 a 0,74: se ve más fondo sin perder legibilidad.
- **Minimizar sin volar al dock**: la ventana ya no vuela y se encoge hasta su icono (se veía raro); ahora se desvanece
  en su sitio y solo después se va al espacio oculto o al de minimizadas (Ajustes › Animaciones › «Desvanecer al
  minimizar» lo apaga).

## [0.11.20] — 2026-11-22

### Correcciones
- **Dock a la misma distancia de las ventanas que la barra**: reservaba 4 px de más y las ventanas quedaban más
  lejos de él que de la barra. Ahora reserva hasta su filo y el hueco es el mismo (el de Apariencia).

## [0.11.19] — 2026-11-22

### Novedades
- **Dock arriba y a la derecha** (Ajustes › Escritorio y gestos › Dock › Posición): además de a la izquierda y abajo.
  Arriba se coloca debajo de la barra; los puntos de las ventanas miran al borde y el menú y el nombre de la app
  salen hacia el centro de la pantalla.

### Mejoras
- **Todo del mismo vidrio**: con Transparencia, las notificaciones, el centro de control, los menús de la bandeja,
  los avisos de la barra, el OSD del volumen y el resto de paneles usan el mismo vidrio esmerilado que la barra y el
  dock, con una sola opacidad en todas las pantallas (la segunda ya no se ve distinta). Se quita el resplandor del
  acento que se movía por los paneles: solo lo tenían ellos.
- **Dock**: a la misma distancia del borde que las ventanas y la barra flotante (el hueco de Apariencia), con las
  esquinas de las píldoras de la barra y los mosaicos de los iconos concéntricos; con cristal, sin trazo, como la
  barra.

## [0.11.18] — 2026-11-22

### Correcciones
- **La barra y el dock con los colores del tema**: con Transparencia, la barra pintaba todo en blanco o negro y no
  tomaba la paleta, el acento ni el color de la onda de audio. Ahora el vidrio esmerilado es el fondo de la barra (y de
  cada píldora) y del dock: la superficie del tema translúcida y desenfocada, con su tinte, y el contenido con sus
  colores de siempre. Barra, dock y paneles van del mismo tono.
- **Se lee sobre cualquier fondo**: si el fondo de una pantalla junto a la barra es del tono contrario al cristal
  (cristal oscuro sobre un fondo claro o al revés), el vidrio de esa pantalla se vuelve más opaco poco a poco.

## [0.11.17] — 2026-11-22

### Cambios
- **El vidrio esmerilado es la barra de la Transparencia**: con Transparencia activada (Ajustes › Apariencia), la barra
  es de vidrio esmerilado como la de macOS, con textos e iconos en blanco o negro y la bandeja con sus colores. Se
  quita la opción aparte «Barra adaptable» (y su «Fondo») de Ajustes › Barra; sin Transparencia, la barra de siempre.

## [0.11.16] — 2026-11-22

### Novedades
- **Cristal claro u oscuro según el fondo** (con Transparencia; Ajustes › Apariencia › «Claro u oscuro según el
  fondo», activado por defecto): la barra, los paneles, el dock y Ajustes se vuelven de cristal claro con texto oscuro
  sobre fondos claros, y oscuro con texto claro sobre fondos oscuros, como el vidrio de la barra adaptable. Lo decide
  la luz del fondo de la pantalla principal en la franja de la barra (con vídeo, su fotograma), con un margen para
  que no cambie de ida y vuelta. Las apps siguen tu modo claro u oscuro. Con la barra adaptable, su tinta va a juego.
- **Dock siempre por encima de las ventanas** (Ajustes › Escritorio y gestos › Dock, apagado por defecto): a la
  vista sobre ellas, sin apartarse ni reservar sitio. Una ventana a pantalla completa sí lo tapa.

## [0.11.15] — 2026-11-22

### Mejoras
- **Barra adaptable de un solo color**: el blanco o el negro se elige con la luz media del fondo de pantalla bajo toda
  la barra, no punto a punto; ya no salen las dos tintas mezcladas en la misma barra.
- **Paneles con las mismas esquinas que las ventanas**: el centro de notificaciones, el asistente, la música y el
  resto de paneles usan el redondeo de las ventanas (el de Ajustes › Apariencia › Redondeo, o el del estilo en
  automático). Antes iban algo más redondos.

## [0.11.14] — 2026-11-22

### Novedades
- **Formas nuevas de la barra** (Ajustes › Barra › Forma): «Media», flotante y de dos tercios del borde, y
  «Alineación» para la media y la isla: a la izquierda, al centro o a la derecha (arriba o abajo con la barra
  lateral). La vista previa de cada posición lo enseña.

### Mejoras
- **Barra adaptable con vidrio esmerilado**, como la de macOS: debajo de la tinta va un velo del color contrario
  (oscuro bajo los textos blancos, claro bajo los negros) que el compositor desenfoca, con la forma de la barra o de
  cada píldora del archipiélago y un filo de luz si flota; la sombra se aligera porque ya no hace falta. Se puede
  volver a la barra sin fondo en Ajustes › Barra › Fondo.

### Cambios
- Se quita «Transparente en espacios vacíos» de Ajustes › Barra.

## [0.11.13] — 2026-11-22

### Mejoras
- **Barra adaptable, mejor**: los iconos de la bandeja conservan sus colores; el blanco o el negro se elige mirando el
  fondo de pantalla justo debajo de cada punto de la barra (un fondo claro a un lado y oscuro al otro ya no deja medio
  ilegible), con una sombra más marcada donde el fondo está entre los dos. El efecto va en una sola pasada (más
  ligero) y ya no hace falta ImageMagick.
- **Transiciones**: al activarla o quitarla la barra pasa poco a poco de sus colores a la tinta; al cambiar de fondo
  la tinta cambia a la vez que el fundido del fondo; y con la barra que se esconde, si la tapan ventanas vuelve su
  fondo normal (y se va al quedar el escritorio a la vista).

## [0.11.12] — 2026-11-22

### Novedades
- **Barra adaptable** (Ajustes › Barra › «Barra adaptable», apagada por defecto): la barra se queda sin fondo y sus
  textos e iconos salen en blanco o en negro según lo claro que sea el fondo de pantalla bajo ella, como en
  elementary OS o CutefishOS. Cada pantalla mira su propio fondo y cambia sola al cambiarlo. Los iconos de color
  quedan como un grabado del mismo tono y una sombra suave ayuda a leerla sobre cualquier imagen.

## [0.11.11] — 2026-11-22

### Cambios
- **La letra va dentro del panel de música** (el que se abre con Super + M o al pulsar la onda de la barra), no a
  pantalla completa: se desplaza sola con la línea que suena en el centro, encendida, y las de alrededor apagándose;
  clic en una línea salta ahí. Se quita la vista a pantalla completa de la 0.11.10 y su ajuste. La búsqueda de letras
  se activa o se quita en Ajustes › Sonido › Música.

## [0.11.10] — 2026-11-22

### Novedades
- **Letra a pantalla completa**: el panel de música (Super + M) tiene un botón nuevo en la cabecera que abre una vista
  grande con la carátula, el título y los controles a la izquierda y la letra sincronizada a la derecha, con la línea
  que suena en el centro, grande y encendida (clic en una línea = saltar ahí). El fondo se tiñe con los colores de la
  carátula. Se quita en Ajustes › Sonido › Música («Letra a pantalla completa»), donde también está ahora el
  interruptor para buscar las letras en lrclib.net (sigue apagado hasta que lo actives).

## [0.11.9] — 2026-11-22

### Novedades
- **Esquinas de la pantalla redondeadas** (Ajustes › Apariencia › Redondeo, apagado por defecto): cada monitor con
  las esquinas en curva, del doble del radio de las ventanas. No reciben el ratón, se quitan en el monitor con una
  ventana a pantalla completa (juegos, vídeo) y salen en las capturas.

## [0.11.8] — 2026-11-21

### Novedades
- **Alt + Tab y Spotlight (Super + Espacio) con el fondo desenfocado**, como la vista general (Super + Tab): al
  abrirlos, el escritorio de detrás se oscurece y se difumina.

## [0.11.7] — 2026-11-21

### Arreglos
- **Alt + Tab con pocas ventanas, centrado**: con dos ventanas el panel parecía tener una tercera (un hueco a la
  derecha, porque la línea de ayuda es más ancha que las miniaturas). Ahora las miniaturas van centradas.

## [0.11.6] — 2026-11-21

### Arreglos
- **«Ocultas»: la cascada del espacio oculto empieza en el centro**: la primera flotante escondida sale centrada en
  Super + S y las siguientes, un paso en diagonal cada una (antes empezaban arriba a la izquierda).

## [0.11.5] — 2026-11-21

### Novedades
- **«Ocultas» manda las flotantes al espacio oculto (Super + S)**, no a minimizadas: allí se ven apiladas en cascada
  (cada una un paso en diagonal), y Alt + Tab o el dock las traen a tu espacio, al sitio que tenían. Con el
  escritorio a la vista vuelven todas, como antes.

## [0.11.4] — 2026-11-21

### Arreglos
- **El asistente con OpenCode usa el modelo que tengas en él, solo.** Si en Ajustes no has elegido ninguno, se usa el
  que tiene configurado OpenCode (p. ej. `minimax/MiniMax-M3.1-Flash`), si no el último que respondió y si no el
  primero disponible: antes se usaba siempre un modelo gratuito fijo, que se quedaba sin cuota y dejaba el panel sin
  respuesta.
- **Si el modelo no puede, se prueba con otro sin preguntar**: se saltan los modelos del proveedor que falló (la cuota
  gratuita es una sola para todos) y se sigue con los de otro (el «minimax» de tu configuración). El panel lo dice:
  «OpenCode: … no pudo (…); se probó con otro modelo».
- **Los modelos de Ollama ya salen en la lista de OpenCode** (`ollama/gemma4:e4b`): antes se apartaban todos por
  proveedor, cuando OpenCode los cargaba con 4096 de contexto y el prompt del asistente se cortaba. Ahora se filtran
  por contexto (por debajo de 8k no sirven) y `gemma4:e4b` responde bien a través de OpenCode.
- En Ajustes, el modelo de OpenCode sale como «Automático» (con el que se usaría escrito debajo) y en el panel, junto
  a cada respuesta, se ve el modelo que respondió; la cabecera lo enseña también.
- **Elegir el proveedor ya no cierra el panel**: antes, al guardar el proveedor, se recargaba Hyprland y el panel se
  cerraba (había que volver a abrirlo y entrar otra vez para elegir el modelo). Ahora los ajustes del asistente no
  recargan nada.
- **Al elegir el proveedor, el desplegable sigue abierto** con los modelos del nuevo: no hay que salir y volver a
  entrar para elegir el modelo.

### Novedades
- **Elegir proveedor y modelo desde el panel**: la línea de la cabecera («OpenCode · MiniMax-M3.1-Flash») es pulsable y
  abre el desplegable con los proveedores y los modelos de cada uno (con «Automático» en OpenCode), sin ir a Ajustes.
- **Las prestaciones del modelo, a la vista**: el catálogo de OpenCode dice qué admite cada modelo (texto, imágenes,
  audio, vídeo) y el desplegable lo enseña al lado de su nombre («ve imágenes», «oye audio»); también en Ajustes y
  bajo cada respuesta del panel.
- **Las imágenes van de verdad a los modelos que las ven**: con OpenCode, si el modelo admite imágenes, la imagen se le
  manda tal cual (por sesión, que se borra al terminar) en vez de por OCR; los que no las admiten, siguen con el OCR.
- **El panel del asistente se cierra al hacer clic fuera**: la capa del panel ahora cubre la pantalla y el clic fuera
  lo cierra, como con la × (igual que Spotlight o los ajustes rápidos: ese clic no llega a la ventana de debajo, hay
  que volver a clicar para seguir con la app). Al abrirlo, además, toma el teclado y se puede escribir de inmediato.
  Con el panel fijado no se cierra: es parte del mosaico y se queda siempre a la vista.
- **Prioridad de las ventanas flotantes** (Ajustes › Escritorio y gestos › Ventanas flotantes): «Encima» (como
  siempre), «Ocultas» (mientras una ventana del mosaico tiene el foco las flotantes no se ven: se minimizan y
  vuelven al enfocarlas con Alt + Tab o la vista general) o «Espacio oculto» (se van al espacio de Super + S y el
  mosaico queda siempre limpio).
- **La ventana de RustDesk flota**: RustDesk no abre el chat aparte, lo dibuja dentro de su ventana (la del escritorio
  remoto), y en mosaico esa ventana se comía media pantalla con el chat encogido encima de la sesión. Ahora flota con
  su tamaño y sale centrada.

## [0.11.3] — 2026-11-19

### Novedades
- **OpenCode como proveedor del asistente** (Ajustes › Asistente de IA › OpenCode, si lo tienes instalado): usa sus
  modelos gratuitos (de serie, DeepSeek V4.1 Flash Free) por su servicio local y **sin herramientas**: no puede
  ejecutar, leer ni editar nada aunque se lo pidan. No crea sesiones ni proyectos en OpenCode.
- Los modelos gratuitos de OpenCode comparten **una sola cuota por cuenta** (también con lo que programas en
  OpenCode). Al agotarse, el panel lo dice («se renueva mañana a las 19:00») y contesta el respaldo: con Ollama de
  respaldo nunca te quedas sin asistente.
- Con OpenCode de principal, **la gráfica queda libre**: Ollama ya no se precarga y las órdenes de voz que no entienden
  las reglas van primero a OpenCode (si falla, a Ollama). El resumen de avisos sigue en local.
- OpenCode en el Centro de aplicaciones y en el instalador (Arch: paquete `opencode`; otras distros: su instalador).

## [0.11.2] — 2026-11-19

### Novedades
- **Panel del asistente con hora y fecha:** cada mensaje enseña su hora (la fecha completa al pasar el cursor) y hay un
  separador por día: «Hoy», «Ayer», «lun 17 nov». Bajo cada respuesta, el modelo y cuánto tardó.
- **Editar tu último mensaje** y volver a enviarlo (el lápiz bajo el mensaje, con sus adjuntos).
- **«↓»** para volver al final cuando subes en una conversación larga.

### Cambios
- Los chips de contexto caben en una sola fila («Ventana activa», «Portapapeles», «+ Captura»); «Seguir en…» pasa a
  un botón de la cabecera.
- Iconos de las respuestas algo más grandes; el pie se alinea con el texto.
- El historial ya no enseña las visitas del modo compañero (retirado).

### Arreglos
- Tus mensajes cortos ya no se parten en dos líneas sin necesidad.
- El final de la conversación se ve entero aunque un mensaje crezca después de cargarse.

## [0.11.1] — 2026-11-19

### Cambios
- **El asistente solo mira la pantalla si se lo pides:** «mira mi pantalla», «¿qué ves?», «haz clic en…», «+ Captura» o
  Super + Ctrl + A. Por su cuenta ya no captura ni pregunta «¿Puedo hacer una captura?»: contesta sin mirar. Con una
  ventana sensible a la vista (correo, banca…) sigue preguntando antes. Lo que pide un agente por MCP nunca captura.
  Desaparece el ajuste «Preguntar antes» de Ajustes › Asistente de IA › Privacidad.
- **Harper, más formal y concisa:** trata de usted, va directa al dato en una o dos frases, sin saludos, anuncios ni
  ofrecimientos, y con algún comentario seco de vez en cuando. Si no habías cambiado su personalidad, `hf-migrate` pone
  la nueva (copia en `settings.json.antes-de-persona-formal`).
- Sin la coletilla «No pude preparar eso en este equipo» cuando la respuesta ya lo explica.

## [0.11.0] — 2026-11-19

### Novedades
- **Órdenes de voz más listas:** lo que las reglas no entienden («ponme algo de jazz suave», «necesito el navegador»)
  lo traduce a una orden conocida una IA local (Ollama, nunca la nube). Solo elige entre las órdenes que ya existen:
  nunca escribe ni ejecuta un comando suyo, y las órdenes peligrosas que no existen («borra la carpeta de descargas»)
  no hacen nada. Ajustes › Dictado › «Entender con la IA local».
- **Buscar y leer archivos con la voz:** «busca el archivo de la factura» abre Spotlight en modo archivos; «lee el
  archivo notas.md» lo abre en una ventana flotante con `bat` (si hay varios parecidos, Spotlight para elegir; los
  binarios y los de más de 2 MB no se abren).
- **Barra:** el widget «voz» queda con dos botones, dictado y orden de voz (icono nuevo: micrófono con «>»).

### Cambios
- **Sin conversación por voz con Harper:** fuera el walkie-talkie, la conversación fluida, el modo compañero, las
  respuestas habladas del panel y el cancelador de eco. El asistente del panel es escrito. La voz de Harper se queda
  como lectora opcional: Ajustes › Asistente de IA › «Leer en voz alta» (avisos urgentes y saludo al entrar).
- **Atajos:** Super + Alt + M dicta (como Super + Alt + D); Super + Alt + H y Super + Shift + Alt + M ya no existen.
- **Modelo local:** medidos gemma4:e4b, gemma4:e2b, qwen3.5:2b y qwen3.5:4b con 40 órdenes; se queda gemma4:e4b para el
  panel y la voz (tabla en docs/IA.md).
- `hf-migrate` quita los ajustes retirados (`micMode`, `aiCompanion`…, con copia en `settings.json.antes-de-voz-sin-ia`)
  y, si tenías avisos hablados, deja «Leer en voz alta» encendido.

## [0.10.47] — 2026-11-17

### Novedades
- **15 estilos de onda de audio** con vista previa: Ajustes › Barra › Onda de audio enseña cada estilo dibujado en
  una tarjeta y se elige con un clic. Nuevos: burbujas, agujas, montaña, reflejo, píxeles, eco, cuerdas y pulso.
- **Colores del tema** en todas las ondas: degradado del primario (izquierda) al terciario (derecha), sin atenuar
  (antes el primario iba a media transparencia y con muchos temas se veía gris).

### Cambios
- **Barras sin caída:** se fue el movimiento con gravedad y las marcas de pico que bajaban despacio; ahora cada banda
  sube y baja con un suavizado parejo y se mezcla un poco con sus vecinas, así el perfil se ve como una curva.

### Arreglos
- Los desplegables de Ajustes ya no abren su lista por debajo del borde de la ventana (al final de una página no se
  veía).

## [0.10.46] — 2026-11-17

### Novedades
- **Cuatro ondas nuevas** en la barra (Ajustes › Barra › Onda de audio, ahora un desplegable): zigzag, cinta (dos
  curvas que se cruzan), escalones (vúmetro de bloques) y capas suaves (tres ondas rellenas superpuestas).
- **Deslizadores con brillo:** volumen, brillo y el aviso (OSD) llevan un halo del color del tema; el del OSD, además,
  una perla luminosa en la punta. Se apaga en Ajustes › Animaciones y efectos › «Deslizadores con brillo» (`sliderGlow`).
- **Tarjeta de perfil:** en los ajustes rápidos la foto sale más grande, redonda y con un anillo en degradado del tema,
  y debajo, agrupados en una tarjeta, el tiempo encendido, la CPU y la memoria. El bloqueo también lleva el anillo.
  Se apaga en Ajustes › Usuarios › «Tarjeta de perfil» (`profileCard`).

### Interfaz
- **Cristal pulido** (Transparencia): base cálida con algo del acento, filo de luz y esmerilado más vivos, tarjetas
  algo más claras y esquinas de los paneles más amplias.
- La foto de los ajustes rápidos y del bloqueo se recorta de verdad en redondo (antes `clip` la dejaba cuadrada).

## [0.10.45] — 2026-11-17

### Arreglos
- **Impr Pant ya captura los paneles de HyprFrijol** (asistente de IA, notificaciones, centro de control…). Solo hay
  una vista abierta a la vez y abrir la captura cerraba el panel antes de congelar la pantalla; ahora se congela
  primero, con el panel a la vista, y la captura se abre sobre esa imagen.

## [0.10.44] — 2026-11-17

### Novedades
- **Seis temas nuevos, cada uno en oscuro y claro:** Marple, Eucalipto, Sunset, Violet Dusk, Cove y Blush, con sus
  colores originales y el contraste comprobado (texto a 13:1 como mínimo, botones a 4,5:1).

### Interfaz
- **Escala tipográfica:** los ~30 tamaños de letra que había (10, 10,5, 11, 11,5, 12, 12,5, 13…) se ajustan a una escala
  de 16 escalones (`Theme.typeScale`); la jerarquía se nota más y ningún texto se mueve más de 1 px.
- **Sombras teñidas:** las de los paneles llevan un poco del color del tema en vez de negro puro, como ya hacían las
  de las ventanas.
- **Voz:** el walkie-talkie ya no se pone rojo al escuchar (el rojo queda para el dictado); «voz desactivada» se ve en
  rojo y atenúa los otros modos.

### Rendimiento
- La onda de audio de la barra (y su `cava`) se para cuando nadie la ve: pantalla completa, modo juego, sesión
  bloqueada o barra escondida. Antes seguía a 30 fps toda la noche bajo el bloqueo.
- `dev/perf.sh -s '<jq>'` mide con ajustes cambiados (para buscar qué gasta).

## [0.10.43] — 2026-11-17

### Novedades (asistente por voz)
- **Cuatro modos de voz** para el botón del micrófono y Super + Alt + M (Ajustes › Dictado o › Asistente de IA; clic
  derecho o Super + Shift + Alt + M para cambiar): **dictado**, **walkie-talkie** (mantén el atajo mientras hablas y
  suelta: se lo pasa a Harper; con el botón, clic, habla y clic), **fluido** (conversación de ida y vuelta) y
  **desactivado** (no escucha nada). Sustituyen a «Asistente» + «Conversación / Una pregunta» y a «Silenciar»;
  `hf-migrate` pasa tus ajustes a los nuevos nombres (con copia).
- **Barra:** el widget «voz» pasa a ser los cuatro modos, con iconos nuevos (walkie-talkie, bocadillo con la onda de la
  voz, bocadillo tachado) y el modo puesto resaltado. Pulsar uno lo pone y hace lo suyo; el de walkie se mantiene
  pulsado mientras hablas. El botón único «Micrófono» también enseña el icono de su modo. Silenciar las respuestas
  sigue en Ajustes y diciendo «silencio»; silenciar el micrófono, en el control de sonido.
- **Interrumpir a Harper:** pulsar el micrófono o el atajo mientras habla lo calla al momento (0,2 s medidos). En
  fluido la conversación sigue y te escucha; en walkie empieza tu pregunta. En el chat, el botón de enviar pasa a
  «detener» mientras habla. Hablarle encima en fluido sigue cortándolo como antes.

### Correcciones (chat del asistente)
- «Activa no molestar» (y café, concentración) ya no responde «No pude preparar eso» cuando el modelo escribe el sí o
  el no como texto (`"true"`, `"on"`); pasaba con los modelos pequeños en la CPU.
- El historial ya no muestra huecos vacíos por las capturas de «Mirar la pantalla» que se borran a las 24 h.

## [0.10.42] — 2026-11-17

### Novedades (instalador)
- **`./install.sh --equipo=gpu|cpu|ninguno`:** deja Harper y el dictado listos para el equipo. Sin la opción detecta la
  gráfica (6 GB de VRAM o más = `gpu`) y pregunta; con `--yes`, lo detectado. `gpu`: gemma4:e4b en la gráfica y dictado
  híbrido con whisper turbo. `cpu` (portátiles de oficina, gráfica integrada): Parakeet y gemma4:e4b en la CPU, o
  gemma4:e2b con menos de 16 GB de RAM (4,7 GB frente a 6,8). Instala Ollama si falta (pregunta antes).
  Perfiles en `perfil/equipo-*.json`; medidas en `docs/IA.md`.

### Correcciones
- `hf-perfil aplicar` ya no pide sudo para activar servicios que ya están activos, ni habla de «tus fondos (None)».

## [0.10.41] — 2026-11-17

### Correcciones (dictado)
- **whisper turbo ya no repite la frase:** con frases cortas el contexto de audio se recortaba a 512 y large-v3-turbo
  escribía la frase dos o más veces («Pon la barra arriba… Pon la barra arriba…»). Con turbo el mínimo pasa a 768
  (desde ahí ya no repite); small y los demás siguen en 512. Afectaba a los motores whisper.cpp e híbrido.

### Documentación
- Medidas de dictado en `docs/AJUSTES.md`: con ruido de fondo, turbo falla un 10 % de las palabras frente al 17 % de
  Parakeet, el 23 % de Nemotron y el 25 % de small; en el híbrido una orden corta tarda ~3 s en quedar escrita
  (Nemotron ~1,4 s).

## [0.10.40] — 2026-11-17

### Cambios (asistente)
- **Nuevo logo de Harper:** un monóculo grande con `>!` en la lente y un cordón ondulado, en lugar de las gafas. Se ve
  en la barra, Spotlight, el panel lateral, Ajustes y la captura de pantalla.

## [0.10.39] — 2026-11-17

### Documentación
- El plan de temas (`docs/planes/temas.md`) ya no habla de un tope de 24: describe los 54 temas actuales por grupo,
  cuáles van sin pareja clara y por qué, y qué comprobar al añadir uno.

## [0.10.38] — 2026-11-17

### Novedades (temas)
- **21 temas nuevos** (54 en total): Catppuccin Frappé y Macchiato, Rosé Pine Moon, Tokyo Night Storm, Kanagawa
  Dragon, Modus Vivendi y Operandi, Poimandres (con variante clara), Zenburn, Sonokai, Cyberdream (oscuro y claro),
  Synthwave '84 y Vesper, con sus colores de terminal; y tres originales en pares oscuro y claro: **Boreal**, **Cacao**
  e **Índigo**. Están en Ajustes › Apariencia.

### Cambios (onda de audio de la barra)
- En silencio vuelve a verse la fila de puntos quieta (sin respirar), que se pinta una sola vez.
- Comprobada en los 96 temas, sólidos y con transparencia: la punta de color, «procesando» y el terciario se leen sobre
  la barra en todos.

## [0.10.37] — 2026-11-17

### Mejoras (onda de audio de la barra)
- **Nuevos colores para la música:** cada barra tiene el cuerpo en el color primario, tenue, y la punta en el
  terciario, así que el color sigue la fuerza del sonido. Antes cambiaba de izquierda a derecha.
- **Movimiento con gravedad:** las barras suben al instante y caen acelerando, y en «Barras» una marca de pico se
  queda arriba y baja despacio.
- **El asistente usa los colores del tema:** escuchando en primario, procesando en primario apagado y hablando en
  terciario. «Hablando» ya no se confunde con la música en temas donde el magenta coincidía con el terciario.
- **Procesando:** una ola ancha que va y viene de lado a lado.
- **En silencio** los puntos respiran despacio (quietos con las animaciones desactivadas).

## [0.10.36] — 2026-11-16

### Novedades (panel del asistente)
- **«Ejecutar» corre el comando en el propio chat:** la salida (también los errores) sale debajo, con «Hecho» o
  «Terminó con error (código N)», «Copiar salida» y «Detener» mientras dura. Ya no se abre una terminal aparte.
- Lo que lleva `sudo`, `doas` o `su` pide la contraseña, así que sigue yendo a la terminal («Ejecutar en la terminal»);
  cualquier otro comando también se puede llevar allí con «En la terminal».

### Arreglos
- La cabecera ya no pone «respaldo Off» cuando no hay respaldo.

## [0.10.35] — 2026-11-16

### Arreglos (panel del asistente)
- **La conversación por voz ya no se queda colgada** si hablas mientras Harper está respondiendo a otra cosa (una
  visita del compañero, una pregunta del panel): tu pregunta espera su turno y se contesta después. Si «Detener»
  corta una respuesta o hf-ai falla, la voz vuelve a escucharte.
- Tras detener una visita, o al abrir una conversación guardada, ya no se pierde la siguiente respuesta ni queda un
  plan pendiente de la conversación anterior.
- **«Seguir en…»** funciona también con conversaciones largas.
- **«+ Captura»** avisa si no pudo leer la pantalla, en vez de marcar «Captura ✓» y mandarla vacía.
- **«Ejecutar»** deja la terminal abierta aunque el comando termine en un comentario.
- «Copiar» en un comando que empieza por `-` ya copia.

### Mejoras
- **La entrada admite varias líneas:** Intro envía y Mayús + Intro salta de línea; crece hasta unas seis líneas.
- La cabecera deja sitio a los botones con nombres de proveedor largos («Claude Code · respaldo Ollama»), y «Seguir
  en…» queda solo en la fila de contexto (estaba repetido arriba).
- Tooltips en «Nueva conversación» y «Cerrar»; el aviso de «Seguir en…» ya no muestra siempre una «C».
- La bienvenida y la pantalla vacía explican bien cuándo se aplican los cambios solos (sin confirmación en Ajustes ›
  IA, o hablando).

## [0.10.34] — 2026-11-16

### Seguridad
- **Un «sí» ya no vale para algo que no sabías.** Si después de que Harper pregunte aparece una ventana sensible
  (correo, banco…), el «sí» no hace la captura: vuelve a preguntar, nombrando la ventana.
- **El saludo del modo compañero termina siempre preguntando por la pantalla** («¿Quieres que mire tu pantalla para
  ayudarte?»), con los botones Sí / No. Antes, el saludo lo escribía el modelo y un «sí» a otra pregunta («¿te ayudo
  con el código?») acababa en una captura.

## [0.10.33] — 2026-11-16

### Novedades (Asistente de IA)
- **Harper pide permiso antes de mirar tu pantalla:** «¿Puedo hacer una captura?», con los botones **Sí** / **No** (o
  contestando por voz), y espera. Si se lo pides tú («mira mi pantalla», «+ Captura») no vuelve a preguntar.
- En **Ajustes › Asistente de IA › Privacidad › Mirar la pantalla** eliges entre preguntar **siempre** o **solo con
  ventanas sensibles**. Con una ventana de correo, banco, pagos o mensajería a la vista pregunta siempre y dice por
  qué, en los dos modos. La lista de palabras sensibles se puede editar.
- **El modo compañero** ya no hace la captura antes de saludar: te ofrece ayuda sin mirar y pregunta si puede.
- **«No, gracias»** («estoy bien», «ahora no», «no hace falta») cierra la conversación por voz con un «Vale, aquí
  estoy si me necesitas», y el compañero tarda el doble en volver.
- **«Repite»** o «¿qué dijiste?» repiten la última respuesta al momento.
- **Sigue mejor el hilo:** un «no» a «¿Te ha quedado claro?» le hace explicarlo de otra forma, en vez de contestar
  «no entendí». Ya no se vuelve a presentar a mitad de la conversación y a las gracias contesta con una frase corta.

## [0.10.32] — 2026-11-16

### Seguridad
- **Guardar y «Abrir en grande» de los esquemas** vuelven a limpiar el dibujo antes de escribir el archivo, en vez de
  fiarse de lo que manda el panel. Antes, un bloque ```` ```SVG ```` en mayúsculas no pasaba por la limpieza y podía
  llevar un `onload=` que se ejecutaría al abrirlo en el navegador.

## [0.10.31] — 2026-11-16

### Novedades (Asistente de IA)
- **Harper dibuja esquemas** cuando se lo pides o cuando un dibujo explica algo mejor que el texto («hazme un esquema
  del ciclo de una petición web»). Las respuestas normales siguen sin dibujos.
- **Con aspecto cuidado, tipo Spline:** degradados suaves, sombra difusa, esquinas redondas y flechas con punta, con
  los colores de tu tema. El modelo solo dice qué va dónde; el estilo lo pone HyprFrijol, así que también se ven bien
  con gemma4.
- Debajo de cada esquema: **Guardar** (en Imágenes › Harper), **Copiar** y **Abrir en grande**.

### Seguridad
- Los dibujos pasan por una lista blanca: sin scripts, enlaces, estilos ni nada que cargue de fuera.

## [0.10.30] — 2026-11-16

### Cambios (Asistente de IA)
- **Harper ya no elige a ciegas en la pantalla.** Si lo que va a pulsar aparece más de una vez (dos correos de la misma
  persona), te pregunta «¿Cuál?». Numera los candidatos en la pantalla y en el panel, con el resto de su fila
  («Juan Pérez · Factura noviembre»). Contestas con el botón, con «el 2» o con «el de la factura». Si tu mensaje ya
  lo dejaba claro («responde a Juan lo de la cena», «el último»), elige ese sin preguntar y la tarjeta dice cuál.

### Seguridad (Asistente de IA)
- **Archivos más protegidos:** Harper no lee, enseña ni abre nada oculto (carpetas y archivos que empiezan por punto,
  como `.config` o `.env`) ni archivos con nombre de credencial (`id_rsa`, `*.kdbx`, `*.pem`, `*.key`…).
- **Abrir un archivo pide confirmación** y solo abre documentos, imágenes, audio, vídeo y texto (nada de HTML, SVG ni
  ofimática con macros). Enseñarlo en su carpeta sigue sin preguntar.

## [0.10.29] — 2026-11-16

### Novedades (Asistente de IA)
- **Harper encuentra tus archivos:** «¿dónde está el README de hyprfrijol?», «búscame el pdf de la factura». Busca por
  nombre en tu carpeta personal y te da la ruta, con lo más nuevo primero. Con varias palabras busca las que estén
  todas en la ruta.
- **Y los abre si se lo pides:** «ábrelo» lo abre con su app, y «ábreme su carpeta» enseña dónde está. Nunca ejecuta
  nada: los programas y scripts solo se enseñan en su carpeta. No sale de tu carpeta personal ni de las memorias USB, y
  no entra en `.ssh`, `.gnupg` ni en los llaveros.
- **Resúmenes de archivos:** «resúmeme el CHANGELOG», «¿qué dice el contrato?». Lo busca, lo lee y te lo resume, sin
  que tengas que arrastrarlo al panel.

### Arreglos (Asistente de IA)
- Con modelos pequeños (gemma4) estas preguntas salen a la primera: `hf-ai` le recuerda los pasos, busca él si el
  modelo no lo hace, y entiende las consultas que el modelo escribe sin el formato exacto.

## [0.10.28] — 2026-11-16

### Cambios (Asistente de IA)
- **El asistente se llama Harper** (antes Helpert). Tus ajustes se actualizan solos (copia en
  `settings.json.antes-de-harper`). Si habías escrito tu propia personalidad, se queda como estaba.
- **Por voz se entiende su nombre aunque se transcriba mal:** «Jarper», «járper», «har per»… llegan como «Harper».
  También vale como palabra de activación si la eliges en Ajustes › Dictado; la de serie sigue siendo «Distro».
- **Icono nuevo:** unas gafas con cejas y un prompt `>_` en las lentes, en la barra, el Spotlight, el panel y Ajustes.

## [0.10.27] — 2026-11-15

### Arreglos (Asistente de IA)
- **Respuestas cortas en vertical:** una respuesta breve sin código ni consultas salía letra a letra en una columna
  (desde la 0.10.5 la burbuja medía el texto oculto, que ahora va vacío). Las respuestas usan todo el ancho del panel,
  también mientras se escriben.
- **Las notas de lo que hizo antes de responder** (consultas, «respondió el respaldo…») se parten en varias líneas en
  vez de salirse del panel por la derecha.

## [0.10.26] — 2026-11-15

### Arreglos (modo Clásico)
- **Cada ventana sigue maximizada o no como la dejaste:** con una maximizada (la terminal) y otra en ventana, al
  pasar de una a otra ya no se quedaban todas en ventana. Hyprland solo deja una maximizada por espacio: ahora la que
  pierde el maximizado se queda debajo a tamaño completo y, al volver a ella, está maximizada otra vez (y delante de
  las que van en ventana). Si la sacas de maximizar, vuelve al tamaño que tenía antes.
- Ya no se maximiza sola la ventana que enfocas solo porque la de arriba lo estaba.

## [0.10.25] — 2026-11-15

### Cambios (modo Clásico)
- **Sin ventanas en la barra de arriba:** las ventanas abiertas están en el dock; la barra enseña solo el título de la
  activa («Barra › Título», antes «Título o tareas»).
- **Barra de título en archipiélago, dentro de la ventana:** tres islas arriba de la ventana activa (a la izquierda
  icono y título, en el centro el asa para moverla, a la derecha minimizar, maximizar y cerrar). Solo salen al acercar
  el puntero al borde de arriba de la ventana y se van al rato de alejarse; mientras no se ven no tapan nada.
  Doble clic en el asa maximiza o restaura; clic derecho en cualquier isla abre el menú de ventana.
- **Fuera las barras de grupo de Hyprland:** ya no se usan para el título; los grupos de una sola ventana que
  quedaban de antes se deshacen solos.

## [0.10.24] — 2026-11-15

### Cambios (Ajustes reordenados)
Misma regla en cada pantalla: lo de uso diario y el estado primero, luego el aspecto, luego el comportamiento, lo
avanzado al final y los enlaces a otras pantallas los últimos. Ningún ajuste cambia de nombre ni de pantalla.
- **Apariencia:** Fondo y estilo · Paleta · Mis temas · **Tema en las apps** (sube) · Tipografía · Redondeo ·
  Espacios y escala · **Animaciones y efectos** (enlace, al final).
- **Barra:** Posición · **Tamaño** · **Módulos visibles** · Comportamiento · Bandeja · Indicadores de volumen y brillo
  · Onda de audio.
- **Escritorio y gestos:** en «Escritorio», el **Dock** primero y luego Espacios de trabajo y sus nombres.
- **Asistente de IA › Proveedor y permisos:** **Voz y conversación** antes de Personalidad.
- **Energía:** Estado de la batería y Tapa y botón de encendido antes que Efectos y Memoria.
- **Sistema:** Actualizaciones · Respaldo · Tus ajustes · Kernel (al final).

### Arreglos (Asistente de IA)
- **El respaldo rápido también en el dictado, las recetas y el resumen de avisos:** antes esperaban 120 s al
  principal; ahora lo que digas en «Saltar al respaldo» (el dictado sigue con el texto tal cual si no llega).
- **El asistente conoce los 36 temas** (antes solo 12): la lista sale de `palettes.json`.
- **IA ya instalada: solo las que no pueden leer tus archivos ni salir a la web por su cuenta** (Claude Code, Ollama,
  llm). Codex CLI, Gemini CLI y Qwen Code no se ofrecen: según su documentación leen archivos o buscan en la web sin
  preguntar en modo no interactivo, y el contexto puede traer texto de fuera.
- **Barra de título (modo Clásico):** se anima solo tras maximizar, flotar o cambiar de espacio; al mover la ventana
  con Super + arrastrar va directa, sin quedarse detrás.

## [0.10.23] — 2026-11-15

### Novedades (transiciones)
- **Fundido al cambiar de tema:** al pasar de claro a oscuro, de paleta o de tema, todo el shell (barra, dock,
  paneles, Ajustes) cambia de color con un fundido en vez de saltar, en cualquier modo de ventanas. Sigue al preset
  de Animaciones y se apaga con «Reducir movimiento».
- **La barra de título sigue a la ventana (modo Clásico):** al maximizar, restaurar, encajar o cambiar de modo, la
  barra se desliza con la ventana, con la misma duración y curva que Hyprland, en vez de saltar a su sitio final.
- **Barra de tareas:** el botón de una ventana nueva crece y los demás se apartan, en vez de aparecer de golpe.

## [0.10.22] — 2026-11-15

### Novedades
- **12 temas nuevos, cada uno en claro y oscuro (36 en total):** Ayu, Night Owl, Monokai, Nightfox, Iceberg y
  Vitesse con sus colores (el claro, el oficial si existe: Ayu Light, Light Owl, Dayfox, Iceberg Light, Vitesse
  Light); Bosque, Vino, Acero y Lima (originales); Limón y Agua pastel. Todos con el texto en AA (4,5:1).

## [0.10.21] — 2026-11-15

### Seguridad (Asistente de IA)
- **IA de terminal más seguras:** la conversación va siempre por la entrada estándar, nunca en los argumentos (que
  cualquier proceso puede leer en `/proc`). Quitados opencode y Cursor Agent de «IA ya instalada en este equipo»: en
  modo no interactivo ejecutan órdenes y editan archivos sin preguntar, y el contexto puede traer texto de fuera
  (portapapeles, OCR). Quedan Claude Code, Ollama, Codex CLI (solo lectura), Gemini CLI, Qwen Code y llm.

## [0.10.20] — 2026-11-15

### Novedades (Asistente de IA)
- **El respaldo salta antes:** nuevo ajuste **Saltar al respaldo** (Ajustes › Asistente de IA › Modelos: 5, 8, 12 o
  20 s; 8 de serie) para todos los proveedores, no solo Gemini. En la voz se espera eso; al escribir, el triple.
- **Respaldo local al momento:** al empezar a hablar con Helpert, el modelo de Ollama del respaldo se carga en la
  gráfica. Con Gemini caído, la respuesta llega en ~10 s en vez de 18-32 s.
- **La voz dice lo que pasó:** si respondió el respaldo, Helpert empieza con «Gemini no respondió a tiempo; te
  contesto con el modelo local.»
- **IA ya instalada en este equipo:** Ajustes › Asistente de IA › Proveedor y permisos lista las IA de terminal que
  tienes (Claude Code, Ollama, llm; ver 0.10.24) y cada una se elige de
  principal o de respaldo con un clic. Las nuevas responden por la terminal, sin herramientas y en una carpeta vacía.

## [0.10.19] — 2026-11-15

### Novedades (modo Clásico)
- **Barras de título completas:** las apps que no traen la suya (terminales, apps Qt…) llevan barra en cada ventana:
  la barra de grupo de Hyprland (sin plugins: un grupo por ventana, sin fusionarse) con su título, que reserva su
  sitio y queda tapada por las ventanas de encima; en la activa, el shell pinta icono, título, minimizar, maximizar y
  cerrar, y toda la barra mueve la ventana (doble clic maximiza, clic derecho abre el menú). Las apps GTK, Chromium /
  Electron y Firefox se reconocen solas como apps con barra propia.
- **Barra de tareas:** en los espacios en modo Clásico, la barra muestra un botón por ventana (y las minimizadas) en
  lugar del título: clic la trae al frente, en la de delante la minimiza, en una minimizada la restaura; clic central
  cierra y clic derecho abre el menú de ventana.
- **Diálogos y ventanas secundarias sin maximizar:** una ventana nueva de una app que ya tiene otra abierta en el
  espacio (Preferencias, diálogos GTK 3 que no se declaran modales, otra ventana de Archivos) sale centrada sobre ella
  con su tamaño.
- **Abrir como la cerraste:** con «Recordar dónde estaba cada app», cada app vuelve maximizada o en ventana según la
  dejaste la última vez.
- **Animaciones «Minimalista»** (Ajustes › Animaciones y efectos): cortas y sin rebotes; las ventanas apenas crecen
  al abrirse y los espacios casi no se desplazan.

## [0.10.18] — 2026-11-15

### Novedades
- **12 temas nuevos, cada uno en claro y oscuro (24 en total):** Solarized, One, Dracula (de día, Alucard), GitHub y
  Flexoki con sus colores oficiales; Frijol, Océano, Ámbar y Medianoche (originales); Menta, Durazno y Cielo pastel.
  Todos con el texto en AA (4,5:1); `dev/coherencia.py` lo comprueba en cada paleta, junto con las parejas.
- **Sin tope de temas:** la paleta de colores y «Mis temas» se desplazan en horizontal cuando no caben (arrastre,
  touchpad, flechas a los lados y barra fina; la rueda vertical sigue moviendo la página). La elegida queda a la
  vista. El contador dice cuántos son de HyprFrijol y cuántos tuyos.

### Cambios
- **Escritorio ordenado por grupos:** a la izquierda de la pantalla (junto al dock si está ahí).
- **Iconos clásicos del escritorio:** siempre a 32 px y ordenados por tipo (carpetas, documentos, imágenes, vídeo y
  audio, otros; dentro, por extensión y nombre). Se quita el ajuste «Tamaño de los iconos».

### Arreglos
- **Tokyo Night · día:** el texto llega a 4,5:1 (antes lo corregía hf-apply al aplicarla).

## [0.10.17] — 2026-11-15

### Cambios
- **Bandeja del sistema como en Windows:** con más de 3 iconos (Ajustes › Barra › Bandeja del sistema › Iconos a la
  vista) se ocultan todos en el desplegable «›», que muestra cuántas apps hay en segundo plano. Antes se veían 6 y el
  resto iba al desplegable.

## [0.10.16] — 2026-11-15

### Cambios
- **Iconos de apps:** Firmar documentos (sello), Puntos de restauración (el de Snapper) y Tareas (lista con casillas)
  usan iconos de app a color en vez de un tipo de archivo, una acción o un símbolo monocromo; SongRec, en el buscador
  y el dock, el de Mousai (otra app para reconocer canciones).

## [0.10.15] — 2026-11-15

### Arreglos
- **Iconos de apps con el estilo del tema:** el buscador, el dock y el escritorio usan el icono del tema cuando la app
  trae el suyo con un nombre en CamelCase (solo en hicolor, sin estilo): Epic Games ya sale con el mismo icono que en
  la bandeja (Papirus `epic-games`) y no con el escudo blanco.

## [0.10.14] — 2026-11-15

### Cambios
- **Wayland nativo en los juegos de Epic:** avisa de que es experimental: el lanzador de Genshin (HoYoPlay) se queda
  en blanco así. Para que cuente hay que cerrar Epic y también el juego que siga abierto: Proton no arranca otro en el
  mismo prefijo hasta que termina el anterior (parecía que «no abría»).

## [0.10.13] — 2026-11-15

### Arreglos
- **Juegos y lanzadores de Windows (Wine / Proton):** opacos. Lanzadores como HoYoPlay (Genshin) dejaban ver a través
  de toda la ventana lo que había detrás; en Windows son opacos.

## [0.10.12] — 2026-11-15

### Seguridad
- **Ajustar Wine para Hyprland:** solo actúa sobre procesos de Wine tuyos y fuera de cualquier sandbox (Flatpak,
  contenedores). Una app en un sandbox ya no podría hacerse pasar por una ventana de Wine para que HyprFrijol ejecutara
  un programa suyo fuera del sandbox.

## [0.10.11] — 2026-11-15

### Novedades
- **Ajustes › Aplicaciones › Juegos de Windows:**
  - **Ajustar Wine para Hyprland** (activado): la primera vez que se abre un juego o app de Wine / Proton se ajusta su
    prefijo para que no salga la bandeja flotante de Wine (una ventanita con el icono de la app) ni una franja vacía
    arriba que descuadraba los clics. Cuenta desde el siguiente arranque de cada juego.
  - **Wayland nativo en los juegos de Epic** (experimental, apagado): Wine dibuja directamente en Wayland, sin X11.
    Hay que cerrar Epic del todo y volver a abrirlo.
- **gamescope** (paquete opcional) sigue siendo la forma de usar el «Modo juego (Steam)»; en Steam también vale como
  opción de lanzamiento por juego: `gamescope -f -- %command%`.

## [0.10.10] — 2026-11-15

### Arreglos
- **Juegos y apps de Windows (Wine / Proton):** sus ventanas se abren flotando, centradas y a su tamaño (o a pantalla
  completa si el juego lo pide). En mosaico se encajaban en un hueco y Wine seguía dibujando a su tamaño: el contenido
  quedaba en una esquina, el resto en negro y no respondían a los clics (p. ej. el lanzador de Genshin desde Epic). En
  el modo «Clásico» no se maximizan. Van sin desenfoque y con tearing permitido, como los juegos de Steam.

## [0.10.9] — 2026-11-15

### Arreglos
- **Modo «Clásico»:** Alt + Tab (o un clic) a otra ventana le pasa el maximizado, como en una pila: la de arriba
  siempre va maximizada; al cerrar la de arriba, la que queda también. Si sacas de maximizar la de arriba, las demás se
  quedan como las dejes. Las «Apps en ventana flotante» (Nautilus…) siguen flotando encima sin quitarle el maximizado.
- **Diálogos en el modo «Clásico»:** los diálogos de Abrir, Guardar y demás ya no se maximizan y conservan su tamaño
  (apps GTK 4 y Qt 6; un diálogo grande de una app GTK 3 aún puede maximizarse).
- **Onda de la barra:** con la IA escuchando o hablando en silencio se ve una onda fina en vez de nada.
- **Ventanas inactivas con dos pantallas:** la ventana activa de cada pantalla se pone al momento al cambiar de pantalla,
  y tras reiniciar el shell ninguna se queda sin atenuar por error.

## [0.10.8] — 2026-11-15

### Novedades
- **Modo de ventanas «Clásico»** (antes «Flotante»): las ventanas se abren maximizadas y se superponen; Alt + Tab
  trae al frente la que necesitas y Super + H la minimiza. Los diálogos, el selector de archivos y las «Apps en
  ventana flotante» (Nautilus, Loupe…) siguen abriéndose a su tamaño. Al volver al mosaico dejan de estar maximizadas.
- **Onda de la barra:** escuchar, procesar y hablar usan el verde, el azul y el magenta de la paleta de tu tema (antes
  eran colores fijos) y se dibujan siempre como onda; las barras quedan solo para el audio del equipo.

### Arreglos
- **Ventanas inactivas con dos pantallas:** cada pantalla conserva como activa su última ventana enfocada; al trabajar
  en una, la de la otra ya no se atenúa ni se vuelve translúcida (Ajustes › Animaciones: «Atenuar ventanas inactivas» y «Sin foco»).

## [0.10.7] — 2026-11-14

### Rendimiento
- **Icono del clima (Barra viva):** con sol, nubes o luna se repinta 4 veces por segundo en vez de 12 (se mueve a la
  misma velocidad); la lluvia, la nieve y la tormenta siguen a 12.
- **Uso por programa (barra secundaria):** se recorre `/proc` cada 10 s en vez de cada 4, y el gasto de cada programa
  se calcula una vez por medida en vez de tres.
- **Iconos del escritorio:** no se mira la carpeta con la pantalla bloqueada ni en el modo concentración.
- **Spotlight:** cerrado ya no rehace la lista de resultados con cada ventana nueva o cada copia al portapapeles.
- **Títulos de ventana:** una terminal que cambia de título sin parar ya no hace recalcular el dock, la ocultación
  inteligente y las miniaturas en cada cambio.

## [0.10.6] — 2026-11-14

### Arreglos
- **Avisos:** la hora relativa vuelve a funcionar («hace 5 min», «hace 2 h»); todo lo de hoy decía «ahora».
- **Avisos con botones** (actualizaciones, alarmas, temporizador, pomodoro, portal de la red, grabaciones): ya no se
  quedan procesos colgados para siempre si el shell se reinicia con el aviso abierto. El de actualizaciones ya no se
  repite tras cada reinicio del shell.
- **Avisos emergentes:** si cierras o pulsas uno con respuesta (WhatsApp, Telegram…) sin mover el ratón, los
  siguientes vuelven a irse solos.
- **Actualizar el sistema:** si `pacman -Syu` (o el gestor de tu distro) falla, la terminal ya no se cierra de golpe:
  dice que algo falló y espera a que pulses Intro.
- **Captura:** tras «No se encontró texto» se puede seguir anotando (era un aviso que no se iba).
- **Spotlight:** la calculadora y la vista previa de archivos ya no enseñan el resultado de lo que escribiste antes si
  tecleas rápido; buscar archivos con `+`, `(` o `[` en el nombre (`/c++`) funciona.
- **Panel del asistente fijado:** Esc devuelve el teclado a la ventana, como dice el panel.
- **Bloqueo:** si la comprobación de la contraseña se queda colgada (un lector de huella, un módulo de PAM), a los
  60 s se puede volver a intentar en vez de quedarse en «Comprobando…». El OSD de volumen no sale con la pantalla
  bloqueada.
- **PiP en la pantalla secundaria:** sus botones salen en esa pantalla, no en la del foco.
- **Tareas, agenda y fijados del portapapeles:** si el archivo se estropea, queda una copia `.roto` antes de que el
  siguiente cambio lo pise.
- **Atajo «Bloquear» reasignado** en Ajustes › Teclado: bloquea igual que el de serie.
- **Descargas:** «Abrir carpeta» del aviso de la última descarga funciona.
- **Asistente con Claude Code:** si `claude` se queda sin responder (sin red, esperando el login), a los 3 min avisa
  en vez de quedarse en «Pensando…».
- **Ajustes mal escritos a mano** (una comilla en la distribución de teclado, un número escrito como texto, un modo
  de pantalla raro): ya no dejan sin aplicar toda la configuración de Hyprland ni tumban `hf-apply`.
- **Actualizar HyprFrijol** (`hf-update`): guarda una copia de tus ajustes antes de cambiar de versión, para poder
  volver a ellos con `hf-safe restore` si haces vuelta atrás.

## [0.10.5] — 2026-11-14

### Seguridad y privacidad
- **Asistente:** las imágenes de internet que escriba la IA ya no se cargan solas: sale «Cargar imagen de <sitio>» y
  esperan a tu clic (la dirección la escribe el modelo y podría llevar datos de lo que ve). Dentro del texto pasan a
  ser un enlace. Las imágenes de tu equipo se siguen viendo como antes.
- **Asistente:** si en la conversación entraron datos de fuera (un documento, una captura, una consulta), lo que
  propone ya no se aplica solo, ni por voz ni con «aprobar siempre»: te pide el sí. Con el portapapeles en el
  contexto, tampoco lo que no tiene vuelta atrás (abrir webs, descargas).
- **Asistente:** no puede tocar el escritorio remoto (RDP), el modo seguro, los plugins de Omarchy, las
  actualizaciones, el montaje automático de memorias, la palabra de activación, el calendario por internet, el
  buscador web ni el pegado automático. «Abrir en el navegador» solo abre webs. «Deshacer» solo acepta sus propios
  cambios. Los pasos del plan se muestran como texto tal cual.
- **Voz:** con la pantalla bloqueada, la conversación y el dictado se cortan y no se pueden empezar; un «sí» dicho
  con la pantalla bloqueada no aprueba nada.
- **MCP:** `get_state` no da el título de la ventana si no dejas leer el escritorio o si es una app privada (y lo
  pasa sin secretos); abrir vistas y mandar avisos respeta «Controlar el shell».
- **Login:** al bajar la cortina se borra la contraseña que quedara escrita sin enviar. La orden del «Modo juego»
  solo sale de la configuración del sistema, no de la de tu usuario.
- **Polkit:** la contraseña se borra del campo al terminar o cancelar, no al llegar la siguiente petición.
- **Avisos:** el cuerpo ya no carga imágenes, los enlaces solo abren webs y correo, y títulos e historial se
  muestran como texto tal cual.
- **Perfil:** el perfil público ya no cuenta cómo se entra a tu equipo (SSH, Tailscale, RustDesk) ni lleva tus
  tiempos de bloqueo y suspensión, los avisos por app o la bienvenida ya vista. Al aplicar un perfil solo se activan
  servicios de la lista conocida.

## [0.10.4] — 2026-11-14

### Arreglos
- **Modo flotante: el botón de maximizar de las apps funciona** (Chrome, las apps GTK…), y también el de restaurar.
  Una regla pensada para el mosaico (que las ventanas no se maximicen por su cuenta) se aplicaba también aquí: se
  evalúa al abrirse la ventana, antes de que el modo flotante la haga flotar.
- El botón de minimizar de las propias apps sigue sin hacer nada: Hyprland 0.57 descarta esa petición sin avisar,
  así que el shell no se puede enterar. Para minimizar: el botón de la pastilla de la ventana, un clic en su icono
  del dock, o Super + H (Super + Mayús + H la recupera).

## [0.10.3] — 2026-11-14

### Arreglos
- **Modo flotante:** la ventana que eliges con un clic, Alt + Tab, la vista general o el dock pasa al frente, como
  en un escritorio clásico. Antes recibía el foco pero podía quedarse detrás de otra. En los modos en que el foco
  sigue al cursor no cambia nada (si no, pasar el ratón por encima ya las iría subiendo).

## [0.10.2] — 2026-11-14

### Mejoras
- **Vista general (Super + Tab) en el modo Desplazamiento:** si las columnas no caben en la pantalla, las ventanas
  ya no salen en fila y encogidas: se reparten en mosaico llenando el cuadro del espacio (por columnas y en el orden
  de la cinta), cada una recortada por el centro para no deformarse. Es solo la vista: en el escritorio siguen en
  Desplazamiento.

## [0.10.1] — 2026-11-14

### Arreglos
- **Mover ventanas que se quedan el ratón (RustDesk, máquinas virtuales, juegos):** en ellas arrastrar mueve lo de
  dentro, no la ventana. Super + arrastrar (clic izquierdo: mover · clic derecho: tamaño) ahora funciona también
  cuando la app captura el teclado para mandarlo al otro equipo, y sale en la chuleta de atajos.

## [0.10.0] — 2026-11-14

### Cambios
- **Modo Desplazamiento:** cada ventana nueva se abre ocupando toda la pantalla (antes, media). Si quieres verlas
  lado a lado, Super + ñ / ´ pasa la columna activa por ⅓, ½ y ⅔; y en Ajustes › Escritorio y gestos ›
  Desplazamiento › «Ancho de una columna nueva» puedes volver a ½ (o al ancho que prefieras) para todas.

## [0.9.99] — 2026-11-14

### Arreglos
- **PiP:** si el navegador lo agranda después de abrirlo (al cambiar de vídeo, por ejemplo), vuelve a su tamaño y a
  su esquina. Antes el tamaño se pedía solo tres veces por ventana y, como Chrome no baja de ~284×160, esas tres se
  gastaban enseguida: luego se quedaba grande, y el cambio de tamaño podía tomarse por un arrastre y dejarlo «libre».
  Ahora se pide una vez por cada tamaño que tenga la ventana. Arrastrarlo tú sigue funcionando igual.

## [0.9.98] — 2026-11-14

### Arreglos
- **PiP:** vuelve a salir de su tamaño y a quedarse en su esquina. Desde Hyprland 0.57 una ventana flotante se
  redimensiona desde el centro: al encoger el PiP se desplazaba, el shell lo tomaba por un arrastre tuyo y lo dejaba
  «libre» donde había caído. Ahora se vuelve a colocar después de cambiarle el tamaño, y el tamaño se pide hasta tres
  veces (el navegador, recién abierto, a veces vuelve a poner el suyo).

## [0.9.97] — 2026-11-14

### Mejoras
- **Helpert entiende mejor lo que le pides por voz:**
  - Para usar la pantalla pasa a Gemini 3 Flash, bastante más listo que el Flash-Lite de la conversación (~3-5 s). Si
    está saturado o sin cuota, responde el Lite como antes.
  - Sabe que lo que dices llega del reconocimiento de voz y puede venir mal oído («Aslo» por «Hazlo»): lo entiende por
    cómo suena y, si sigue sin estar claro, te pregunta en vez de adivinar.
  - «Aslo» y «Haslo» también cuentan como «hazlo» al contestar «¿Lo hago?».

## [0.9.96] — 2026-11-14

### Seguridad
- **Usar la pantalla por voz, sin sustos:** antes, en la conversación solo se oía lo que el modelo decía que iba a
  hacer («pulso el botón de responder… ¿Lo hago?»), aunque el clic fuera a otro sitio. Ahora:
  - Se oyen los pasos tal cual, con el nombre de lo que hay en ese punto, antes de «¿Lo hago?».
  - Un icono sin texto se llama «un icono sin texto», no la letra que el OCR cree ver en él (una «U» en una papelera).
  - Un clic en un icono o un punto sin texto no se aprueba de oído: se queda en el panel para que veas antes dónde
    señala el cursor.
  - El «sí» tiene que ser la frase entera: «sí, pero ese no es» ya no aprueba nada.
- El asistente sabe qué elementos son iconos sin texto: prefiere el botón con texto que hace lo mismo, pregunta si no
  está seguro y se le pide no repetir el elemento que le dijiste que estaba mal.

## [0.9.95] — 2026-11-14

### Seguridad
- **Usar la pantalla:** un clic por posición junto a un elemento numerado va a su centro. Así lo que nombra la
  tarjeta y el sitio donde se hace clic coinciden siempre (si hay varios elementos cerca, el más pequeño).

## [0.9.94] — 2026-11-14

### Seguridad
- **Usar la pantalla:** el nombre de cada paso en la tarjeta y en el cursor fantasma sale siempre de lo que se lee en
  ese punto de la pantalla. En los clics por posición también: si ahí no hay texto, dice «un punto sin texto». Antes
  ese nombre lo podía poner el modelo.
- «Escribir» rechaza los caracteres invisibles y los que cambian la dirección del texto (como U+202E): lo que ves en
  la tarjeta es exactamente lo que se escribe.

## [0.9.93] — 2026-11-14

### Seguridad
- **Usar la pantalla, más seguro:**
  - Una tarjeta aprobada más de 5 minutos después ya no hace clic: la pantalla puede haber cambiado, así que hay que
    volver a pedírselo.
  - El modelo ya no puede dar coordenadas por su cuenta. Solo valen los elementos de un análisis hecho en esa misma
    petición.
  - El nombre del paso y del cursor fantasma sale de lo que se lee en la pantalla, no de lo que diga el modelo.
  - «Escribir» enseña en la tarjeta el texto entero y no admite saltos de línea ni caracteres de control.
  - Helpert no escribe ni pulsa teclas en una terminal: los comandos siguen yendo por su tarjeta.
  - Lo que el filtro de secretos taparía en el texto (claves, contraseñas, tokens) también se tapa en negro en la
    captura numerada antes de enviarla.
- **Menos capturas enviadas:** la pantalla solo se analiza de entrada con frases claras («haz clic en…», «pulsa el
  botón…», «escribe en el campo…»). En lo demás la pide el modelo si la necesita.

### Corregido
- Con el panel del asistente abierto, el panel salía en la captura numerada y tapaba lo de debajo. Ahora se aparta un
  momento mientras se analiza la pantalla.
- Escribir con «Usar la pantalla» podía quedarse colgado al copiar el texto.
- Los números de los elementos usan Noto Sans, que instala el instalador. Si no está, se usa la fuente de serie y los
  números no desaparecen.

## [0.9.92] — 2026-11-13

### Añadido
- **Helpert puede usar la pantalla**, siempre con tu permiso: «haz clic en Guardar», «escribe mi correo en ese campo»,
  «¿dónde está el botón de exportar?». Se desactiva en Ajustes › Asistente de IA › «Usar la pantalla».
  - **Analiza la pantalla:** lee los botones y textos con OCR, en la propia máquina, y los numera sobre la captura.
    Gemini (o el modelo local de respaldo) mira esa captura numerada y elige por número. Para iconos sin texto, señala
    la posición. Las apps privadas siguen bloqueadas.
  - **Te señala dónde actuará:** un cursor fantasma morado sale de tu cursor hasta el sitio, resalta el elemento y dice
    qué va a hacer («Clic: Guardar»). No intercepta tus clics.
  - **Lo hace cuando lo apruebas:** clic, doble clic, clic derecho, escribir, atajos de teclado o rueda. En el panel
    pulsas Aplicar; en la conversación por voz contestas «sí» a «¿Lo hago?». Nunca lo hace solo, ni con «aprobar
    siempre», ni desde clientes MCP: lo que pone en una web no puede hacerle pulsar nada.
  - El clic va directo al compositor (puntero virtual de Wayland), sin ydotool ni permisos especiales.

### Corregido
- Con todas las ventanas cerradas, el asistente creía que había una app privada a la vista y no miraba la pantalla.

## [0.9.91] — 2026-11-13

### Añadido
- **Botones de voz en la barra** (widget «Botones de voz»), cada uno con una sola función:
  - dictado de voz a texto (Super + Alt + D);
  - conversación con Helpert (Super + Alt + H);
  - silenciar las respuestas habladas;
  - deshabilitar el micrófono.

  Lo silenciado se ve en rojo y lo que está en marcha, resaltado. Sustituye de fábrica al botón único del micrófono,
  que sigue disponible en Ajustes › Widgets de la barra.
- **La onda de la barra muestra qué hace Helpert**, con un color fijo para cada estado:
  - verde mientras te escucha, con el nivel de tu micrófono (dictado o conversación);
  - azul mientras piensa la respuesta, también al escribirle en el panel;
  - morado mientras habla.

  Sin Helpert, la onda sigue con la música como antes. Ajustes › Barra › Onda de audio explica los colores.
- **Silenciar respuestas habladas** (Ajustes › Asistente de IA › Voz y conversación, o el botón de la barra):
  Helpert deja de hablar en voz alta. En la conversación por voz sigue escuchándote y contesta por escrito, en una
  notificación.
  - En plena conversación se silencia diciendo «silencio», «cállate», «modo silencio» o «contéstame por escrito».
  - Se vuelve a oír diciendo «vuelve a hablar» o «háblame otra vez».
  - Solo cuenta si es la frase entera, así que «¿qué es el silencio?» sigue siendo una pregunta.

### Cambiado
- **El pomodoro pasa al centro de control**: es un mosaico en la segunda página. Un clic lo empieza o lo pausa, y el
  desplegable lo reinicia, salta el bloque o abre su ventana. Sale de la barra de fábrica, pero se puede volver a
  poner desde Ajustes › Widgets de la barra.
- Cada página de mosaicos del centro de control tiene su propio alto.

## [0.9.90] — 2026-11-13

### Cambiado
- **Conversación por voz con Helpert mucho más rápida.** Después de una visita de Helpert, con capturas de pantalla en
  la conversación, cada turno tardaba unos 5,5 s en responder. Ahora tarda alrededor de 1 s, medido con la misma
  conversación antes y después.
  - La causa: la hora al minuto, la ventana y el portapapeles iban dentro de las instrucciones del sistema. Cada vez
    que cambiaban, el modelo local tenía que volver a leer las ~2.700 palabras de instrucciones y a mirar todas las
    capturas del historial.
  - Ahora ese contexto va con tu último mensaje, y el historial se recorta por bloques, así que el modelo reaprovecha
    lo ya leído. Vale para Ollama, para los servidores compatibles con OpenAI y para Gemini.
  - Además, el portapapeles y el título de la ventana dejan de tratarse como instrucciones del sistema: ahora son datos
    junto a tu mensaje.
- **La voz de Helpert empieza a sonar en ~0,2 s en vez de ~1,3 s.** La voz (Piper) se queda cargada en memoria
  mientras conversas, unos 150 MB, y se cierra sola tras 10 minutos sin hablar. Se precarga al empezar una
  conversación o una visita. Interrumpir a Helpert hablando funciona igual que antes.

### Corregido
- Dictado con Nemotron: una pregunta o exclamación que no cerraba el propio modelo («¿qué tiempo hará mañana») ya no
  termina en punto, sino con su «?» o su «!».

## [0.9.89] — 2026-11-13

### Seguridad
- Al terminar de dictar ya no se vuelve a copiar una contraseña:
  - Si lo que tenías copiado venía de un gestor de contraseñas (marcado como tal), no se guarda ni se devuelve, porque
    antes volvía sin esa marca, entraba en el historial del portapapeles y reaparecía aunque el gestor ya la hubiera
    borrado.
  - Lo que se devuelve va marcado como sensible, porque ya estaba en el historial.
  - Solo se devuelve si el portapapeles sigue teniendo lo último que pegó el dictado: si copias algo tú mientras
    dictas, se queda lo tuyo.

## [0.9.88] — 2026-11-13

### Corregido
- El dictado ya no se come espacios, signos ni tildes en los editores de texto enriquecido. En la caja de T3 Code,
  WhatsApp web, Notion y otros editores de ese tipo (ProseMirror/tiptap, Lexical), el texto salía a ratos todo
  junto: «pasasidictoalgomuy». La causa es que `wtype` asigna a cada carácter un código de tecla inventado, y según el
  que le toque, esos editores lo pierden; teclear más despacio no lo evitaba. Ahora:
  - Fuera de las terminales, el texto se **pega**.
  - Lo pegado va marcado como sensible, así que no entra en el historial del portapapeles.
  - Al terminar de dictar, el portapapeles vuelve a tener lo que habías copiado.
  - En las terminales, donde Ctrl+V no pega, se sigue tecleando como antes.
- Con Nemotron, el dictado vuelve a escribir **en directo**: cada palabra aparece en la ventana en cuanto el modelo la
  da por segura, y al acabar la frase solo se corrige lo que haya cambiado al final, normalmente nada. Antes la frase
  solo se veía arriba, en el aviso, y no llegaba a la ventana hasta la pausa.
- Dictar desde un archivo (`hf-dictate record --file`) con un motor en streaming (Vosk, Nemotron) ya no da «No
  entendí nada» cuando el audio se acababa antes de que cargase el motor.

## [0.9.87] — 2026-11-13

### Añadido
- Motor de dictado **Nemotron 3.5** (NVIDIA, en streaming), el nuevo recomendado: botón en Ajustes › Dictado o
  `hf-dictate install-nemotron`. Ocupa unos 750 MB: el runtime NeMo-Speech.cpp y el modelo, fijados por versión y
  comprobados con su suma. En «Automático» se usa en cuanto está instalado.
  - **Entiende mejor:** reconoce en el idioma elegido (con «Español + inglés», lo detecta él). Parakeet no deja fijar
    el idioma y, con frases largas o un micrófono flojo, se pasaba al inglés o al portugués: «Confirm the reunion
    delivers at the 10…», «vendas», «suporte». Con una lectura de prueba de 45 s, Nemotron la escribió entera en
    español.
  - **Sin parpadeo:** lo provisional se ve en el aviso del dictado mientras hablas. En la ventana, cada frase se
    escribe entera al hacer una pausa, sin borrar ni reescribir nada. En la prueba no hubo ni un retroceso; antes
    hubo 133.
  - **Sin frases partidas a mitad:** el propio modelo decide dónde acaba la frase, no un detector de volumen. Si una
    pausa corta la frase, lo siguiente sigue en minúscula y sin punto.
  - **Consumo:** usa como máximo 4 núcleos, alrededor de 1,3 núcleos ocupados mientras dictas.

### Corregido
- Órdenes de voz con un motor en streaming (Vosk, Nemotron): lo que se seguía diciendo tras la orden ya no se manda
  como una segunda orden.

## [0.9.86] — 2026-11-13

### Corregido
- Al cambiar los tiempos de inactividad, `hf-apply` relanza hypridle a través de Hyprland (como el arranque de la
  sesión) y no desde quien lo ejecuta: lanzado desde una terminal o una herramienta que luego se cerraba entera,
  hypridle moría con ella y dejaba de haber bloqueo y apagado por inactividad hasta volver a entrar.

## [0.9.85] — 2026-11-13

### Corregido
- El fondo en vídeo ya no desaparece tras apagarse la pantalla con el equipo bloqueado: si al desconectarse el monitor
  no quedaba ninguna pantalla para el vídeo (las demás con fondo propio), el vigilante intentaba pausar un reproductor
  que no existía, fallaba y se cerraba, y al volver la pantalla nadie relanzaba el vídeo (escritorio sin fondo).

## [0.9.84] — 2026-11-13

### Corregido
- El escritorio remoto ya no se corta por inactividad: con alguien dentro por RDP (hypr-rdp) o VNC (wayvnc), la
  pantalla no se apaga ni el equipo se suspende. Al apagarse, el monitor sin señal se desconectaba, la salida que se
  estaba capturando desaparecía y la conexión se caía. El bloqueo por inactividad sigue haciéndose.

## [0.9.83] — 2026-11-13

### Añadido
- Botón de cerrar en la cabecera de Ajustes, junto a maximizar.

## [0.9.82] — 2026-11-13

### Corregido
- Al desbloquear, la pantalla de bloqueo no avisaba de que se había soltado: la marca de «bloqueado» se quedaba puesta
  (el siguiente arranque del shell volvía a bloquear la pantalla) y el shell seguía creyéndose bloqueado, con el
  clima, los chips propios, los contadores de uso y el fondo en vídeo parados hasta reiniciarlo. Ahora el desbloqueo
  lo refleja él mismo.

## [0.9.81] — 2026-11-13

### Añadido
- Ajustes › Sistema y recuperación › **Respaldo**: «Crear…» guarda el respaldo completo (`hf-perfil respaldo`) donde
  elijas, para llevarlo fuera (USB, tu nube); «Cargar…», en el equipo nuevo tras instalar HyprFrijol desde GitHub,
  lo repone en una terminal (pide tu contraseña) y al terminar basta con cerrar sesión y volver a entrar. La sección
  muestra también la orden para instalar y cargar el respaldo de una vez.

### Cambiado
- Acerca › «Respaldo completo…» lleva a esa sección en vez de exportar solo los ajustes.
- La sincronización de ajustes por git deja fuera la carpeta `secrets/`.

## [0.9.80] — 2026-11-13

### Añadido
- `hf-perfil respaldo`: un solo archivo para reinstalar y quedar igual. Lleva el perfil (paquetes, apps, servicios,
  acceso remoto, voz, dictado, modelos, login y ajustes) y además tus datos (notas, tareas, calendario local,
  conversaciones del asistente, historial de avisos, firmas, fijados del portapapeles, apps por defecto y de inicio,
  la configuración del escritorio remoto sin su contraseña), tus fondos, los grupos de hardware, el servicio
  `ydotool` y el idioma, teclado y hora del sistema (no el nombre del equipo). `./install.sh --perfil=RESPALDO.tar.gz`
  (también por `bootstrap.sh`, en una distro con escritorio o sin él) lo repone; las rutas del equipo de origen pasan
  a las del nuevo (otro usuario u otro idioma de carpetas). Sin contraseñas ni claves, ni el historial del
  portapapeles. Al restaurar solo se aceptan archivos normales de la lista de datos, nunca enlaces ni rutas que se
  salgan, y lo del sistema solo con valores de forma válida.
- El cursor Bibata Modern Classic entra en el instalador (AUR en Arch, Debian/Ubuntu); antes solo estaba si otro
  paquete lo traía.
- `install.sh --acceso-remoto` y `--yes` llegan a la restauración del perfil (sin `--yes`, el gestor de paquetes
  preguntaba aunque la instalación fuera desatendida).

### Corregido
- `./install.sh --perfil` (sin archivo) fallaba al empezar (usaba la carpeta del repo antes de calcularla). Un perfil
  que no existe se detecta antes de instalar nada, no al final.
- Las claves de los ajustes (`printerApiKey`) podían ir al perfil público del repo y al tuyo; ahora no van en ninguno.

## [0.9.79] — 2026-11-13

### Corregido
- La marca de «pantalla bloqueada» de la 0.9.76 podía quedarse puesta con la sesión ya desbloqueada, y entonces
  cada arranque del shell bloqueaba la pantalla (y reproducía el vídeo del bloqueo, que dejaba ~400 MB retenidos).
  Se escribía de forma asíncrona y se borraba con un `rm` aparte: un bloqueo que se soltaba al momento la dejaba
  escrita después del borrado. Ahora se escribe y se vacía por el mismo `FileView` sin esperar, y solo «1» cuenta
  como bloqueado. Probado en sesión anidada: marca vacía no bloquea; bloquear, matar el shell y relanzarlo sí
  retoma el bloqueo.

## [0.9.78] — 2026-11-13

### Mejorado
- Menos trabajo en segundo plano sin cambiar nada de lo que se ve. Medido en reposo (`dev/perf.sh`): el hilo
  principal del shell pasa del 4,4 % al 2,3 % de un núcleo.
  - El historial de avisos ya no se rehace cada minuto con el panel cerrado (hasta 150 filas): sus cabeceras «Hoy»
    y «Ayer» dependen del día (`Time.day`), no de la hora.
  - El icono animado del clima se para con la sesión bloqueada o la barra escondida (seguía 12 veces por segundo
    bajo el bloqueo toda la noche).
  - Cambiar de ventana con el foco ya no lanza `hyprctl` ni relee todas las ventanas: el evento trae la ventana y el
    orden de uso (Alt + Tab) se lleva como Hyprland. Con el foco siguiendo al ratón eran hasta ~8 por segundo.
  - La barra de título de las ventanas flotantes pregunta su posición por el socket de Hyprland desde el shell, no
    con un `hyprctl` cada 100 ms.
  - Las páginas de Ajustes que se actualizan solas (Red, Escritorio remoto, Privacidad, Impresoras, Máquinas
    virtuales, Almacenamiento) solo consultan con Ajustes a la vista; al volver a verlo, refrescan al momento.
  - Con wifi, la señal se lee cada 30 s con un solo `nmcli` y sin pedir una búsqueda de redes (antes sh y cuatro
    `nmcli`).
  - Ordenar los iconos del escritorio u ocultar iconos de la bandeja ya no recarga Hyprland.

## [0.9.77] — 2026-11-13

### Cambiado
- Pendientes recortados a tres: idiomas, otras distros y la comparación de rendimiento con otros shells. El resto
  (motor único de paquetes, plugins, otros compositores, Howdy, pruebas con uso real abiertas y avisos sin arreglo
  de nouveau) queda como descartado en `docs/PENDIENTES.md`.

## [0.9.76] — 2026-11-13

### Corregido
- Si Quickshell se caía con la pantalla bloqueada, Hyprland dejaba su pantalla de error («oopsie daisy») en vez del
  bloqueo. Dos causas: `hf-shell` dejaba Quickshell en el grupo de procesos de quien lo lanzaba (una terminal, una
  sesión de un asistente…) y systemd lo mataba al cerrarse ese grupo; ahora va en su propio scope. Y si aun así se
  cae, el Quickshell que relanza `hf-shell` retoma el bloqueo (`allow_session_lock_restore` y una marca en
  `$XDG_RUNTIME_DIR`), así que la sesión sigue protegida y se desbloquea con la contraseña de siempre.

## [0.9.75] — 2026-11-13

### Corregido
- El fondo en vídeo se quedaba en negro: al relanzarse el reproductor (una recarga de Hyprland, una pantalla que
  vuelve), el shell podía pausarlo antes de que creara su superficie, y no se veía nada hasta la siguiente
  reanudación. Ahora el reproductor se anuncia cuando ya tiene su capa y, si el fondo está en pausa, nace pausado.
- El fondo en vídeo también desaparecía tras el bloqueo por inactividad: el monitor HDMI, al apagarse, se desconecta
  y se reconecta varias veces, y el vigilante del vídeo se cerraba en medio (comprobaba la sesión con `hyprctl`, que
  llegaba a tardar más de 3 s). Ahora mira el socket de Hyprland, un reproductor que se cierra porque su pantalla se
  fue no cuenta como fallo, y cada salida del vigilante queda en `$XDG_RUNTIME_DIR/hf-motion-*/motion.log`.
- La pantalla de bloqueo reproducía el vídeo original (4K a 60 fps, decodificado por CPU, uno por pantalla) y el
  shell pasaba de 200 MB a más de 1 GB al bloquear. Usa la copia a la altura de la pantalla que ya reproduce el
  escritorio (`wallpaper-play`).
- `hf-wallpaper -o` aceptaba cualquier nombre de pantalla, y el shell llegó a guardar un fondo para «undefined».
  Ahora solo las conectadas (quitar el fondo propio vale también con una desconectada).

## [0.9.74] — 2026-11-13

### Corregido
- RustDesk seguía colgando canales de la gráfica de nouveau al arrancar su servidor: la opción que apaga el códec
  por hardware se escribía en tu configuración (`~/.config/rustdesk/RustDesk2.toml`) y el servicio de root la
  borraba al sincronizar la suya. `hf-remote rustdesk gpu` y `hf-remote rustdesk hwcodec-off` la ponen ahora en
  el servicio (`sudo rustdesk --option enable-hwcodec N`). Se quita el paso automático de 0.9.72, que no servía
  (sin sudo no llega al servicio): con nouveau y RustDesk ya instalado, lanza una vez
  `hf-remote rustdesk hwcodec-off`.

## [0.9.73] — 2026-11-13

### Cambiado
- Estilo Math, fase 3: todos los huecos y márgenes del shell siguen la escala 4 / 8 / 12 / 16 / 24 (668 valores
  sueltos de 3, 5, 6, 10, 14, 18… llevados al más cercano). `dev/spacing.py` los revisa y `dev/lint.sh` avisa si
  vuelve a colarse uno. Los radios de lo que va dentro de un panel (baldosas del centro de control, rellenos,
  resumen de avisos, tarjetas del asistente) son concéntricos: el del panel menos el margen (`Theme.inner`).
- Ajustes, por dentro: Escritorio y gestos va en tres grupos (Ventanas · Escritorio · Ratón y touchpad) con lo
  de ventanas junto; en IA, «Personalidad» se separa en Personalidad, Voz y conversación y Modo compañero; en Barra,
  el comportamiento va tras la posición y «Avisos emergentes» pasa a llamarse «Indicadores de volumen y brillo»
  (no son las notificaciones).

### Corregido
- Ajustes › Acerca: el bloque «Ajustes» (Detalles técnicos, 0.9.70) se ponía como tercera columna encima de las otras
  dos; ahora va debajo de «Sincronizar tu escritorio».
- Spotlight: con la escala nueva el pie de atajos se salía del panel en el modo portapapeles, y en el Centro de
  aplicaciones la descripción de cada app perdía su segunda línea; los dos caben de nuevo.

### Añadido
- Dos pantallas (Ajustes › Pantallas › Con varias pantallas): apps que se abren siempre en la secundaria (chat,
  música, correo…; la regla sigue a la secundaria al conectar o quitar pantallas), el PiP en la otra pantalla, y el
  modo sin distracciones oscurece las demás pantallas (Ajustes › Enfoque).
- Transiciones: preset de animaciones «Cinemático» (más largo y amplio, rebote marcado); al minimizar, la ventana
  vuela y se encoge hasta su icono del dock; los avisos se deslizan a su sitio cuando llega o se va uno; inercia en
  el gesto de 3 dedos (un deslizamiento rápido cambia de espacio aunque sea corto).

## [0.9.72] — 2026-11-13

### Corregido
- Con el modelo local, «Abre YouTube» o «abre Spotify» no hacían nada y el asistente decía «Estos son los pasos:»
  sin pasos: pedía abrir una app que no está instalada. Si no la hay y es una web conocida (YouTube, Spotify, Gmail,
  WhatsApp, Netflix…) se abre su web; si no, dice que no la encuentra.
- Las miniaturas de la vista previa de Spotlight (`~/.cache/hyprfrijol/preview`) no se borraban nunca: las que nadie
  mira en 30 días se borran (se revisa como mucho una vez al día).
- Las instalaciones con una gráfica en nouveau que ya tenían RustDesk reciben una vez el códec por hardware apagado
  (`hf-remote rustdesk hwcodec-off`, sin sudo); antes solo se apagaba al volver a lanzar `hf-remote rustdesk gpu`.

## [0.9.71] — 2026-11-13

### Corregido
- Al iniciar sesión, la barra a veces arrancaba dibujando en la gráfica de nouveau, se caía y el vigilante la
  reabría 20 s después. `hf-shell` elige ya la otra gráfica (y sin vídeo por hardware) antes de lanzar Quickshell,
  aunque el entorno de Hyprland aún no lo traiga.
- RustDesk colgaba un canal de la gráfica de nouveau cada vez que arrancaba su servidor (al bloquear, al conectar):
  probaba el códec por hardware con VA-API en esa gráfica. `hf-remote rustdesk gpu` también apaga ese códec
  (`enable-hwcodec`); por CPU (VP9/AV1) va de sobra para el escritorio remoto.

## [0.9.70] — 2026-11-13

### Corregido
- El equipo se podía congelar al iniciar sesión (cursor enorme, había que reiniciar). Con una gráfica NVIDIA en
  nouveau (sin firmware de vídeo) el login dibujaba en ella y el fondo en vídeo se decodificaba en ella; el canal
  de la GPU se colgaba («nouveau … SCHED_ERROR / gr: TRAP»). Ahora el login dibuja en la otra gráfica
  (`greeter/hyprland-greeter.lua`, se instala en /etc/greetd con la actualización) y el fondo animado decodifica
  por hardware en la otra gráfica, o por CPU si solo hay nouveau (`hf-wallpaper`).
- El clima de la barra apenas se movía con el cielo cubierto (la nube iba y venía 1 px): ahora dos nubes se cruzan,
  y con cielo parcial el sol o la luna asoman tras una nube que pasa.

### Cambiado
- Ajustes más ordenado: la lista va por grupos (Personalización, Escritorio, Herramientas, Dispositivos,
  Conexiones, Aplicaciones, Sistema) y «Widgets de la barra» es una pestaña de Barra. Los detalles técnicos
  (comandos, servicios y claves de configuración junto a cada título) se ocultan; se ven con Ajustes › Acerca ›
  «Detalles técnicos» (`settingsTech`).
- «Barra viva» se puede apagar: Ajustes › Barra › Comportamiento (`barLive`).

## [0.9.69] — 2026-11-13

### Cambiado
- Conversación por voz sin clics: lo que se puede deshacer (abrir apps y webs, música, volumen, ajustes, fondos…) se
  hace al momento, sin preguntar. Lo que no tiene vuelta atrás (cerrar una ventana, borrar avisos, un comando)
  pregunta «¿Lo hago?» y se contesta hablando; el panel ya no se abre para aprobarlo. Solo lo que lleva sudo va al
  panel, porque pide tu contraseña.
- El «sí» se entiende mejor: sin tildes, con muletillas delante («Mm, de acuerdo») y como lo transcribe a veces el
  reconocedor («Proceed», «A probar y aplicar»). Antes esas respuestas iban al asistente como una pregunta nueva y
  volvía a proponer el plan.
- «Abre el navegador» abre tu navegador predeterminado (antes podía elegir Firefox teniendo Chrome por defecto), y
  «cierra el navegador» encuentra su ventana.

## [0.9.68] — 2026-11-12

### Seguridad
- Vista previa de Word, Excel y LibreOffice: un documento con párrafos o celdas metidos unos dentro de otros a
  propósito hacía que el texto se recorriera una vez por nivel (cuadrático). Ahora solo cuentan los de fuera, el XML
  se lee por trozos y cada elemento se suelta al usarlo: 200 000 niveles se leen en 0,3 s.

## [0.9.67] — 2026-11-12

### Seguridad
- El resumen automático de avisos (al abrir el centro) solo usa el modelo local: si falla, no pasa a la nube; eso
  solo con «Resumir» (`hf-ai digest --local`). Los avisos de las apps privadas (Ajustes › Asistente de IA ›
  Privacidad) no entran en el resumen, y los avisos le llegan por la entrada estándar, no en la línea de órdenes
  (donde cualquier proceso los podría leer).
- Vista previa de Spotlight: ImageMagick solo abre la imagen con el decodificador de su extensión (un «.png» que en
  realidad es PostScript ya no llega a Ghostscript), y Word, Excel y LibreOffice se leen con un analizador XML en
  vez de expresiones regulares (un archivo preparado podía dejarlas minutos calculando). Además, tope de 15 s.

### Corregido
- La vista previa de texto en Spotlight enseñaba solo la primera línea.

## [0.9.66] — 2026-11-12

### Nuevo
- Spotlight con vista previa de archivos (`/nombre`): miniatura de imágenes, PDF (1.ª página) y vídeos, el principio
  de textos, código, CSV, Word, Excel y LibreOffice, o lo que contiene una carpeta; con sus datos (medidas, páginas,
  duración, líneas, tamaño, fecha). Debajo, acciones rápidas según el tipo: Resumir (al asistente), convertir a otro
  formato, sacar el texto (OCR), firmar, enviar por correo y copiar el archivo para pegarlo en otra app; también en
  Ctrl K. Lo hace `hf-fileact preview` (miniaturas en `~/.cache/hyprfrijol/preview`).
- Resumen de avisos en el centro de control: con 3 avisos o más, una tarjeta los resume en una o dos frases, primero
  lo que pide atención. Si Ollama es tu proveedor o tu respaldo lo hace el modelo local y nada sale del equipo, y se
  rehace solo al abrir el centro (Ajustes › Notificaciones › «Resumen automático», `notifDigestAuto`); si no, con el
  botón «Resumir». `hf-ai digest` desde la terminal.
- Barra viva: el icono del clima se mueve según el tiempo (el sol gira despacio, la nube va y viene, cae lluvia o
  nieve, el rayo destella, la estrella de la luna titila) y el anillo del pomodoro se vacía con el tiempo que queda y
  late en los 2 últimos minutos. Quietos en pantalla completa, en modo juego y sin animaciones; a ~12 fotogramas por
  segundo para no repintar la barra a 60.

### Corregido
- «Preguntar a la IA» sobre un Word, Excel o LibreOffice (menú de Nautilus y Spotlight) enviaba solo el nombre del
  archivo; ahora manda su texto.

## [0.9.65] — 2026-11-12

### Nuevo
- Conversación por voz: puedes interrumpir a Helpert. Mientras contesta te sigue escuchando y, si le hablas, se calla
  y lo que dices es tu siguiente turno (también la frase con la que le cortaste). Durante la conversación su voz y el
  micrófono pasan por el cancelador de eco de PipeWire (`hf-dictate aec`), para que no se oiga a sí mismo por los
  altavoces; sin él, hay que hablarle claramente más alto que lo que el micrófono oye de los altavoces. Se puede
  apagar en Ajustes › Asistente de IA › «Interrumpir hablando» (`aiConvInterrupt`).

### Corregido
- Al callarte en la conversación, el turno tardaba ~4 s en llegar a Helpert: cada frase pasaba antes por la
  corrección de nombres con IA (`dictationAiFix`, hasta 3 s). En la conversación ya no (el asistente entiende un
  nombre mal oído); ahora llega 1,2 s después de que te calles (`aiConvSilence`).
- La X del panel del asistente no se podía pulsar con el panel a la izquierda: la zona que recibe el ratón se quedaba
  desplazada 24 px por la animación de entrada.

## [0.9.64] — 2026-11-12

### Nuevo
- Separadores en la barra: Ajustes › Widgets de la barra › «Añadir separador» pone una raya fina en la isla del
  widget elegido; se mueve como cualquier widget y se quita con «Quitar» o Supr. Junto a uno puesto a mano no se
  dibuja el separador automático entre información y utilidades.
- Panel del asistente renovado: cabecera con avatar y el proveedor debajo («Gemini · respaldo Ollama»), burbujas
  más limpias, campo de texto más alto con botón de dictado y sugerencias en una sola fila que se desplaza con la
  rueda. «Seguir en …» pasa a ser un botón con borde.
- `hf-remote rustdesk gpu`: el servicio de RustDesk usa la gráfica buena (lo hace también `hf-remote rustdesk instalar`).

### Corregido
- El clima no salía en la barra en una instalación nueva (desde la 0.9.62): sin datos el widget estaba oculto y,
  oculto, no pedía los datos.
- Iconos de la bandeja que salían como una tuerca o borrosos (RustDesk, Epic Games Launcher): si la app manda una
  imagen suelta de `/run` o `/tmp`, o un nombre de icono que el tema no tiene, se busca el del tema por el nombre o el
  título de la app (`RustDesk` → `rustdesk`, `Epic Games Launcher` → `epic-games`).
- Cambiar de fondo ya no reinicia el shell: `hf-apply` solo lo reinicia si cambió el código de `config/quickshell`
  en git (antes miraba la fecha de los archivos y cualquier edición sin guardar en git contaba).
- Con una gráfica `nouveau` además de la buena (p. ej. GT 710 + RX 6600), las apps abiertas desde la sesión usan la
  buena (`DRI_PRIME`): la ventana de conexión de RustDesk se cerraba al pintar con `nouveau`.
- Los pids del fondo en movimiento van en una carpeta privada (`$XDG_RUNTIME_DIR`, permisos 700).

## [0.9.63] — 2026-11-12

### Mejorado
- El shell ya no se va volviendo lento: en tu sesión no se recarga en caliente al actualizar (cada recarga dejaba
  ~20 MB sin liberar; tras muchas, 1,2 GB y medio segundo en abrir las notificaciones). Ahora `hf-apply` lo reinicia
  limpio cuando cambia su código, pero no con la pantalla bloqueada ni con un panel abierto: espera a que lo cierres.
  Medido: abrir las notificaciones pasa de ~500 ms a ~85 ms y la memoria de 1,2 GB a ~340 MB.
- La pantalla de bloqueo deja quieto el fondo en vídeo tras 2 minutos sin tocar nada (vuelve al mover el ratón o
  escribir). Con una gráfica `nouveau` en el equipo, el vídeo se decodifica por CPU: un 4K a 60 fps costaba ~1,4
  núcleos por pantalla toda la noche, también con las pantallas apagadas.

### Corregido
- El fondo en movimiento no se paraba al taparlo con ventanas si había una segunda pantalla con imagen fija propia:
  la regla «cubierto» pedía tapar también esa. Ahora solo cuentan las pantallas donde se ve el vídeo.
- Una sesión de prueba (`dev/try.sh`) ya no deja tu fondo en vídeo sin pausa: los pids del reproductor van por sesión
  (`$XDG_RUNTIME_DIR/hf-motion-<sesión>/`), y antes la de prueba sobrescribía los tuyos.

## [0.9.62] — 2026-11-12

### Nuevo
- Ajustes › Widgets de la barra: una sección propia para los widgets. Se ven las dos islas y se arrastra cada widget
  para cambiarlo de orden o pasarlo de la isla derecha a la izquierda (tras los espacios y el título). Con el teclado:
  ← → lo mueven y ↑ ↓ lo cambian de isla; también hay botones. «Orden de fábrica» lo deja como estaba.
- Cada widget con su interruptor y sus opciones (estilo y medidas del sistema, estado del cielo del clima).
- Clic derecho y rueda propios para cualquier widget: una orden por botón (p. ej. «playerctl next»).
- Widgets propios: una orden que se repite cada N segundos y enseña lo que escribe (texto, o JSON con texto, icono y
  ayuda), con su orden para el clic y para el clic derecho. Sin salida no ocupa sitio y con la pantalla bloqueada no corre.

### Cambiado
- Ajustes › Barra deja los widgets a la nueva sección; en «Módulos visibles» quedan espacios, título, música, red,
  batería, avisos y reloj.
- Las órdenes de los widgets propios y de los clics no salen al perfil público ni las puede cambiar el asistente.

## [0.9.61] — 2026-11-12

### Nuevo
- Registro del asistente: un botón en la cabecera del panel muestra cada petición (hora, panel/voz/terminal, quién
  respondió y con qué modelo, cuánto tardó, si contestó el respaldo, el error, lo que propuso) y cada acción aplicada.
  Se puede actualizar, copiar y vaciar; también `hf-ai activity` y `qs ipc call sidepanel log`.

### Mejorado
- Con un respaldo configurado, el panel ya no espera hasta 2 minutos a Gemini cuando se atasca: a los 30 s responde el
  respaldo (en la voz, a los 10).
- El icono «Seguir en …» de la cabecera se oculta también cuando no hay ninguna herramienta.

## [0.9.60] — 2026-11-12

### Mejorado
- El botón del panel del asistente ya no es solo «Continuar en Claude»: «Seguir en … ↗» lleva la conversación y el
  contexto elegido a la herramienta de IA que uses. Reconoce T3 Code, Claude Desktop, Cursor y Zed (se abren con la
  conversación en el portapapeles) y Claude Code, Codex, Gemini CLI, Qwen Code y opencode (la reciben como primer
  mensaje en la terminal); para cualquier otra se escribe su orden con `{prompt}` o `{file}`. Se elige en Ajustes ›
  Asistente de IA › Integraciones; en «Automática» usa la de tu proveedor o la primera instalada, y sin ninguna no hay
  botón. La copia en archivo queda en `$XDG_RUNTIME_DIR`, solo legible por ti.

## [0.9.59] — 2026-11-12

### Mejorado
- Ajustes con un solo selector: las «pastillas» sueltas (Escala, Margen, Esquinas, Distancia…) son ahora el mismo
  control segmentado que el resto, con los segmentos igual de anchos; antes convivían dos estilos, a veces en la misma
  tarjeta.
- Las acciones que parecían texto («Actualizar», «Probar», «Vaciar historial», «Olvidar», «Abrir»…) llevan borde de
  botón; los enlaces que solo llevan a otra sección siguen como enlace, sin la flecha repetida.

### Corregido
- Panel del asistente: un aviso de QML al quitar mensajes (texto sin definir durante un instante).

## [0.9.58] — 2026-11-12

### Rendimiento (sin cambiar cómo se ve)
- El fondo en vídeo se pausa detrás del bloqueo (que ya reproduce su propia copia) y de Energía, Bienvenida y la
  vista general: Hyprland ya no rehace el desenfoque en cada fotograma de algo que no se ve moverse.
- Con fondo en vídeo se suelta la imagen fija que quedaba cargada debajo (unos 9 MB por pantalla, más su textura).
- Juegos y vídeo a pantalla completa van directos a la pantalla, sin componer (`render:direct_scanout = 2`).
- El tiempo no se vuelve a pedir al abrir el panel si la previsión tiene menos de 15 minutos.
- La isla de recursos de la barra tiene ancho fijo para sus cifras: no cambia de tamaño (ni recoloca la barra)
  cada vez que la CPU pasa de 9 % a 10 %.

### Corregido
- Relojes del mundo en «--:--» durante los primeros 10 minutos: el proceso salía con la lista vieja.
- Atajos con nombres en inglés («APOSTROPHE», «SEMICOLON») en Teclado: ahora «'» y «;».
- Textos cortados en Ajustes: las explicaciones de cada fila pasan a dos líneas en vez de acabar en «…», y las
  órdenes largas (Acerca, regla de PiP) ya no se parten a mitad de palabra.
- La barra lateral de Ajustes se funde en los bordes en vez de cortar el primer y el último elemento.
- Zonas horarias en español («Lima · Perú» en vez de «America · Lima») en la Bienvenida y en Fecha y hora.
- Contradicciones: el interruptor de plugins de Omarchy, la dirección del buscador web (solo con «Otro»), las
  acciones de Wi-Fi con el Wi-Fi apagado, OBS repetido en «Siempre opacas» y la ubicación por IP con ciudad fija.
- Sin emojis en los títulos de Descargas; «punto de restauración» en vez de «snapshot» en Energía.
- Fuera de las cabeceras los nombres internos (claves de ajustes y rutas del proyecto).

### Cambiado
- «Apps de HyprFrijol» (los niveles con instalar y quitar) pasa de Ajustes › Aplicaciones a una categoría propia
  del Centro de aplicaciones: Ajustes es solo para ajustes.
- Instalaciones nuevas: el portapapeles y el historial del asistente se borran a los 30 días (antes, nunca). Quien
  ya tenía ajustes guardados conserva «nunca» y «siempre» (`hf-apply` los escribe una vez); se puede cambiar en Portapapeles y en Asistente de IA › Privacidad.

## [0.9.57] — 2026-11-12

### Documentación
- Pendientes al día: cerrados rendimiento, dictado, productividad (los recorridos del plan en tres pasos o menos) y
  las animaciones entre paneles. Quedan tus pruebas con uso real y, en los planes, el espaciado de Math.

## [0.9.56] — 2026-11-12

### Mejorado
- Dictado: «¿» y «¡» de apertura en las preguntas y exclamaciones en español (los motores solo ponían el de cierre);
  en inglés no se tocan. Medidos los motores con 10 frases, 4 voces y ruido de fondo: Parakeet, el de serie, se
  equivoca en el 9 % de las palabras y tarda 0,13 s por frase (Whisper small: 12 % y 1 s; Vosk: 17 % y 0,3 s).

## [0.9.55] — 2026-11-12

### Mejorado
- Paneles que se transforman unos en otros: al saltar de uno a otro sin cerrar (de Spotlight a energía, del centro
  de control a actualizaciones, de la música al centro de control…) se ve una sola tarjeta que cambia de forma. Antes
  solo lo hacían los paneles de la barra y el centro de control; ahora también Spotlight, energía, actualizaciones,
  fondos, widgets, música y atajos. Con «Reducir movimiento» no se anima.

## [0.9.54] — 2026-11-12

### Mejorado
- Chat del asistente: cada mensaje nuevo (o cada cambio de estado, como aplicar un paso) destruía y volvía a crear
  todas las burbujas de la conversación, con su Markdown e imágenes. Ahora solo se crea la nueva: menos CPU al
  responder y un 40 % menos de memoria retenida en conversaciones largas.
- `dev/perf.sh -c N`: prueba de fugas (abre y cierra todas las vistas y secciones N veces y da la memoria tras cada
  vuelta y al descargarse).

## [0.9.53] — 2026-11-12

### Seguridad
- `hf-perfil aplicar` (y `./install.sh --perfil`) pregunta antes de abrir el acceso remoto (SSH, Tailscale,
  RustDesk); sin terminal solo lo hace con `--acceso-remoto`. El perfil del repo es público: abrir el equipo a la red
  no puede ir solo por venir en él. Los paquetes sí se instalan (instalarlos no abre nada).

### Corregido
- Las pruebas en un Hyprland anidado (`dev/try.sh`, `dev/check.sh`, `dev/perf.sh`) tumbaban el portal de documentos
  de tu sesión al cerrarse (`xdg-document-portal.service` fallido, código 21): desmontaban `/run/user/…/doc`, que
  es compartido. Ahora la prueba no arranca un portal de documentos propio.

## [0.9.52] — 2026-11-12

### Añadido
- El asistente busca fotos en Unsplash y las pone de fondo o las añade a los tuyos, como con Wallhaven (también por
  MCP: `unsplash_search`, `unsplash_wallpaper`). Nombra al autor, como pide Unsplash.
- `perfil/perfil.json` en el proyecto: el equipo de referencia sin datos personales (paquetes, apps, servicios,
  acceso remoto, voz, dictado, modelos locales, login y ajustes de aspecto). `./install.sh --perfil` lo aplica; los
  ajustes se suman a los tuyos con copia de los de antes. `hf-perfil publicar` lo rehace.

## [0.9.50] — 2026-11-12

### Seguridad
- `hf-remote acceso on`: el cortafuegos se pone antes de arrancar sshd y, sin cortafuegos, no se arranca (antes SSH
  quedaba abierto a cualquier red). Con firewalld se quita `ssh` de la zona por defecto (en Fedora venía abierto a
  todas las redes): solo Tailscale y, si quieres, tu red local. Con ufw avisa si ya había una regla que abre SSH a
  cualquier red.
- Asistente: un bloque ```json``` de ejemplo en la respuesta ya no se convierte en un plan; las formas sueltas (un
  objeto, uno por línea) solo valen en un bloque `hf-actions`.

## [0.9.49] — 2026-11-12

### Añadido
- **IA local de respaldo**: Ollama en la gráfica (`ollama-vulkan`, nuevo en el instalador) con gemma4:e4b, el mejor
  de 7 modelos probados (18/18 órdenes de voz, 0,5 s; la tabla está en `docs/IA.md`). Si Gemini falla o tarda,
  contesta el local; en la voz la espera a Gemini es de 10 s.
- **Voz con el modelo local primero** (Ajustes › Asistente de IA › Modelos, `aiVoiceLocal`): la voz pregunta a Ollama
  (menos de 1 s) y Gemini o Claude quedan de respaldo.
- **`hf-perfil`**: guarda lo que tiene tu equipo (paquetes, apps, servicios, acceso remoto, voz, dictado, modelos
  locales, login y ajustes) y lo deja igual en otro con `./install.sh --perfil=perfil.json`. `hf-update` lo guarda
  antes de cada actualización. Sin claves ni contraseñas.
- `hf-remote acceso on|off|status`: SSH, cortafuegos (ufw o firewalld) y Tailscale de una vez;
  `hf-remote rustdesk instalar`. En el instalador: servidor SSH y AnyDesk (solo saliente).

### Corregido
- Modelos pequeños: entienden más órdenes. Las instrucciones llevan ejemplos del formato, se arregla
  `{"type":"barPos",…}` (sin «set»), se aceptan acciones sueltas o una por línea y la fecha de los próximos 7 días
  va en el contexto («el viernes» caía en la semana siguiente).
- Ollama: contexto de 16.384 tokens (con 4.096 se cortaban las instrucciones), cargado 30 min y sin «pensar»
  (los modelos que piensan tardaban más de 30 s).
- Si un servidor de IA dejaba de responder a mitad de la respuesta, la petición fallaba sin pasar al respaldo.

## [0.9.48] — 2026-11-12

### Corregido
- Conversación por voz:
  - «Sí, hazlo» no aprobaba el plan: la «í» no contaba como letra al buscar el «sí».
  - Si el asistente proponía cambios sin texto, Helpert solo decía «¿Lo hago?»; ahora lee los pasos.
  - Con ruido de fondo el turno no terminaba nunca: ahora dura 40 s como mucho.
  - Lo que Whisper «oye» en el ruido («Mm-hmm», «Gracias.», «Subtítulos…») cuenta como silencio y no se le
    pregunta al asistente.

## [0.9.47] — 2026-11-12

### Corregido
- El asistente se inventaba la hora («¿qué hora es?» por voz): ahora siempre sabe la fecha y la hora local.
- Voz y Spotlight con Gemini usan el modelo ligero (Flash-Lite) si no eliges otro en «Modelo rápido»: el Flash
  del plan gratuito tardaba 30-40 s o fallaba por saturación.

### Añadido
- Pruebas de la conversación por voz sin micrófono: `qs ipc call dictado conversationFiles "a.wav,b.wav"` (cada
  audio es un turno tuyo; al acabarse, termina).

## [0.9.46] — 2026-11-12

### Corregido
- `hf-greeter-sync` avisaba de que faltaba QtMultimedia (fondo en vídeo del login) aunque estuviera instalado.

## [0.9.45] — 2026-11-12

### Seguridad
- Las capturas del asistente (modo compañero, «+ Captura», leer la ventana) ya no se hacen si Hyprland no responde:
  antes, sin poder comprobar si había un gestor de contraseñas a la vista, se daba por bueno. El modo compañero
  captura solo la pantalla activa (si no se sabe cuál, no captura), crea el archivo ya privado y lo borra si
  aparece una app privada mientras tanto.

## [0.9.44] — 2026-11-12

### Añadido
- **Modo compañero** (Ajustes › Asistente de IA, apagado por defecto): de vez en cuando Helpert mira la pantalla
  activa y empieza él la conversación por voz: ofrece ayuda, pregunta cómo vas o comenta lo que ve. Si no ve nada
  que decir, calla. Cuándo:
  - cada 20, 45 o 90 minutos (a elegir, con algo de azar), o 1,5 veces más si tienes mucho abierto o el equipo
    trabajando;
  - antes, si el equipo va muy cargado 3 minutos seguidos, o tras una hora seguida sin descanso;
  - nunca en pantalla completa, en llamadas, en «no molestar», con el pomodoro de foco, en modo sin distracciones,
    si no estás o en los primeros 15 minutos.
  Las capturas van a `~/.cache/hyprfrijol/capturas_tmp_ai` (solo tuya; las 20 últimas, un día como mucho) y nunca
  se hacen con un gestor de contraseñas a la vista. Si no contestas, se va sin insistir.
- **Aprobar por voz**: cuando en una conversación el asistente propone cambios (sus herramientas: ventanas, apps,
  ajustes, música, temporizadores…), pregunta «¿Lo hago?» y basta con decir «sí» o «no».

## [0.9.42] — 2026-11-12

### Añadido
- **Ajustes › Bloqueo e inicio de sesión**: personaliza la pantalla de bloqueo y el login con los temas de
  Apariencia (las paletas del sistema y las tuyas) y con tus fondos (de la colección o cualquier imagen).
  - Bloqueo, con vista previa en vivo: tema, fondo (imagen, desenfocada, paisaje o color liso), oscurecido,
    disposición (izquierda, centro, derecha), estilo del reloj y qué mostrar (fecha, tiempo, música, batería,
    no molestar).
  - Login: tema, fondo (imagen o vídeo, o paisaje), pantalla de reposo, movimiento y qué mostrar (reloj, fecha,
    nombre del equipo, batería, red, distribución del teclado, apagar y reiniciar; la accesibilidad siempre).
    «Ver el login» lo abre en vista previa (Esc sale). Los cambios se copian solos al login (`hf-greeter-sync --auto`).

## [0.9.41] — 2026-11-12

### Añadido
- **Conversación por voz con el asistente**: Super + Alt + H (o el micrófono en modo «asistente») la activa y
  la desactiva. Escucha, al callarte (≈1,2 s, ajustable) le pasa lo dicho al asistente, Helpert contesta en voz
  alta con frases cortas y vuelve a escuchar. Mientras Helpert habla no escucha (no se oye a sí mismo); si tarda,
  dice «Un momento.». Termina pulsando otra vez, con el botón de la píldora, diciendo «adiós» / «eso es todo» o
  tras un rato en silencio. «Una pregunta» en Ajustes › Asistente de IA vuelve al modo de antes.

### Cambiado
- **Solo Helpert para la voz**: se quita la voz de Gemini; respuestas, avisos y saludos los lee siempre Helpert
  (Piper, local, sin internet y sin esperas). Sin la voz instalada, `hf-ai speak` lo dice y ofrece instalarla.

## [0.9.40] — 2026-11-12

### Cambiado
- **Entrar con RustDesk** en lugar de AnyDesk (Ajustes › Escritorio remoto). AnyDesk no acepta conexiones
  entrantes en Wayland ni con el portal (lo dicho en 0.9.37 era un error: corta con «servidor de pantalla no
  admitido» sin llegar a pedir nada). RustDesk sí usa el portal RemoteDesktop que instala `hf-remote rustdesk portal`;
  la primera conexión se acepta en el equipo marcando «recordar». Se quita la aprobación automática de AnyDesk
  (`hf-remote picker`, `remoteUnattended`): ya no tenía uso.

## [0.9.39] — 2026-11-12

### Seguridad
- AnyDesk sin nadie delante: la aprobación de una vez por conexión se reclama de forma atómica (dos peticiones a la
  vez ya no pasan las dos) y solo en la carpeta privada de la sesión (sin ella no se aprueba nada); los id de app
  admitidos son exactos (`com.anydesk.Anydesk`, `com.rustdesk.RustDesk`), no prefijos.

## [0.9.38] — 2026-11-12

### Cambiado
- AnyDesk sin nadie delante (`remoteUnattended`): ahora es opcional (desactivado por defecto), aprueba una sola
  vez por conexión entrante y nunca a una app aislada (Flatpak/Snap, que el portal identifica por su id), para que
  otra app que pida controlar el equipo justo después no aproveche el permiso.

## [0.9.37] — 2026-11-12

### Añadido
- **Entrar a esta sesión con AnyDesk** (Ajustes › Escritorio remoto › Entrar con AnyDesk o RustDesk). AnyDesk 8
  necesita en Wayland el portal RemoteDesktop, que el portal de Hyprland (xdph 1.5.0) aún no trae: sin él caía a
  X11 y no veía nada. `hf-remote anydesk portal` instala xdph con la parte de control remoto (PR #448, fijada a un
  commit revisado; `install/pkgbuilds/xdg-desktop-portal-hyprland-rd`, Arch). Como nadie puede aceptar en pantalla
  cuando entras desde otro equipo, `remoteUnattended` (activado) aprueba solo las peticiones que llegan justo
  después de que AnyDesk acepte una conexión entrante, y comparte la pantalla elegida para RDP; el resto (Meet,
  otras apps) sigue preguntando. Se prepara solo al iniciar sesión (`hf-remote anydesk boot`).

### Corregido
- `hf-remote`: un ajuste puesto a `false` en tus ajustes se ignoraba y ganaba el valor por defecto.

## [0.9.36] — 2026-11-12

### Añadido
- **Fondos de Unsplash** (Ajustes › Fondos › Unsplash), como los de Wallhaven: buscar fotos (sin texto, el tema
  «Wallpapers»; populares o recientes), «Añadir a mis fondos» o «Poner», y usarlo como origen del cambio automático
  y de «Al azar» (`wallpaperSource = "unsplash"`). El selector de fondos (Super + W) trae una foto nueva con «Traer de
  Unsplash» y nombra a su autor. Unsplash no tiene API sin clave: pide una «Access Key» gratuita
  (unsplash.com/developers), que va al llavero, nunca a settings.json. Las fotos se bajan a la medida de tu pantalla,
  con caché limitada (`unsplashCacheMB`). `hf-unsplash` / `hf-wallpaper unsplash …`.

## [0.9.35] — 2026-11-12

### Corregido
- Escritorio remoto (RDP): el servicio vuelve a comprobar que hay contraseña justo antes de arrancar `hypr-rdp`
  (se reintenta solo y el archivo pudo borrarse o vaciarse entre medias); sin ella se para y no se reintenta.

## [0.9.34] — 2026-11-12

### Añadido
- **Entrar desde Windows con «Conexión a Escritorio remoto» (mstsc)** a esta misma sesión: Ajustes › Escritorio
  remoto › «Entrar desde Windows (RDP)», con hypr-rdp (AUR). Por defecto solo escucha en la IP de Tailscale; pide tu
  usuario y una contraseña propia de RDP (sin ella no arranca), se activa al iniciar sesión y deja elegir la
  pantalla que se ve (o una pantalla nueva solo para la conexión). `hf-remote rdp status|start|stop|password`.

### Cambiado
- Ajustes › Escritorio remoto ya no dice que en Hyprland no hay servidor RDP.

## [0.9.33] — 2026-11-11

### Cambiado
- **Paneles más rápidos al abrir**: los botones de la barra (chips, música, centro de control, aplicaciones) abren
  al pulsar, no al soltar, y la animación de entrada arranca un fotograma antes. Pulsar fuera de un panel lo cierra
  también al pulsar.
- **El centro de control ya no se atasca la primera vez**: al abrirse preguntaba enseguida a `adb` por el móvil, y
  la primera vez tras arrancar eso paraba la interfaz 120-170 ms en plena animación. Ahora esas comprobaciones van
  cuando ya ha aparecido, y el panel se dibuja una vez, invisible, al cargarse. Primera apertura: de unos 100 ms con
  un parón de 160 ms a unos 50 ms sin parón (medido en una sesión anidada).

### Añadido
- **Paneles que se transforman uno en otro** (prueba): con el panel de un chip de la barra abierto (música, clima,
  sistema, impresora, pomodoro, unidades, descargas) o el centro de control, un clic en otro botón de la barra no
  cierra uno y abre el otro: la tarjeta se estira hasta el sitio y el tamaño del nuevo mientras cambia el contenido.
  Con el panel abierto la barra sigue funcionando; pulsar su fondo lo cierra. «Reducir movimiento» lo quita.

## [0.9.32] — 2026-11-11

### Corregido
- La lista de conversaciones del asistente vuelve a enseñar la fecha de cada una («Hoy · 22:15», «Ayer»…): le
  faltaba un import y daba «Time is not defined».
- `dev/lint.sh` (`dev/coherencia.py`) avisa de cualquier .qml que use un singleton sin importar su carpeta.

## [0.9.31] — 2026-11-11

### Añadido
- **Letras de canciones** en el panel de música (Super + M): la línea que suena, grande, y la siguiente; si la
  letra no está sincronizada, el texto entero. Las da lrclib.net (gratis y sin cuenta); como eso es mandar a un
  servicio de fuera el artista y el título de lo que escuchas, se activa a mano con «Ver la letra» en el propio
  panel y se quita con «Ocultar letras» (`musicLyrics`, apagado por defecto).

## [0.9.30] — 2026-11-11

### Añadido
- **Puntos de restauración es una app** (lanzador propio): la lista de snapper con «Crear ahora», «Ver cambios» y
  «Restaurar archivos». En Ajustes › Sistema queda un resumen con el botón para abrirla.
- **Perfil de energía al enchufar y al desenchufar** (Ajustes › Energía, solo con batería): ahorro, equilibrado o
  rendimiento para cada caso (`powerProfileAC`, `powerProfileBattery`); si lo cambias a mano, se respeta hasta el
  siguiente cambio.

### Cambiado
- Ajustes › Almacenamiento ya no repite la lista de unidades extraíbles del icono de la barra: dice cuántas hay y
  «Ver las unidades» abre ese menú.
- Los lanzadores de las apps del shell llevan la ruta entre comillas (carpetas con espacios).

## [0.9.29] — 2026-11-11

### Añadido
- **Super + Ctrl + Tab salta a la otra pantalla** (Super + Tab sigue siendo la vista general).
- **Elegir en qué pantalla salen los avisos** (Ajustes › Notificaciones › Avisos emergentes › Pantalla: la que tiene
  el foco, la principal o una concreta; `notifyScreen`). Solo aparece con más de una pantalla.
- **Reloj en la barra sencilla** de las otras pantallas (Ajustes › Barra, `barSecondaryClock`).
- **Cerrar un proceso desde el monitor del sistema**: la «x» de cada fila (dos clics; se le pide que se cierre,
  así puede guardar antes).

### Nota
- En la 0.9.28, el ahorro de CPU con dos pantallas no se pudo medir en una sesión real: con música sonando, la onda
  de audio de la barra es lo que más gasta.

## [0.9.28] — 2026-11-11

### Añadido
- **La barra en cada pantalla** (Ajustes › Barra › Comportamiento): una fila por monitor para elegir barra
  completa, sencilla (sus espacios y lo que gasta cada programa) o ninguna (`barScreens`). Antes solo se podía
  elegir entre todas las pantallas o solo la principal, y la completa era siempre la de la principal.
- **Paquete para el AUR** (`hyprfrijol-git`) en `packaging/aur/`, generado desde `install/packages.tsv`
  (`dev/gen-pkgbuild.py`): instala en `/opt/hyprfrijol` con las entradas de sesión. `install.sh` respeta la
  sesión que pone el paquete y `hf-update` (y Ajustes › Sistema) dicen que se actualiza con el ayudante del AUR.

### Mejorado
- Menos CPU en reposo con dos pantallas: el consumo por programa de la barra sencilla lee los procesos cada 4 s y
  el análisis de cada lectura se salta el trabajo que no hace falta.

## [0.9.27] — 2026-11-11

### Añadido
- **Deshacer al borrar una conversación del asistente** (8 s, «Deshacer» bajo la lista de conversaciones).
- **Las descargas a medias se reanudan al iniciar sesión** (Ajustes › Almacenamiento › «Reanudar al iniciar
  sesión», `downloadsResume`).
- **El buscador de Ajustes encuentra también las tarjetas propias**: Wallhaven, Calendarios (.ics), Mis temas,
  Nombres de los espacios, VPN de empresa, Diagnóstico, Modo seguro, Actualizaciones de HyprFrijol… y «Restaurar
  valores por defecto» de esas secciones restaura también sus claves.
- `hf-apps` comprueba la suma sha256 de las AppImage y paquetes Flatpak que baja de GitHub (la que publica GitHub o
  el SHA256SUMS de la release); si no coincide, no instala nada.
- `dev/lint.sh` comprueba que cada clave de ajustes tiene valor por defecto, que cada programa que usa el código está
  en `install/packages.tsv` (`dev/coherencia.py`) y que el índice de búsqueda de Ajustes está al día.

### Corregido
- El pomodoro y el temporizador cuentan por reloj: tras suspender el equipo siguen donde toca.
- Los eventos diarios o semanales que empezaron hace muchos años vuelven a salir en la agenda.
- Convertir un PDF a PNG ya no pisa las páginas de otra conversión; el OCR de un PDF va página a página en
  `~/.cache` (antes un PDF grande llenaba `/tmp`).
- Un tema propio llamado «Rosa claro» ya no pisa la variante clara de «Rosa».
- El shell arranca aunque la carpeta del proyecto tenga espacios o paréntesis (`hf-shell` y las órdenes de
  Hyprland escapan la ruta).
- Valores por defecto que faltaban (`dimInactive`, `workspaceAnim`, `dragSnap`, `floatRemember`, `lazyModules`,
  `startSplash`, `timerMin`…); fuera las claves sin uso `widgetsOnDesktop` y `dictation`.

## [0.9.26] — 2026-11-11

### Añadido
- **Comandos por voz nuevos** (antes iban a la IA):
  - «apaga / reinicia / suspende el equipo», «cierra sesión»: abren el menú de Energía con esa opción marcada, y
    no se hace nada hasta que pulsas Intro o haces clic;
  - «silencia el micro» / «activa el micrófono»;
  - «qué hora es», «qué día es hoy»: lo contesta la píldora sin preguntar a la IA;
  - «recuérdame llamar a mamá mañana», «añade una tarea comprar leche», «apunta …»: tarea en la agenda, con fecha si
    dices hoy, mañana o pasado mañana (con una hora concreta sigue yendo al asistente);
  - «pon el volumen a tope», «vete al escritorio dos», «enciende el modo oscuro», «me pones …».
- Se entienden las frases con cortesía delante: «¿puedes subir un poco el volumen?», «me podrías…», «quiero que…».

## [0.9.25] — 2026-11-11

### Añadido
- **Deshacer** unos segundos después de borrar:
  - en **Tareas**, al borrar una tarea o «Borrar las hechas» (botón abajo y Ctrl + Z);
  - en la **agenda**, al borrar una tarea («Deshacer» bajo la lista);
  - en el **historial de avisos**, al pulsar «Vaciar historial» (el mismo botón pasa a «Deshacer»).
- Historial de avisos: al copiar un aviso con un clic, pone «Copiado».
- Spotlight: si no hay nada (con la IA y la web apagadas), una fila «Nada coincide» con los prefijos.
- Alt + Tab: el pie recuerda que Q cierra la ventana elegida y Esc cancela.

### Arreglado
- Los botones que solo aparecen al pasar el cursor (papelera de tareas, quitar un aviso) ya no reciben clics ni el
  foco del teclado mientras están invisibles.
- Botones pequeños más fáciles de acertar: los de menos de 24 px aceptan el clic en un margen alrededor (quitar
  adjuntos en el asistente, flechas del pomodoro, cerrar avisos), igual que cerrar en la vista de espacios y las
  flechas del editor de widgets, que además enseñan la mano.

## [0.9.24] — 2026-11-11

### Cambiado
- **Más apps fuera de Ajustes** (Ajustes es para ajustes): tres partes de uso diario pasan a su propia ventana, con
  lanzador en el menú de apps y en Spotlight. En Ajustes queda lo que se configura y un botón para abrirlas.
  - **Conexiones remotas**: conectarse, añadir y editar las conexiones guardadas (RDP, VNC, SSH, SPICE). Los clientes y
    compartir este escritorio siguen en Ajustes › Escritorio remoto.
  - **Máquinas virtuales**: encender, apagar y abrir tus máquinas, y tus contenedores de Distrobox. Lo que hay que
    instalar, Cockpit y las otras apps siguen en Ajustes › Máquinas virtuales.
  - **Cola de impresión**: los trabajos pendientes, para cancelarlos. Las impresoras y los escáneres siguen en
    Ajustes › Impresoras y escáneres, que cuenta los trabajos y tiene «Ver la cola».
  - Se abren también con `qs -p <repo>/config/quickshell ipc call remoto|maquinas|impresion open`.
  - Hace falta `hf-apply` una vez para los lanzadores y para que sus ventanas floten centradas.

## [0.9.23] — 2026-11-11

### Cambiado
- **Menos trabajo en reposo**: el shell ya no lanza ningún programa mientras no haces nada (medido en una sesión de
  prueba: de 0,13 % a 0 % de un núcleo en procesos lanzados).
  - Con ventanas flotantes, el dock inteligente o un PiP, las posiciones se preguntan a Hyprland por su socket en vez
    de lanzar `hyprctl` cada 600 ms.
  - El modo cafeína ya no se comprueba cada 30 s: `hf-caffeine` avisa al shell cuando cambia.
  - Con cable, la red ya no se sondea cada 30 s (los cambios llegan por `nmcli monitor`).
  - `nvidia-smi` pasa de cada 2 s a cada 10 s, salvo con el monitor del sistema abierto (en portátiles dejaba la
    gráfica despierta).
  - La pastilla de recursos, el clima, la impresora y la onda de sonido dejan de leer datos con la barra escondida
    (Super + J) o la sesión bloqueada.
  - La cola de descargas sin nada activo ya no se relee cada 8 s.
- **Consumo por programa** (barra de la pantalla secundaria y monitor del sistema): la memoria es la propia de cada
  programa, sin las bibliotecas y la memoria compartida que antes contaban una vez por proceso (Chrome salía con
  gigas de más). Un programa que tira de la CPU (10 % o más) se ve siempre, aunque gaste poca memoria y haya muchos.

## [0.9.22] — 2026-11-11

Revisión completa del proyecto: unos 70 fallos corregidos. Lo que se nota:

### Arreglado
- **Tus ajustes ya no se pueden perder**: si `settings.json` queda roto (una coma de más al editarlo a mano), ni el shell ni `hf-apply set` lo pisan con un archivo casi vacío; se guarda una copia en `settings.json.roto`. Si otro programa (el asistente, `hf-apply set`) escribe a la vez que tú cambias algo, se conservan los dos cambios. Los archivos enlazados desde tus dotfiles siguen siendo enlaces.
- **«Ciudad del clima» funciona**: al escribir una ciudad en Ajustes › Escritorio se busca y el pronóstico pasa a ser el suyo (antes no hacía nada). Vacía, vuelve a la ubicación por IP. Si no hay red al arrancar, el clima reintenta al minuto.
- **Tareas**: Esc cancela la edición en vez de cerrar la ventana; los filtros van con Alt + 1, 2, 3; las hechas salen con la última arriba; y la fecha se escribe como quieras: «hoy», «mañana», «vie», «12 nov», «12/11» (una fecha imposible ya no se guarda). En Spotlight, `+tarea hoy`.
- **Asistente**: las conversaciones largas ya no fallan al enviarse ni dejan de guardarse; abrir una conversación antigua no la sube a «Hoy»; no se pueden aplicar dos planes a la vez (el segundo salía como hecho sin haberse ejecutado).
- **Contraseña de administrador**: si pulsaste el ojo una vez, las siguientes peticiones vuelven a ocultarla.
- **Descargas**: tras reiniciar, pausar o cancelar una descarga antigua ya no puede cerrar otro programa; los enlaces de dropbox.com o linux.com no se confunden con x.com.
- **Unidades**: «Expulsar todo» no toca discos internos en puertos con conexión en caliente; expulsar sin nombre no expulsa la primera unidad sin etiqueta.
- **Modo seguro**: restaurar la copia más antigua con 12 guardadas ya no la borra a mitad (dejaba la carpeta de ajustes vacía).
- **Fondo en vídeo por pantalla**: al activar «Reducir movimiento» se paran de verdad los reproductores.
- **Otras distros**: el centro de actualizaciones funciona con dnf, apt, zypper y xbps (antes solo pacman); `hf-vm` y `hf-vpn` detectan bien Debian y Fedora; el login visual se instala también con doas y copia el fondo en vídeo.
- **Terminal elegida**: «> comando» de Spotlight y las instalaciones usan la terminal de Ajustes › Predeterminadas; GNOME Console funciona (su programa es `kgx`); si la terminal elegida ya no está, se usa kitty.
- **Ajustes**: quitados tres interruptores que no hacían nada (botón PiP, PiP automático, sincronizar automáticamente) y el segundo interruptor del título de ventana; «Restaurar valores por defecto» ya no borra tus datos (conexiones remotas, servidores MCP, órdenes de voz, atajos); la velocidad de repetición del teclado marca la opción real; enlaces que abrían la sección equivocada; «Restablecer» la personalidad del asistente vuelve a la de fábrica; la búsqueda encuentra las filas de Usuarios.
- **Textos**: «1 activa», «1 archivo», «Sin conectar»; la hora respeta el formato de 12 h en el bloqueo, la impresora y el historial del asistente; sin emojis en los avisos de alarma y temporizador.
- **Temas propios** sin matugen (Debian, Ubuntu) y **Wallhaven** con el servidor caído ya no fallan sin explicación; **Firmar** detecta PyMuPDF antiguo.

### Cambiado
- **Menos trabajo en segundo plano**: guardar una alarma, un reloj o una orden de voz ya no relanza `hf-apply`; cambiar cualquier ajuste ya no vuelve a bajar los calendarios ni recalcula los relojes del mundo; el reloj de alarmas solo corre si hay alguna; la cola de descargas no se recalcula si no cambió.
- «Reducir movimiento» y el preajuste «Ninguno» se respetan en más sitios (dock, agenda, bloqueo, barra).
- Dependencias nuevas en el instalador: PyMuPDF y PyGObject (Firmar, enviar al móvil), `pacman-contrib` (Arch) y QtMultimedia pasa a instalarse por defecto (vídeo en el bloqueo y el selector de fondos).

## [0.9.21] — 2026-11-11

### Cambiado
- **Ajustes es para ajustes**: lo que eran apps dentro de Ajustes ahora va por fuera.
  - **Tareas es una app propia**: su ventana (flotante, centrada), en el menú de apps y en Spotlight («Tareas»), con `hf-tareas` y su atajo global `hf:tareas`. Agrupa vencidas, hoy, mañana, más adelante, sin fecha y hechas; fecha rápida al añadir (sin fecha, hoy, mañana u otro día), editar con doble clic o el lápiz, y filtros Pendientes · Hechas · Todas (1, 2, 3). La agenda tiene «Todas las tareas ›».
  - **Alarmas**: se gestionan en su ventana (la del pomodoro); Ajustes › Productividad › Agenda solo tiene el botón para abrirla.
  - **Apps instaladas**: la lista con «Desinstalar» pasa al Centro de aplicaciones, categoría «Instaladas». Ajustes › Aplicaciones se queda con las fuentes de software, los niveles de HyprFrijol y los botones para abrir el Centro.
  - Ajustes › Productividad tiene un apartado «Apps» para abrir Tareas, Alarmas y el Pomodoro.
- **Barras de progreso sin parones**: los datos llegan a saltos (las descargas cada 1,5 s, la instalación por pasos, el pomodoro cada segundo) y la barra llegaba al valor y se quedaba quieta hasta el siguiente. Ahora avanza sin pararse durante ese rato, un brillo recorre lo hecho mientras trabaja, en los pasos largos sigue avanzando despacio, y sin tamaño conocido un tramo va y viene. Descargas (lista y anillo de la barra), modelos del dictado, instalación de apps, pomodoro, impresora 3D y la cuenta atrás de «¿Se ve bien?».


### Añadido
- **Dictado: nombres bien escritos**. El reconocedor oye bien el español pero confunde nombres propios, grupos, creadores, marcas y términos de internet con palabras que suenan parecido («mi dev», «Fo Fitters»). Ahora se corrigen al acabar cada frase:
  - **Vocabulario con cualquier motor**: lo que suene como una palabra de tu vocabulario (Ajustes › Dictado, separadas por comas) se escribe así, también con Parakeet y Vosk, que antes lo ignoraban. Sin conexión y al momento: «midu dev» → midudev, «fu faiters» → Foo Fighters, «iper land» → Hyprland.
  - **Corregir con la IA** (Nunca · Al hablar con el asistente · Siempre): cada frase pasa por el modelo rápido de tu asistente, que sabe de grupos, streamers, programas e internet («Busca en Show to el último y tetro de Guy en The Witch» → «Busca en YouTube el último directo de Ibai en Twitch»). Con Gemini usa Flash-Lite (~1–2 s). No responde ni traduce lo que dictas, y si tarda más de 3 s se escribe lo que se oyó. Por defecto solo al hablar con el asistente, porque al dictar en otras apps el texto saldría de tu equipo.
- `hf-ai dictfix` para probar la corrección desde la terminal.


### Seguridad
- **Servidores MCP: la conversación no olvida lo que ya leyó**. «Consultar sin preguntar» deja de valer en toda la conversación (no solo en esa respuesta) si alguna respuesta anterior consultó algo o si hay imágenes o documentos adjuntos: a partir de ahí también esas consultas te piden confirmación.

### Corregido
- `hf-ai chat -` leía la entrada dos veces y llegaba vacía.

## [0.9.18] — 2026-11-11

### Seguridad
- **Servidores MCP: todo se confirma por defecto**. Que una herramienta sea «de solo lectura» lo dice el propio servidor, así que ya no basta para usarla sin preguntar: el asistente te enseña lo que va a mandar y esperas a confirmarlo, y lo que responda aparece en el chat. Para que consulte sin preguntar hay una opción nueva por servidor, «Consultar sin preguntar», y aun con ella no lo hace después de haber leído datos en la misma respuesta (resultados de consultas, capturas o imágenes) ni si no le dejas consultar el escritorio.
- **Las claves no salen de su servidor**: con dirección, el servidor tiene que ser https (http solo para uno en este equipo) y no se siguen redirecciones, así la clave nunca va a otra dirección.
- **Herramientas al día**: si cambias el comando, la dirección o la variable de la clave de un servidor, sus herramientas guardadas dejan de valer hasta que lo compruebes otra vez.
- **Descripciones como datos**: lo que cuenta cada servidor de sus herramientas se limpia (sin bloques ni marcas) y va en un apartado marcado como datos, no como instrucciones.

## [0.9.17] — 2026-11-11

### Añadido
- **Servidores MCP para el asistente** (Ajustes › Asistente de IA › Integraciones): conecta herramientas de fuera (calendario, GitHub, notas…) con un comando o una dirección. Cada servidor se aprueba con su interruptor después de ver qué herramientas trae; las de solo lectura las usa cuando le hacen falta y las que cambian algo te piden confirmación cada vez, con lo que va a enviar a la vista. Las claves se leen de una variable de entorno y nunca se guardan en los ajustes. Con «Solo en este equipo» no se usa ninguno.
- La misma pestaña explica cómo **usar HyprFrijol desde Claude** (el comando para añadir su servidor MCP, con botón de copiar) y qué herramientas expone.
- El Inicio del asistente dice cuántos servidores MCP tienes aprobados.
- `hf-ai mcp list | check | call` para manejarlos desde la terminal.

## [0.9.16] — 2026-11-11

### Cambiado
- **Estados iguales en todos los controles** (estilo Math): botones, botones de icono, mosaicos, interruptores y segmentos se iluminan igual al pasar el cursor y al pulsarlos, y lo desactivado se atenúa igual en todos.
- **Se puede usar con el teclado**: Tab recorre los botones, interruptores y segmentos de los paneles y de Ajustes con un anillo del color de acento; Intro o Espacio los pulsa, y las flechas cambian la opción de un segmento. Spotlight, la vista de ventanas y las demás vistas que ya usaban Tab siguen igual.
- **Más profundidad sin transparencia**: los paneles llevan una sombra en dos capas (una cercana y nítida y otra amplia) y un filo de luz muy fino arriba.

## [0.9.15] — 2026-11-11

### Añadido
- **Mis temas: vista previa de verdad**. Al crear un tema se ve la barra y el centro de control (con un aviso y una ventana detrás) pintados con sus colores, en oscuro y en claro, en vez de dos tarjetas pequeñas.
- **Editar colores uno a uno**: fondo, superficie, acento, botones, selección, texto, bordes… cada uno con su código. Si un texto no se leería bien se ajusta solo y la nota lo dice; lo que ves es lo que se guarda.
- **Editar un tema guardado**: «Editar» bajo cada tema propio lo abre en el creador. Si lo guardas con otro nombre, sustituye al anterior.
- `hf-theme check`: valida un tema editado a mano sin guardarlo.

## [0.9.14] — 2026-11-11

### Añadido
- **Inicio del asistente** (Ajustes › Asistente de IA): la primera pestaña dice en una línea qué proveedor y modelo responden y si están listos, con «Probar conexión»; un resumen de lo que más importa (respaldo, solo en este equipo, confirmación, datos sensibles, apps privadas, historial y recetas) que lleva a donde se cambia, y los atajos del asistente.

### Cambiado
- Lo que antes era la pestaña «Asistente» se llama **Proveedor y permisos**.

## [0.9.13] — 2026-11-11

### Añadido
- **El asistente responde en directo**: en el panel lateral la respuesta se va escribiendo mientras llega, con Claude Code, Gemini, Ollama y los servidores compatibles con OpenAI. Las consultas que hace antes de responder («Miró las ventanas») salen en cuanto las hace.
- **Detener**: mientras responde, el botón de enviar pasa a ser un cuadrado que corta la respuesta y deja lo que ya había llegado.
- **Repetir con otro modelo**: bajo la última respuesta, junto a Copiar y Regenerar, un botón abre los modelos del proveedor y repite la pregunta con el que elijas. Debajo de cada respuesta se ve qué modelo respondió.

## [0.9.12] — 2026-11-11

### Corregido
- La apertura de los paneles (centro de control, Spotlight, agenda, ventanas de los widgets de la barra…) es **una sola animación**: el fundido, la escala y el deslizamiento van a la vez, sin rebote. Antes el panel se quedaba un instante quieto como un bloque gris desenfocado y luego entraba, y el fundido acababa antes que el movimiento.
- Se abren siempre igual, con el ratón o con el teclado (antes, con el ratón nacían del punto pulsado y con el teclado desde su borde).

## [0.9.11] — 2026-11-11

### Corregido
- Al abrir el centro de control, Spotlight u otro panel ya no se ven dos animaciones seguidas (un fundido de Hyprland y luego la entrada del panel): ahora solo se anima el panel. Los avisos que estaban en pantalla ya no salen deslizándose a la vez que se abre el centro de control.

## [0.9.10] — 2026-11-11

### Seguridad
- Un tema creado por el asistente ya no puede sobrescribir uno tuyo con el mismo nombre (se guarda como «Nombre 2»), así que Deshacer solo borra el que creó el asistente.

## [0.9.9] — 2026-11-11

### Añadido
- **Recetas del asistente** (Ajustes › Asistente de IA › Recetas): instrucciones guardadas que se aplican de un golpe a la selección, lo copiado, la pantalla o una imagen copiada. Vienen Resumir, Traducir al español y al inglés, Corregir redacción, Explicar el error, Crear tarea, Crear evento y Crear tema desde imagen, y puedes guardar las tuyas. El resultado va al panel lateral, se copia o reemplaza la selección. Salen en **Spotlight** por su nombre.
- El asistente puede **crear eventos en la agenda** y **temas de colores** (con su tarjeta para confirmar y Deshacer).

### Seguridad
- En el modo **Solo en este equipo** el asistente solo habla con un Ollama de esta máquina: si la dirección configurada es de otra, no envía nada.

## [0.9.8] — 2026-11-11

### Añadido
- **Modelos del asistente** (Ajustes › Asistente de IA › Modelos): un modelo para las respuestas rápidas (lo que llega de Spotlight y de la voz) y otro para las imágenes; un **respaldo** que responde si el proveedor falla o no hay red (la respuesta lo dice), y el modo **Solo en este equipo**, que usa Ollama y apaga las voces en la nube.

### Seguridad
- El asistente ya no puede cambiar la lista de apps privadas.

## [0.9.7] — 2026-11-11

### Añadido
- **Mis temas** en Ajustes › Apariencia: crea un tema con tus colores pegando de 1 a 8 códigos (#RRGGBB) o eligiendo una imagen. De una paleta con los códigos escritos se leen tal cual; de una foto se sacan sus colores. Cada tema sale en oscuro y en claro, con el contraste corregido para que todo se lea, y se ve antes de guardarlo.
- Los temas propios se **exportan** a un .json (en Descargas) y se **importan** desde otro equipo. También desde la terminal con `hf-theme`.

## [0.9.6] — 2026-11-11

### Añadido
- **Opacidad de las ventanas sin foco** en Ajustes › Animaciones y efectos › Ventanas: automática (como antes), opacas, 92 % o 85 %, con una lista de **apps siempre opacas** (vídeo, videollamadas y OBS por defecto) para que se sigan viendo bien mientras trabajas en otra ventana.
- **Onda al pulsar**: se puede apagar el efecto de onda de botones y mosaicos.

## [0.9.5] — 2026-11-11

### Añadido
- **Ajustes › Productividad › Spotlight**: qué grupos salen al buscar sin prefijo (apps, acciones, ventanas, calculadora, IA y web), su orden (por relevancia o el que elijas) y el buscador web de «!» (DuckDuckGo, Google, Brave, Kagi, Startpage u otro con una dirección con %s). También la lista de prefijos.

## [0.9.4] — 2026-11-11

### Añadido
- **Tareas**: una lista sencilla con fecha opcional. Se ven en la agenda (Super + C) bajo los eventos del día, con casilla para marcarlas; las vencidas salen arriba en rojo. Se crean con el «+» de la agenda (Evento o Tarea), escribiendo `+texto` en Spotlight («+llamar al banco mañana») o pidiéndoselo al asistente (con Deshacer), y se gestionan en Ajustes › Productividad › Tareas.
- **Portapapeles**: tamaño del historial (100 a 2000) y borrar lo copiado tras 1, 7 o 30 días. Lo que copias con una app privada delante (gestores de contraseñas y las que añadas) no se guarda.
- **Alarmas en Ajustes** (Productividad › Agenda y alarmas), además de en la ventana del pomodoro.

### Cambiado
- **Productividad es una sola entrada en Ajustes** con pestañas: Enfoque y pomodoro, Portapapeles, Agenda y alarmas y Tareas. Los calendarios .ics pasan de Fecha a Agenda y los ajustes del portapapeles de Teclado a Portapapeles (con enlaces desde donde estaban).

### Seguridad
- El asistente no lee la pantalla si una app privada se ve en cualquier monitor (antes solo miraba la ventana activa), ni el portapapeles si lo último se copió desde una app privada o el gestor lo marcó como contraseña.

### Nota
- El portapapeles nuevo arranca al iniciar sesión; hasta entonces sigue el de antes.

## [0.9.3] — 2026-11-11

### Añadido
- **El asistente oculta datos sensibles** antes de enviarlos al proveedor: claves de API, tokens, claves privadas, contraseñas en URLs y números de tarjeta que vengan del portapapeles, la pantalla, los títulos o las consultas. El panel avisa («Se ocultó 1 dato sensible del contexto»). Lo que escribes tú no se toca. Se apaga en Ajustes › Asistente de IA › Privacidad.
- **Apps privadas**: con un gestor de contraseñas (u otra app que añadas) delante, el asistente no lee su ventana ni su título, no mira la pantalla y no toca el portapapeles.
- **Registro de acciones** con Deshacer en Ajustes › Asistente de IA › Privacidad (`hf-ai log`), y **días que se guarda el historial** (7, 30, 90 o siempre) con «Borrar todo».

### Cambiado
- **Asistente de IA es una sola entrada en Ajustes** con pestañas: Asistente, Privacidad, Dictado y Panel lateral y PiP (Dictado y Panel ya no salen sueltos en la lista; sus enlaces siguen funcionando). Privacidad y seguridad enlaza a la privacidad del asistente.

## [0.9.2] — 2026-11-11

### Cambiado
- **12 temas, cada uno con su variante oscura y clara** ajustada a mano (antes 66 paletas, muchas de un solo modo): Grafito, Oxocarbon, Ciruela, Rosa pastel, Catppuccin, Rosé Pine, Nord, Tokyo Night, Gruvbox, Everforest, Kanagawa y Lila pastel; Monocromo sigue en «Color». Al cambiar entre claro y oscuro se usa siempre la pareja del tema, no una variante calculada.
- Nuevos: **Ciruela** (oscuro y claro) y **Oxocarbon claro** (IBM Carbon). Grafito y Claro pasan a ser el mismo tema.

### Migración
- Si tenías una paleta retirada, pasa a la más parecida (p. ej. Lavanda → Lila pastel, Vino → Ciruela, Carbón → Oxocarbon). Copia antes en `settings.json.antes-de-temas`. Los temas importados de Omarchy no se tocan.

## [0.9.1] — 2026-11-11

### Añadido
- **Ajustes › Animaciones y efectos**: una sección con el movimiento, las sombras, el resaltado de la ventana activa y el desenfoque (antes repartidos entre Apariencia y Energía, que ahora enlazan aquí).
- **Modo juego** (Super + Mayús + G): quita al momento animaciones, desenfoque, sombras, redondeo, huecos y bordes; otra vez, y vuelven.
- **Atenuar ventanas inactivas** (oscurece un poco las que no tienen el foco).
- **Estilo del cambio de espacio**: según el preset, deslizar, con fundido, fundido o vertical.

### Cambiado
- Los detalles del shell (hover, cambios de color, chips, menús, la onda al pulsar) siguen ahora al preset de movimiento: Rápido los acorta y Fluido los alarga. Antes solo seguían a la velocidad.

## [0.9.0] — 2026-11-11

### Cambiado
- Un solo estilo, **Math** (Material 3). Lo que antes era el estilo SkySoul es ahora el interruptor **Transparencia** de Ajustes › Apariencia (y de la bienvenida): paneles de cristal desenfocados sobre cualquier paleta. Con «Reducir transparencia» o «Alto contraste» siguen siendo sólidos.
- Los controles se comportan igual con o sin transparencia: onda al pulsar, interruptores y campos de Material.
- El rebote al abrir lo decide el preset de movimiento (Fluido), ya no el estilo.

### Quitado
- El estilo **Chroma** (negro, puntos y rojo) y su fuente Doto.

### Migración
- `hf-migrate` (lo lanza `hf-update`) pasa tu ajuste: SkySoul → Math con transparencia; Material y Chroma → Math sólido. Copia antes en `settings.json.antes-de-math`.
- El login (greetd) entiende el tema nuevo; para que use su versión nueva, `hf-greeter-sync`.

## [0.8.50] — 2026-11-11

### Arreglado
- Con una gráfica NVIDIA con `nouveau` (aquí la GT 710), el vídeo de fondo de la pantalla de bloqueo, del selector de fondos y del login tiraba Quickshell (SIGBUS): VA-API decodificaba en la primera gráfica, la de nouveau, que no tiene firmware de vídeo. Al caerse con la pantalla bloqueada, Hyprland mostraba su pantalla de «Oops» del bloqueo caído. Ahora, si `nouveau` está cargado, Qt decodifica el vídeo por CPU (`QT_FFMPEG_DECODING_HW_DEVICE_TYPES=none`, en `env.lua` y en `greeter/hyprland-greeter.lua`).

## [0.8.49] — 2026-11-11

### Cambiado
- Los paneles que abres con el ratón desde la barra (centro de control, tiempo, red, Spotlight…) nacen del punto que pulsaste y vuelven a él al cerrarse, en vez de aparecer en su sitio. Con el teclado siguen saliendo de su borde; con «Reducir movimiento», sin animación. Va en la base de todos los paneles (`components/Overlay.qml`), así que vale para todos.

## [0.8.48] — 2026-11-11

### Rendimiento
- El shell en reposo gasta ~1 % de un núcleo en lugar de ~4,7 % (medido en una sesión real con dos pantallas). Las dos causas, encontradas con `qmlprofiler`:
  - El monitor del sistema (`SysStats`) llamaba a JS una vez por línea: ~380 líneas cada 2 s con el consumo por programa. Ahora es una llamada por bloque.
  - El reloj compartido (`Time.now`) cambiaba cada segundo, y con él se rehacía cada segundo la lista del centro de notificaciones, aunque estuviera cerrado (el «hace X min» de cada aviso). Ahora cambia al cambiar de minuto; nada muestra segundos.
- Nuevo `dev/perf.sh`: mide la CPU y la memoria del shell en reposo en una sesión anidada (ver `dev/DESARROLLO.md`, que explica también cómo perfilar la sesión real).

## [0.8.47] — 2026-11-11

### Arreglado
- Icono de Tailscale en la bandeja de la barra: la sesión arranca `tailscale systray` si Tailscale está instalado (el servicio `tailscaled` no pone icono por sí solo). Para manejarlo sin sudo hace falta ser operador: `sudo tailscale set --operator=$USER` (lo hace «Activar servicio» en Ajustes › Red).

## [0.8.46] — 2026-11-11

### Arreglado
- Micrófono de la barra: silenciado ya no deja cambiar de modo (clic derecho, Super + Shift + Alt + M o `hf:micro-modo`), porque ningún modo funcionaría; avisa «actívalo para cambiar de modo». El clic y Super + Alt + M, silenciado, solo lo vuelven a activar, aunque el modo sea dictado o asistente (por si se silenció desde otro sitio).

## [0.8.45] — 2026-11-11

### Arreglado
- Con el login de HyprFrijol (greetd), Chrome ya no pide la contraseña del llavero al abrirse: `./install.sh --greeter` añade `pam_gnome_keyring` a `/etc/pam.d/greetd`, así la contraseña con la que entras desbloquea el llavero. Nuevo paquete en el nivel `greeter` (`gnome-keyring-pam` en Fedora/openSUSE, `libpam-gnome-keyring` en Debian/Ubuntu).

## [0.8.44] — 2026-11-11

### Cambiado
- Iconos del micrófono por modo: dictado (micrófono con líneas de texto, relleno mientras escucha), asistente (con chispas), silenciar (el micrófono solo) y silenciado (tachado con el trazo cortado, en rojo).
- Orden de las utilidades de la barra (horizontal y vertical): lo que acompaña (gato bongo · pomodoro · cafeína), lo que escribe y habla (portapapeles · micrófono · asistente) y ajustes.
- Iconos de estado: la red por cable ya no es una pantalla (tres equipos unidos); el wifi tiene punto y atenúa los arcos según la señal; sin conexión se tacha. Volumen silenciado con aspa y nivel bajo con una onda (barra, OSD, centro de control y música, desde `Audio.icon`); batería con rayo al cargar; campana más redonda y tachada en no molestar.

## [0.8.43] — 2026-11-11

### Cambiado
- El gato bongo vuelve a la derecha de la barra principal, justo antes del pomodoro: ya no salta de pantalla con el foco.

## [0.8.42] — 2026-11-11

### Cambiado
- El botón del micrófono de la barra tiene tres modos (`micMode`): dictado, hablar con el asistente y silenciar. Clic: lo del modo; clic derecho: el siguiente. Silenciado se ve tachado en rojo en cualquier modo. También en Ajustes › Dictado.
- Super + Alt + M hace lo del modo del micrófono (antes solo silenciaba) y Super + Shift + Alt + M cambia de modo (atajos globales `hf:micro` y `hf:micro-modo`; IPC `dictado micro` / `microModo`). La tecla de silenciar el micrófono sigue igual.
- El gato bongo se queda en la pantalla de la última ventana con el foco: pasar a una pantalla vacía ya no lo mueve.

## [0.8.41] — 2026-11-11

- Gato bongo: va justo después del título de la ventana activa, en la barra de la pantalla con el foco (donde
  escribes); con dos pantallas se pasa a la otra al cambiar el foco. Antes iba entre las utilidades de la derecha.

## [0.8.40] — 2026-11-11

- Espacios por pantalla arreglados con una principal guardada que ya no existe (HDMI-A-1 → HDMI-A-2 al añadir una
  gráfica): esa ya no se queda con el 1–10, hace de principal la más grande conectada. La barra marcaba mal el
  espacio activo y al hacer clic saltaba a un espacio de la otra pantalla.
- El orden y las reglas de los espacios los calcula la configuración de Hyprland (`frijol/workspaces.lua`) con las
  pantallas conectadas de verdad, igual que la barra (`WsLabel`). Al cargar y al conectar o quitar una pantalla,
  los espacios que tenían un número de otra pantalla se renumeran sin mover sus ventanas.
- La barra se entera cuando un espacio cambia de número (Quickshell no atendía `changeworkspaceid`).
- Espacios de la barra: el del espacio activo es una sola píldora que se desliza de un espacio a otro (antes se
  apagaba en uno y se encendía en el otro).

## [0.8.39] — 2026-11-11

- Ajustes › Fondos de pantalla: con varias pantallas, «Pantalla: Todas · HDMI-A-2 (principal) · VGA-1». Con una
  elegida, el fondo (también en movimiento) y «Al azar» van solo a ella, se marca el suyo y «Usar el general» se lo
  quita. Antes solo se podía desde el selector de fondos.

## [0.8.38] — 2026-11-11

- Animaciones más fluidas:
  - Hyprland: el fundido de las capas del shell (paneles, avisos, menús), el de los menús emergentes de las apps,
    el zoom del cursor, la llegada de una pantalla y el encendido de pantalla heredaban el valor por defecto de
    Hyprland (0,8 s con la curva genérica). Ahora siguen el preajuste de movimiento (p. ej. 0,24 s en Fluido) con
    su curva. «global» se fija en los cuatro preajustes para que nada vuelva a quedarse lento.
  - Shell: unas 100 transiciones (hover, pulsación, cambios de color y de tamaño) iban en línea recta; ahora usan
    la curva del preajuste. Las de duración fija siguen la velocidad elegida y se anulan con «Reducir movimiento»
    (`Theme.ms()`).
- Barra secundaria: el consumo se agrupa por programa, no por proceso (dos kitty abiertos por separado salen como
  uno, «×2», sumando los dos). Con varias ventanas, el clic va de una en una.

## [0.8.37] — 2026-11-11

- El consumo de la barra secundaria ya no es por espacio: muestra todos los programas abiertos, en cualquier espacio
  y pantalla, con lo que gasta cada uno (orden fijo; con más de 8, los que más gastan y «+N»). Con una sola pantalla
  no aparece: ahí ya está el chip de sistema.

## [0.8.36] — 2026-11-10

- La barra de las pantallas secundarias vuelve a estar siempre visible.
- Barra de las pantallas secundarias, a la derecha: los programas de su espacio visible con lo que gastan. Icono,
  CPU (% de todo el equipo) y memoria, sumando todos sus procesos (pestañas de Chrome, apps Electron, lo que corre
  en una terminal). En rojo si pasan del 25 % de CPU o de 2 GB. Clic: ir a la ventana · clic central: cerrarla.

## [0.8.35] — 2026-11-10

- Pantallas secundarias: su barra se esconde sola (vuelve al llevar el cursor al borde) y muestra el título de su
  ventana.
- El título de la barra es el de la ventana activa de esa pantalla (la última enfocada en su espacio visible), no
  el de la que tiene el foco en otra.
- Dock: nuevo ajuste de posición (Ajustes › Escritorio y gestos › Dock › Posición: Automática · Izquierda · Abajo,
  `dockPos`). Abajo va en horizontal. Automática: a la izquierda, salvo en una pantalla con otra pegada a su
  izquierda, donde el cursor se pasaría a la otra sin tocar el borde: ahí va abajo.

## [0.8.34] — 2026-11-10

- Pantallas secundarias: su barra solo muestra sus espacios (sin aplicaciones, título, onda de audio, chips,
  bandeja ni grupo de estado). Todo eso queda en la principal.
- Fondos en movimiento por pantalla: el selector de fondos, con una pantalla elegida, pone un vídeo propio en ella
  (su propio mpvpaper). El vídeo general solo se reproduce en las pantallas sin fondo propio (antes se decodificaba
  también debajo de las que lo tenían) y se reparte de nuevo al conectar o quitar pantallas. La pausa (batería,
  pantalla completa, juego…) para todos los reproductores.
- Pantalla principal: si la guardada ya no está conectada (el conector cambia de nombre, p. ej. HDMI-A-1 → HDMI-A-2
  al añadir una gráfica), se usa la más grande en vez de la primera de la lista.
- `hf-wallpaper` ya no se corta a medias si un reproductor recién cerrado sigue en la lista de procesos.

## [0.8.33] — 2026-11-10

- Pantallas en dos tarjetas gráficas: el cursor ya no sale como un cuadrado negro en la segunda (cursor por software
  cuando hay salidas conectadas en más de una tarjeta; se revisa al conectar o quitar pantallas).
- Al iniciar ya no aparece «[hyprpm] Failed to load plugins: Outdated headers» si no tienes plugins de Hyprland instalados.

## [0.8.32] — 2026-11-10

- Nueva lista de trabajo en `docs/PENDIENTES.md`.

## [0.8.31] — 2026-11-10

- README: el resumen ya no anuncia el panel con WhatsApp, YouTube y Pinterest (retirado en 0.8.28).

## [0.8.30] — 2026-11-10

- **Modo de ventanas por espacio, guardado**: Super + Ctrl + Espacio (o clic en el icono nuevo junto a los espacios
  de la barra) cambia el modo (mosaico, desplazamiento, flotante) solo del espacio activo. El icono muestra el modo
  del espacio, de color si tiene el suyo. Estas excepciones ya no se pierden al reiniciar el shell.
- **Mover una ventana a otra pantalla**: Super + Ctrl + Shift + flechas.
- **Consola desplegable**: Super + º abre una terminal que baja desde arriba sobre el escritorio atenuado; la misma
  tecla la esconde y vuelve con lo que tenías.
- **Avisos repetidos juntos**: el mismo aviso varias veces (misma app, título y texto) se queda en uno con «×N».
- **Portal cautivo**: si la red pide iniciar sesión (hoteles, aeropuertos), avisa con un botón para abrir la página
  de acceso; el icono de red de la barra se pone en rojo y el botón de Wi-Fi de los ajustes rápidos la abre.

## [0.8.29] — 2026-11-10

- **Espacios por pantalla**: con varias pantallas, cada una tiene sus propios espacios del 1 al 10. Super + número,
  Super + Shift/Alt + número, Super + Ctrl + flechas y Super + rueda se quedan en la pantalla donde estás, y la barra
  de cada pantalla muestra solo los suyos. Por dentro, la principal usa del 1 al 10 y la siguiente del 11 al 20 (la
  vista general las marca con el nombre de la pantalla). Se apaga en Ajustes › Escritorio y gestos › Espacios de
  trabajo (`wsPerMonitor`). Con una sola pantalla no cambia nada.

## [0.8.28] — 2026-11-10

- **El menú de los iconos de la bandeja se cierra** al hacer clic fuera o al volver a pulsar el icono. Antes se
  quedaba abierto y no había forma de quitarlo. Lo mismo con el desplegable de iconos ocultos.
- **Se retiran las web apps**: la sección de Ajustes, el panel lateral web, sus entradas en Spotlight, el PiP de
  YouTube, sus atajos y `hf-webapp`. El panel lateral queda solo para el asistente de IA. Al actualizar se borran sus
  lanzadores, el enlace `~/.local/bin/hf-webapp` y sus claves de `settings.json` (copia en
  `settings.json.antes-sin-webapps`). Las sesiones guardadas en `~/.local/share/hyprfrijol/webapps` no se tocan: se
  pueden borrar a mano.

## [0.8.27] — 2026-11-10

- **Botones de ventana dentro de la ventana**: la barra de título del shell pasa a ser una pastilla pequeña arriba a
  la derecha de la ventana activa (asa para moverla, minimizar, maximizar y cerrar). Al arrastrar el asa la ventana
  sigue al cursor sin retraso: se quita la animación de movimiento mientras dura. Doble clic en el asa: maximizar.
- Enfocar una ventana (desde el dock, Alt + Tab o al restaurarla) ya no lleva el cursor a su centro
  (`cursor:no_warps`).
- Las ventanas flotantes pueden maximizarse y restaurarse con sus propios botones también en mosaico; las de mosaico
  siguen sin poder hacerlo por su cuenta.
- Límite conocido: Hyprland ignora el botón de minimizar de las apps que dibujan su propia barra (Chrome, apps de
  GNOME…). Para minimizarlas: su icono del dock, o Alt + Espacio › Minimizar.

## [0.8.26] — 2026-11-10

- **Barras de título sin plugins**: en el modo flotante, la ventana activa que no trae su propia barra (terminales,
  apps Qt…) lleva una barra dibujada por el shell. Tiene icono, título, menú, minimizar, maximizar o restaurar y
  cerrar. Arrastrarla mueve la ventana, el doble clic maximiza y el clic derecho abre el menú. Si la ventana está
  maximizada, la barra aparece al llevar el cursor al borde de arriba. Se apaga en Ajustes › Escritorio y gestos.
  Si algo falla, como mucho la barra no aparece: el shell va aparte y no puede cerrar la sesión.
- En el modo flotante funciona el botón de maximizar de las apps que traen su propia barra (Chrome, Firefox, GNOME…).
  En mosaico siguen sin poder maximizarse por su cuenta.
- Para redimensionar sin Super basta con arrastrar el borde de la ventana.
- Hyprbars ya no se ofrece en Ajustes › Plugins y el instalador ya no descarga la fuente Nerd Font: ninguno hace falta.

## [0.8.25] — 2026-11-10

- **El instalador trae la fuente de iconos en todas las distros**: en Arch la instala pacman
  (`ttf-jetbrains-mono-nerd`). En Fedora, openSUSE, Debian/Ubuntu y Void, que no la empaquetan, descarga Symbols
  Nerd Font en `~/.local/share/fonts`. En NixOS se añade `nerd-fonts.symbols-only` a la lista de fuentes que
  propone. Si ya tienes una Nerd Font, no descarga nada.

## [0.8.24] — 2026-11-10

- Los botones de las barras de título usan iconos de Nerd Font (cerrar, maximizar, minimizar, chincheta y menú)
  en vez de símbolos de texto. Sin una Nerd Font instalada siguen los símbolos de texto. El instalador añade
  JetBrains Mono Nerd Font en Arch.

## [0.8.23] — 2026-11-10

- Sin emojis en Ajustes ni en la barra de título: el botón de mostrar en todos los espacios es ahora ⊙.

## [0.8.22] — 2026-11-10

- **El modo flotante se comporta como un escritorio clásico** (Openbox, GNOME):
  - **Barras de título** en las ventanas que no traen la suya, con el estilo de la ventana PiP: menú ⋮,
    mostrar en todos los espacios ⊙, minimizar, maximizar y cerrar. Usa el plugin Hyprbars; al elegir Flotante en
    Ajustes › Escritorio y gestos se ofrece instalarlo (se compila una vez).
  - Chrome, Firefox, las apps de GNOME, VS Code, Discord, Spotify… ya dibujan su barra y no se les pone otra.
    La lista se puede cambiar en **Apps con su propia barra**.
  - **Menú de ventana** con **Alt + Espacio** o el botón ⋮: minimizar, maximizar o restaurar, mostrar en todos los
    espacios, organizar, mover a otro espacio y cerrar.
  - **Se enfoca con clic**, no al pasar el cursor.

## [0.8.21] — 2026-11-10

- **El portapapeles muestra las imágenes copiadas desde el gestor de archivos**: Nautilus, Thunar o Dolphin solo
  copian la ruta del archivo y se veía `file:///…/foto.png`. Ahora sale la miniatura y el nombre, y al copiarla desde
  el historial se pega la imagen, no la ruta. Si la fijas, se guarda una copia, así que sigue aunque borres o muevas
  el original. Si copias varias a la vez, siguen saliendo como texto.
- Las miniaturas cargan aunque el nombre del archivo lleve `#`, `?`, `%`, espacios o tildes.

## [0.8.20] — 2026-11-10

- **Dos voces: Helpert y Sophia.** El asistente se llama ahora **Helpert** (antes Samantha), con una personalidad
  nueva, sobria y directa, como un buen mayordomo. Habla con la voz local. **Sophia** pone la voz de Google a los
  avisos puntuales. Se cubren entre sí: sin clave de Google, o si Google falla, los avisos los dice Helpert.
  Tus ajustes se actualizan solos (copia en `settings.json.antes-de-helpert`). Si habías escrito tu propia
  personalidad, se respeta.
- **Sophia te saluda al entrar** con la hora y el tiempo, una sola vez por sesión (Ajustes › Asistente de IA ›
  «Sophia: saludo al entrar»).
- **Sophia lee los avisos importantes**: los recordatorios del asistente y las notificaciones urgentes. Calla en
  «no molestar» y con las apps que hayas silenciado, y no repite el mismo aviso en menos de un minuto («Sophia:
  avisos importantes»). Las dos opciones vienen apagadas.
- `hf-ai announce "texto"` (Sophia) sustituye a `hf-ai speak --google`.

## [0.8.19] — 2026-11-10

- **Samantha habla con una voz local**: Piper con la voz «sharvard» (español de España). Empieza a sonar en ~1 s
  (antes ~4,6 s con Gemini), no necesita internet ni gasta la cuota gratuita de Google, así que ya no se calla al
  llegar al límite. Ocupa ~250 MB y ~150 MB de RAM solo mientras habla. Se instala desde Ajustes › Asistente de IA
  («Instalar la voz local») o con `hf-ai voice-install`. Sin ella, la voz sigue siendo la de Gemini.
- `hf-ai speak --google "texto"` usa la voz de Gemini a propósito, para avisos puntuales.

## [0.8.18] — 2026-11-10

- **Samantha empieza a hablar antes**: la respuesta se lee en dos trozos. Suena la primera frase en unos 4 s y el
  resto se genera mientras tanto, en vez de esperar a tener todo el audio (con respuestas largas eran 15–30 s de
  silencio). Si Gemini falla a mitad, lo ya generado se oye igual. Cortar la voz o una respuesta nueva siguen
  callando la anterior al momento.

## [0.8.17] — 2026-11-09

- **Hablar con Samantha ya no abre el panel lateral**: con «Hablar con voz» activo, Super + Alt + H (o `hf-ai talk`)
  hace la conversación con el panel cerrado y se oye la respuesta. Queda guardada en el historial de chats como
  siempre. El panel solo se abre si la respuesta propone cambios que hay que aprobar; si algo falla, llega un aviso.
  Sin voz, se sigue abriendo el panel para poder leer la respuesta.

## [0.8.16] — 2026-11-09

- **La voz de Samantha suena limpia**: ya no lee en voz alta «dilo con voz cálida…» antes de cada respuesta, y al
  final ya no suena un ruido como de televisor apagándose (Gemini manda ahora un WAV entero y se envolvía en otro,
  así que sus bloques finales se oían como estática).

## [0.8.15] — 2026-11-09

- **Hablar con Samantha por voz: Super + Alt + H** (mantener: hablar · soltar: se lo pregunta; un toque corto deja el
  micrófono abierto hasta volver a pulsar). Lo dicho no se escribe en la ventana: va al asistente, que contesta con
  voz si «Hablar con voz» está activo. Desde la terminal: `hf-ai talk`. El dictado sigue en Super + Alt + D
  (`hf-dictate toggle` desde la terminal) y todos los atajos se ven con Super + / (nuevo grupo «Voz y asistente»).
- **La voz de Samantha se distingue en la barra**: mientras habla, la onda de audio es siempre una onda rellena en el
  color terciario (con música u otros sonidos sigue el estilo de siempre).
- Las preguntas al asistente desde la voz o desde otras apps (`sidepanel ask`) ya no se pierden cuando el chat aún no
  estaba cargado.
- Gemini: el modelo por defecto pasa a «Gemini Flash» (alias que sigue al más nuevo; gemini-2.5-flash ya no se da a
  cuentas nuevas) y, si está saturado, se reintenta una vez con Flash-Lite.

## [0.8.14] — 2026-11-09

- Voz del asistente más segura: el audio temporal y el registro del reproductor van a una carpeta privada (nunca a
  /tmp), y «parar la voz» solo detiene el reproductor de hf-ai.

## [0.8.13] — 2026-11-09

- **El asistente se llama Samantha** y tiene personalidad propia (cálida, curiosa, cercana). Se cambia en Ajustes ›
  Asistente de IA › Personalidad.
- **Samantha puede hablar**: «Hablar con voz» (Ajustes › Asistente de IA › Personalidad) lee cada respuesta en voz
  alta con Gemini TTS y la clave gratuita de Google AI Studio, aunque el asistente use Claude. No lee el código y
  corta la respuesta anterior si llega otra. A mano: `hf-ai speak "texto"` / `hf-ai speak --stop`.
- Se aceptan las claves nuevas de Google AI Studio (las que empiezan por `AQ.`), y si el proyecto de Google tiene la
  facturación sin saldo se dice claramente (antes parecía el límite del plan gratuito).
- **Clic derecho en un icono del desplegable «›» de la bandeja**: vuelve a abrir su menú (antes se cerraba el
  desplegable y no pasaba nada).

## [0.8.12] — 2026-11-09

- **Las opciones de los iconos de la bandeja que abren una terminal ya funcionan** (p. ej. «Ejecutar Cachy-Update»):
  GLib no reconocía kitty y no abría nada. Nuevo `scripts/xdg-terminal-exec`, que abre la terminal elegida en
  Ajustes › Predeterminadas. Arregla también cualquier app con `Terminal=true` lanzada desde otra app.

## [0.8.11] — 2026-11-09

- **Dictado en tiempo real**: con Super + Alt + D las palabras se van escribiendo en la ventana con foco mientras
  hablas, y lo provisional se corrige solo (con retrocesos) al terminar cada frase. Hace falta `wtype`; con ydotool o
  «Pegar»/«Portapapeles» sigue yendo frase a frase.
  Mientras hablas solo se añaden las palabras en que coinciden dos provisionales seguidos (en dictados largos ya no se
  borra ni se reescribe lo dicho); si una palabra ya escrita cambia, se corrige una vez al cerrar la frase.
- **Super + Alt + D ya no mueve ventanas ni cambia de espacio**: mientras las teclas del atajo están pulsadas no se
  escribe nada (antes las letras se convertían en atajos de Hyprland, como Super + Alt + S).
- **El dictado ya no agranda la pantalla**: nunca escribe con Ctrl, Mayús, Alt o Super pulsados en el teclado (con
  cualquier atajo, no solo el del dictado; lo mira en el teclado físico y escribe a trozos). Antes, pulsar un atajo
  mientras escribía convertía las letras en atajos y el zoom subía hasta 3× (se quita con Super + -).
- **Botón de dictado en la barra** (módulo «Dictado» en Ajustes › Barra; activo por defecto): clic para empezar o
  terminar, resaltado mientras graba.
- El panel del asistente ya no tiene micrófono propio: el dictado es global y escribe también en su caja de texto.

## [0.8.10] — 2026-11-09

- **Cambiar entre fondos en movimiento ya no dispara la CPU**: la copia a la medida de la pantalla y la del login se
  convierten con 2 hilos y la menor prioridad (antes usaban todos los núcleos a la vez). Al cambiar varias veces
  seguidas se corta la conversión del vídeo que ya no está, y las del login en cola ya no convierten cada una su
  fondo viejo.
- **Código con colores en el asistente**: los bloques de código de las respuestas se ven resaltados por lenguaje
  (SQL, terminal bash/zsh/fish, JSON, Python, diff, yaml/toml/ini, HTML/XML, Lua y estilo C: JS/TS/QML/C/Go/Rust…),
  con paleta clara u oscura según el tema. Sin dependencias nuevas (`modules/sidepanel/highlight.js`).
- **Iconos Catppuccin** (catppuccin/vscode-icons, MIT) para todo lo de archivos y código: lenguaje en la cabecera de los
  bloques de código del asistente, documentos adjuntos, resultados de archivos de Spotlight y archivos y carpetas del
  escritorio (con carpetas especiales: src, .config, Descargas, Documentos…). Mocha con tema oscuro, Latte con tema claro.
  Solo se incluyen los 180 iconos usados (`components/CatIcon.qml`; se regeneran con `dev/gen-catppuccin.py`).

## [0.8.9] — 2026-11-09

- **Arranque más ligero**: Quickshell arranca sin páginas enormes transparentes (THP «always» en CachyOS y otras):
  ~165 MB menos de RAM (de ~470 a ~305 MB). `hf-wallpaper restore` ya no vuelve a sacar el fotograma del vídeo ni a
  calcular la paleta si el fondo no cambió (~1 s de CPU y un PNG 4K menos en cada inicio de sesión).
- **Vigilante del shell sin procesos en reposo**: antes lanzaba `sleep`, `flock`, `timeout` y `hyprctl` cada 3 s
  (~115 000 procesos al día); ahora espera con builtins y solo pregunta a Hyprland si el shell no está.
- La búsqueda de actualizaciones en segundo plano corre con la menor prioridad (`nice 19`).
- Ajustes › Notificaciones: las capturas temporales (`/run/user/…`) ya no se guardan como icono de la app (salía un
  icono roto tras reiniciar).
- **Fondo en vídeo, «Tapado por ventanas»** (Ajustes › Fondos › Pausar): ahora mide cuánto tapan de verdad las
  ventanas (≥ 85 % de cada pantalla), también las flotantes. Antes bastaba una ventana en mosaico y, con el escritorio
  flotante, nunca se pausaba.
- **mpvpaper colgado al cerrar sesión**: si la sesión se cerraba con el vídeo pausado, el reproductor (detenido con
  SIGSTOP) no se enteraba y se quedaba para siempre. Ahora se reanuda para que termine solo, y cada cierre del
  reproductor va seguido de SIGCONT. El vigilante del vídeo ya no lo relanza cuando la sesión se ha ido.
- `hf-doctor`: avisa por los volcados de memoria de este arranque; los de días atrás solo se mencionan.
- Para desarrollar: `dev/lint.sh` (revisión estática) y `dev/check.sh` (abre todas las vistas en una sesión anidada y
  falla si hay errores de QML). Ver `dev/DESARROLLO.md`.
- Botones e interruptores de Ajustes usan el `enabled` de Qt en vez de redeclararlo; paletas internas y el arrastre de
  la captura con nombres que no tapan propiedades de Qt.
- Documentación al día con la 0.8.8 (el panel lateral es solo del asistente; las web apps van en ventana o navegador).

## [0.8.8] — 2026-11-09

- **Esquinas de la barra más suaves**: un anillo tenue de 1 px por fuera del contorno ensancha el suavizado (como
  el de las esquinas de Hyprland); a 1x ya no se ven escalones ni un tramo recto a 45°.
- **Paneles a la misma distancia que las ventanas**: el centro de control, las notificaciones, el panel lateral y
  los demás paneles suman al hueco (`gaps_out`) el filo de las ventanas (`border_size`), así su borde visible cae
  donde empieza el contenido de las ventanas, junto a la barra y al borde de la pantalla.
- **Panel lateral solo para el asistente**: las web apps salen del panel (se veían mal y gastaban recursos que el
  navegador ya pone): las que estaban en él se abren en el navegador (en Spotlight y Ajustes › Web apps sigue la
  opción «Ventana propia»). El panel mide **un cuarto de la pantalla** (una columna de un mosaico de 4; también
  «Un tercio» o 400 px en Ajustes › Panel lateral). `hf-migrate` pasa las web apps de modo «panel» a «navegador»
  y cierra sus procesos.
- **Barra: esquinas redondas y suaves**: el contorno de las cápsulas se dibuja con curvas Bézier y suavizado (antes
  tramos rectos que se veían octogonales), +4 px sobre las esquinas de las ventanas por defecto (Ajustes › Barra ›
  Esquinas: +0 / +2 / +4). Sin el contorno gris; en vidrio (Aurora) sin filo, el borde lo da el cristal.
- **Misma distancia que las ventanas**: la barra flotante queda del borde de la pantalla al mismo hueco que las
  ventanas (gaps_out; antes se forzaba a 2–4 px), y con ella el centro de control y los paneles.
- **Ventanas flotantes como en un escritorio clásico** (Ajustes › Escritorio › Ventanas flotantes):
  - **Encajar al soltar**: arrastra una ventana flotante contra un lado y ocupa esa mitad; contra una esquina, ese
    cuarto; arriba (o sobre la barra), toda el área. Soltada lejos de los bordes, una ventana encajada recupera su
    tamaño, centrada bajo el cursor (`config/hypr/frijol/floatsnap.lua` + `snap drop`).
  - **Recordar dónde estaba cada app**: al volver a abrirla flotando, en el mismo sitio y con el mismo tamaño
    (`~/.local/state/hyprfrijol/float-geometry.json`).
  - **Barras de título con botones**: acceso directo a Hyprbars (Ajustes › Plugins), que pone minimizar ·
    maximizar · cerrar en las ventanas flotantes.
  - El antiguo «Acoplar al arrastrar a los bordes» (imán de Hyprland) se llama ahora «Imán al arrastrar».
- **WhatsApp como en la 0.8.6** (si se abre en ventana propia): una columna, la lista o el chat, con «←»; sin la
  línea vertical en medio.

## [0.8.7] — 2026-11-09

- **Personalidad del asistente** (Ajustes › IA › Personalidad): ponle **nombre** (sale en la pestaña del panel y
  en la bienvenida, y sabe que se llama así) y escribe **cómo quieres que sea**: tono, trato, idioma, largo de las
  respuestas… Se suma a sus instrucciones de siempre; no le quita permisos ni la confirmación de cambios, y él no
  puede cambiarla.
- **Pomodoro, temporizador y alarmas** en la ventana del chip, ordenada en tres pestañas:
  - **Pomodoro**: bloque (Foco / Descanso / Largo) y rondas arriba, el anillo, «¿En qué te vas a concentrar?»
    (opcional), y debajo las duraciones y opciones.
  - **Temporizador**: cuenta atrás suelta con minutos rápidos (1 min – 1 h, se recuerdan) o ±1 min, «¿Qué te
    recuerdo?» opcional y alarma con aviso urgente («Repetir») al acabar. Los temporizadores del asistente se ven
    (y se cancelan) ahí. IPC: `pomodoro timer <min> <actividad>`.
  - **Alarmas** (nuevo): a una hora del día, una sola vez o los días que marques (L M X J V S D), con etiqueta.
    Suenan con aviso urgente que trae «Posponer 5 min» y «Detener»; las de una vez se apagan solas. IPC:
    `alarms add <HH:MM> <etiqueta>` · `list` · `remove <id>`.
- **Parlante o auricular, a mano** (Ajustes › Sonido y ajustes rápidos): si tu salida tiene los dos en la misma
  tarjeta (línea trasera + jack frontal), debajo sale un interruptor «Parlante (línea) | Auriculares». Elegir el
  parlante con el auricular enchufado desactiva el silencio automático del chip para que suene igual
  (`scripts/hf-audio`; necesita `amixer` para eso).
- **Web apps**:
  - **Zoom en la cabecera del panel** (− 90 % +; clic en el número: 100 %; rueda encima), el mismo de Ctrl + / Ctrl −.
  - **YouTube (y las demás) ya no se quedan en negro** al volver a su pestaña hasta mover el ratón: se fuerza a
    Chromium a pintar al traerlas.
  - **Avisos con la web app escondida**: la página ahora sabe cuándo está guardada (antes se creía siempre a la
    vista y WhatsApp no avisaba de nada).
  - **Panel lateral más estrecho**: por defecto mide lo mismo que el centro de control (404 px); en Ajustes › Panel
    lateral › Ancho también hay 480 px y un tercio de la pantalla. Las web apps lo siguen salvo que tengan su
    propio ancho («Un tercio», 600 u 800 px en Ajustes › Web apps).
  - **WhatsApp en el panel estrecho**: la lista de chats arriba y el chat abierto abajo, mitad y mitad (con «✕»
    para cerrarlo); sin chat abierto, la lista ocupa todo. Sin encoger el zoom para caber ni la línea vertical que
    quedaba en medio.
  - **Cerrar si no la usas** (Ajustes › Web apps): columna Nunca / 15 / 30 / 60 min en cada fila del panel lateral;
    no aparece en las de mensajería.
- **Fondos en movimiento**:
  - **Sin pantallazo negro al cambiar de vídeo**: el nuevo se pone encima del viejo cuando ya pinta (antes entraba
    con un fundido de capa de Hyprland y a medio camino se veía negro o los dos mezclados). Entre imágenes, la nueva
    aparece encima de la anterior sin dejar ver lo de detrás.
  - **Vídeos a la medida de tu pantalla**: un fondo 4K se convierte una vez, en segundo plano, a la altura de la
    pantalla y a los fps elegidos (caché en `~/.cache/hyprfrijol/wallpapers-scaled`); mpvpaper decodifica hasta 4
    veces menos píxeles. `wallpaperScale: false` lo desactiva.
  - **Pausar cuando está tapado por ventanas** (Ajustes › Fondos): nueva opción, apagada por defecto.
- **Menos CPU**: la onda de audio de la barra pinta sus barras en la GPU y a 30 fps (con música, el shell pasó de
  ~8 % a ~4 %, cava de 1,3 % a 0,7 %).
- **Sin procesos huérfanos al reiniciar el shell**: `nmcli monitor`, `hf-devices watch`, cava y los bucles de la
  barra mueren con él (antes se quedaba una copia por cada reinicio).
- **Avisos de kitty** (y de apps cuyo icono es una ruta): ya no se toman por avisos con imagen.
- **Barra**:
  - La zona de la campana ya no tapa la bandeja: al pulsar un icono de la bandeja (p. ej. actualizaciones) se abre
    su menú y no el centro de notificaciones.
  - **Cápsulas (archipiélago / isla) con las esquinas de las ventanas** y el mismo filo que una ventana sin foco;
    Ajustes › Barra › Esquinas les da +0, +2 (por defecto) o +4 px sobre las de las ventanas.
  - **Bongo Cat junto al pomodoro** y un separador entre los botones propios (asistente, ajustes) y los iconos de
    las apps (bandeja).
- **Ajustes**: «Plugins de Omarchy» pasa a ser una pestaña dentro de Plugins (Hyprland · Omarchy).

## [0.8.6] — 2026-11-08

- **El login recuerda tu usuario y tu sesión**: el usuario del greeter tiene la carpeta personal en `/` y no podía
  guardar nada. Ahora usa `/var/lib/hyprfrijol-greeter` (la crea `hf-greeter-sync` o `install.sh --greeter`).
- **Menos gasto en reposo**: la onda de audio de la barra ya no deja cava funcionando a 60 fps cuando no ha sonado
  nada desde el arranque; Bloq Mayús se vigila sin lanzar procesos (antes ~13 por segundo); la red se entera de los
  cambios por eventos (`nmcli monitor`) en vez de preguntar cada 6 s; el brillo no se sondea en equipos sin
  retroiluminación; la lista de ventanas usa un solo `hyprctl` (antes 7 procesos), los títulos llegan del propio
  evento y una ventana que cambia de título sin parar ya no deja la lista sin actualizar; las estadísticas de la
  barra leen `/proc` y `/sys` sin `cat`/`grep` (la mitad de procesos cada 2 s).
- **Cambiar de fondo dos veces seguidas** ya no deja reproductores de vídeo huérfanos: los cambios van uno detrás de
  otro.
- **Avisos**: los botones de acción ya no dejan el aviso a medio cerrar.
- **hf-doctor**: sin el falso aviso de «nvidia sin modeset» cuando ese parámetro solo lo puede leer root.
- **Web apps: Atrás / Adelante** en la cabecera del panel (y Alt + →), salvo en las de mensajería; se puede cambiar
  en Ajustes › Web apps › Más opciones.
- **Web apps: «Cerrar si no la usas»** (Nunca, 15 min, 30 min o 1 h; por defecto Nunca): libera memoria cerrando las
  del panel que llevan ese tiempo sin abrirse. Nunca cierra la que está a la vista, en PiP o sonando.
- **Bloqueo, ajustes rápidos y polkit**: si tu usuario no tiene nombre completo (o no está en `/etc/passwd`, p. ej.
  LDAP), ya no aparece «nofp» en vez de tu nombre.
- **Ajustes › Plugins de Omarchy** muestra la ruta con `~`.
- **Capturas nuevas** en el README (0.8.6, 1920×1080, configuración por defecto).
- **PiP de YouTube**: al salir, el vídeo recupera su tamaño (antes se quedaba a pantalla completa dentro de la web).
- **Indicador de sesión de prueba** en la barra: solo aparece con una prueba de `dev/try.sh` en marcha; clic para
  verla u ocultarla.
- **La onda de audio** escucha menos en silencio: comprobaciones de 2,5 s cada vez más espaciadas (15 → 60 s).
- **Estadísticas de la barra** con un solo proceso en marcha en vez de uno nuevo cada 2 s.
- **hf-doctor** avisa de los volcados de memoria (cuántos, de qué programa y cuánto ocupan).
- **Pruebas** (`dev/try.sh`): cierra los portales antes que el Hyprland anidado (dejaban cientos de volcados de
  memoria), sin la ventana de novedades de Hyprland (también daba segfault) y con su propia carpeta de web apps (antes
  veía las de la sesión real como abiertas y podía mandarles órdenes).

## [0.8.5] — 2026-11-08

- **Imágenes del portapapeles de vuelta**: si habías copiado texto desde Chrome (que lo guarda en UTF-16), la lista
  del historial tenía bytes nulos y `grep` la tomaba por binaria: no salía ninguna miniatura. Esos textos también se
  ven ya bien (antes «h t t p s : / /…»).
- **Filtros por app también en Recientes**: la misma fila que el historial, con cuántos avisos tiene cada app y
  desplazamiento horizontal si no caben; «Borrar estos» borra solo los de la app elegida.
- **Gato bongo con los dibujos del Bongo Cat de VS Code** ([kitgore/BongoCat](https://github.com/kitgore/BongoCat),
  licencia MIT, en `config/quickshell/assets/bongocat`): el gato de línea tumbado, en el color del texto del tema, que
  baja la pata izquierda o derecha al escribir. Calcado con trazos lisos (`bar/bongo.js`; la fuente original se veía
  ondulada a tamaño de icono) y del tamaño de los iconos de la bandeja.
- **Pantalla de carga como la de KDE**: solo el frijolito y una barrita fina que se va llenando, y solo cuando hace
  falta: si el fondo está listo en menos de un cuarto de segundo, no aparece.
- **Super + flechas respeta el mosaico**: cada pulsación lee el estado real de las ventanas (`hyprctl`) y, si hay
  una vecina en esa dirección, se intercambia con ella; si no, la ventana se recoloca en su hueco (arriba/abajo o
  izquierda/derecha de su vecina), así una ventana a media pantalla pasa a ser un cuarto arriba a la izquierda.
  ↑ ya no maximiza encima de las demás (maximizar sigue en Super + D, y cualquier flecha lo deshace); pulsar hacia
  un lado en el que ya está no hace nada. Las apps que flotan siempre (Nautilus, visores…) entran en el mosaico en
  ese lado con la primera flecha, en vez de quedarse encima de las demás (Super + Alt + Espacio las vuelve a soltar).
  En el modo flotante las flechas recorren mitades y cuartos (← y luego ↑ = cuarto de arriba a la izquierda).
- **Panel lateral en columnas**: las web apps del panel miden un tercio de la pantalla (una columna de un mosaico de 3,
  en vez de 560–800 px) y se abren al 90 % de zoom. Fijado, el panel ocupa siempre ese tercio, también en la pestaña
  del asistente: el mosaico queda en tres columnas y las demás ventanas se reparten y se mueven en los otros dos
  tercios. «Ancho en el panel» de cada web app sigue permitiendo 600/800 px o el del panel.
- **Paneles alineados con las ventanas**: el panel lateral (también fijado), el centro de control, las
  notificaciones y el resto de paneles dejan con el borde de la pantalla y con la barra el mismo hueco que las
  ventanas en mosaico (gaps_out), y entre el panel fijado y la ventana vecina el mismo que entre dos ventanas.
- **Asistente más ancho y con respuestas ricas**: mide lo mismo que las web apps (un tercio; Ajustes › Panel lateral ›
  Ancho). Las respuestas se dibujan con formato: bloques de comandos y código con «Copiar», gráficos de barras, líneas
  o sectores (bloque `hf-chart` que el modelo usa cuando aporta o se lo pides) e imágenes.
- **Centro de control sin desplazar todo**: los avisos ocupan el hueco entre los ajustes rápidos y la agenda; con
  muchos solo se desplazan las listas de Recientes e Historial y la agenda queda a la vista.
- **Dictado más preciso y rápido, en español e inglés**:
  - Motor nuevo **Parakeet v3** (NVIDIA, con onnx-asr; `hf-dictate install-parakeet` o el botón de Ajustes › Dictado):
    entiende español, inglés y 23 idiomas más sin elegir, puntúa solo y en CPU tarda ~0,3 s por frase (whisper small
    ~2 s). En «Automático» se usa si está instalado.
  - Antes el automático usaba Vosk, que fallaba mucho y no entendía inglés: ahora va Parakeet → whisper → Vosk.
  - whisper: idioma «Español + inglés» (por defecto; cada frase en el idioma que oye, sin traducir), contexto de audio
    a la medida de la frase y búsqueda en haz: ~2 s por frase en CPU (antes ~3 s) y menos errores.
  - GPU: con `ggml-vulkan` instalado se mide una vez la GPU frente a la CPU y se usa la más rápida (con algunas
    tarjetas y versiones de ggml-vulkan la GPU va varias veces más lenta). `dictationGpu`: auto | si | no.
- **Centro de control en páginas**: los mosaicos se deslizan en horizontal (rueda, Mayús + rueda o arrastrando, con
  puntitos de página). En la segunda página: claro/oscuro, escritorio remoto, cafeína, selector de color y dos
  mosaicos nuevos, **Teléfono** (Valent: abrir, hacer sonar, enviar archivo) y **Duplicar móvil** (scrcpy: instalar,
  abrir, comprobar). La tarjeta del teléfono ya no ocupa sitio abajo.
- **Super + Mayús + S hace lo mismo que Impr Pant**: abre la herramienta de captura (región, ventana, pantalla o
  grabar) en vez de recortar directamente.
- **Grabar un GIF o un clip corto**: en la barra de grabación se elige Vídeo, Clip (hasta 60 s, MP4 ligero) o GIF
  (hasta 30 s, 15 fps, ≤ 960 px). Al terminar se copia el archivo para pegarlo en un chat y el aviso ofrece abrirlo o
  abrir la carpeta. Para enseñar rápido algo que falla.
- **Desenfoque en todos los estilos**: el desenfoque del fondo de SkySoul (selector de espacios, paneles, barra)
  ahora también en Material y Chroma. Se quita con Calidad del desenfoque › Ahorro, modo concentración o Reducir
  transparencia.
- **Web apps más rápidas y sin pantallazo negro**: nacen escondidas, se precargan las del panel al abrirlo la primera
  vez y Chromium ya no congela las que no se ven (por eso YouTube tardaba y al volver se veía negro un momento).
- **Asistente con historial y documentos**:
  - Botón del reloj en la cabecera: todas las conversaciones guardadas con título, fecha y nº de mensajes, buscador
    (también dentro del texto), abrir para seguirla, borrar y «Nueva».
  - Arrastrar y soltar (o el clip) también documentos: PDF, texto, Markdown, código, CSV, DOCX/ODT… El asistente lee
    su texto (hasta 8 por mensaje); se ven como etiquetas en el mensaje y con un clic se abren.
  - Bajo cada respuesta: Copiar y, en la última, «Otra respuesta». Los gráficos usan marcas redondas en el eje.
- **Instalar gallery-dl ya funciona**: no está en los repos oficiales de Arch y se intentaba con pacman; ahora va por
  AUR (yay/paru). Ajustes › Almacenamiento explica para qué sirve cada herramienta de descarga.

## [0.8.4] — 2026-11-08

- **Entrar es ~2,5 s más rápido**: el login esperaba a que pasaran sus cuatro mensajes («Comprobando…»,
  «Bienvenido»…) antes de arrancar la sesión; ahora arranca en cuanto la contraseña es correcta.
- **Pantalla de carga al entrar**: el logo de HyprFrijol y una barrita mientras el fondo y la barra terminan de
  cargar (un segundo o menos; solo al iniciar sesión, no al reiniciar el shell). Se quita en Ajustes › Energía y
  rendimiento › «Pantalla de carga al entrar».
- **Logo de HyprFrijol en Ajustes › Acerca del sistema**, con la versión instalada.
- **Centro de control más rápido**: Spotlight y el centro de control se precargan en segundo plano poco después de
  entrar y el centro se queda cargado (la primera apertura con el teclado tardaba ~220 ms; ahora ~50 ms).
- **Muchas notificaciones sin salirse de la pantalla**: en el centro de control la lista ocupa el hueco que queda bajo
  los ajustes rápidos y se desplaza por dentro (con barra fina); la pila de avisos emergentes tampoco pasa del alto
  de la pantalla. Los filtros por app del historial van en una sola fila que se desplaza en horizontal.
- **Gato bongo** (Ajustes › Barra › «Gato bongo»): un gatito en la barra que golpea la mesa con la pata izquierda o
  derecha al escribir. `scripts/hf-bongo` solo dice la mano, nunca la tecla, y no guarda nada; necesita estar en el
  grupo `input`. Clic: dormirlo.
- **Iconos en vez de «CPU», «GPU» y «RAM»** en el chip de sistema de la barra (estilo texto).
- **Super + flechas respetan el mosaico**: ← → cambian la ventana de sitio con la vecina sin cambiar su tamaño, ↑ la
  maximiza dentro del mosaico y ↓ lo deshace (antes la sacaban a flotante con media pantalla). Una ventana que flotaba
  por un acople anterior vuelve al mosaico. En los espacios flotantes siguen acoplando a mitades.
- **Islas de la barra más juntas**: la de los chips (clima, sistema, pomodoro, cafeína…) y la del estado.
- **Apps GTK de cristal de verdad en SkySoul**: además del desenfoque, el mismo esmerilado claro arriba y el
  resplandor del acento que los paneles del shell, y menos capas opacas encima (antes se veían solo translúcidas).

## [0.8.3] — 2026-11-08

- **Login arreglado**: la sesión ya no vuelve al login nada más entrar. greetd (con `source_profile`) unía los
  argumentos de `sh -c`; ahora la sesión se lanza en palabras sueltas.
- **Tu foto en el login**: `hf-greeter-sync` copia `~/.face` al login, porque el greeter no puede leer tu carpeta personal.
- **El login con tu mismo fondo, también en movimiento**: si tu fondo es un vídeo, el login lo reproduce en bucle y
  sin sonido (una copia ligera; necesita `qt6-multimedia` y `qt6-multimedia-ffmpeg`; si no están, se ve un fotograma).
  La carpeta `/etc/greetd/quickshell/live` pasa a ser tuya: después de la primera sincronización, el login se pone al
  día solo al cambiar de fondo, de tema o de foto, sin pedir contraseña.
- **Fondo en vídeo más fiable**: un vigilante relanza mpvpaper si se cierra (por ejemplo, cuando una pantalla se
  enciende y se apaga al iniciar sesión) y, si no hay manera, vuelve a la imagen fija en lugar de dejar el escritorio
  en negro. `hf-wallpaper` solo cierra el reproductor de su propia sesión.
- **Movimiento del fondo**: activarlo o quitarlo en Ajustes › Fondos se aplica al momento.
- **Cambiar de un fondo en vídeo a otro sin pantallazo negro**: el reproductor anterior sigue hasta que el nuevo ya
  pinta y, mientras tanto, se ve el primer fotograma del nuevo (antes se cerraba primero y a veces el escritorio se
  quedaba en negro hasta otro clic).
- **El selector de fondos (Super+Mayús+W) enseña los vídeos en movimiento**: al pararte en uno se reproduce en
  grande, en bucle y sin sonido (necesita `qt6-multimedia-ffmpeg`; sin él, la imagen fija de siempre).
- **La pantalla de bloqueo también se mueve** con un fondo en vídeo (quieta con «Reducir movimiento» o, si así está
  en Ajustes › Fondos, con batería).
- **El escritorio ya no se queda en negro con un fondo en vídeo** al iniciar sesión: la capa del fondo nacía opaca y
  Quickshell no la dejaba volverse transparente después.
- **Cambiar de estilo ya no cambia tu redondeo**: el estilo solo cambia el material (colores, transparencia, bordes,
  brillos); los radios, las píldoras y las esquinas los decide Ajustes › Apariencia › Redondeo, igual en todos.
- **Estilos renovados**: ahora hay tres, Material, **SkySoul** y **Chroma**.
  - **SkySoul** (antes *Aurora*): el orden de Material hecho de cristal. Muy transparente sobre un desenfoque muy
    amplio, esmerilado más claro arriba, un resplandor suave del acento que se desliza despacio por los paneles
    abiertos (se para con «Reducir movimiento») y bordes de dos trazos: un filo exterior oscuro casi invisible que lo
    separa de cualquier fondo y un filo interior de luz que da grosor al cristal.
  - **Chroma** (sustituye a *Mica*), como los Nothing Phone: negro puro, gris carbón, títulos y reloj con letra de
    puntos (Doto, incluida en `config/quickshell/assets/fonts`, licencia OFL), espacios de trabajo como puntos Glyph,
    deslizadores y anillos de puntos, lo activo en blanco y el rojo solo para lo importante. Usa su propia paleta.
  - SkySoul de verdad translúcido: Ajustes, Herramientas y Firmar nacían opacos en Material y se quedaban negros
    al pasar a SkySoul; y el desenfoque, más fino y luminoso, deja intuir el fondo en vez de un gris plano.
  - Chroma: el aviso de volumen y brillo es una barra de puntos, en rojo si está silenciado.
  - Bordes de SkySoul suaves: el borde de las ventanas es un filo de luz casi transparente (antes una línea del
    color del acento); los paneles y las islas de la barra ya no tienen contorno oscuro, solo un filo de luz que
    se desvanece hacia abajo, y la sombra es tan tenue que no se transparenta por el cristal.
  - **Las apps GTK cambian con el estilo** (con «Aplicar a las apps»): en SkySoul, Nautilus, Loupe y compañía son
    de cristal desenfocado; en Chroma, negro Nothing con lo activo en blanco, filos de 1 px y títulos con Doto
    (se enlaza en `~/.local/share/fonts/hyprfrijol`). Las apps abiertas lo toman al volver a abrirlas.
  - Se retira *Suave*. Quien tenía Aurora pasa a SkySoul, Mica a Chroma y Suave a Material, sin hacer nada.

## [0.8.2] — 2026-11-07

- **Dictado sin IA y en tiempo real con Vosk**: si está Vosk (`python-vosk` + `vosk-api`, ahora recomendado), cada
  palabra aparece mientras hablas y cada frase se escribe al hacer una pausa; whisper.cpp queda como alternativa más
  precisa, por frases (y es el que se usa mientras Vosk no esté: Ajustes › Dictado lo instala con un clic). Se retira
  «Mejorar el texto con IA» (`dictationAI`; `hf-migrate` la quita con copia). La IA solo recibe las órdenes de voz que
  no se entienden. Con el modelo pequeño en español (40 MB): 7,7 % de palabras erróneas en una lectura de 93 s, 33×
  más rápido que el tiempo real en CPU (whisper «base»: 12 %).
- **«Distro»** es la palabra para dar órdenes al dictar («Distro, sube el volumen», «oye Distro…»), en homenaje a las
  distribuciones de Linux; se puede cambiar en Ajustes › Dictado. Quien tuviera «Frijol» sin tocar pasa a «Distro».
- **Órdenes de voz propias**: frase → comando, app, web u otra orden (con `*` para lo que digas), y otras palabras para
  las de serie («toca» = «reproduce»). Se comprueban escribiéndolas, sin ejecutar nada.

## [0.8.1] — 2026-11-07

- **Dictado en tiempo real** (whisper.cpp residente): el texto aparece mientras hablas, en la misma posición que
  los avisos de volumen y mayúsculas, y se escribe por frases. Modelos gestionables desde Ajustes › Dictado,
  GPU (Vulkan) si está instalada y motores Vosk / faster-whisper opcionales.
- **Órdenes de voz** (Super+Alt+V, o «Frijol, …» mientras dictas; `hf-voice`): música en YouTube, YouTube Music
  o Spotify («Reproduce Walk de los Foo Fighters desde YouTube»), volumen, brillo, controles multimedia, el
  navegador (abrir sitios, buscar, pestañas, desplazarse, zoom), espacios, ventanas, fondos, temporizadores… Lo que
  no entiende pasa al asistente, con su aprobación.
- **VPN de empresa**: FortiGate (FortiClient) y GlobalProtect (Palo Alto) con usuario y contraseña, 2FA,
  certificado o SSO/SAML en el navegador, sin sudo (NetworkManager + OpenConnect / openfortivpn / gpclient);
  confianza en el certificado del servidor e importación de copias de FortiClient. Los clientes oficiales
  aparecen si están instalados.
- **Escritorio remoto**: Remmina por defecto para Windows (RDP), con puerta de enlace, varias pantallas, carpetas
  y sonido; FreeRDP 3 y Conexiones como alternativas.
- **Apps en ventana flotante** (Ajustes › Escritorio y gestos): archivos, imágenes, audio, vídeo, calculadora o
  cualquier app se abren flotantes y centradas en vez de en mosaico.
- **Desinstalar apps** desde Ajustes › Aplicaciones › «Instaladas en este equipo» (paquetes y Flatpak), con las
  esenciales protegidas y aviso de lo que se lleva cada paquete.
- **Panel lateral fijable**: el asistente puede quedarse fijo como parte del mosaico en vez de por encima.
- **Calendario plegable** en el centro de control: una sola fila con la semana actual.
- **Sin KDE**: Valent sustituye a KDE Connect (`hf-phone`), las apps Qt usan qt6ct y los selectores de archivo,
  el portal GTK (`hf-pickfile`). Las apps de KDE siguen como alternativa opcional.
- **Selector de fondos** rediseñado, con animaciones más fluidas.
- **Arreglado**: las apps GTK (Nautilus, Loupe…) tardaban hasta 15 s en abrir porque cada recarga repetía las
  rutas de `XDG_DATA_DIRS`; montaje de discos NTFS/exFAT con mensaje claro si falta el controlador o reiniciar.
- **Se retiran los perfiles de actividad** (Trabajo, Diseño 3D, Juego, Personal; `hf-profile`, Ctrl+Super+P).
  Los avisos siguen solo «no molestar» y el modo sin distracciones; la barra, sus propios ajustes (Super+J la
  esconde en la sesión). `hf-migrate` (y `hf-apply` al arrancar) borra su estado y quita `profiles`,
  `profileRules` y `notifyFavorites` de settings.json, con copia. El modo de energía no se toca.

## [0.8.0] — 2026-11-07

Primera versión publicada con etiqueta.

- **Sesión aparte** «Hyprland (HyprFrijol)»: Hyprland 0.57+ configurado en Lua (`config/hypr/`), sin tocar
  `~/.config/hypr`; tus cambios en `~/.config/hyprfrijol/local.lua`.
- **Shell en Quickshell**: barra (abajo, arriba o izquierda; fija o flotante), Spotlight (apps, archivos,
  calculadora, comandos, ventanas, portapapeles, emojis), centro de control (ajustes rápidos, notificaciones,
  agenda), OSD, vista general, Alt+Tab, Snap, dock, widgets y escritorio.
- **Aspecto**: estilos Aurora, Material, Mica y Suave; colores del fondo (matugen) o 45 paletas; claro/oscuro/auto;
  el tema llega a kitty, GTK, Qt/KDE, btop e iconos.
- **Panel lateral** con el asistente de IA: aprobación paso a paso con vista previa, «aprobar siempre» revocable
  y primeros pasos con ejemplos (`hf-ai`, `hf-mcp`); web apps opcionales.
- **PiP** para vídeos, videollamadas (Meet, Teams, Zoom, Jitsi) y reproductores (Spotify, YouTube Music), con los
  botones por fuera de la ventana, en el lado contrario a su posición.
- **Herramientas**: selector de fondos (por monitor, por hora), captura y grabación con lupa, OCR y anotación,
  selector de color, modo sin distracciones, bloqueo, menú de energía, agente de polkit.
- **Ajustes** completos (Apariencia, Barra, Pantallas, Sonido, Red, Bluetooth, Energía, Plugins, Sistema…)
  con buscador; centro de actualizaciones del sistema con punto de restauración (`hf-updates`).
- **Login** propio con greetd + Quickshell, sincronizado con tu tema (`hf-greeter-sync`).
- **Instalador** para Arch, Fedora, openSUSE, Debian/Ubuntu y Void (`install.sh`, `install/packages.tsv`),
  también en sistemas mínimos sin escritorio.
- **Que no se rompa**: modo seguro en el login (`hf-safe`, `config/hypr/safe.lua`), copias «buenas» de tus
  ajustes, diagnóstico copiable (`hf-doctor`) y actualización por versiones con vuelta atrás (`hf-update`).
- **Plugins de Omarchy**: carga widgets de barra, paneles, menús, superposiciones y servicios de la shell de Omarchy,
  e importa sus temas `colors.toml` (`hf-plugin`, Ajustes › Plugins de Omarchy).
- **Aplicaciones por niveles** (de serie, productividad, destacadas, creativas, experimentales) con `hf-apps` y
  Ajustes › Aplicaciones; extensión de Nautilus (preguntar a la IA, firmar PDF, OCR, convertir, poner de fondo).
- **Día a día**: memorias USB con aviso, «Abrir» y «Expulsar» (`hf-devices`, Ajustes › Almacenamiento); cola de
  descargas de vídeo, audio e imágenes (`hf-download`); fondos de Wallhaven (`hf-wallhaven`); discos NTFS y exFAT.
- **Dependencias por función** (`hf-deps`): qué falta para cada parte del escritorio y cómo instalarlo.
- **Carga diferida**: las vistas se cargan al abrirlas (unos 55 MB menos de RAM en reposo).
- **Aspecto por defecto**: paleta Oxocarbon, estilo Material, barra arriba en archipiélago.
