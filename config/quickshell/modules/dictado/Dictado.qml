// Dictado y conversación por voz (local, como SuperWhisper): atajos globales hf:dictado (Super + Alt + D), hf:comando
// (Super + Alt + V: conversación con Emma) y hf:micro (Super + Alt + M, igual que el dictado). Modo «ptt»: hablar mientras se mantiene (un
// toque corto deja el micrófono abierto hasta volver a pulsar); «toggle»: cada pulsación empieza/termina; «continuo»:
// empieza al pulsar y para solo tras unos segundos callado. Mientras hablas el texto se va escribiendo en la ventana y
// lo provisional se corrige al terminar cada frase (scripts/hq-dictate: VAD + whisper-server residente). Al dictar,
// «Distro, …» al principio de una frase es una orden (dictationWake); las órdenes las entiende scripts/hq-voice (reglas
// y, si no encajan, una IA local que solo elige entre órdenes conocidas) y lo demás va escrito al asistente.
// Conversación (kind «conversacion», conv): por turnos. Escucha una frase (hq-dictate --converse, no se escribe); si
// hq-voice turn la conoce como orden la hace y lo dice; si no, va al panel (Shell.convAsk) y Emma contesta en voz alta.
// Al acabar de hablar (Shell.convTurnDone) vuelve a escuchar. No escucha mientras habla (no se oye a sí misma). Termina
// si te callas un rato, si dices «adiós» (o «eso es todo»…) o si pulsas el botón / el atajo mientras escucha; pulsarlo
// mientras habla la corta y vuelve a escuchar. Las órdenes de antes (Super + Alt + V) van integradas aquí; las de
// «Distro, …» al dictar siguen igual.
// La píldora va donde el OSD y con su estilo (services/OsdStack.qml): pegada al borde y el OSD se aparta.
// IPC:  qs -p <repo>/config/quickshell ipc call dictado toggle|start|stop|cancel|state|command|hush
//       … dictado file <clip.wav> [dictado|comando]  (pruebas: el audio sale del archivo, a tiempo real)
// Ajustes › Dictado (sections/Dictado.qml).
// Botones: el panel de Emma (sidepanel/AiChat.qml: dictar y conversación) y la flor de la barra mientras escucha.
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland
import "../.."
import "../../components"
import "../../services"

Scope {
    id: root
    // idle | rec | trans | cmd | done | error  (el dictado no usa IA: sin fase de «mejorar»)
    property string phase: "idle"
    property string kind: "dictado"         // dictado | comando («Distro, …» al dictar) | conversacion
    property string msg: ""
    property string code: ""
    property string partial: ""             // lo provisional de la frase en curso
    property string committed: ""           // lo ya escrito en esta sesión
    property string cmdText: ""             // orden reconocida
    property string cmdMsg: ""              // resultado («Hecho», error…)
    property bool cmdOk: true
    property bool ready: false              // el modelo ya está cargado
    property bool speaking: false
    property double speechOffAt: 0          // cuándo se calló la última vez (un aviso no interrumpe la transcripción de tu turno)
    property real endWait: 0                // 0..1: lo que falta de silencio para que Emma tome el turno (conversación)
    property real secs: 0
    property var levels: Array(12).fill(0)
    property double pressedAt: 0
    property bool latched: false            // toque corto en modo ptt: sigue grabando hasta la próxima pulsación
    property var args: []
    readonly property string mode: Settings.get("dictationMode", "ptt")
    readonly property bool busy: proc.running

    // Que Emma deje de leer en voz alta
    function hush(): void { Quickshell.execDetached([Paths.script("hq-ai"), "speak", "--stop"]); }
    // «Callar a Emma»: corta lo que dice y lo que está pensando; en conversación vuelve a escuchar
    function shush(): void {
        hush(); Shell.aiStop();
    }

    function start(k, extra, fromKey): void {
        if (proc.running || Shell.locked) return;
        kind = k === "comando" ? "comando" : k === "conversacion" ? "conversacion" : "dictado";
        levels = Array(12).fill(0); secs = 0; msg = ""; code = ""; latched = !fromKey && mode === "ptt";   // sin atajo: manos libres
        partial = ""; committed = ""; cmdText = ""; cmdMsg = ""; cmdOk = true; ready = false; speaking = false; endWait = 0;
        phase = "rec"; pausing = false;
        hider.stop(); cmdHider.stop();
        const a = [Paths.script("hq-dictate"), "record", "--mode", fromKey || mode !== "ptt" ? mode : "toggle"];
        if (kind === "comando") a.push("--command");
        if (kind === "conversacion") a.push("--converse");
        if (fromKey) a.push("--hold");     // no escribir con las teclas del atajo aún pulsadas (released() lo suelta)
        args = a.concat(extra ?? []);
        proc.running = true;
    }
    function send(c): void { if (proc.running) proc.write(c + "\n"); }
    function stop(): void { if (proc.running && phase === "rec") { send("release"); send("stop"); } }
    function cancel(): void { if (proc.running) send("cancel"); else phase = "idle"; }
    function toggle(k): void { if (proc.running) stop(); else start(k); }
    function testFile(path, k): void {
        if (proc.running) return;
        if (k === "conversacion" && !conv) { conv = true; Shell.preload("ia"); }   // el turno sigue luego con el micrófono
        start(k || "dictado", ["--file", path, "--simulate-live"]);
    }

    function onEvent(j): void {
        switch (j.ev) {
        case "rec": phase = "rec"; break;
        case "ready": ready = true; break;
        case "level":
            levels = levels.slice(1).concat([j.v]);
            secs = j.t ?? secs;
            break;
        case "speech": speaking = j.on; if (j.on) endWait = 0; else speechOffAt = Date.now(); break;
        case "endwait": endWait = j.p ?? 0; break;
        case "partial": partial = j.text; break;
        case "phrase":
            partial = ""; endWait = 0;
            if (j.text) committed = (committed + j.text).slice(-400);
            break;
        case "cmd":
            cmdText = "«" + j.text + "»"; cmdMsg = ""; partial = "";
            if (kind === "comando") phase = "cmd";
            cmdHider.stop();
            break;
        case "cmdresult":
            cmdOk = !!j.ok; cmdText = j.intent === "unknown" || !j.label ? (j.text ? "«" + j.text + "»" : cmdText) : j.label;
            cmdMsg = j.fallback === "ai" && j.ok ? "Se lo pregunté al asistente" : (j.msg || (j.ok ? "Hecho" : "No pude hacerlo"));
            if (kind === "comando") { phase = "done"; msg = cmdMsg; hider.interval = j.ok ? 2200 : 4000; hider.restart(); }
            else cmdHider.restart();
            break;
        case "heard": if (conv) convHeard(j.text ?? ""); break;   // tras convEnd ya no cuenta
        case "transcribing": phase = "trans"; break;
        case "text": committed = j.text; break;
        case "done":
            if (kind === "conversacion") break;    // el turno sigue: piensa, responde y vuelve a escuchar
            if (j.how === "comando") {          // solo hubo órdenes: se queda el resultado un momento
                if (kind !== "comando") { phase = "done"; msg = cmdMsg; hider.interval = 2400; hider.restart(); }
                break;
            }
            phase = "done";
            msg = j.how === "copiado" ? "Copiado: pégalo con Ctrl + V" : "Escrito";
            hider.interval = j.how === "copiado" ? 3200 : 1600; hider.restart();
            break;
        case "cancelled": if (phase !== "done") phase = "idle"; if (conv && !pausing) convEnd(""); pausing = false; break;
        case "error":
            if (j.fatal === false) break;
            // callado un rato en la conversación: se acaba sin aviso de error
            if (kind === "conversacion" && ["silence", "empty"].includes(j.code ?? "")) { convEnd("Conversación terminada"); break; }
            if (conv) convEnd("");
            phase = "error"; msg = j.msg ?? "Error"; code = j.code ?? "";
            hider.interval = 4500; hider.restart();
            break;
        }
    }

    Process {
        id: proc
        command: root.args
        stdinEnabled: true
        stdout: SplitParser { onRead: l => { try { root.onEvent(JSON.parse(l)); } catch (e) {} } }
        onExited: {
            if (["rec", "trans"].includes(root.phase) || root.phase === "cmd" && !root.conv) root.phase = "idle";
            if (root.conv) deadCheck.restart();
        }
    }
    Binding { target: Shell; property: "dictPhase"; value: root.phase }
    Binding { target: Shell; property: "dictKind"; value: root.kind }
    Binding { target: Shell; property: "micLevels"; value: root.levels }
    // ---------- conversación con Emma ----------
    property bool conv: false
    Binding { target: Shell; property: "convOn"; value: root.conv }
    function convStart(): void {
        if (Shell.locked) return;
        conv = true;
        Shell.preload("ia");                      // el panel no se abre: se carga en segundo plano y lo hablado queda escrito en él
        hush();
        Quickshell.execDetached([Paths.script("hq-ai"), "voice-warm"]);   // voz y modelo listos para la primera respuesta
        listenSoon.restart();
    }
    function convEnd(why): void {
        conv = false; listenSoon.stop(); convWatch.stop(); turnProc.running = false;
        if (proc.running) send("cancel");
        cmdText = ""; cmdMsg = "";
        if (why) { phase = "done"; msg = why; hider.interval = 1600; hider.restart(); }
        else if (phase === "cmd") phase = "idle";
    }
    // con Emma (o un aviso) hablando no se escucha: se oiría a sí misma; onAiSpeakingChanged vuelve a llamar
    property bool waitSpeak: false
    property bool pausing: false             // se cancela la escucha a propósito (suena un aviso): la conversación sigue
    function listen(): void {
        if (conv && Shell.aiSpeaking) { waitSpeak = true; convWatch.restart(); return; }   // convWatch: por si aiSpeaking se queda pegado
        if (conv && pausing && proc.running) { listenSoon.restart(); return; }              // el aviso acabó antes de que hq-dictate terminara de cancelar
        if (conv && !proc.running && !Shell.locked) start("conversacion", null, false);
    }
    // lo que dijiste: despedida, orden conocida (hq-voice turn) o pregunta para Emma
    function convHeard(t): void {
        t = String(t ?? "").trim();
        const p = t.toLowerCase().replace(/[¿?¡!.,;:]/g, " ").replace(/\s+/g, " ").trim().replace(/^(gracias|vale|bueno|emma)\s+/, "");
        if (!p) { listenSoon.restart(); return; }
        cmdText = "«" + t + "»"; cmdMsg = ""; cmdOk = true; partial = ""; phase = "cmd";
        if (/^(adi[oó]s|hasta luego|hasta ma[nñ]ana|chao|chau|nos vemos|eso es todo|ya est[aá]|terminar|termina|fin|para de escuchar|deja de escuchar)( emma)?$/.test(p)) {
            convEnd("Conversación terminada");
            Quickshell.execDetached([Paths.script("hq-ai"), "speak", "Hasta luego."]);
            return;
        }
        convWatch.restart();
        turnProc.command = [Paths.script("hq-voice"), "turn", t];
        turnProc.running = true;
    }
    Process {
        id: turnProc
        stdout: StdioCollector { onStreamFinished: {
            if (!root.conv) return;
            let r = {};
            try { r = JSON.parse(text); } catch (e) { r = { chat: true }; }
            if (r.chat !== false) { Shell.convAsk(root.cmdText.slice(1, -1)); return; }
            root.cmdOk = !!r.ok; root.cmdText = r.label || root.cmdText; root.cmdMsg = r.msg || (r.ok ? "Hecho" : "No pude hacerlo");
            sayCmd.command = [Paths.script("hq-ai"), "speak", r.ok ? (r.msg && r.msg !== "Hecho" ? r.msg : "Hecho.") : root.cmdMsg];
            sayCmd.running = true;
        } }
    }
    Process { id: sayCmd; onExited: if (root.conv) listenSoon.restart() }
    Timer { id: listenSoon; interval: 250; onTriggered: root.listen() }
    // hq-dictate murió sin decir nada (traza, OOM, kill) en mitad de un turno: la conversación no se queda colgada.
    // Con margen: la última línea de su salida puede llegar después del aviso de salida.
    Timer { id: deadCheck; interval: 400; onTriggered: if (root.conv && !proc.running && !listenSoon.running && !turnProc.running && !root.waitSpeak && root.phase === "idle") root.convEnd("") }
    // si el panel no contesta (no está cargado, se cerró a medias…), la conversación no se queda colgada
    Timer { id: convWatch; interval: 150000; onTriggered: root.convEnd("Conversación terminada") }
    Connections {
        target: Shell
        function onConvTurnDone() { convWatch.stop(); if (root.conv) listenSoon.restart(); }
        function onAiSpeakingChanged() {
            if (root.conv && Shell.aiSpeaking) {
                convWatch.stop();
                // un aviso (temporizador, batería…) suena mientras escuchas: el micrófono lo oiría como tu turno
                // (no si estás hablando o acabas de callar: tu turno se está transcribiendo y se perdería)
                if (proc.running && root.phase === "rec" && !root.speaking && root.endWait === 0 && Date.now() - root.speechOffAt > 4000) {
                    root.pausing = true; root.waitSpeak = true; convWatch.restart(); root.send("cancel");
                }
            }
            else if (root.waitSpeak) { root.waitSpeak = false; if (root.conv) listenSoon.restart(); }
        }
    }

    // Botones de voz (panel de Emma y barra): «dictado» o «conversacion». Con Emma leyendo, el clic la corta (en la
    // conversación, y vuelve a escuchar); micrófono silenciado, el clic solo lo vuelve a activar. Si escucha lo otro, lo
    // termina. En la conversación, pulsar mientras escucha o piensa la termina.
    function voiceDo(what): void {
        if (what === "conversacion" || what === "comando") {
            if (conv) { if (Shell.aiSpeaking) shush(); else convEnd("Conversación terminada"); return; }
            if (Audio.micMuted) { Audio.toggleMic(); note("Micrófono activado"); return; }
            if (proc.running) { cancel(); return; }
            convStart();
            return;
        }
        if (conv) { hush(); convEnd(""); return; }
        const k = "dictado";
        if (Shell.aiSpeaking) { hush(); return; }
        if (Audio.micMuted) { Audio.toggleMic(); note("Micrófono activado"); return; }
        if (proc.running && kind !== k) { cancel(); return; }
        toggle(k);
    }
    // Aviso corto en la píldora, solo si no está ocupada dictando o escuchando
    function note(t): void { if (proc.running) return; phase = "done"; msg = t; hider.interval = 1600; hider.restart(); }
    Connections { target: Shell; function onDictToggle() { root.voiceDo("dictado"); } function onVoiceDo(w) { root.voiceDo(w); }
        // al bloquear se deja de escuchar
        function onLockedChanged() { if (Shell.locked) { if (root.conv) root.hush(); root.convEnd(""); root.cancel(); } } }
    Timer { id: hider; interval: 1600; onTriggered: root.phase = "idle" }
    Timer { id: cmdHider; interval: 3000; onTriggered: { root.cmdText = ""; root.cmdMsg = ""; } }

    property bool held: false               // atajo pulsado que empezó a escuchar (al soltar, released())
    function pressed(k): void {
        held = false;
        if (conv) { hush(); convEnd(""); return; }      // el atajo de dictado termina la conversación (y calla a Emma)
        if (Shell.aiSpeaking && !proc.running) { hush(); return; }
        if (Audio.micMuted && !proc.running) { Audio.toggleMic(); note("Micrófono activado"); return; }
        held = true;
        if (proc.running) {
            // Con Super + Alt pulsados, lo que se teclease serían atajos de Hyprland (Super + Alt + S manda la ventana al
            // espacio oculto…): hq-dictate no escribe hasta que released() mande «release»
            root.send("hold");
            if (root.phase === "rec") root.send("stop");
            return;
        }
        root.pressedAt = Date.now();
        root.start(k, null, true);
    }
    function released(): void {
        if (!held) return;
        held = false;
        root.send("release");                                          // ya se puede escribir (en todos los modos)
        if (root.mode !== "ptt" || root.phase !== "rec" || root.latched) return;
        if (Date.now() - root.pressedAt < 350) root.latched = true;    // toque corto: manos libres
        else root.stop();
    }
    GlobalShortcut {
        appid: "hf"; name: "dictado"; description: "hyprQ: dictado por voz"
        onPressed: root.pressed("dictado")
        onReleased: root.released()
    }
    GlobalShortcut {
        appid: "hf"; name: "comando"; description: "hyprQ: conversación con Emma"
        onPressed: root.voiceDo("conversacion")
    }
    GlobalShortcut {
        appid: "hf"; name: "callar"; description: "hyprQ: callar a Emma"
        onPressed: root.shush()
    }
    GlobalShortcut {
        appid: "hf"; name: "micro"; description: "hyprQ: dictado (micrófono)"
        onPressed: root.pressed("dictado")
        onReleased: root.released()
    }
    IpcHandler {
        target: "dictado"
        function toggle(): void { root.toggle("dictado"); }
        function hush(): void { root.hush(); }                // que Emma deje de leer
        function shush(): void { root.shush(); }              // callarla: voz y respuesta en curso
        function command(): void { root.toggle("comando"); }     // una orden suelta (como «Distro, …»)
        function converse(): void { root.voiceDo("conversacion"); }
        function micro(): void { root.voiceDo("dictado"); }   // como el botón «Dictar» del panel de Emma
        function start(): void { root.start("dictado", null); }
        function stop(): void { root.stop(); }
        function cancel(): void { root.cancel(); }
        function file(path: string, kind: string): void { root.testFile(path, kind); }
        function state(): string {
            return root.phase + " · " + root.kind + (root.partial ? " · …" + root.partial : "") + (root.committed ? " · " + root.committed : "")
                + (root.cmdText ? " · orden: " + root.cmdText + (root.cmdMsg ? " → " + root.cmdMsg : "") : "") + (root.msg ? " · " + root.msg : "");
        }
    }

    // ---------- píldora (sitio y estilo del OSD) ----------
    PanelWindow {
        id: win
        readonly property bool shown: root.phase !== "idle"
        screen: Shell.screen
        visible: shown || fade.running
        color: "transparent"
        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.namespace: "hq-dictado"
        WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
        exclusionMode: ExclusionMode.Ignore
        anchors { bottom: OsdStack.atB; top: OsdStack.atT; left: OsdStack.atL; right: OsdStack.atR }
        margins {
            bottom: OsdStack.atB ? OsdStack.edge("abajo") : 0; top: OsdStack.atT ? OsdStack.edge("arriba") : 0
            left: OsdStack.atL ? OsdStack.edge("izquierda") : 0; right: OsdStack.atR ? OsdStack.edge("derecha") : 0
        }
        implicitWidth: 680
        implicitHeight: 42 + 40
        mask: Region { item: pill }
        Binding { target: OsdStack; property: "dictation"; value: win.shown ? pill.height : 0 }

        readonly property bool isConv: root.kind === "conversacion"
        readonly property bool isCmd: root.kind === "comando" || root.cmdText !== "" && !isConv
        readonly property color accent: root.phase === "error" || (root.cmdText && root.cmdMsg && !root.cmdOk) ? Theme.danger
                                      : root.phase === "rec" && !isCmd && !isConv ? Theme.danger
                                      : isConv && Shell.aiSpeaking ? Theme.ter : Theme.p
        readonly property string iconName: root.cmdMsg ? (root.cmdOk ? "check" : "alert")
                                         : root.phase === "done" ? "check" : root.phase === "error" ? "alert"
                                         : isConv ? "ai" : isCmd ? "command" : "mic"
        // medidor: tu voz al escuchar; la de Emma (cava) mientras ella habla
        readonly property bool emmaTalks: isConv && Shell.aiSpeaking
        readonly property var meterLevels: emmaTalks ? Array.from({ length: root.levels.length }, (_, i) => Math.min(1, (Cava.bars[Math.floor(i * Cava.count / root.levels.length)] ?? 0) * 1.3)) : root.levels
        UseCounter { target: Cava; active: win.shown && win.emmaTalks }
        readonly property string aiLabel: String(Settings.get("aiName", "") ?? "").trim() || "La IA"
        readonly property string mmss: Math.floor(root.secs / 60) + ":" + String(Math.floor(root.secs % 60)).padStart(2, "0")
        // texto principal y secundario de la píldora
        readonly property string mainText: root.cmdText !== "" && root.phase !== "error" ? root.cmdText
            : root.phase === "rec" ? (root.partial || (!isConv && root.committed ? root.committed.trim().slice(-120) : ""))
            : root.phase === "trans" ? (root.partial || "Transcribiendo…")
            : root.phase === "cmd" ? root.cmdText
            : root.msg
        readonly property string hint: root.phase !== "rec" ? ""
            : !root.ready ? "Preparando el micrófono…"
            : root.kind === "comando" ? "Di una orden: «pon Walk de Foo Fighters en YouTube»"
            : isConv ? "Te escucho"
            : "Escuchando…"
        readonly property string sub: root.cmdMsg !== "" ? root.cmdMsg
            : isConv && root.phase === "cmd" ? (Shell.aiSpeaking ? (aiLabel + " habla · toca para interrumpir") : (aiLabel + " piensa…"))
            : isConv && root.phase === "rec" ? (root.partial ? "" : "di «adiós» para terminar")
            : root.phase === "cmd" ? "Haciéndolo…"
            : root.phase === "rec" && !root.partial && !root.committed && (root.latched || root.mode !== "ptt") ? (root.mode === "continuo" ? "para solo al callarte" : "pulsa otra vez para terminar")
            : ""

        Glass {
            id: pill
            kind: "panel"
            radius: Theme.panelRadius
            anchors.horizontalCenter: parent.horizontalCenter
            y: OsdStack.pillY(win.height, height, 0)
            width: Math.min(640, Math.max(win.isConv ? 420 : 260, row.implicitWidth + 32))   // en conversación no baila con cada palabra
            height: 42
            opacity: win.shown ? 1 : 0
            scale: win.shown ? 1 : 0.94
            Behavior on opacity { NumberAnimation { id: fade; duration: win.shown ? Theme.durIn : 220; easing.type: Easing.OutCubic } }
            Behavior on scale { NumberAnimation { duration: Theme.durIn; easing.type: Easing.OutCubic } }
            Behavior on width { NumberAnimation { duration: Theme.durMedium; easing.type: Easing.OutCubic } }

            // cuánto falta para que Emma tome el turno: una línea fina en el borde de abajo que se llena al callarte
            Rectangle {
                visible: win.isConv && root.phase === "rec" && root.endWait > 0
                anchors { left: parent.left; bottom: parent.bottom; leftMargin: pill.radius * 0.6; bottomMargin: 1 }
                height: 2; radius: 1
                width: (pill.width - pill.radius * 1.2) * root.endWait
                color: win.accent; opacity: 0.75
                Behavior on width { NumberAnimation { duration: Theme.ms(120) } }
            }
            RowLayout {
                id: row
                anchors.verticalCenter: parent.verticalCenter
                x: 16
                width: pill.width - 32
                spacing: 12

                // icono (micrófono = dictado · ⌘ = orden) con pulso mientras habla
                Item {
                    implicitWidth: 24; implicitHeight: 24
                    Rectangle {
                        anchors.centerIn: parent
                        width: 24; height: 24; radius: 12
                        color: Qt.alpha(win.accent, 0.18)
                        scale: root.phase === "rec" ? 1 + Math.min(0.35, (root.levels[root.levels.length - 1] ?? 0) * 0.45) : 1
                        Behavior on scale { NumberAnimation { duration: Theme.ms(90); easing.type: Easing.BezierSpline; easing.bezierCurve: Theme.ease } }
                    }
                    Icon { visible: !win.isConv || root.cmdMsg !== "" || root.phase === "done" || root.phase === "error"; anchors.centerIn: parent; size: 14; name: win.iconName; color: win.accent }
                    AiFlower { visible: win.isConv && root.cmdMsg === "" && root.phase !== "done" && root.phase !== "error"; anchors.centerIn: parent; size: 14; stroke: 2; color: win.accent }
                }
                // medidor de tu voz: barras redondeadas simétricas, una por muestra (como la onda de la barra)
                Row {
                    visible: Settings.get("dictationMeter", true) && ((root.phase === "rec" && root.cmdText === "") || win.emmaTalks)
                    spacing: 2.5
                    Layout.alignment: Qt.AlignVCenter
                    Repeater {
                        model: root.levels.length
                        Item {
                            required property int index
                            width: 3; height: 20
                            readonly property real v: (win.meterLevels[index] ?? 0) * (0.6 + 0.4 * Math.sin(Math.PI * (index + 0.5) / root.levels.length))
                            Rectangle {
                                anchors.centerIn: parent
                                width: 3; radius: 1.5
                                height: Math.max(3, Math.min(20, 3 + parent.v * 19)) + (root.speaking && !win.emmaTalks && parent.v < 0.05 ? 2 : 0)
                                color: win.accent
                                opacity: 0.4 + 0.6 * Math.min(1, parent.v * 1.6)
                                Behavior on height { NumberAnimation { duration: Theme.ms(80) } }
                            }
                        }
                    }
                }
                // puntos mientras transcribe o ejecuta
                Row {
                    visible: !win.isConv && (root.phase === "trans" || root.phase === "cmd" || (root.cmdText !== "" && root.cmdMsg === ""))
                    spacing: 4
                    Repeater {
                        model: 3
                        Rectangle {
                            required property int index
                            width: 5; height: 5; radius: 2.5
                            color: Theme.p
                            SequentialAnimation on opacity {
                                running: parent.visible
                                loops: Animation.Infinite
                                PauseAnimation { duration: index * 160 }
                                NumberAnimation { from: 0.25; to: 1; duration: 320 }
                                NumberAnimation { from: 1; to: 0.25; duration: 320 }
                                PauseAnimation { duration: (2 - index) * 160 }
                            }
                        }
                    }
                }
                // texto: lo provisional en tenue, lo ya escrito y las órdenes en normal
                Txt {
                    id: mainTxt
                    Layout.fillWidth: true
                    Layout.maximumWidth: 460
                    weight: Font.Medium
                    elide: (root.phase === "rec" || root.phase === "trans") && win.mainText ? Text.ElideLeft : Text.ElideRight
                    text: win.mainText || win.hint
                    color: root.phase === "error" ? Theme.danger
                         : !win.mainText || (root.partial && win.mainText === root.partial) ? Theme.tv : Theme.t
                }
                Txt {
                    visible: win.sub !== ""
                    size: 11.5; elide: Text.ElideRight
                    Layout.maximumWidth: 200
                    text: win.sub
                    color: root.cmdMsg !== "" ? (root.cmdOk ? Theme.p : Theme.danger) : Theme.tv
                }
                Txt {
                    visible: root.phase === "rec" && root.cmdText === "" && !win.isConv
                    text: win.mmss; size: 11.5; muted: true; tabular: true
                }
                // Configurar (si falta algo)
                Rectangle {
                    visible: root.phase === "error" && ["engine", "model", "recorder", "typer"].includes(root.code)
                    implicitWidth: cfg.implicitWidth + 20; implicitHeight: 26; radius: 13
                    color: Theme.p
                    Txt { id: cfg; anchors.centerIn: parent; text: "Configurar"; size: 12; weight: Font.DemiBold; color: Theme.pText }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: { root.phase = "idle"; Shell.open("ajustesapp", "dictado"); } }
                }
                // terminar (manos libres)
                Rectangle {
                    visible: root.phase === "rec" && (root.latched || root.mode !== "ptt") && !win.isConv
                    implicitWidth: 24; implicitHeight: 24; radius: 12
                    color: Qt.alpha(Theme.danger, sma.containsMouse ? 1 : 0.85)
                    Behavior on color { ColorAnimation { duration: Theme.durShort } }
                    Rectangle { anchors.centerIn: parent; width: 8; height: 8; radius: 2; color: Theme.bg }   // el símbolo de parar
                    MouseArea { id: sma; anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor; onClicked: root.stop() }
                }
                // terminar la conversación (también con Emma pensando o hablando)
                Rectangle {
                    visible: win.isConv && root.conv
                    implicitWidth: 24; implicitHeight: 24; radius: 12
                    color: cma.containsMouse ? Theme.fill2 : "transparent"
                    Icon { anchors.centerIn: parent; name: "x"; size: 12; color: Theme.tv }
                    MouseArea { id: cma; anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor; onClicked: { root.hush(); root.convEnd("Conversación terminada"); } }
                }
                // cancelar
                Rectangle {
                    visible: (root.phase === "rec" || root.phase === "trans") && !win.isConv
                    implicitWidth: 24; implicitHeight: 24; radius: 12
                    color: xma.containsMouse ? Theme.fill2 : "transparent"
                    Icon { anchors.centerIn: parent; name: "x"; size: 12; color: Theme.tv }
                    MouseArea { id: xma; anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor; onClicked: root.cancel() }
                }
            }
        }
    }
}
