pragma Singleton
// Red (NetworkManager vía nmcli): estado de Wi-Fi, red actual e intensidad. Se refresca con los avisos de
// `nmcli monitor` y al instante tras cambiar algo; la señal del wifi, cada 30 s. Para la lista de redes usa Net.scan() → Net.networks.
import QtQuick
import Quickshell
import Quickshell.Io
import ".."

Singleton {
    id: root
    property bool wifiEnabled: true
    property bool connected: false
    property string ssid: ""
    property int signal: 0
    property string type: ""          // "wifi" | "ethernet" | ""
    // Icono de la barra: cable (tachado sin conexión) o wifi con los arcos según la señal (tachado si no hay)
    readonly property string icon: type === "ethernet" ? (connected ? "ethernet" : "ethernet_off")
        : !wifiEnabled || !connected ? "wifi_off" : signal < 34 ? "wifi_1" : signal < 67 ? "wifi_2" : "wifi"
    property var networks: []         // [{ ssid, signal, secure, active }]
    // Portal cautivo (hoteles, aeropuertos…): NetworkManager dice «portal» cuando la red pide iniciar sesión.
    // Al detectarlo avisa una vez con una notificación; openPortal() abre una página http que el portal intercepta.
    property bool portal: false
    function openPortal(): void { Quickshell.execDetached(["xdg-open", "http://neverssl.com"]); }
    onPortalChanged: if (portal) Quickshell.execDetached(["sh", "-c", 'a=$(timeout 6h notify-send -a Red -i network-wireless -A abrir="Abrir la página de acceso" "Esta red pide iniciar sesión" "Abre la página del portal para conectarte a internet."); [ "$a" = abrir ] && xdg-open http://neverssl.com']);

    // Un aviso que llega mientras se lee el estado no se pierde: se vuelve a leer al terminar
    property bool again: false
    function refresh(): void { if (status.running) again = true; else status.running = true; }
    function setWifi(on: bool): void { Quickshell.execDetached(["nmcli", "radio", "wifi", on ? "on" : "off"]); wifiEnabled = on; later.restart(); }
    function scan(): void { scanner.running = true; }
    function connect(ssid: string, password: string): void {
        Quickshell.execDetached(password ? ["nmcli", "device", "wifi", "connect", ssid, "password", password]
                                         : ["nmcli", "device", "wifi", "connect", ssid]);
        later.restart();
    }

    // Cambios de conexión al momento por `nmcli monitor` (sin sondear); la intensidad de la señal no avisa, así que
    // con wifi se lee cada 30 s con un solo nmcli (antes el estado entero: sh y cuatro nmcli) y de la última
    // búsqueda de redes, sin pedir otra. Con cable la señal no cambia: basta con lo que avisa `nmcli monitor`
    Component.onCompleted: refresh()
    Timer { interval: 30000; running: root.type === "wifi" && root.connected; repeat: true; onTriggered: sig.running = true }
    Process {
        id: sig
        command: ["nmcli", "-t", "-f", "ACTIVE,SIGNAL", "device", "wifi", "list", "--rescan", "no"]
        stdout: StdioCollector {
            onStreamFinished: {
                const w = text.split("\n").find(x => x.startsWith("yes:"));
                const n = w ? parseInt(w.split(":")[1]) : NaN;
                if (!isNaN(n)) root.signal = n;
            }
        }
    }
    Timer { id: later; interval: 1500; onTriggered: root.refresh() }
    Timer { id: soon; interval: 400; onTriggered: root.refresh() }
    Process {
        id: monitor
        running: true
        command: Paths.reaper.concat(["nmcli", "monitor"])
        stdout: SplitParser { onRead: _ => soon.restart() }
        // NetworkManager reiniciado o nmcli que falta: se reintenta, sin agobiar
        onRunningChanged: if (!running) retry.start()
    }
    Timer { id: retry; interval: 20000; onTriggered: monitor.running = true }

    Process {
        id: status
        command: ["sh", "-c", "nmcli -t -f WIFI radio; nmcli -t -f TYPE,STATE,CONNECTION device | grep ':connected:' | head -1; nmcli -t -f ACTIVE,SSID,SIGNAL device wifi list --rescan no 2>/dev/null | grep '^yes' | head -1; echo \"conn:$(nmcli networking connectivity 2>/dev/null)\""]
        stdout: StdioCollector {
            onStreamFinished: {
                const l = text.trim().split("\n");
                root.wifiEnabled = (l[0] ?? "") === "enabled";
                const dev = (l.find(x => x.includes(":connected:")) ?? "").split(":");
                root.connected = dev.length > 1;
                root.type = dev[0] === "802-11-wireless" || dev[0] === "wifi" ? "wifi" : dev[0] === "ethernet" ? "ethernet" : dev[0] ?? "";
                const w = (l.find(x => x.startsWith("yes:")) ?? "").split(":");
                root.ssid = w.length > 2 ? w[1] : (root.type === "ethernet" ? "Cable" : dev[2] ?? "");
                root.signal = w.length > 2 ? parseInt(w[2]) : (root.connected ? 100 : 0);
                root.portal = root.connected && l.includes("conn:portal");
            }
        }
        onExited: if (root.again) { root.again = false; running = true; }
    }
    Process {
        id: scanner
        command: ["nmcli", "-t", "-f", "ACTIVE,SSID,SIGNAL,SECURITY", "device", "wifi", "list", "--rescan", "auto"]
        stdout: StdioCollector {
            onStreamFinished: {
                const seen = {};
                root.networks = text.trim().split("\n").filter(Boolean).map(l => {
                    const f = l.split(":");
                    return { active: f[0] === "yes", ssid: f[1], signal: parseInt(f[2]) || 0, secure: (f[3] ?? "") !== "" };
                }).filter(n => n.ssid && !seen[n.ssid] && (seen[n.ssid] = true))
                  .sort((a, b) => (b.active - a.active) || (b.signal - a.signal));
            }
        }
    }
}
