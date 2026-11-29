pragma Singleton
// Rutas compartidas por todo el shell
import QtQuick
import Quickshell

Singleton {
    readonly property string home: Quickshell.env("HOME")
    readonly property string state: home + "/.local/state/hyprq"
    readonly property string userDir: home + "/.config/hyprq"
    readonly property string cache: home + "/.cache/hyprq"
    readonly property string root: Quickshell.env("HQ_ROOT") || Quickshell.shellPath("../..").replace(/\/$/, "")
    readonly property string scripts: root + "/scripts"
    readonly property string assets: root + "/assets"
    readonly property string pictures: home + "/Imágenes"

    function script(name: string): string { return scripts + "/" + name; }
    // Prefijo para procesos que no acaban solos (escuchas, bucles): mueren con el shell aunque este caiga o se
    // reinicie (antes `nmcli monitor` y `hq-devices watch` quedaban huérfanos en cada reinicio)
    readonly property var reaper: ["setpriv", "--pdeathsig", "TERM", "--"]
}
