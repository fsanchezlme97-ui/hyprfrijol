# Scripts de hyprQ

Cada función de hyprQ tiene un script o comando que funciona solo. Quickshell es solo la cara visual. Así la IA, los atajos y la terminal usan lo mismo.

## Sesión y shell

- **hq-session** — arranca Hyprland con la configuración de hyprQ. También modo anidado (`hq-session --nested`).
- **hq-shell** — arranca Quickshell (fondo, barra, paneles) y lo mantiene vivo.
- **hq-lock** — bloquea la sesión con la pantalla de bloqueo de hyprQ.

## Apariencia y temas

- **hq-apply** — aplica los ajustes de `settings.json` y genera el tema, `settings.lua` y colores de hyprlock.
- **hq-theme** — cambia el tema desde terminal.
- **hq-wallpaper** — cambia el fondo y regenera los colores con matugen.
- **hq-wallhaven** — busca y descarga fondos de Wallhaven.
- **hq-unsplash** — busca y descarga fondos de Unsplash con crédito.
- **hq-greeter-sync** — copia el tema actual al login (greetd).
- **hq-sunset** — luz nocturna (hyprsunset) para esta sesión.

## Productividad

- **hq-capture** — capturas y grabaciones de pantalla (zona, pantalla, OCR, traducción, IA).
- **hq-clip** — guarda lo copiado en el historial (cliphist).
- **hq-download** — cola de descargas de vídeo, audio, imágenes y archivos (yt-dlp, gallery-dl, aria2c).
- **hq-jobs** — procesos en curso del centro de notificaciones (copias de las apps de KDE, descargas del navegador, actualizaciones e instalaciones); avisa al empezar y al terminar.
- **hq-fileact** — acciones sobre archivos: IA, firmar, convertir, etc.
- **hq-firmar** — abre «Firmar documentos» con un PDF o imagen.
- **hq-pickfile** — selector de archivos para scripts.
- **hq-tareas** — abre/añade tareas.

## IA y voz

- **hq-ai** — asistente de hyprQ. Lo usan el panel lateral, Spotlight «?» y `hq-mcp`.
- **hq-mcp** — servidor MCP: expone la API del shell a Claude Code u otros clientes.
- **hq-dictate** — dictado local y comandos de voz.
- **hq-voice** — órdenes de voz (integración con el asistente).
- **hq-screen** — control de pantalla para la IA: OCR, cursor fantasma, clic, teclas.

## Audio y dispositivos

- **hq-audio** — cambia de puerto de audio (auriculares, altavoces, Auto-Mute).
- **hq-devices** — memorias USB, tarjetas SD e imágenes de disco (montar, expulsar).
- **hq-caffeine** — modo cafeína: evita apagado/ Bloqueo por inactividad.

## Sistema y mantenimiento

- **hq-update** — actualiza hyprQ por versiones etiquetadas (git tags).
- **hq-updates** — centro de actualizaciones del sistema (pacman, flatpak, fwupd).
- **hq-deps** — dependencias de hyprQ por función.
- **hq-doctor** — diagnóstico copiable para pedir ayuda.
- **hq-safe** — modo seguro y recuperación.
- **hq-remove-gtk** — quita apps GTK/GNOME instaladas por defecto.
- **hq-migrate** — limpia lo que dejaron funciones y ajustes retirados.
- **hq-vm** — máquinas virtuales y contenedores.
- **hq-vpn** — VPN de NetworkManager, FortiGate y GlobalProtect.
- **hq-remote** — escritorio remoto (RDP, VNC, SSH, SPICE).

## Utilidades de barra y widgets

- **hq-bongo** — escucha el teclado para el gato bongo de la barra.
- **hq-launch** — abre la primera app instalada de una lista.
- **hq-oslogo** — logo del sistema operativo para la barra.

## Apps y catálogo

- **hq-apps** — catálogo de apps por nivel (`serie`, `productividad`, `destacada`, `creativa`, `experimental`).
- **hq-appfile** — ruta, paquete y desinstalación de una app desde su `.desktop`.
- **hq-defaults** — apps predeterminadas (xdg-mime) y autostart.
- **hq-plugin** — carga plugins de Omarchy compatibles.

## Otros

- **hq-perfil** — perfiles de equipo (GPU/CPU) para asistente y dictado.
- **hq-phone** — integración con el móvil (Valent/KDE Connect).
- **hq-sign** — firma de documentos (backend).
- **hq-wine** — utilidades para apps de Windows/Wine.

---

Para la ayuda completa de un script, todos aceptan `--help` (o `-h`). Ejemplo:

```bash
hq-ai --help
hq-capture --help
hq-deps --help
```

Para usar un script sin instalarlo en `PATH`:

```bash
cd ~/hyprq
./scripts/hq-doctor
```
