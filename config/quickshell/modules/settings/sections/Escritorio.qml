// Ajustes › Escritorio y gestos — modo de ventanas ("windowMode": mosaico / desplazamiento / flotante, con
// muestras ui/WinModePreview.qml; services/WinMode.qml, config/apply/30-layout.py y 35-windows.py), columnas del
// desplazamiento ("scrollColumnWidth", "scrollFocusFit", "scrollOneFull"), dock ("dockBehavior": fijo / auto / inteligente, "dockOnTop", "dockInTiling"; modules/desktop),
// espacios ("wsNumerals", "wsShowAll"; bar/Workspaces.qml), iconos del escritorio ("deskIcons") y widgets; esquinas calientes (Daemons.qml), gestos del touchpad (hl.gesture),
// apps en ventana flotante ("floatApps", "floatAppsSize"; ui/FloatApps.qml, 35-windows.py),
// diseño de mosaico (general:layout), enfocar al pasar el cursor y acoplar a los bordes; nombres e iconos de los
// espacios ("wsNames", "wsIcons", "wsBarNames" → barra y vista general; ui/WsNames.qml).
// Flotante como escritorio clásico: barras de título del shell ("titleBars"; modules/desktop/TitleBar.qml), apps
// que ya traen su barra ("barsOwnFrame", ui/FloatApps.qml), redimensionar desde el borde (resize_on_border, look.lua)
// y enfocar con clic (20-input.py: follow_mouse = 2 en el modo flotante).
import QtQuick
import QtQuick.Layouts
import "../../.."
import "../../../components"
import "../../../services"
import "../ui"

ColumnLayout {
    id: root
    spacing: 12
    readonly property var actions: [["ninguna", "Nada"], ["vista", "Vista general"], ["ia", "Asistente de IA"], ["spotlight", "Spotlight"],
        ["notificaciones", "Notificaciones"], ["ajustes", "Ajustes rápidos"], ["bloquear", "Bloquear pantalla"], ["escritorio", "Mostrar escritorio"]]
    readonly property var corners: Settings.get("hotCorners", { tl: "vista", tr: "ninguna", bl: "ninguna", br: "escritorio" })
    function setCorner(k, v) { const o = Object.assign({}, corners); o[k] = v; Settings.set("hotCorners", o); }
    readonly property string winMode: WinMode.mode
    // El antiguo layout = "scrolling" es ahora el modo «Desplazamiento»: al elegir otro, el mosaico vuelve a dwindle
    function pickMode(m) {
        if (Settings.get("layout", "dwindle") === "scrolling") Settings.setMany({ windowMode: m, layout: "dwindle" });
        else Settings.set("windowMode", m);
    }
    readonly property string deskIcons: { const v = Settings.get("deskIcons", "todos"); return v === "flotante" ? "ordenado" : v; }

    SectionLabel { text: "Ventanas" }
    Section {
        Layout.fillWidth: true
        title: "Modo de ventanas"
        headerRight: Kbd { text: "Super + Mayús + Espacio" }
        RowLayout {
            Layout.fillWidth: true
            spacing: 12
            Repeater {
                model: [["mosaico", "Mosaico", "Se reparten la pantalla, sin taparse"],
                        ["desplazamiento", "Desplazamiento", "Columnas en una cinta que se desplaza de lado"],
                        ["flotante", "Clásico", "Se abren maximizadas y se superponen; Alt + Tab trae la que necesitas"]]
                WinModePreview {
                    required property var modelData
                    Layout.preferredWidth: 1
                    Layout.fillHeight: true
                    mode: modelData[0]
                    title: modelData[1]; sub: modelData[2]
                    selected: root.winMode === modelData[0]
                    onClicked: root.pickMode(modelData[0])
                }
            }
        }
        Txt {
            Layout.fillWidth: true
            text: (root.winMode === "mosaico"
                ? "Cada ventana nueva se coloca junto a las demás. Super + Alt + Espacio deja flotar solo la ventana activa."
                : root.winMode === "desplazamiento"
                ? "Cada ventana nueva abre una columna a la derecha y la cinta se desplaza para enseñarla. Super + ← / → (o Super + rueda) "
                  + "cambia de columna, Super + Ctrl + Mayús + ← / → mueve la columna, Super + Mayús + ← / → mete la ventana en la "
                  + "columna de al lado, Super + ñ / ´ cambia el ancho y Super + Ctrl + F encaja las columnas a la vista."
                : "Las ventanas nuevas se abren centradas y en cascada. Super + arrastrar las mueve (clic derecho: tamaño) · "
                  + "Super + ↑ maximiza, Super + ↓ restaura, Super + ← / → las acopla a media pantalla y Super + H minimiza "
                  + "(Super + Mayús + H la recupera).")
                + " Super + Mayús + Espacio pasa por los tres modos; en los ajustes rápidos (Ventanas) puedes dar a un espacio otro modo durante la sesión."
            muted: true; size: 11.5; wrapMode: Text.WordWrap; elide: Text.ElideNone
        }
    }
    Section {
        Layout.fillWidth: true
        title: "Diseño de mosaico"
        headerRight: Mono { tech: true; text: "general:layout = " + WinMode.layoutFor(root.winMode) }
        RowLayout {
            Layout.fillWidth: true
            spacing: 12
            opacity: root.winMode === "desplazamiento" ? 0.45 : 1
            Repeater {
                model: [["dwindle", "Dwindle", "Cada ventana nueva divide a la anterior"], ["master", "Master", "Una ventana principal y una pila al lado"]]
                Card {
                    required property var modelData
                    title: modelData[1]; sub: modelData[2]
                    selected: WinMode.tiledLayout === modelData[0]
                    onClicked: Settings.set("layout", modelData[0])
                }
            }
        }
        Txt {
            Layout.fillWidth: true
            visible: root.winMode === "desplazamiento"
            text: "Se usa en el modo Mosaico (y en los espacios a los que des ese modo); ahora estás en Desplazamiento."
            muted: true; size: 11.5; wrapMode: Text.WordWrap; elide: Text.ElideNone
        }
        SwRow {
            label: "Enfocar al pasar el cursor"; mono: true; key: "focusOnHover"; def: true
            sub: root.winMode === "flotante" ? "en el modo clásico se enfoca con clic, como en un escritorio de siempre (input:follow_mouse = 2)"
                                            : "input:follow_mouse = " + (Settings.get("focusOnHover", true) ? 1 : 0)
        }
        SwRow { label: "Imán al arrastrar (bordes y otras ventanas)"; sub: "general:snap:enabled · ventanas flotantes"; mono: true; key: "snapEdges"; def: true }
    }
    Section {
        Layout.fillWidth: true
        title: "Desplazamiento"
        headerRight: Mono { tech: true; text: "scrolling:column_width = " + Settings.get("scrollColumnWidth", 1.0) }
        LabeledRow {
            label: "Ancho de una columna nueva"
            labelWidth: 190
            Pills {
                model: [[0.333, "⅓"], [0.5, "½"], [0.667, "⅔"], [1.0, "Completa"]]
                current: Settings.get("scrollColumnWidth", 1.0)
                onPicked: k => Settings.set("scrollColumnWidth", k)
            }
        }
        LabeledRow {
            label: "Al enfocar una columna"
            labelWidth: 190
            Seg {
                model: [["ajustar", "Traerla justo a la vista"], ["centrar", "Centrarla"]]
                current: Settings.get("scrollFocusFit", "ajustar")
                onPicked: k => Settings.set("scrollFocusFit", k)
            }
        }
        SwRow { label: "Una sola columna ocupa toda la pantalla"; sub: "scrolling:fullscreen_on_one_column"; mono: true; key: "scrollOneFull"; def: true }
        Txt {
            Layout.fillWidth: true
            muted: true; size: 11.5; wrapMode: Text.WordWrap; elide: Text.ElideNone
            text: "Super + ñ / ´ pasa la columna activa por ⅓, ½, ⅔ y toda la pantalla · Super + Alt + J saca la ventana a una columna propia · "
                + "Super + Ctrl + Mayús + F alterna entre ver todas las columnas juntas (mosaico) y la activa a pantalla completa · "
                + "Super + Ctrl + rueda cambia de espacio. En la vista general (Super + Tab) se ven todas en mosaico."
        }
    }
    // Modo flotante como un escritorio clásico: encajar al soltar (config/hypr/hq/floatsnap.lua + Snap.qml),
    // recordar posiciones (services/WinMode.qml) y botones de ventana (modules/desktop/TitleBar.qml)
    Section {
        Layout.fillWidth: true
        title: "Ventanas flotantes"
        headerRight: Mono { text: root.winMode === "flotante" ? "modo clásico activo" : "también en espacios flotantes" }
        SwRow { label: "Encajar al soltar en los bordes"; sub: "contra un lado: mitad · en una esquina: cuarto · arriba: toda el área · fuera: recupera su tamaño"; key: "dragSnap"; def: true }
        SwRow { label: "Recordar dónde estaba cada app"; sub: "al volver a abrirla flotando: el mismo sitio y tamaño y, en el modo clásico, maximizada o no como la cerraste"; key: "floatRemember"; def: true }
        LabeledRow {
            label: "Prioridad"
            labelWidth: 150
            Pills {
                fill: false
                model: [["encima", "Encima"], ["espacio", "Espacio oculto"]]
                current: Settings.get("floatOrder", "encima")
                onPicked: k => Settings.set("floatOrder", k)
            }
        }
        Txt {
            Layout.fillWidth: true
            Layout.leftMargin: 150
            text: ({ "encima": "Las flotantes van sobre el mosaico, como siempre.",
                      "espacio": "Las flotantes se van al espacio oculto (Super + S) y se ven allí, encima del mosaico: el mosaico queda siempre limpio." })[Settings.get("floatOrder", "encima")] ?? ""
            muted: true; size: 11.5; wrapMode: Text.WordWrap; elide: Text.ElideNone
        }
        SwRow {
            label: "Barras de título"; key: "titleBars"; def: true
            sub: "en las apps que no traen la suya: al acercar el puntero al borde de arriba de la ventana activa salen tres islas, con su título, un asa para moverla (doble clic maximiza) y minimizar, maximizar y cerrar"
        }
        Txt {
            Layout.fillWidth: true
            text: "Redimensiona arrastrando el borde de la ventana. Alt + Espacio (o clic derecho en la barra) abre el menú de la ventana. En el modo clásico, las ventanas abiertas están en el dock, y los diálogos y las ventanas nuevas de una app ya abierta salen centrados sobre ella, sin maximizar."
            muted: true; size: 11.5; wrapMode: Text.WordWrap; elide: Text.ElideNone
        }
    }

    // Apps que flotan al centro (floatApps, floatAppsSize → config/apply/35-windows.py) · ui/FloatApps.qml
    Section {
        Layout.fillWidth: true
        title: "Apps en ventana flotante"
        headerRight: Mono { tech: true; text: "hl.window_rule · float + center" }
        FloatApps {
            id: floatApps
            Layout.fillWidth: true
            onApply: l => Settings.set("floatApps", l)
        }
        LabeledRow {
            label: "Tamaño de la ventana"
            labelWidth: 150
            Pills {
                fill: false
                model: [[0.5, "Pequeña · 50 %"], [0.65, "Mediana · 65 %"], [0.8, "Grande · 80 %"]]
                current: Settings.get("floatAppsSize", 0.65)
                onPicked: k => Settings.set("floatAppsSize", k)
            }
        }
    }
    // Apps que dibujan su propia barra con botones: el shell no les pone los suyos (barsOwnFrame → TitleBar.qml)
    Section {
        Layout.fillWidth: true
        visible: Settings.get("titleBars", true) !== false
        title: "Apps con su propia barra"
        headerRight: Mono { text: "sin botones del shell" }
        FloatApps {
            Layout.fillWidth: true
            settingKey: "barsOwnFrame"
            intro: "Estas apps ya dibujan su barra con sus botones (pestañas del navegador, apps de KDE/Qt, editores…), así que no "
                + "se les añade otra. Las GTK, Chromium / Electron y Firefox se reconocen solas. Si ves una ventana con dos barras, añádela."
            // Mismas clases que los valores por defecto de config/defaults/settings.json (barsOwnFrame)
            groups: [
                { key: "nav", label: "Navegadores", sub: "Falkon, Chrome, Chromium, Brave, Edge, Vivaldi, Firefox, Zen", classes: ["org.kde.falkon", "google-chrome", "chromium", "brave-browser", "microsoft-edge", "vivaldi-stable", "firefox", "zen", "librewolf"] },
                { key: "kdeqt", label: "Apps de KDE/Qt", sub: "Dolphin, Gwenview, Kate, Okular, KCalc, Ark, Haruna, Elisa…", classes: ["org.kde.dolphin", "org.kde.gwenview", "org.kde.kate", "org.kde.okular", "org.kde.kcalc", "org.kde.ark", "org.kde.haruna", "org.kde.elisa", "org.kde.kmail2", "org.kde.korganizer", "org.kde.systemsettings5", "org.kde.discover", "org.kde.filelight", "org.kde.konsole", "org.kde.yakuake", "org.kde.plasma-systemmonitor"] },
                { key: "editores", label: "Editores", sub: "VS Code, Cursor, Zed, Obsidian", classes: ["code", "code-oss", "Code", "cursor", "dev.zed.Zed", "obsidian"] },
                { key: "chat", label: "Chat y música", sub: "Discord, Vesktop, Slack, Spotify", classes: ["discord", "vesktop", "Slack", "spotify"] },
                { key: "term", label: "Terminales con barra", sub: "Ghostty", classes: ["com.mitchellh.ghostty"] }
            ]
            onApply: l => Settings.set("barsOwnFrame", l)
        }
    }
    SectionLabel { text: "Escritorio"; Layout.topMargin: 8 }

    Section {
        Layout.fillWidth: true
        title: "Dock"
        headerRight: Mono { text: root.winMode === "flotante" || Settings.get("dockInTiling", false) ? "en todos los espacios" : "solo en espacios flotantes" }
        SwRow {
            label: "Siempre por encima de las ventanas"
            sub: "a la vista sobre ellas, sin apartarse ni reservar sitio; una ventana a pantalla completa sí lo tapa"
            key: "dockOnTop"
        }
        LabeledRow {
            label: "Mostrar el dock"
            labelWidth: 150
            enabled: !Settings.get("dockOnTop", false)
            opacity: enabled ? 1 : 0.5
            Seg {
                model: [["fijo", "Siempre visible"], ["auto", "Ocultar automáticamente"], ["inteligente", "Ocultación inteligente"], ["esquivar", "Esquivar ventanas"]]
                current: Settings.get("dockBehavior", "inteligente")
                onPicked: k => Settings.set("dockBehavior", k)
            }
        }
        Txt {
            Layout.fillWidth: true
            muted: true; size: 11.5; wrapMode: Text.WordWrap; elide: Text.ElideNone
            visible: !Settings.get("dockOnTop", false)
            text: ({ fijo: "Siempre a la vista y las ventanas maximizadas se quedan a su lado.",
                     auto: "Se esconde y aparece al llevar el cursor a su borde.",
                     inteligente: "Esquiva las ventanas: se aparta cuando una ventana pasa por encima de él y vuelve cuando queda sitio libre (o al llevar el cursor al borde).",
                     esquivar: "Esquiva ventanas de verdad: se oculta en cuanto cualquier ventana ocupa su zona y vuelve al quedar libre o al acercar el cursor." })[Settings.get("dockBehavior", "inteligente")] ?? ""
        }
        LabeledRow {
            label: "Posición"
            labelWidth: 150
            Seg {
                // el borde de la barra no se ofrece: ahí se estorbarían
                model: [["auto", "Automática"], ["izquierda", "Izquierda"], ["abajo", "Abajo"], ["arriba", "Arriba"], ["derecha", "Derecha"]]
                    .filter(o => o[0] !== Settings.barPos)
                current: Settings.get("dockPos", "auto") === Settings.barPos ? "auto" : Settings.get("dockPos", "auto")
                onPicked: k => Settings.set("dockPos", k)
            }
        }
        Txt {
            Layout.fillWidth: true
            muted: true; size: 11.5; wrapMode: Text.WordWrap; elide: Text.ElideNone
            text: "Nunca en el borde de la barra. Automática: a la izquierda; si ahí está la barra o hay otra pantalla pegada (el cursor se pasaría a ella en vez de tocar el borde), abajo, a la derecha o arriba, por ese orden."
        }
        SwRow { label: "Mostrar el dock también en mosaico y desplazamiento"; sub: "en el modo clásico se ve siempre"; key: "dockInTiling" }
        Txt {
            Layout.fillWidth: true
            muted: true; size: 11.5; wrapMode: Text.WordWrap; elide: Text.ElideNone
            text: "Clic: ir a la app · clic en la app activa: minimizarla · clic en una minimizada: traerla al espacio actual · clic central: nueva ventana · rueda: pasar por sus ventanas · arrastrar una fijada: cambiarla de sitio · clic derecho: sus ventanas, maximizar, minimizar, cerrar y fijar."
        }
    }

    Section {
        Layout.fillWidth: true
        title: "Espacios de trabajo"
        headerRight: Mono { text: "Super + 1 … 9" }
        LabeledRow {
            label: "Numeración"
            labelWidth: 150
            Seg {
                model: WsLabel.styles.map(s => [s[0], s[1] + "  " + [1, 2, 3].map(n => WsLabel.numeral(n, s[0])).join(" ")])
                current: WsLabel.style
                onPicked: k => Settings.set("wsNumerals", k)
            }
        }
        SwRow { label: "Mostrar siempre los 9"; sub: "si no, solo los espacios con ventanas y el activo"; key: "wsShowAll"; def: true }
        SwRow { label: "Espacios por pantalla"; sub: "con varias pantallas, cada una tiene sus espacios del 1 al 10 y Super + número va a los de la pantalla activa"; key: "wsPerMonitor"; def: true }
    }

    // Nombres e iconos de los espacios 1–10 (wsNames, wsIcons, wsBarNames) · ui/WsNames.qml
    WsNames { Layout.fillWidth: true }

    Section {
        Layout.fillWidth: true
        title: "Escritorio, iconos y widgets"
        LabeledRow {
            label: "Iconos del escritorio"
            labelWidth: 150
            Seg {
                model: [["todos", "Iconos clásicos"], ["ordenado", "Escritorio ordenado por grupos"], ["no", "Ocultar"]]
                current: root.deskIcons
                onPicked: k => Settings.set("deskIcons", k)
            }
        }
        Txt {
            Layout.fillWidth: true
            text: root.deskIcons === "ordenado" ? "Muestra lo que hay en tu carpeta Escritorio en un panel a la izquierda, por grupos. Clic abre · clic derecho lo muestra en la carpeta."
                : "Muestra lo que hay en tu carpeta Escritorio, a 32 px y ordenado por tipo. Doble clic abre · clic derecho lo muestra en la carpeta."
            muted: true; size: 11.5; wrapMode: Text.WordWrap; elide: Text.ElideNone
        }
        LabeledRow {
            label: "Lado de los iconos"
            labelWidth: 150
            visible: root.deskIcons !== "no"
            Seg {
                model: [["izquierda", "Izquierda"], ["derecha", "Derecha"]]
                current: Settings.get("deskIconsSide", "izquierda")
                // el panel ordenado que se arrastró vuelve a su sitio, ya del lado elegido
                onPicked: k => {
                    const all = Settings.get("deskLayout", ({})), out = {};
                    for (const m in all) { out[m] = Object.assign({}, all[m]); delete out[m].iconos; }
                    Settings.setMany({ deskIconsSide: k, deskLayout: out });
                }
            }
        }
        Rectangle { Layout.fillWidth: true; implicitHeight: 1; color: Theme.ov }
        LabeledRow {
            label: "Ordenar el escritorio"
            labelWidth: 150
            visible: root.deskIcons === "ordenado"
            Seg { model: [["tipo", "Por tipo"], ["fecha", "Por fecha"], ["nombre", "Por nombre"]]; current: Settings.get("deskSort", "tipo"); onPicked: k => Settings.set("deskSort", k) }
        }
        // Los widgets se abren como ventanas desde sus chips de la barra (Ajustes › Barra); si quieres, también sobre el escritorio
        SwRow { label: "Widgets sobre el escritorio"; sub: "calendario, próxima reunión, zonas horarias y los demás de Super + G, debajo de las ventanas; arrástralos para colocarlos, tira de su esquina para el tamaño y con clic derecho elige pantalla y espacio"; key: "deskWidgets" }
        LabeledRow {
            visible: Settings.get("deskWidgets", false)
            label: "Esquina inicial"
            labelWidth: 150
            Seg {
                model: [["sup-der", "Arriba a la derecha"], ["sup-izq", "Arriba a la izquierda"], ["inf-der", "Abajo a la derecha"], ["inf-izq", "Abajo a la izquierda"]]
                current: Settings.get("deskWidgetsPos", "sup-der")
                onPicked: k => Settings.set("deskWidgetsPos", k)
            }
        }
        Repeater {
            model: Settings.get("deskWidgets", false) ? [["calendario", "Calendario"], ["proxima", "Próxima reunión"], ["zonas", "Zonas horarias"], ["clima", "Clima"], ["sistema", "Sistema"], ["agenda", "Agenda"], ["notas", "Notas"], ["pomodoro", "Pomodoro"], ["reproductor", "Reproductor"], ["galeria", "Galería"], ["red", "Red"],
                ["calculadora", "Calculadora"],
                ["reloj", "Reloj"], ["monitor", "Monitor"], ["procesos", "Procesos"], ["volumen", "Volumen"], ["tareas", "Tareas"],
                ["temporizador", "Temporizador"]] : []
            SwRow {
                id: dw
                required property var modelData
                readonly property var list: Settings.get("deskWidgetsList", ["calendario", "proxima", "zonas"]) ?? []
                label: modelData[1]
                checked: list.includes(modelData[0])
                onToggled: v => Settings.set("deskWidgetsList", v ? list.concat([modelData[0]]) : list.filter(k => k !== modelData[0]))
                Layout.leftMargin: 16
            }
        }
        // Panel de iconos y widgets movidos a mano (ajuste "deskLayout")
        Button {
            visible: Object.keys(Settings.get("deskLayout", ({}))).length > 0 || Object.keys(Settings.get("deskWidgetsAt", ({}))).length > 0 || Object.keys(Settings.get("deskScale", ({}))).length > 0
            text: "Volver el escritorio a su sitio inicial"
            onClicked: Settings.reset(["deskLayout", "deskWidgetsAt", "deskScale"])
        }
        LinkRow { label: "Widgets (clima, sistema, impresora)"; section: "barra"; sectionLabel: "Barra"; target: "Clima"; value: "ventanas desde la barra · Super + G" }
        LabeledRow {
            label: "Carpeta de la galería"
            labelWidth: 150
            hint: "vacío = tus fondos"
            Field { Layout.preferredWidth: 260; h: 32; icon: ""; placeholder: "~/Imágenes"; text: Settings.get("galleryDir", ""); input.onEditingFinished: Settings.set("galleryDir", text.trim()) }
        }
        LabeledRow {
            label: "Ciudad del clima"
            labelWidth: 150
            hint: Weather.cityErr || "vacío = por IP"
            Field { Layout.preferredWidth: 260; h: 32; icon: ""; placeholder: "Lima"; text: Settings.get("weatherCity", ""); input.onEditingFinished: Weather.setCity(text) }
        }
        LabeledRow {
            label: "Impresora 3D"
            labelWidth: 150
            hint: "Moonraker / OctoPrint"
            Field { Layout.preferredWidth: 260; h: 32; icon: ""; placeholder: "http://impresora.local"; text: Settings.get("printerUrl", ""); input.onEditingFinished: Settings.set("printerUrl", text.trim()) }
        }
    }
    SectionLabel { text: "Ratón y touchpad"; Layout.topMargin: 8 }
    RowLayout {
        Layout.fillWidth: true
        spacing: 12
        Section {
            Layout.fillWidth: true
            Layout.preferredWidth: 1
            Layout.alignment: Qt.AlignTop
            title: "Esquinas calientes"
            Rectangle {
                Layout.fillWidth: true
                implicitHeight: 210
                radius: Theme.r(8)
                color: Theme.bg
                border.width: 1
                border.color: Theme.ov
                Txt { anchors.centerIn: parent; muted: true; size: 11.5; horizontalAlignment: Text.AlignHCenter; text: "Lleva el cursor a una esquina\npara lanzar su acción" }
                Repeater {
                    model: ["tl", "tr", "bl", "br"]
                    Rectangle {
                        id: cc
                        required property string modelData
                        readonly property string act: root.corners[modelData] ?? "ninguna"
                        width: 170; height: 52
                        radius: Theme.r(6)
                        x: modelData[1] === "l" ? 10 : parent.width - width - 10
                        y: modelData[0] === "t" ? 10 : parent.height - height - 10
                        color: act !== "ninguna" ? Theme.selBg : Theme.s4
                        border.width: 1; border.color: Theme.ov
                        ColumnLayout {
                            anchors.fill: parent; anchors.margins: 8; spacing: 0
                            Txt { text: ({ tl: "↖ Arriba izquierda", tr: "↗ Arriba derecha", bl: "↙ Abajo izquierda", br: "↘ Abajo derecha" })[cc.modelData]; size: 10.5; muted: true }
                            Dropdown {
                                Layout.fillWidth: true
                                flat: true; h: 22
                                model: root.actions
                                current: cc.act
                                popupWidth: 200
                                onPicked: k => root.setCorner(cc.modelData, k)
                            }
                        }
                    }
                }
            }
            LabeledRow {
                label: "Tiempo de espera"; labelWidth: 110
                Seg {
                    model: [[1, "Al instante"], [150, "150 ms"], [300, "300 ms"], [500, "500 ms"]]
                    current: Settings.get("hotCornerDelay", 150)
                    onPicked: k => Settings.set("hotCornerDelay", k)
                }
            }
        }
        Section {
            Layout.fillWidth: true
            Layout.preferredWidth: 1
            Layout.alignment: Qt.AlignTop
            title: "Gestos del touchpad"
            Repeater {
                model: [
                    { key: "gesture3h", fingers: "3 dedos", dir: "← →", fixed: "Cambiar de espacio" },
                    { key: "gesture3Up", fingers: "3 dedos", dir: "↑", def: "vista" },
                    { key: "gesture3Down", fingers: "3 dedos", dir: "↓", def: "escritorio" },
                    { key: "gesture4Up", fingers: "4 dedos", dir: "↑", def: "spotlight" },
                    { key: "gesture4Down", fingers: "4 dedos", dir: "↓", def: "ninguna" }
                ]
                Item {
                    id: g
                    required property var modelData
                    required property int index
                    Layout.fillWidth: true
                    implicitHeight: 40
                    Rectangle { visible: g.index > 0; width: parent.width; height: 1; color: Theme.ov }
                    RowLayout {
                        anchors.fill: parent
                        spacing: 12
                        Rectangle { implicitWidth: 64; implicitHeight: 24; radius: 12; color: Theme.s4; Txt { anchors.centerIn: parent; text: g.modelData.fingers; size: 11.5; weight: Font.DemiBold } }
                        Txt { Layout.preferredWidth: 34; text: g.modelData.dir; size: 15; horizontalAlignment: Text.AlignHCenter }
                        Item { Layout.fillWidth: true }
                        Txt { visible: !!g.modelData.fixed; text: g.modelData.fixed ?? ""; weight: Font.Medium }
                        Dropdown {
                            visible: !g.modelData.fixed
                            flat: true
                            Layout.preferredWidth: 190
                            model: root.actions
                            current: Settings.get(g.modelData.key, g.modelData.def)
                            onPicked: k => Settings.set(g.modelData.key, k)
                        }
                    }
                }
            }
            SwRow { label: "Inercia al cambiar de espacio"; sub: "un deslizamiento rápido cambia de espacio aunque sea corto"; key: "gestureInertia"; def: true }
            RowLayout {
                Layout.topMargin: 4
                spacing: 4
                Txt { text: "Tocar para clic y velocidad:"; muted: true; size: 11.5 }
                Button { kind: "link"; text: "Ratón y panel táctil"; onClicked: Shell.open("ajustesapp", "raton") }
            }
        }
    }
}
