# Migrar a hyprQ
 
 hyprQ se ejecuta como una sesión aparte, así que puedes probarlo sin romper tu escritorio actual.
 
 ## Desde Omarchy
 
 Omarchy y hyprQ comparten Hyprland y Quickshell, pero son proyectos distintos.
 
 ### Ajustes
 
 - hyprQ no lee `~/.config/omarchy/`. Copia los valores que quieras a `~/.config/hyprq/settings.json`.
 - Los temas `colors.toml` de Omarchy se pueden importar con `hq-plugin theme`.
 - Los plugins de Omarchy se pueden añadir con `hq-plugin add`.
 
 ### Apps predeterminadas
 
 hyprQ prioriza apps KDE/Qt por defecto (Dolphin, Kate, Falkon, Okular…). Omarchy usa otras elecciones. Revisa:
 
 ```bash
 hq-defaults list
 ```
 
 ### Atajos
 
 Omarchy usa `Super + Espacio` para su menú y `Super + K` para buscar atajos. hyprQ usa `Super + Espacio` para Spotlight y `Super + /` para la chuleta. Revisa [`docs/BINDS.md`](BINDS.md).
 
 ### Plugins
 
 Los plugins de Omarchy funcionan parcialmente. Lee [`docs/PLUGINS-OMARCHY.md`](PLUGINS-OMARCHY.md) para saber qué se soporta y qué no.
 
 ## Desde otro rice de Hyprland
 
 1. Haz una copia de tu configuración actual:
    ```bash
    cp -r ~/.config/hypr ~/.config/hypr.bak
    ```
 2. Instala hyprQ sin tocar tus configs:
    ```bash
    git clone https://github.com/fsanchezlme97-ui/hyprq ~/hyprq
    cd ~/hyprq
    ./install.sh --no-deps --no-system --no-session
    ```
 3. Prueba en modo anidado:
    ```bash
    hq-session --nested
    ```
 4. Si te gusta, cierra tu sesión actual y elige «Hyprland (hyprQ)» en el gestor de inicio.
 
 ## Desde GNOME o KDE
 
 hyprQ no reemplaza tu sesión de GNOME/KDE. Al instalarlo se añade una entrada de sesión adicional. Puedes seguir usando GNOME/KDE cuando quieras.
 
 Si vienes de KDE, muchas apps predeterminadas ya te resultarán familiares (Dolphin, Kate, Konsole, Okular…).
 
 ## Desde Windows o macOS
 
 hyprQ no intenta imitar Windows ni macOS. Es un escritorio tiling con barra propia. Antes de migrar:
 
 1. Prueba `hq-session --nested` dentro de tu sesión actual.
 2. Lee [`docs/BINDS.md`](BINDS.md) para ver los atajos principales.
 3. Configura el asistente (`Super + A`) si quieres ayuda para personalizar.
 
 ## Notas generales
 
 - hyprQ **nunca toca** `~/.config/hypr`, `~/.config/quickshell` ni `~/.config/matugen` de tu usuario. Tus configs anteriores siguen ahí.
 - Si algo falla, usa `hq-doctor` y revisa [`docs/TROUBLESHOOTING.md`](TROUBLESHOOTING.md).
