# Ajustes, Bienvenida y Centro de aplicaciones

## Ajustes (`modules/settings/`)
Ventana flotante «Ajustes» (1280×800) con 17 secciones: Apariencia, Fondos, Barra, Widgets de la barra, Escritorio y gestos,
Enfoque y pomodoro, Asistente de IA, Panel lateral y PiP, Plugins, Pantallas, Teclado y atajos,
Red, Sonido, Energía, Sistema y recuperación, Accesibilidad y Acerca del sistema.

- Abrir: vista `ajustesapp` (`hl.dsp.global("hf:ajustesapp")`, `Shell.open("ajustesapp", "<sección>")`) o
  `qs -p <repo>/config/quickshell ipc call settings open <sección>` (también `close`, `toggle`, `section`;
  `open "<sección>#<etiqueta>"` resalta una fila).
- Cada control escribe en `~/.config/hyprq/settings.json` (vía `Settings.set`) → `hq-apply` regenera
  `~/.local/state/hyprq/settings.lua`. Lo que no es un ajuste (red, sonido, nombre del equipo, apps
  predeterminadas, snapper…) se hace directamente con nmcli, pactl, hostnamectl, xdg-mime, pkexec…
- `Daemons.qml` mantiene vivo lo que lo necesita: luz nocturna (hyprsunset), tema claro/oscuro automático,
  ahorro con batería baja, desenfoque con batería, esquinas calientes, cambio de
  salida de audio, brillo automático, Orca, y una vez por sesión: teclado en pantalla, audio mono,
  EasyEffects y fondo al iniciar. En modo sin distracciones activa «No molestar» (`focusMuteNotifs`).
- Todos los valores por defecto están en `config/defaults/settings.json`.

### Búsqueda, «¿Se ve bien?», valores por defecto y copia de los ajustes
- **Buscar un ajuste concreto**: el campo de la barra lateral (Ctrl+F) muestra «Ajustes» (fila · sección ›
  tarjeta) encima de las secciones que coinciden (sin distinguir tildes). Flechas ↑/↓ e Intro, o clic: abre la
  sección, desplaza hasta la fila y la resalta con un pulso del color de acento. Sale de
  `modules/settings/search-index.json`, generado por **`dev/gen-settings-index.py`** a partir de las etiquetas
  literales de `SwRow`, `LabeledRow`, `InfoRow`, `Card`, los títulos de `Section` y los encabezados
  `Txt { …; weight: Font.DemiBold }` de `sections/*.qml`. **Vuelve a ejecutarlo al cambiar textos de una
  sección** (`--check` dice si está desactualizado). La fila se localiza recorriendo la página cargada
  (propiedad `label`/`title`/`text`), así que el texto del índice debe ser el literal de la sección.
- **Ir a una fila desde otra sección**: `Shell.open("ajustesapp", "<sección>#<etiqueta>")`; `ui/LinkRow.qml`
  es la fila «Se configura en <Sección> ›» que lo usa. Cada ajuste tiene **una sola sección dueña**; las demás
  enlazan a ella: bloqueo por inactividad → Privacidad; aviso en la pantalla de bloqueo → Notificaciones;
  silenciar en modo foco → Enfoque; quitar efectos en juegos → Energía; retardo de repetición → Teclado;
  cambio automático del fondo → Fondos; tema claro/oscuro → Apariencia.
- **«¿Se ve bien? Se deshace en 15 s»** (`services/Confirm.qml` + `ui/ConfirmBar.qml`, abajo en la ventana):
  `Confirm.change("Etiqueta", { clave: valor }, { undo: [[órdenes]] })` aplica el cambio y, sin «Mantener»,
  vuelve a los valores anteriores (borra las claves que no estaban). Lo usan resolución, frecuencia, escala,
  orientación y encendido de pantallas (con `hyprctl eval` para deshacer al momento), estilo visual, redondeo,
  esquinas, escala de la interfaz, posición/forma/tamaño de la barra, «Restaurar valores por defecto» e
  importar ajustes. Cambios seguidos se suman: «Deshacer» vuelve al estado anterior al primero.
- **Restaurar valores por defecto** (icono junto a maximizar, en la cabecera): quita de `settings.json` las
  claves que escribe esa sección (`keys` del índice: `Settings.set("k")`, `key: "k"`, `setMany`/`Confirm.change`
  con `{ k: … }`). Pide confirmación y se puede deshacer.
- **Exportar / importar** (Sistema › Tus ajustes, `services/SettingsIO.qml`): exporta una copia de
  `settings.json` (diálogo de zenity; sin él, `~/Documentos/hyprq-ajustes-<fecha>.json`).
  Importar valida el JSON (un objeto, claves válidas y del tipo de su valor por defecto; el resto se ignora),
  lo mezcla con los actuales y lo aplica con «¿Se ve bien?».
- IPC (pruebas): `ipc call settings search <texto>` · `results <texto>` · `goto <sección> "<etiqueta>"` ·
  `confirm "<etiqueta>" <clave> '<json>'` · `keep` · `revert` · `resetSection` · `exportTo <ruta>` ·
  `importFrom <ruta>` · `ioMessage`.

### Extensiones de hq-apply (`config/apply/*.py`)
`hq-apply` ejecuta cada archivo en orden y añade sus líneas Lua a `settings.lua`:

| archivo | ajustes |
|---|---|
| 10-look.py | `rounding` (null = según el estilo), `blurQuality`, `blurAuto`, `colorFilter` (shaders/), `highContrast`; desenfoque según `estilo` (SkySoul: muy amplio, suave y algo oscurecido en modo oscuro); sombras según `shadows` y `activeBorder` (`brillo`) |
| 20-input.py | `kbLayouts`, `kbSwitch`, `kbRepeat*`, `numlock`, `capsEscape`, `focusOnHover`, touchpad, gestos 3/4 dedos |
| 30-layout.py | `windowMode` + `layout` → `general:layout` (dwindle / master, o scrolling en desplazamiento), `scrollColumnWidth`, `scrollFocusFit`, `scrollOneFull`, `snapEdges` |
| 35-windows.py | `hiddenFromCapture` (apps que no se ven al compartir pantalla: regla `hq-private`; Ajustes › Privacidad y menú de ventana), `windowMode` (regla `hq-float-all` del modo clásico, `flotante`; `hq-dialog`, etiqueta de los diálogos modales; `no-maximize`, salvo en el modo clásico: las ventanas en mosaico no se maximizan por su cuenta), `floatApps` + `floatAppsSize` (reglas `hq-float-apps` / `hq-float-apps-compact`) |
| 40-monitors.py | `monitors` {salida: {mode, position, scale, vrr (0 apagada · 1 siempre · 2 pantalla completa · 3 juegos y vídeo), hdr, disabled, mirror}} |
| 50-rules.py | ventanas Ajustes/Herramientas flotantes; sin efectos a pantalla completa (`gameNoFx`) |
| 60-binds.py | `keybinds` {descripción: {from, to}} (acciones en `keybind-actions.json`), `overAmplify`, lupa (`magnifier`: sustituye la lupa básica de binds.lua) |
| 15-apps.py | `fileManager` (solo si está instalado; si no, env.lua usa el primero instalado: Dolphin…), `terminal` |
| 16-gtk.py | con `themeApps`: `gtk-adw.css` (colores de libadwaita: barra lateral, popovers, diálogos) importado en gtk-4.0/gtk.css y `gsettings` `color-scheme` (prefer-dark/default), `accent-color` (el de GNOME 47+ más cercano al color principal) y `gtk-theme` adw-gtk3[-dark] |
| 70-plugins.py | `plugins` {id: {on, …opciones}} → `hl.config({ plugin = { … } })`, atajo/gesto de HyprExpo y Hyprspace; solo para los activados y dentro de una guarda (`hl.get_loaded_plugins()`) |
| 85-idle.py | `idleDim`, `idleLock`, `idleScreenOff`, `idleSuspend`, `lockOnSuspend` → `~/.local/state/hyprq/hypridle.conf` (reinicia hypridle si cambia; la suspensión por inactividad es solo de hypridle) |
| 90-files.py | archivo reduce-motion, `themeApps` (gtk.css / kitty.conf, líneas marcadas), `bigCursor` |

Comprobar: `scripts/hq-apply --print` y `Hyprland --verify-config --config config/hypr/hyprland.lua`.

## Bienvenida (`modules/welcome/`)
Asistente de primer arranque (vista `bienvenida`) en 6 pasos: idioma y región (localectl/timedatectl),
estilo y color, fondo, barra, herramientas (paquetes del catálogo + gestor de archivos) y listo. Se abre solo
2,5 s después del arranque si `welcomeDone` no existe en settings.json; al cerrarlo se guarda `welcomeDone`.

## Centro de aplicaciones (`modules/tools/`)
Vista `herramientas` (argumento `<id>` la preselecciona, `cat:<clave>` abre una categoría, `q:<texto>` busca) o
`ipc call tools open|select <id>|search <texto>|source <id> <fuente>|close`. Catálogo en `config/tools/catalog.json`
(125 apps, categorías y paquetes; flags: s recomendada, n nueva, a alfa, p preview, x XWayland, t terminal, w web).
La lógica es una sola, `services/Pkg.qml`, que usan la tienda, la Bienvenida y Ajustes › Aplicaciones.
Centro de aplicaciones › «Instaladas» (antes en Ajustes › Aplicaciones; `ui/InstalledApps.qml` → `hq-apps installed --json`) lista
todas las apps con lanzador: paquete que las trae (`pacman -Qo` / `rpm -qf` / `dpkg -S` / `xbps-query -o`; AUR con
`pacman -Qm`), Flatpak (usuario o sistema) o AppImage de hyprq, con búsqueda y «Desinstalar» (la orden se abre en
la terminal con `Pkg.runInTerminal`, donde el gestor pide contraseña y confirmación). Protegidas, sin botón: los niveles
`required`/`base` de `install/packages.tsv`, Hyprland, Quickshell, kernel, firmware, systemd, el gestor de paquetes,
portales, la terminal de `terminal`… Avisa si el paquete trae más apps o si otros paquetes dependen de él (Arch).

- **Fuentes por app** (`pkgs`): `pacman` (repos oficiales de Arch), `aur`, `dnf` (+ `dnfRepo`: `rpmfusion-free`,
  `rpmfusion-nonfree` o `copr:usuario/proyecto`), `apt`, `zypper`, `flatpak` (ID de Flathub), `appimage` (página de
  descarga; se integra con Gear Lever), `script` (comando de instalación), `web` (web app) y `url` (descarga manual).
  Si falta `dnf`/`apt`/`zypper` se usa el nombre de `pacman`; `""` = no existe en esa distro. `bin` = ejecutable
  para saber si una app de `script` ya está.
- **Prioridad según la distro**: Arch/CachyOS repos → AUR (paru, si no yay; si no hay ninguno se instala paru antes)
  → Flatpak → AppImage → script → web → descarga; Fedora dnf → Flatpak…; Debian/Ubuntu apt → Flatpak…; openSUSE
  zypper → Flatpak…. Un paquete de `aur` que está en los repos de la distro (`pacman -Slq`, p. ej. los de CachyOS)
  sale como «Repos». Cada tarjeta muestra la fuente (Repos/AUR/Flatpak/AppImage/Web/Script/Descarga); con ▾ se elige
  otra y se guarda en `storeSources` (settings.json, `{id: fuente}`).
- **Instaladas**: `pacman -Qq` (o dpkg/rpm) + `flatpak list`; las instaladas muestran «Abrir» (su .desktop),
  «Desinstalar» (`pacman -Rns`, `apt/dnf/zypper remove`, `flatpak uninstall`) y «Actualizar» si `hq-updates cached`
  tiene una versión nueva (lo de los repos actualiza todo el sistema con `hq-updates run`: Arch no admite
  actualizaciones parciales; AUR `paru -S`, Flatpak `flatpak update`).
- **Búsqueda**: filtra el catálogo; si no hay nada, o con Intro, busca también en repos + AUR + Flathub en segundo
  plano (`pacman -Ss`, `paru -Ss --aur --sortby popularity` / `yay`, `apt-cache search`, `dnf search`,
  `zypper search`, `flatpak search`; 400 ms de espera, máx. 40 resultados, ordenados por relevancia y prioridad de
  fuente). Cada resultado se instala solo o se marca para instalarlo junto con lo demás.
- «Instalar seleccionadas» abre una terminal con los comandos (vista previa en «Ver detalles»), con punto de
  restauración de snapper antes; nunca se instala nada sin que se vea.

## Estilo, redondeo y barra

| Clave | Valores | Qué hace |
|---|---|---|
| `estilo` / `transparencia` | `math` (único desde 0.9.0) / `true` · `false` | estilo Math (Material 3). `transparencia` = paneles de cristal muy transparentes y desenfocados (lo que antes era el estilo SkySoul), con la barra, el dock, los paneles, las notificaciones, los menús y el OSD del mismo vidrio esmerilado, como el de macOS (`Theme.frost` = `glass`/`glassPanel`/`glassPopup`: la superficie del tema translúcida y desenfocada, con el esmerilado plano —igual de claro arriba que abajo, sin degradado— y una sola opacidad en todas las pantallas (0,40 en oscuro, 0,56 en claro), más opaca —hasta 0,74— si el fondo de alguna junto a la barra es del tono contrario al cristal; el contenido con los colores del tema; sustituye a la antigua opción `barAdaptive`); con `reduceTransparency` o `highContrast` pasan a tonales sólidos. `hq-migrate` pasa `skysoul`/`aurora` a `transparencia: true` y `flat`/`chroma` a `false` |
| `glassWallpaper` | `true` · `false` | con `transparencia`: el cristal del shell (barra, paneles, dock, Ajustes) se vuelve claro u oscuro según la luz del fondo de la pantalla principal en la franja de la barra (el 30 % de ese lado; claro por encima de 0,55, oscuro por debajo de 0,47). `hq-apply` deja la variante del otro modo en `theme.json` → `alt` y `Theme.qml` elige; las apps siguen `themeMode` |
| `glassRim` | `plano` (por defecto) · `luz` | sin control en Ajustes (solo editando `settings.json`). El filo del cristal en la barra, el dock, los paneles, las notificaciones y los popups: `luz`, el borde brilla arriba (el canto del cristal) y se apaga hacia abajo, así que abajo no hay nada; `plano`, el contorno es el mismo en todo el borde (sin luz). Lo aplica `Glass.qml` en todas las superficies del shell (`S.flatRim` → `Theme.flatRim`) |
| `colorMode` / `palette` | `auto` · `elegir` · `mono` / clave de `config/themes/palettes.json` | `mono` = grises neutros como Chrome (oscuro `#202124`/`#292A2D`/`#35363A`, texto `#E8EAED`, acento `#8AB4F8`; claro con acento `#1A73E8`). Pastel: `rosa` `menta` `lila` `melocoton` `cielo` (grupo `pastel`; cada una con pareja clara `<clave>-claro` vía `"pair"`, que se usa en modo claro en lugar de derivarla con `flip_palette`) |
| `animPreset` | `fluido` · `equilibrado` · `cinematico` · `rapido` · `minimo` · `ninguno` | movimiento (Apariencia › Movimiento): curvas y `hl.animation` de Hyprland (`MOTION` en `hq-apply`, va a `settings.lua`) y las duraciones/curvas del shell (`theme.json` → `motion` → `Theme.dur/durIn/durOut/ease/easeIn/easeOut`). Fluido: rebote suave al abrir, espacios con `slide`; Mínimo: solo fundidos. `animado: false` o `reduceMotion` = sin animaciones |
| `animSpeed` | 0.4–2.5 (UI: 0.7 · 0.85 · 1 · 1.25 · 1.5) | multiplicador de velocidad: divide `speed` de Hyprland y las duraciones del shell |
| `animMinimize` | `true` · `false` | desvanecer al minimizar (Animaciones y efectos): la ventana se desvanece en su sitio (pasos de opacidad, `WinMode.fadeTo`) antes de irse al espacio de minimizadas |
| `secondaryApps` | lista de clases de ventana | Pantallas › Con varias pantallas: abren en la pantalla que no es la principal (regla `hq-secondary-apps` de `hq/workspaces.lua`, que la rehace al conectar o quitar pantallas; `40-monitors.py` da `HF.secondaryApps`) |
| `pipScreen` | `activa` · `secundaria` | Pantallas › Con varias pantallas: dónde se coloca el PiP (`Pip.qml`); con una sola pantalla, la activa |
| `workspaceAnim` | `auto` · `slide` · `slidefade` · `fade` · `slidevert` | cambio de espacio (Animaciones y efectos); `auto` = el del preset |
| `dimInactive` | `true` · `false` | oscurece un poco las ventanas sin foco (`decoration.dim_inactive`, fuerza 0.12) |
| Mis temas (Apariencia, `ui/MyThemes.qml`) | `scripts/hq-theme` make/save/list/remove/export/import | pares `propio-<nombre>` + `propio-<nombre>-claro` (group `propio`) en `~/.config/hyprq/palettes-user.json`; se eligen como cualquier paleta (`palette`) |
| `inactiveOpacity` | `0` (automática: 0.97 con desenfoque) · `1` · `0.92` · `0.85` | opacidad de las ventanas sin foco (`decoration.inactive_opacity`) |
| `inactiveOpacityExclude` | clases de ventana | siempre opacas (regla `hq-opaque-apps` de hq-apply) |
| `ripple` | `true` · `false` | onda al pulsar (`components/Ripple.qml`) |
| `shadows` | `ninguna` · `suaves` · `marcadas` | sombras de ventana (10-look.py: `decoration.shadow` range/render_power/offset/color, más tenues y teñidas del acento en modo claro) y de los paneles del shell (`S.shadow*`, `S.shBlur/shY…` → `Glass`) |
| `activeBorder` | `sutil` · `color` · `brillo` · `ninguno` | resaltado de la ventana activa: borde de 1 px con el acento rebajado e inactivas casi invisibles · 2 px con degradado acento → terciario · sutil + halo del acento (`shadow.color` de la activa) · sin borde. Con `highContrast` manda el borde de alto contraste |
| `roundness` | `recto` · `sobrio` · `auto` · `redondo` · `maximo` | multiplica los radios del shell (`Theme.r()`, `Theme.ctl()`) |
| `roundingShape` | `auto` · `circular` · `continua` · `squircle` | `decoration:rounding_power` de las ventanas |
| `rounding` | `null` o px | radio de las ventanas (null = el del estilo) |
| `screenCorners` | `false` (por defecto) · `true` | esquinas de la pantalla redondeadas (Ajustes › Apariencia › Redondeo, `modules/desktop/ScreenCorners.qml`): un trozo negro con la esquina en cuarto de círculo en cada esquina de cada monitor, en la capa de encima y sin recibir el ratón; radio el doble del de las ventanas (mín. 12 px). Se quitan en el monitor con una ventana a pantalla completa y salen en las capturas |
| `barHeight` | `32` (compacta) · `34` (normal) · `36` (grande) | grosor de la barra; el contenido se escala (`Settings.barScale`); otros valores se redondean al más cercano |
| `barPos` / `barMode` / `barLayout` | `abajo` `arriba` `izquierda` `derecha` / `fija` `flotante` / `completa` `archipielago` `isla` | posición, forma y disposición. Forma: fija (pegada al borde; en archipiélago o isla las píldoras llevan recto el lado del borde) o flotante (separada del borde por `gapsOut`, entre 2 y 4 px). Disposición: completa (todo el borde), archipiélago (cada grupo en su propia píldora) o isla (lo que mide su contenido, colocada con `barAlign`). En vertical (izquierda o derecha) la onda va girada en el centro (no en isla), no salen el sistema, los atajos ni la fecha (aunque estén encendidos; siguen en horizontal) y la música se abre al lado de la barra. Los valores de antes (`media`, `isla`, `archipielago`, `muesca`, `marco`, `integrada`) los convierte hq-migrate (copia en `settings.json.antes-barra-simple`) |
| `barAlign` | `inicio` `centro` `fin` | dónde se colocan la barra media y la isla a lo largo del borde (izquierda / centro / derecha, o arriba / abajo en la lateral) |
| — | sin clave | onda de audio de la barra (`bar/Waveform.qml`, cava a 30 fps): el estilo va por fuente y es fijo, sin ajuste. Audio del equipo: barras · tu voz (dictado, conversación): onda rellena · el asistente (piensa y habla): agujas |
| `gapsIn` / `gapsOut` | 0–20 | hueco entre ventanas / con el borde y la barra |
| `osdPos` / `osdOffset` | `abajo` `arriba` `centro` `izquierda` `derecha` `inf-der` `sup-der` / px | dónde salen los avisos de volumen, brillo y Bloq Mayús |
| `sliderGlow` | `true` · `false` | deslizadores (volumen, brillo, OSD) con un halo del color del tema |
| `profileCard` | `true` · `false` | tarjeta de perfil: anillo en degradado en la foto y encendido · CPU · memoria en los ajustes rápidos |
| `pipCorner` / `pipFree` | `sup-izq` `sup-centro` `sup-der` `inf-izq` `inf-centro` `inf-der` `libre` / `[x, y]` | posición del PiP; al arrastrarlo se imanta o queda libre |

## Modo de ventanas (Escritorio y gestos · `services/WinMode.qml` + `30-layout.py` + `35-windows.py`)

| Clave | Valores | Qué hace |
|---|---|---|
| `windowMode` | `mosaico` (por defecto) · `desplazamiento` · `flotante` | `mosaico`: las ventanas se reparten la pantalla con el diseño `layout` (sin dock salvo `dockInTiling`). `desplazamiento`: columnas en una cinta que se desplaza (diseño `scrolling` nativo de Hyprland 0.57). `flotante` (en la interfaz, «Clásico»): todas las ventanas flotan (regla `hq-float-all`), las normales se abren maximizadas y se superponen (Alt + Tab trae al frente, Super + H minimiza; diálogos, selector de archivos y `floatApps` conservan su tamaño) y hay dock en todos los espacios. El antiguo `mixto` se lee como `mosaico` y `layout = scrolling` con `mosaico` como `desplazamiento`; `floatWorkspace` ya no se usa |
| `floatApps` | lista de clases de ventana (Dolphin, Gwenview, mpv, Haruna, Elisa, KCalc, Ark…) | «Apps en ventana flotante» (`ui/FloatApps.qml`): estas apps se abren flotando al centro en vez de en el mosaico (`float` + `center` + `size`; sin distinguir mayúsculas). Interruptores por grupo (Archivos, Imágenes, Audio, Vídeo, Calculadora, Comprimidos), × para quitar una y un buscador entre las ventanas abiertas y las apps instaladas (clase = `StartupWMClass` o id del .desktop). Calculadoras y reproductores de audio pequeños flotan con su propio tamaño (`hq-float-apps-compact`). WinMode no las devuelve al mosaico al salir del modo clásico |
| `wineTweaks` | `true` (por defecto) · `false` | Ajustes › Aplicaciones › Juegos de Windows: al abrirse una ventana de Wine / Proton, `scripts/hq-wine fix` pone en su prefijo `ShowSystray = 0` (sin la bandeja flotante de Wine) y `Decorated = N` (Wine no reserva una barra de título que Hyprland no dibuja); una vez por prefijo (`~/.local/state/hyprq/wine-fixed`), desde el siguiente arranque |
| `protonWayland` | `false` (por defecto) · `true` | Wine en Wayland nativo para los juegos de Epic: `90-files.py` crea `~/.local/share/applications/epic-games-launcher.desktop` con `env PROTON_ENABLE_WAYLAND=1` (marca `X-HF-ProtonWayland`); se borra al desactivarlo. Hay que cerrar Epic del todo y los juegos abiertos (Proton espera a que termine el que ya corre en ese prefijo). Experimental: HoYoPlay (lanzador de Genshin, CEF) se queda en blanco con el driver Wayland de GE-Proton10-34 |
| `floatAppsSize` | `0.65` (0.5 · 0.65 · 0.8) | ancho de esas ventanas respecto a la pantalla (el alto, +7 %) |
| `floatOrder` | `encima` (por defecto) · `espacio` | «Prioridad» de las ventanas flotantes (Ajustes › Escritorio y gestos › Ventanas flotantes): `encima`, las flotantes van sobre el mosaico como siempre; `espacio`, las flotantes se van al espacio oculto (Super + S) y se ven allí, encima del mosaico, que queda siempre limpio. No hay modo «detrás»: Hyprland dibuja las flotantes por encima de las del mosaico (solo una ventana maximizada las tapa), así que la única forma de que el mosaico mande es esconderlas |
| `titleBars` | `true` | barra de título del shell en el modo Clásico (`modules/desktop/TitleBar.qml`): tres islas dentro de la ventana activa, arriba (icono y título · asa para moverla, doble clic maximiza · minimizar, maximizar y cerrar). Salen al acercar el puntero al borde de arriba de la ventana y se van al alejarse; clic derecho en una isla abre el menú de ventana. No salen en las apps con barra propia (`barsOwnFrame` y las GTK, Chromium / Electron y Firefox, que se reconocen solas) |
| `barsOwnFrame` | navegadores, apps de KDE/Qt, editores, Discord, Spotify, Ghostty | clases que ya dibujan su barra con botones: no llevan los del shell («Apps con su propia barra», `ui/FloatApps.qml`) |
| `layout` | `dwindle` (por defecto) · `master` | diseño del modo mosaico (el antiguo `scrolling` es ahora el modo desplazamiento; al elegir otro modo vuelve a `dwindle`) |
| `scrollColumnWidth` | `1.0` (0.333 · 0.5 · 0.667 · 1.0) | ancho de una columna nueva (`scrolling:column_width`): por defecto, toda la pantalla |
| `scrollFocusFit` | `ajustar` (por defecto) · `centrar` | al enfocar una columna se trae justo a la vista o se centra (`scrolling:focus_fit_method` 1 / 0) |
| `scrollOneFull` | `true` | una sola columna ocupa toda la pantalla (`scrolling:fullscreen_on_one_column`) |
| `dockBehavior` | `auto` (por defecto) · `fijo` · `inteligente` · `esquivar` | `fijo`: siempre visible y reserva su franja. `auto`: se esconde y vuelve con el cursor en su borde. `inteligente`: esquiva las ventanas (se aparta cuando una pasa por su zona; en un espacio en mosaico reserva su sitio salvo con una ventana maximizada). `esquivar`: se aparta en cuanto cualquier ventana (también del mosaico) ocupa su zona y vuelve al quedar libre. Los dos que esquivan vuelven tras 0,4 s libres, así una ventana arrastrada por encima no lo hace parpadear |
| `dockInTiling` | `false` | dock también en los espacios en mosaico |
| `dockOnTop` | `false` | dock siempre a la vista por encima de las ventanas, sin apartarse ni reservar su franja (manda sobre `dockBehavior`); una ventana a pantalla completa sí lo tapa |
| `dockPos` | `auto` (por defecto) · `izquierda` · `derecha` · `abajo` · `arriba` | dónde va el dock (vertical a los lados, horizontal abajo y arriba; del borde le separa `gapsOut`, como a las ventanas y a la barra flotante; sus esquinas son las de las ventanas y su fondo, el del tema). **Nunca en el borde de la barra**: si el lado elegido coincide con `barPos`, se pasa a automático. `auto`: el primero de izquierda, abajo, derecha, arriba que no sea el de la barra ni toque otra pantalla pegada (el cursor se pasaría a ella sin tocar el borde) |
| `barBehavior` | `siempre` (por defecto) · `auto` · `retraer` | barra siempre visible, oculta (vuelve con el cursor en el borde; antes `barAutoHide = true`, se migra al elegir) o retraída: se esconde y no reserva sitio mientras haya una ventana no flotante en el espacio activo de su pantalla, y vuelve al acercar el cursor a su borde (`inteligente`, de antes, pasa a `retraer`) |
| `wsNumerals` | `japonesa` (por defecto: 一 二 三) · `arabiga` · `romana` · `puntos` | numeración de los espacios en la barra (`services/WsLabel.qml`, fuente Noto Sans CJK JP); los nombres e iconos propios ganan |
| `wsShowAll` | `true` | la barra muestra siempre del 1 al 9 (si no, solo los ocupados y el activo) |
| `wsPerMonitor` | `true` | espacios por pantalla: la principal usa del 1 al 10, la siguiente del 11 al 20 (en su barra, otra vez del 1 al 10); Super + número, Super + Ctrl + flechas y la rueda se quedan en la pantalla activa. Si la principal guardada no está conectada, hace de principal la más grande. Al cambiar las pantallas, los espacios que ya existen se renumeran sin mover sus ventanas (`config/hypr/hq/workspaces.lua`) |

- Al cambiar de modo, las ventanas abiertas de los espacios afectados pasan a flotar o al mosaico al momento
  (las que hiciste flotar a mano en un espacio que no cambia se quedan como están).
- Ventanas nuevas que flotan por el modo: centradas, en cascada (32 px) y, si la app pide poco, al 62 % × 70 %
  del área útil; diálogos pequeños (< 560×420) y PiP / ventanas del shell se dejan como vienen.
- Atajo `Super + Mayús + Espacio` (`hf:modoventanas`, «Cambiar modo de ventanas»): mosaico → desplazamiento →
  flotante, con los tres modos en el OSD. IPC: `qs ipc call winmode cycle | set <modo> | setWs <espacio> <modo> | get <espacio>`.
- Ajustes rápidos › Ventanas: clic = siguiente modo; el desplegable elige el modo de todos los espacios y el de
  solo el espacio actual (excepción del espacio; elegir el mismo que el general la quita). También
  `Super + Ctrl + Espacio` (`hf:modoespacio`) o clic en el icono de modo junto a los espacios de la barra. Las
  excepciones se guardan en `~/.local/state/hyprq/ws-modes.json` (vuelven al reiniciar el shell; cambiar el
  modo general las borra). Las excepciones de
  flotar convierten las ventanas; las de diseño (mosaico ↔ columnas) son reglas de espacio de Hyprland
  (`hl.workspace_rule({ workspace, layout })`) que el shell vuelve a poner tras cada recarga de la configuración.
- Desplazamiento (`binds.lua`, `HF.scroll(msg, otro)`: en un espacio con la cinta y la ventana activa en mosaico
  manda `hl.dsp.layout(msg)`, si no hace lo de siempre): `Super + ← / →` y `Super + rueda` cambian de columna
  (`focus l/r`; `Super + Ctrl + rueda` cambia de espacio), `Super + Ctrl + Mayús + ← / →` mueve la columna
  (`swapcol l/r`), `Super + Mayús + ← / →` mete la ventana en la columna de al lado, `Super + ñ / ´` pasa el ancho
  por ⅓ ½ ⅔ y completa (`colresize -conf/+conf`), `Super + Alt + J` saca la ventana a una columna propia
  (`promote`) `Super + Ctrl + F` encaja las columnas a la vista (`fit visible`) y `Super + Ctrl + Mayús + F` alterna entre ver
  todas las columnas juntas a partes iguales (`fit all`, el mosaico) y la ventana activa a pantalla completa
  (`fit active`); apilar ventanas en una columna (`Super + Mayús + ← / →`) las reparte el alto. La vista general
  dibuja en mosaico, llenando la miniatura, las ventanas de la cinta que no caben en la pantalla.
- Minimizar: la ventana va al espacio especial `special:minimized` (`Super + H`, `hf:minimizar`; también el
  botón de minimizar de la app, evento `minimized`). `Super + Mayús + H` (`hf:restaurar`) trae la última al espacio
  actual. En el dock: clic en la app activa la minimiza, clic en una minimizada (icono atenuado, punto apagado)
  la restaura; clic derecho: con varias ventanas, su lista (clic: ir a ella), y Maximizar / Restaurar tamaño,
  Minimizar / Mostrar, Nueva ventana, Fijar y Cerrar. La rueda sobre una app pasa por sus ventanas; las fijadas se
  reordenan arrastrándolas (las demás se apartan) y una app que se está abriendo late hasta que sale su ventana.
  Alt + Tab lista las minimizadas al final.
- `Super + ↑` ocupa el área útil, `Super + ↓` restaura el tamaño y sitio previos (o vuelve al mosaico si la ventana
  estaba en mosaico), `Super + ← / →` media pantalla (en desplazamiento, columnas).

## Plugins (`sections/Plugins.qml` + `config/tools/plugins.json` + `70-plugins.py`)
- Catálogo en `config/tools/plugins.json`: id, nombre, descripción, repo para `hyprpm add`, nombre en hyprpm,
  categoría, compatibilidad con Hyprland 0.57 y config Lua (`ok` · `probable` · `sin verificar` · `manual`, con una
  nota de por qué, revisada en los README/hyprpm.toml de cada repo) y las opciones que se ajustan desde la app.
  hyprexpo, hyprtrails, hyprwinwrap, xtra-dispatchers y hyprscrolling salieron de hyprland-plugins en mayo de
  2026: HyprExpo (sandwichfarm) y hyprwinwrap (gen3vra) son forks mantenidos; hyprsplit ya es una biblioteca Lua
  (instalación manual).
- Estado con `hyprpm list` (no instalado · instalado · activado · no compiló); los instalados que no están en el
  catálogo también salen. Sin hyprpm: botón «Instalar hyprpm» (paquete aparte desde 0.57).
- Instalar / Recompilar y «Actualizar todos» abren una terminal (`Pkg.runInTerminal`: `hyprpm update` la primera
  vez, `hyprpm add <repo>` si el repositorio no está, `hyprpm enable <plugin> && hyprpm reload -n`); Activar /
  Desactivar / Recargar corren aquí (`hyprpm enable|disable` + `hyprpm reload`) y traducen los errores
  (cabeceras viejas → «Actualizar todos», no compiló, hace falta reiniciar Hyprland…).
- Opciones por plugin → `plugins` = `{}` ({id: {on, …}}; `on` lo sincroniza la app con hyprpm). `70-plugins.py`
  genera el Lua solo para los activados, dentro de `if has(<plugin>)` + `pcall`: con `--verify-config` o sin el
  plugin cargado no se ejecuta (hyprpm carga el plugin y Hyprland relee la config). Colores de la paleta.
  HyprExpo / Hyprspace: atajo Super + Mayús + Tab o
  Super + Tab (sustituye «Vista general»), sin pisar reasignaciones de Ajustes › Teclado ni gestos en uso.
- «Cargar al iniciar» (`pluginsAutoload` = `true`): `hyprpm reload -n` en `autostart.lua` (no en sesiones anidadas).

## Bluetooth, impresoras, usuarios, fecha e idioma, privacidad

| Sección | Qué usa | Claves |
|---|---|---|
| Bluetooth | `Quickshell.Bluetooth` (`services/Bt.qml`: `paired`, `discovered`, `iconFor`, `kindText`); nombre con `bluetoothctl system-alias`; si el dispositivo pide PIN/código, `bluetoothctl --agent KeyboardDisplay pair` en una terminal; enviar archivo con `bluetooth-sendto`/`blueman-sendto`. Sin adaptador: estado de `bluetooth.service`, rfkill, instalar BlueZ | — |
| Impresoras y escáneres | `lpstat`/`lpoptions` (predeterminada por usuario con `lpoptions -d`), `lp` (página de prueba), `cancel`, `pkexec cupsenable/cupsdisable/lpadmin -x`, `system-config-printer` o http://localhost:631, `scanimage -L`, `simple-scan`; instalación de cups, cups-pdf, gutenprint, hplip, nss-mdns, sane… con `Pkg.commands` en terminal | — |
| Usuarios | AccountsService por `busctl` (`SetRealName`, `SetIconFile`), `~/.face` (recortada a 256 px con ImageMagick), `passwd`/`useradd`/`passwd` en terminal, `pkexec gpasswd -a/-d … wheel`, `pkexec userdel [-r]`; inicio automático = bloque `[initial_session]` de `/etc/greetd/config.toml` (copia en `config.toml.antes-autologin`) | — |
| Fecha, hora e idioma | `timedatectl` (`set-ntp`, `set-timezone`, `set-time`, `set-local-rtc`), `localectl set-locale`, `~/.config/locale.conf` (LANG + LC_TIME/NUMERIC/MONETARY/MEASUREMENT/PAPER), añadir idioma = descomentar `/etc/locale.gen` + `locale-gen` (pkexec) | `clock24` (true; `Time.hhmm`/`Time.ampm`/`Time.fmt()`/`Time.fmtHM()`), `weekStart` (1 lunes · 0 domingo · 6 sábado; calendario de la agenda), `worldClocks`, `calendarCollapsed` (false; botón ⌃ de la cabecera del calendario: solo la semana del día elegido, ‹ › pasan de semana) |
| Bloqueo e inicio de sesión | vista previa en vivo del bloqueo (`modules/lock/LockFace.qml`, la misma cara que `Lock.qml`); paletas de Apariencia (repo + `palettes-user.json`) y fondos de la colección (`Wallpapers`) o cualquier imagen (`hq-pickfile`); el login se copia con `hq-greeter-sync --auto` a `/etc/greetd/quickshell/live/greeter.json` (`widgets`, `curtain`, `scene`, tema con la paleta elegida) y «Ver el login» abre el greeter en vista previa (Esc sale) | `lockPalette` (`""` = la del escritorio) · `lockBg` (`fondo`·`desenfocado`·`paisaje`·`color`) · `lockWallpaper` (`""` = el del escritorio) · `lockScene` · `lockDim` (0-80 %) · `lockLayout` · `lockClock` (`fino`·`grueso`·`pequeno`·`oculto`) · `lockWidgets` (`fecha`·`clima`·`musica`·`bateria`·`nomolestar`) · `greeterPalette` · `greeterBg` (`fondo`·`paisaje`) · `greeterWallpaper` (imagen o vídeo; `""` = el del escritorio) · `greeterScene` (`""` = según claro u oscuro) · `greeterCurtain` · `greeterMotion` · `greeterWidgets` (`reloj`·`fecha`·`equipo`·`bateria`·`red`·`teclado`·`energia`; la accesibilidad siempre) |
| Privacidad y seguridad | apps que usan micrófono/cámara/pantalla (enlaces de `pw-dump` + `/proc/*/fd` → `/dev/video*`, cada 3 s); borrar recientes (`recently-used.xbel`), `cliphist wipe`, uso de Spotlight (conserva fijados; Spotlight relee el archivo), papelera, miniaturas; `gsettings org.gnome.system.location enabled` y `org.gnome.desktop.privacy remember-recent-files`; estado de cifrado/arranque seguro/TPM/cortafuegos (el interruptor del cortafuegos está en Red) | `idleLock`, `lockOnSuspend` (true; `85-idle.py` quita `before_sleep_cmd`), `notifyLock`, `weatherIpLocation` (true; si es false y no hay ciudad fija, `Weather` no consulta ipapi/ipinfo) |

Componente: `modules/settings/ui/HoldButton.qml` (acción destructiva: hay que mantenerla pulsada ~0,8 s, con un relleno rojo que avanza; soltar antes la cancela; también con Enter o Espacio mantenidos).

## Dictado y comandos de voz (`sections/Dictado.qml` + `scripts/hq-dictate` + `scripts/hq-voice`)

El dictado es local y **sin IA**. Las órdenes de voz que las reglas no entienden las traduce a una orden conocida una IA local (`voiceLocalAI`); si tampoco, van escritas al asistente (`voiceAiFallback`). No hay conversación por voz con Emma.

| Clave | Por defecto | Qué hace |
|---|---|---|
| `dictationEngine` | `auto` | `auto` = Vosk si están `python-vosk` y el modelo (tiempo real, palabra a palabra); si no, whisper.cpp · `vosk` · `whisper.cpp` (más preciso, por frases) · `hibrido` (Vosk lo provisional, whisper cada frase) · `faster-whisper` |
| `dictationVoskModel` | `vosk-model-small-es-0.42` | modelo de Vosk (39 MB, ~300 MB de RAM); `vosk-model-es-0.42` (1,4 GB) acierta más pero pide varios GB de RAM. Si falta Vosk, la sección ofrece «Instalar» (Arch: `pacman -S python-vosk vosk-api`; otras: `hq-dictate install-vosk`) y se dicta con whisper mientras tanto |
| `dictationModel` | `base` | modelo de whisper.cpp (`tiny` · `base` · `small` · `medium` · `turbo`) |
|  |  | Medido el 2026-11-17 (RX 6600 XT, 14 s de voz; sin ruido / con ruido de fondo): turbo 4 % / 10 % de palabras mal, Parakeet 6 % / 17 %, Nemotron 6 % / 23 %, small 4 % / 25 %. Con turbo, el **híbrido** (Vosk en vivo y turbo corrige la frase) deja una orden corta escrita en ~3 s, Nemotron en ~1,4 s |
| `dictationMode` | `ptt` | `ptt` (mantener) · `toggle` · `continuo` (para tras `dictationSilenceSec` s en silencio) |
| `dictationConvEngine` | `whisper` | motor de la **conversación** con Emma cuando el motor es el híbrido: `whisper` (texto en vivo de whisper: más fiel y con puntuación, ~40 % de GPU mientras hablas) · `igual` (el mismo que el dictado). El dictado no cambia: con whisper no sale mejor y borra ~7 veces más texto en vivo |
| `dictationPauseMs` | `600` | pausa que cierra una frase (Vosk: retardo del fin de frase; whisper: VAD) |
| `dictationLang` / `dictationOutput` / `dictationPrompt` | `es` / `escribir` / `""` | idioma, cómo se entrega el texto (escribe · pega · copia) y vocabulario para whisper |
| `dictationPunct` / `dictationLive` / `dictationMeter` | `true` / `true` / `true` | puntuación y mayúsculas automáticas («coma», «punto y aparte»…) · texto provisional en la píldora · medidor de voz (las barras) en la píldora |
| `dictationWake` / `dictationWakeWord` | `true` / `"Distro"` | «Distro, …» u «oye Distro …» al empezar una frase es una orden. Se valida en Ajustes (una o dos palabras, solo letras). `hq-migrate` cambia «Frijol» (la de antes) por «Distro» si no la habías cambiado |
| `voiceCommands` | `[]` | órdenes propias, antes que las de serie: `{"phrase": "modo cine", "do": "run" \| "app" \| "url" \| "orden", "value": "…"}`; `*` en la frase recoge lo dicho y se usa como `{x}` en `value` |
| `voiceAliases` | `{}` | otras palabras para las órdenes de serie: `{"toca": "reproduce"}` |
| `voiceMusicService` / `voiceAiFallback` | `youtube` / `true` | dónde suena «pon <canción>» · lo que no entienda, al asistente |
| `voiceLocalAI` / `voiceLocalModel` | `true` / `""` | lo que las reglas no entienden lo elige entre las órdenes conocidas un modelo de Ollama de este equipo (nunca la nube ni un comando suyo) · su modelo (vacío: el de Ollama del panel o del respaldo; si no, `gemma4:e4b`) |

«Comprobar» (orden escrita) usa `hq-voice parse` y no ejecuta nada; «Probar una orden» abre el micrófono.

## Notificaciones (`sections/Notificaciones.qml` + `NotifRules.qml`)

Como en GNOME/KDE: «No molestar» (`Notifs.setDnd`) y su horario, avisos emergentes, sonido, pantalla de
bloqueo y una lista por aplicación. Las reglas las aplica `modules/settings/NotifRules.qml` (creado en
`Daemons.qml`) escuchando `Notifs.list` sin tocar `Notifs.qml`: descarta (`n.dismiss()`) los avisos de apps
bloqueadas, quita de los emergentes los de apps sin emergentes y suena con `canberra-gtk-play`/`pw-play`.

| Clave | Por defecto | Qué hace |
|---|---|---|
| `notifyDndSchedule` / `notifyDndFrom` / `notifyDndTo` | `false` / `"22:00"` / `"07:00"` | «no molestar» automático; solo actúa al cruzar el horario (si lo cambias a mano dentro, se respeta) |
| `notifyPosition` | `"auto"` | `auto` (según la barra) · `sup-der` · `sup-centro` · `sup-izq` · `inf-der` · `inf-izq` (`NotificationPopups.qml`) |
| `notifyTimeout` | `6` | segundos de un aviso emergente si la app no pide otro tiempo (cuenta desde que llegó) |
| `notifCompact` | `false` | filas más bajas en el centro de notificaciones: el texto en una línea y sin imágenes (los emergentes no cambian). Al pasar el cursor por un aviso del centro aparece «No mostrar más avisos emergentes de esa app» (pone `popups: false` en `notifyApps`) |
| `settingsTech` | `false` | Ajustes › Acerca › «Detalles técnicos»: en cada sección se ven los comandos, servicios y claves de configuración que hay detrás (por defecto ocultos para que Ajustes sea limpio) |
| `notifySound` / `notifySoundName` | `false` / `"message-new-instant"` | sonido del tema freedesktop al mostrarse un aviso (no con «no molestar» ni `suppress-sound`) |
| `notifyLock` | `true` | número de avisos en la pantalla de bloqueo (nunca el contenido) |
| `notifyApps` | `{}` | `{"<app en minúsculas>": {"allow": false, "popups": false, "sound": false}}` (solo se guardan los `false`); los urgentes siempre salen |

Atajos de «no molestar» (flecha del mosaico en los ajustes rápidos y del botón en el centro de notificaciones,
`modules/notifications/DndPresets.qml`): durante 1 h · hasta esta noche (20:00) · hasta mañana (08:00) · hasta
que lo desactive, con el tiempo que queda (`Notifs.dndLeft`). `Notifs.dndPreset(k)` / `setDndUntil(on, ms)`; la
hora de fin (epoch en ms) se guarda dentro de `~/.local/state/hyprq/dnd` (vacío = sin fin) y un temporizador lo apaga al llegar, también tras reiniciar el shell.
IPC: `notifs dndPreset 1h|noche|manana|siempre|off`, `notifs dndFor <min>`, `notifs dndLeft`.

Apps que han avisado: `~/.local/state/hyprq/notify-apps.json` (`{clave: {name, entry, icon, last, count}}`); «Olvidar» la quita.

## Apps predeterminadas e inicio (`sections/Predeterminadas.qml` + `scripts/hq-defaults`)

Sistema y recuperación ya no tiene apps predeterminadas: enlaza a esta sección.

- Roles: navegador (también `xdg-settings set default-web-browser`), correo, calendario, música, vídeo, fotos,
  PDF, texto, archivos (también `fileManager` → Super + E), comprimidos; cada uno asigna todos sus tipos MIME
  con `xdg-mime default`. Las opciones son las apps instaladas cuyo `MimeType` lo admite; «· recomendada» marca
  la de KDE/Qt (en archivos, FilesQ si está instalado). Terminal → ajuste `terminal`.
- «Usar las recomendadas» = `hq-defaults recommended --force`: Dolphin, Gwenview, Okular, Haruna, Elisa,
  Kate, Ark, KCalc, Partition Manager… solo si están instaladas; el navegador no se toca. La Bienvenida lo ejecuta
  después de instalar el paquete «Esenciales» (ahora las apps básicas de KDE/Qt).
- Inicio: `~/.config/autostart` + `/etc/xdg/autostart` (se ocultan las que el shell ya hace: polkit, llavero,
  bandejas de Plasma, notificadores…). Desactivar una del sistema crea una copia con `Hidden=true`
  (`X-HF-Override`); activarla la borra. «Añadir una app» copia su `.desktop`; «Quitar» solo en las tuyas.
- Hyprland no lanza las apps de inicio XDG: `autostart.lua` ejecuta `hq-defaults autostart-run` al iniciar
  sesión (no en sesiones anidadas) salvo que `autostartApps` sea `false`.

```sh
scripts/hq-defaults list | autostart | recommended [--force] | set <rol> <app.desktop>
scripts/hq-defaults autostart-add|autostart-remove <id> · autostart-set <id> true|false · autostart-run
```

## Apps de KDE/Qt por defecto

KDE/Qt encajan con el tema a través de qt6ct (`QT_QPA_PLATFORMTHEME=qt6ct` en env.lua; el de Plasma solo si no hay
qt6ct): Dolphin es el gestor por defecto (`fileManager`, `HF.files`), `HF.textEditor` prefiere Kate, `HF.taskManager`
Plasma System Monitor, el dock por defecto empieza por Dolphin, Falkon y Kate, y el catálogo tiene la categoría
«Apps de KDE» (Dolphin, Kate, Gwenview, Okular, Haruna, Elisa, Ark, KCalc, Filelight, Partition Manager,
Plasma System Monitor, KBackup, Discover, KDE Connect, KGet, KMail) con las de GNOME como alternativas
(Chrome, Nautilus, Loupe, Papers, Showtime, Decibels, File Roller, Pika Backup, Bazaar, Valent, Parabolic,
Thunderbird…).
Los selectores de archivos usan el portal de GTK o zenity (`scripts/hq-pickfile`), y el móvil va con KDE Connect
(`scripts/hq-phone`: D-Bus `org.kde.kdeconnect`, dispositivos, batería, enviar archivos, hacerlo sonar).

## VPN, escritorio remoto y máquinas virtuales (`scripts/hq-vpn`, `hq-remote`, `hq-vm`)

Cada sección es solo la cara de su script (salida en líneas JSON, la usan también la IA y la terminal). Las
instalaciones y lo que necesita `sudo` se abren en una terminal (`Pkg.runInTerminal`) para que se vea y confirme.

- **Red › VPN** (`sections/Red.qml`): cualquier VPN de NetworkManager. Lista con conectar/desconectar, editar
  (`nm-connection-editor --edit`, o `nmtui`) y eliminar; «Importar archivo…» (.ovpn, .conf de WireGuard, .pcf…
  con zenity → `nmcli connection import`); «Añadir VPN» por tipo (WireGuard, OpenVPN, Cisco AnyConnect,
  GlobalProtect, Fortinet, Juniper/Pulse, L2TP/IPsec, IKEv2/strongSwan, PPTP, SSTP, Cisco VPNC) con el estado de su
  plugin (`/usr/lib/NetworkManager/VPN/*.name`), botón «Instalar» y un formulario rápido (nombre, servidor,
  usuario) o el editor avanzado. **VPN en malla**: Tailscale y ZeroTier (instalar, activar servicio, conectar,
  unirse a una red).
- **VPN de empresa: FortiGate (FortiClient SSL VPN) y GlobalProtect (Palo Alto)** (`ui/VpnCorpForm.qml`). El formulario
  pide servidor/portal, usuario (opcional), autenticación (`password` · `saml` = SSO en el navegador · `cert`), el aviso
  «Pide código 2FA/OTP» y el **programa** («Automático» elige el mejor instalado; `hq-vpn backends <tipo>`):

  | Caso | Automático | Cómo conecta |
  |---|---|---|
  | FortiGate, contraseña/2FA/certificado | NM fortisslvpn › NM OpenConnect (`--protocol=fortinet`) › openfortivpn | NetworkManager, sin sudo |
  | FortiGate, SSO | NM OpenConnect › openfortivpn | como tu usuario: se abre `https://<gw>/remote/saml/start?redirect=1`, `hq-vpn` escucha la vuelta en `127.0.0.1:8020` (como FortiClient con «navegador externo» y `openfortivpn --saml-login`), pide `SVPNCOOKIE` a `/remote/saml/auth_id` y NM levanta el túnel con la cookie (`nmcli connection up … passwd-file`). Con `openfortivpn-webview` instalado, el SSO va en su ventana (sirve aunque el FortiGate no redirija a 8020) |
  | GlobalProtect, contraseña/2FA/certificado | NM OpenConnect (`--protocol=gp`) › gpclient | NetworkManager, sin sudo |
  | GlobalProtect, SSO | NM OpenConnect + gpclient › gpclient | `gpclient connect --cookie-only --browser` (yuezk, GPL-3; sin root en ese modo) y NM con la cookie. Sin gpclient, la ventana web de NetworkManager-openconnect ≥ 1.2.10 si hay agente (nm-applet) |
  | openfortivpn / gpclient «directos» | solo si no hay NM | en una terminal con `sudo` (pppd/tun y DNS global, sin DNS dividido) |

  **Agente de secretos**: hyprq no trae uno. Si hay uno gráfico en marcha (nm-applet, GNOME, Plasma) NetworkManager
  pide en él contraseña, código y certificado. Si no, `hq-vpn up` abre una terminal: `openconnect --authenticate`
  (contraseña, 2FA y aceptar el certificado) y luego NM con la cookie, o `nmcli --ask connection up` (fortisslvpn).
  **Certificado**: antes de conectar se comprueba el del servidor (openssl); si no lo firma una autoridad conocida, la
  fila muestra la huella `pin-sha256` y «Confiar y conectar» (`hq-vpn trust`: se guarda y se pasa como `gwcert`, o como
  `trusted-cert` a fortisslvpn). **Estado** (`hq-vpn list`): `status` connected/connecting/error y `msg` con un error en
  español (certificado, SSO sin terminar en 5 min, servidor que no responde, portal equivocado, credenciales). Lo propio
  de hyprq va en `~/.config/hyprq/vpn.json` (auth, programa, certificado de confianza) y el estado en
  `$XDG_RUNTIME_DIR/hq-vpn/`. **Clientes oficiales**: FortiClient VPN (`forticlient`, `/opt/forticlient`) y GlobalProtect
  (`globalprotect launch-ui`, `PanGPUI`) salen en la lista con «Abrir» si están; no se toca su configuración.
  **Importar**: una copia `.conf` (XML sin cifrar) de FortiClient crea sus SSL VPN (servidor, usuario si no va cifrado,
  SSO); las `.sconf` cifradas y las IPsec no. **Instalar**: `hq-vpn install fortinet|gp` (paquetes en `hq-vpn pkgs`,
  filas `vpn-fortinet`, `vpn-fortinet-sso` y `vpn-globalprotect` de packages.tsv; gpclient: PPA/COPR de yuezk).
  **Sin servidor real** no se ha probado el túnel: sí el flujo con un `nmcli` y un FortiGate falsos
  (`HQ_VPN_NMCLI`, `HQ_VPN_BROWSER`, `HQ_VPN_FAKE_HAVE`, `HQ_VPN_FAKE_CERT`, `--dry-run`, `hq-vpn cmdline`).
- **Escritorio remoto** (`sections/Remoto.qml`; con `app: true` es la app «Conexiones remotas», `modules/apps`): conexiones guardadas en `remoteHosts`
  (`[{name, proto: rdp|vnc|ssh|spice, host, port, user, domain, opts: {fullscreen, dynamicRes, sound, clipboard,
  drives, multimon, gateway}}]`), conexión rápida por URL y clientes. `remoteClient`: `auto|remmina|freerdp|connections`;
  «Automático» = Remmina (recomendado para Windows: RD Gateway, varias pantallas, carpetas, impresoras, sonido, NLA; se le
  pasa un perfil `~/.local/share/hyprq/remmina/<nombre>.remmina` con puerta de enlace, `multimon`, portapapeles,
  sonido y carpeta, conservando la contraseña que guarde Remmina) › FreeRDP 3 (`sdl-freerdp3` › `wlfreerdp3` ›
  `xfreerdp3`: el más rápido, sin interfaz; se usa primero si hay contraseña en el llavero) › Conexiones (la más sencilla,
  sin puerta de enlace: avisa si la conexión la necesita). TigerVNC es solo VNC. `HQ_REMOTE_DRY_RUN=1` imprime la orden. Las contraseñas nunca van a
  settings.json: el cliente las pide o se guardan en el llavero (`secret-tool`, servicio `hyprq-remote`) y
  se pasan a FreeRDP por stdin (`/args-from:stdin`). **Compartir**: VNC con wayvnc (`vncListen`, `vncPort`,
  `vncOutput`; `vncListen` = `"127.0.0.1"` por defecto). Sin contraseña wayvnc nunca escucha en la red: `hq-remote
  server start` se queda en 127.0.0.1 y avisa, y «Toda la red» pide antes poner la contraseña (el mosaico de los
  ajustes rápidos dice «Solo este equipo» o «Red · con contraseña»). «Pedir usuario y contraseña» genera `~/.config/wayvnc/config` con TLS y RSA-AES. **Entrar desde Windows
  (RDP)**: hypr-rdp (AUR) comparte esta misma sesión por RDP (mstsc). `rdpServer` (se arranca al iniciar sesión,
  `hq-remote rdp boot`), `rdpListen` (`"tailscale"` por defecto: solo la IP de Tailscale · `"red"` · `"local"`),
  `rdpOutput` (`""` = la principal o, si no está conectada, la más grande · nombre · `"virtual"` = una pantalla
  nueva para la conexión), `rdpPort` (3389). Usuario: el tuyo; contraseña propia de RDP en
  `~/.config/hypr-rdp/password` (600, `hq-remote rdp password`): sin ella nunca se arranca, porque hypr-rdp sin
  credenciales deja entrar a cualquiera. Corre como unidad de usuario `hq-rdp` (se reintenta cada 10 s si Tailscale
  aún no está conectado). **RustDesk** (`hq-remote rustdesk status|portal`): necesita el portal RemoteDesktop
  (`hq-remote rustdesk portal` instala xdph con la PR #448) y el servicio `rustdesk`; la primera conexión se acepta en
  el equipo marcando «recordar»; `hq-remote rustdesk instalar` pone `rustdesk-bin` (AUR) y activa el servicio.
  AnyDesk no acepta conexiones entrantes en Wayland (solo Xorg): sirve para conectarte tú a otros equipos.
  **Entrar por SSH** (`hq-remote acceso status|on|off [--sin-lan]`): activa sshd, el cortafuegos (ufw: entrante
  denegado salvo 22 y 3389 por `tailscale0` y 22 desde tu red local; o firewalld con una zona `tailscale`) y Tailscale
  (`tailscale up` si no está conectado).
- **Máquinas virtuales** (`sections/Virtualizacion.qml`; con `app: true` es la app «Máquinas virtuales», `modules/apps`, con tus máquinas y contenedores): requisitos (VT-x/AMD-V y `/dev/kvm`, QEMU + libvirt,
  socket de libvirt, grupo `libvirt`, Cockpit + cockpit-machines y `cockpit.socket`), «Instalar Cockpit + Máquinas»
  (paquetes por distro, activa los servicios, te añade al grupo y arranca la red `default`), «Abrir Cockpit»
  (`cockpitUrl`), GNOME Boxes, virt-manager, virt-viewer, lista de máquinas (`virsh`, `qemu:///system` solo si
  estás en el grupo, para no disparar polkit) como tarjetas (`ui/VmCard.qml`): captura de la pantalla cada 12 s,
  estado, vCPU y RAM, encender/pantalla/pausar/reanudar/reiniciar/apagar/forzar apagado y, en «Más», arranque
  automático, disco ISO (las `.iso` de Descargas y `~/ISOs`) e instantáneas (crear, volver, borrar); y contenedores
  (Podman, Distrobox, BoxBuddy) con «Nuevo contenedor».
  También lista las **QEMU sueltas** (sin libvirt): cada carpeta de `~/vm/` (`HQ_VM_DIR`) con un `.qcow2`; si está
  encendida con `-qmp unix:<carpeta>/qmp.sock,server`, se controla por QMP (captura, pausar, reanudar, reiniciar,
  apagar, forzar). Para encenderla desde la app, su comando va en `~/.config/hyprq/vms.json`:
  `{"win11": {"start": "/ruta/run.sh", "rdpUser": "usuario", "sshUser": "usuario"}}` (los usuarios son opcionales).
  Sin pantalla propia, se entra con **Escritorio (RDP)** (Windows: abre en caliente un puerto de este equipo, solo
  127.0.0.1, hacia el 3389 de la máquina con `hostfwd_add` sobre su `-netdev user`, y conecta con `hq-remote`) o
  **Terminal (SSH)** si ya reenvía el 22; además **Ctrl+Alt+Supr**, la captura en grande al pulsarla, sus puertos,
  su carpeta e instantáneas internas del qcow2 (`savevm`/`loadvm`/`delvm`, con la máquina encendida; si QEMU no
  puede, p. ej. por la UEFI o el TPM, se ve su error). Sin ISO ni arranque automático.

```sh
scripts/hq-vpn list | plugins | mesh | up|down|delete|edit <uuid|nombre> | import [archivo] [tipo]
scripts/hq-vpn add <tipo> <nombre> <servidor> [usuario] | create <tipo> | install <tipo|editor|tailscale|zerotier>
scripts/hq-vpn add fortinet|gp <nombre> <servidor> [usuario] --auth password|saml|cert [--otp] [--backend …] [--cert f] [--realm r]
scripts/hq-vpn backends fortinet|gp | cmdline <vpn> | trust <vpn> | official | open-official forticlient|globalprotect   (--dry-run)
scripts/hq-remote list | clients | connect <nombre|rdp://usuario@equipo> | secret set|clear <nombre>
scripts/hq-remote server status|start|stop|auth [usuario]|noauth
scripts/hq-vm status | list | start|shutdown|destroy|pause|resume|reboot|console <vm> [uri] | shot <vm> <uri>
scripts/hq-vm autostart <vm> <uri> on|off | snap|snaps|revert|snapdel <vm> <uri> [instantánea] | iso <vm> <uri> <ruta|eject> | isos
scripts/hq-vm install cockpit|virtmanager|boxes|viewer|containers|boxbuddy
scripts/hq-vm enable cockpit|libvirt|group|network | containers | box create <nombre> <imagen> | box enter|stop|rm <nombre>
```

## Ratón y panel táctil, pantallas, sonido y energía (segunda tanda)

| Sección | Qué usa | Claves |
|---|---|---|
| Ratón y panel táctil (`Raton.qml`, `20-input.py`) | `input.sensitivity`, `accel_profile`, `left_handed`, `natural_scroll`, `scroll_factor`, `misc.middle_click_paste`; touchpad `tap_to_click`, `tap_and_drag`, `natural_scroll`, `disable_while_typing`, `clickfinger_behavior`, `scroll_factor`; velocidad y `scroll_method` del touchpad con `hl.device` (nombres guardados + `hl.get_devices()` al cargar); tableta `input.tablet.output` / `left_handed`; OpenTabletDriver (AUR) | `mouseSpeed` (-1…1), `mouseAccel` (adaptive·flat), `leftHanded`, `mouseNatural`, `mouseScroll`, `middlePaste`, `touchpadSpeed`, `tapAndDrag`, `touchpadScroll` (2fg·edge), `clickMethod` (areas·clickfinger), `touchpadScrollFactor`, `touchpadNames`, `tabletOutput`, `tabletLeftHanded` `tapToClick`, `naturalScroll`, `disableWhileTyping` |
| Pantallas | `transform` por monitor (girar con «¿Se ve bien?» y vuelta atrás a los 15 s), pantalla principal → espacios 1–10 (`hq/workspaces.lua`) y `Shell.primaryScreen`, identificar 3 s | `monitors[*].transform`, `primaryMonitor` |
| Sonido | salida y entrada con icono según el tipo (altavoces, auriculares —puerto activo de `pactl -f json list sinks`—, HDMI, Bluetooth, USB, webcam) y volumen por app con icono, deslizador y silencio: piezas compartidas `components/AudioDevices.qml` y `AudioStreams.qml` (también en los ajustes rápidos: flecha junto al volumen, o clic derecho en el altavoz de la barra → `Shell.open("ajustes", "audio")`); balance (`Audio.balance` / `setBalance`, volúmenes por canal), sobreamplificar (`Audio.maxVolume` 1,5 y la tecla de volumen con `wpctl -l 1.5` en `60-binds.py`), perfil de cada tarjeta (`pactl set-card-profile`), sonidos del sistema (apaga los del pomodoro y de los avisos; `gsettings org.gnome.desktop.sound event-sounds`) | `overAmplify`, `systemSounds` |
| Energía | tapa (con batería / con cargador) y botón de encendido → `/etc/systemd/logind.conf.d/hyprq.conf` (pkexec, `systemctl kill -s HUP systemd-logind`); «Mostrar el menú de apagado» = `HandlePowerKey=ignore` + `XF86PowerOff` → `hf:energia` (`20-input.py`); hibernación (`CanHibernate`); salud y ciclos de la batería (`/sys/class/power_supply/BAT*`, o `$HQ_POWER_SUPPLY` para pruebas) con historial diario (`modules/settings/BatteryLog.qml` → `~/.local/state/hyprq/battery-history.json` `[{d, health, full, cycles}]`, línea en la tarjeta); límite de carga 80/90/100 % (pkexec escribe `charge_control_end_threshold` —baja `…start_threshold` si estorba— y deja `/etc/udev/rules.d/99-hyprq-charge.rules`; 100 % la quita; sin pkexec, en una terminal con sudo) | `powerKey`, `chargeLimit` (100) |
| Productividad › Agenda (`ui/IcsCalendars.qml`) | calendarios .ics de la agenda: añadir URL (https/webcal) o archivo, nombre, color (token del tema o `#RRGGBB`), quitar, «Actualizar ahora», estado por calendario (eventos o error de curl en español) y hora de la última sincronización (`Events.status`, `Events.lastSync`) | `calendarIcs` = `[{url, name, color}]` (sigue aceptando solo la URL como texto) |
| Escritorio y gestos (`ui/WsNames.qml`) | nombre e icono/emoji de los espacios 1–10; la barra (`bar/Workspaces.qml`) muestra «icono nombre» en horizontal (icono o número en vertical) y la vista general los usa | `wsNames` = `{}`, `wsIcons` = `{}`, `wsBarNames` = `false`, `wsNumerals` = `"japonesa"`, `wsShowAll` = `true` |

## Índice del resto de claves
Claves de `config/defaults/settings.json` que no salen en las tablas de arriba, con su valor por defecto,
agrupadas por la sección de Ajustes que las cambia. Los controles leen el mismo valor por defecto que este archivo.

| Sección | Claves |
|---|---|
| sin control en Ajustes | `weatherLat` / `weatherLon` = `""` (los pone solos «Ciudad del clima» al buscar la ciudad; vacíos = ubicación por IP) · `printerKind` = `"auto"` · `printerApiKey` = `""` |
| Accesibilidad | preajustes «Alto contraste» (`highContrast` + `reduceTransparency`) y «Texto grande» (`fontScale` = `1.25`) · `highContrast` = `false` (hq-apply `fix_contrast`: texto ≥ 7:1, `o`/`ov` más marcados, Aurora sin vidrio, bordes en Material; 10-look.py: bordes de 2 px) · `reduceTransparency` = `false` · `reduceMotion` = `false` · `holdToConfirm` = `true` (`false`: borrar, vaciar y quitar se confirman con un clic en vez de mantener pulsado) · `kbRepeatDelay` = `250` · `screenReader` = `false` · `magnifier` = `false` · `osk` = `false` · `visualBell` = `false` · `monoAudio` = `false` |
| Acerca | `syncMethod` = `"git"` · `syncApps` = `true` · `syncWallpapers` = `false` |
| Apariencia | `colorMode` = `"elegir"` · `palette` = `"oxocarbon"` · `themeMode` = `"oscuro"` (`auto` = Automático) · `themeSchedule` = `"horas"` (`horas`: claro de `lightFrom` a `lightTo`; `sol`: del amanecer al atardecer de `services/Sun.qml`, el mismo que la luz nocturna; hq-apply `sun_times` hace el mismo cálculo) · `lightFrom` = `7` · `lightTo` = `19` · `fontFamily` = `"Inter"` (Tipografía: familias de `fc-list`; con `themeApps` también gsettings `font-name`) · `fontScale` = `1.0` (Tamaño del texto; con `themeApps` también `text-scaling-factor`) · `animado` = `true` · `animPreset` = `"fluido"` · `animSpeed` = `1.5` · `shadows` = `"suaves"` · `activeBorder` = `"sutil"` · `wallpaperRotateMin` = `0` · `wallpaperRandom` = `false` · `wallpaperHora` = `false` · `uiScale` = `1.0` · `wallpaperOnStart` = `false` |
| Barra | `barModules` = `["espacios", "titulo", "musica", "clima…` (`titulo`: iconos de las ventanas del espacio activo con el consumo de cada una; `musica`: la onda de audio) · `barBehavior` = `"siempre"` (solo la pantalla principal; las demás llevan siempre la barra sencilla, con sus espacios y el consumo de los programas del espacio activo, y se retraen) |
| Widgets de la barra | `barModules` (encendidos: `clima`, `recursos`, `impresora`, `bongo`, `pomodoro`, `cafeina`, `portapapeles`, `atajos`, `ia`, `ajustes`, `propio:<id>`; de fábrica sin `pomodoro` (está en el centro de control › Herramientas) ni `atajos` (la chuleta ya sale con `Super + /`); `ia` es el botón de Emma (una flor de sakura), con el dictado y las órdenes de voz dentro de su panel) · `barOrder` = `{izquierda: [], derecha: []}` (isla y orden; los que no salen, a la derecha en el orden de fábrica; `sep:<id>` = separador puesto a mano, quita el automático de al lado) · `barActions` = `{<id>: {rclick, up, down}}` (órdenes propias de clic derecho y rueda) · `barCustom` = `[{id, name, cmd, interval, icon, click, rclick}]` (widgets propios: `sh -c cmd` cada `interval` s; texto o JSON `{text, icon, tooltip}`) · `barWeatherText` = `false` · `barStatsStyle` = `"texto"` · `barStatsShow` |
| Energia | `blurOnBattery` = `true` · `idleSuspend` = `0` · `gpuMode` = `"auto"` · `lowBatterySaver` = `true` · `autoBrightness` = `false` · `idleDim` = `2` · `idleScreenOff` = `5` |
| Enfoque | `pomodoroFocus` = `25` · `pomodoroBreak` = `5` · `pomodoroLong` = `15` · `pomodoroCycles` = `4` · `focusHideBar` = `true` · `focusNoGaps` = `true` · `focusDimOthers` = `true` (con varias pantallas, oscurece las que no tienen el foco mientras dura el modo; `Focus.qml`) · `focusAutoBreak` = `true` · `focusSound` = `true` · `focusBlock` = `[]` |
| Escritorio | `deskSort` = `"tipo"` · `deskIcons` = `"no"` · `deskIconsSide` = `"izquierda"` (`derecha`: iconos clásicos y panel ordenado a ese lado; el panel además se arrastra) · `deskWidgets` = `false` (widgets de Super + G sobre el escritorio, en la capa inferior) · `deskWidgetsAt` = `{}` (tamaño de cada bloque en `deskScale` = `{}`, de 0,6 a 1,6, con el tirador de su esquina o el menú) (pantalla y espacio de cada widget, `{widget: {mon, ws}}`, `ws` 0 = en todos; sin entrada, la principal; se cambia con clic derecho sobre el widget) · `deskLayout` = `{}` (dónde se ha dejado cada bloque del escritorio al arrastrarlo, `{pantalla: {bloque: [columna, fila]}}` en celdas de 24 px; `iconos` es el panel ordenado; `modules/desktop/DeskCanvas.qml`) · `deskWidgetsPos` = `"sup-der"` (`sup-izq` · `inf-der` · `inf-izq`) · `deskWidgetsList` = `["calendario", "proxima", "zonas"]` · `weatherCity` = `""` · `printerUrl` = `""` · `hotCorners` = `{"tl": "vista", "tr": "ninguna", "bl"…` · `hotCornerDelay` = `150` · `gesture3Up` = `"vista"` · `gesture3Down` = `"escritorio"` · `gesture4Up` = `"spotlight"` · `gesture4Down` = `"notificaciones"` · `gestureInertia` = `true` (un deslizamiento rápido de 3 dedos cambia de espacio aunque sea corto: `gestures.workspace_swipe_min_speed_to_force` 15 y `cancel_ratio` 0,3; sin ella, 0 y 0,5) |
| Escritorio y dock (Desktop.qml, Dock.qml) | `deskOrder` = `{"tipo": ["Carpetas", "Imágenes", "Otros"]}` · `dockApps` = `[]` · `dockBehavior` = `"auto"` · `dockInTiling` = `false` · `dockOnTop` = `false` · `dockPos` = `"auto"` |
| Fondos | `wallpaperTransition` = `"fundido"` · `wallpaperNoFullscreen` = `true` · `wallpaperMotion` = `true` · `wallpaperMotionKind` = `"video"` · `wallpaperFps` = `60` · `wallpaperPauseOn` = `["fullscreen", "juego", "foco"]` |
| IA | `aiProvider` = `"ollama"` · `aiModel` = `"gemma4:e4b"` · `aiEndpoint` = `""` · `aiKeyEnv` = `"HQ_AI_KEY"` · `aiMemory` = `true` (recuerdos y resumen de la conversación anterior, solo con modelo local; docs/IA.md) · `aiDayBrief` = `true` (saludo del día en el panel vacío) · `aiContextWindow` = `true` · `aiContextClipboard` = `true` · `aiContextCapture` = `true` · `aiTerminal` = `true` · `aiControlShell` = `true` · `aiScreenControl` = `true` (usar la pantalla: la consulta `ui` analiza la pantalla con `scripts/hq-screen` —OCR y elementos numerados, Set-of-Mark— y la acción `pointer` señala con un cursor fantasma, `modules/puntero/Puntero.qml`, y hace clic, escribe, pulsa teclas o desplaza con un puntero virtual de Wayland; siempre se confirma) · `aiConfirm` = `true` · `aiSpotlight` = `true` · `aiHistory` = `true` · `aiHistoryDays` = `30` (0 = siempre; las instalaciones de antes de 0.9.58 conservan 0; `hq-ai` borra las conversaciones más viejas al hablar) · `aiRedactSecrets` = `true` (filtro de secretos de `hq-ai redact`) · `aiModelQuick`/`aiModelVision` = `""` (el general) · `aiFallbackProvider`/`aiFallbackModel` = `""` (respaldo) · `aiFallbackWait` = `8` (se espera el triple al principal antes de saltar al respaldo; en las CLI, el doble y en total) · `aiCli` = `""` (con `aiProvider` = `cli`, qué IA de terminal instalada responde: por ahora solo `llm`; las detecta `hq-ai clis`) · `aiHandoff` = `"auto"` (botón «Seguir en … ↗» del panel: `off`, un destino de `hq-ai handoff-targets` o `custom` con `aiHandoffCmd` y `aiHandoffLabel`; ver docs/IA.md) · `aiOllamaCtx` = `32768` (contexto de Ollama; las instrucciones ya ocupan ~2.400 tokens; con gemma4:e4b son 5,3 GB de VRAM) · `aiThink` = `false` (chip «Pensar» del panel: Ollama piensa antes de responder, nunca por voz) · `aiLocalOnly` = `false` (solo Ollama) · `aiVoice` = `false` (leer en voz alta: Emma, voz local Piper, lee los avisos urgentes, `aiAnnounceUrgent`, y el saludo al entrar, `aiAnnounceGreet`; no conversa) · `privateApps` = gestores de contraseñas (clases de ventana; con una delante el asistente no lee ventana, pantalla ni portapapeles). Asistente de IA tiene pestañas: Asistente, Privacidad (`sections/IAPrivacidad.qml`, con el registro de `hq-ai log` y Deshacer), Recetas (`sections/IARecetas.qml`: `hq-ai recipes`/`recipe <id>`/`recipe-save`/`recipe-remove`, las propias en `~/.local/share/hyprq/ai-recetas.json`; salen en Spotlight con el grupo `recetas` de `spotlightGroups`), Dictado y Panel lateral y PiP (`under: "ia"`; sus claves de sección siguen valiendo en enlaces) |
| Panel | `pipSize` = `"pequeno"` · `pip` = `true` · `pipMargin` = `4` · `pipOpacity` = `1.0` · `pipAllWs` = `true` · `pipHoverControls` = `true` · `pipFadeNear` = `false` · `sidePanelApps` = `["ia"]` · `sideWidth` = `"cuarto"` · `sideSide` = `"izquierda"` · `sidePanelPinned` = `false` (chincheta de la cabecera o «Fijar el panel»: el panel pasa a formar parte del mosaico en la pantalla principal; una capa invisible `hq-ia-zone` reserva su franja como zona exclusiva y las ventanas se apartan; sigue abierto en todos los espacios, Esc no lo cierra, se aparta con una ventana a pantalla completa y en el modo sin distracciones; Super + A y la × lo esconden en la sesión —`Shell.sideHidden`— y Super + A lo vuelve a mostrar fijado) |
| Pantallas | `nightLight` = `"off"` · `nightTemp` = `5500` (2500–6500 K; al arrastrar se previsualiza con hyprsunset y al soltar se guarda y se vuelve al estado anterior) · `sunAuto` = `true` (amanecer/atardecer con la ecuación de NOAA a partir de la ubicación del clima: `weatherLat`/`weatherLon` o la última por IP en `~/.cache/hyprq/weather.json`) · `sunset` = `"19:00"` · `sunrise` = `"07:00"` (a mano, o si no hay ubicación) · `nightFrom` = `"22:00"` · `nightTo` = `"07:00"` |
| Sistema | `updatesSnapshot` = `true` · `updatesMode` = `"avisar"` · `updatesFlatpak` = `true` · `updatesFirmware` = `true` |
| Sonido | `noiseSuppression` = `false` · `audioAutoSwitch` = `true` · `musicLyrics` = `false` (pedir la letra de lo que suena a lrclib.net con el artista, el título y la duración: `services/Lyrics.qml`; se activa a mano porque manda fuera lo que escuchas; en el panel de música, desplazándose con la línea que suena en el centro) |
| Teclado | `kbRepeatRate` = `35` |
| Productividad (pestañas Enfoque, Spotlight (`spotlightGroups`, `spotlightOrder` = `[]` por relevancia, `webSearch` = `"duckduckgo"` o una URL con `%s`), Portapapeles y Agenda; `under: "enfoque"`. Tareas y Alarmas son apps aparte) | `clipboardAutoPaste` = `true` · `clipboardClearOnLogin` = `false` · `clipMaxItems` = `750` · `clipExpireDays` = `30` (0 = nunca; las instalaciones de antes de 0.9.58 conservan 0; los aplica `scripts/hq-clip store`, que también descarta lo copiado en `privateApps`) · `calendarCollapsed` · `alarms`. Tareas: `~/.local/share/hyprq/tasks.json` (`services/Tasks.qml`; `+texto` en Spotlight; acción `task` de `hq-ai`) |
| Widgets | `widgets` = `["clima", "sistema", "notas"]` (disponibles: `clima`, `impresora`, `sistema`, `agenda`, `pomodoro`, `notas`, `reproductor`, `galeria` (carrusel de las imágenes de `galleryDir` = `""`: tus fondos o `~/Imágenes`, sin subcarpetas), `calculadora`, `reloj`, `monitor`, `procesos`, `volumen`, `tareas`, `temporizador`, `red`, `calendario` (mes con punto en los días con eventos), `proxima` (próxima reunión con cuenta atrás y «Unirse») y `zonas` (hasta tres relojes de `worldClocks`)) |
