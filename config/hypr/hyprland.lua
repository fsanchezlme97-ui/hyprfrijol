-- hyprq · Hyprland (0.57+, configuración en Lua)
--
-- Se arranca con la sesión «Hyprland (hyprQ)» o con `hq-session`, que ejecuta:
--   start-hyprland -- --config <repo>/config/hypr/hyprland.lua
-- No usa ~/.config/hypr, así que convive con cualquier otra configuración de Hyprland.
--
-- Tus cambios personales van en ~/.config/hyprq/local.lua (nunca se sobrescribe).

-- Carpeta de este archivo → raíz del repo
local here = debug.getinfo(1, "S").source:match("^@(.*)/[^/]*$") or "."
local HOME = os.getenv("HOME")

HF = {
    root  = here:gsub("/config/hypr$", ""),
    hypr  = here,
    state = HOME .. "/.local/state/hyprq",   -- colores, fondo y estado generados
    user  = HOME .. "/.config/hyprq",        -- ajustes del usuario
}
-- Rutas para órdenes de shell: con espacios o paréntesis en la carpeta del proyecto se escapan con «\» (vale también
-- dentro de sh -c '…'). HF.scriptsDir es la ruta tal cual (PATH). Sin caracteres raros, quedan igual.
function HF.sh(p) return (p:gsub("([^%w%._/%-+,:=@])", "\\%1")) end
HF.scriptsDir = HF.root .. "/scripts"
HF.scripts = HF.sh(HF.scriptsDir)
HF.qs      = "qs -p " .. HF.sh(HF.root .. "/config/quickshell")

package.path = HF.hypr .. "/?.lua;" .. package.path

-- Ejecuta un archivo Lua si existe; devuelve lo que devuelva el archivo
function HF.load(path)
    local f = io.open(path, "r")
    if not f then return nil end
    f:close()
    local ok, res = pcall(dofile, path)
    if not ok then
        hl.notification.create({ text = "hyprQ: error en " .. path .. ": " .. tostring(res), timeout = 8000 })
        return nil
    end
    return res
end

-- Colores base (Grafito). hq-apply genera settings.lua con la paleta y el estilo elegidos.
HF.colors = require("hq.colors_default")

require("hq.env")
require("hq.input")
require("hq.look")
require("hq.rules")
require("hq.binds")
require("hq.floatsnap")    -- encajar ventanas flotantes al soltarlas en un borde (Snap.qml: snap drop)
require("hq.autostart")

HF.load(HF.state .. "/settings.lua")  -- generado por hq-apply desde ~/.config/hyprq/settings.json
require("hq.workspaces")          -- espacios por pantalla (usa HF.wsPrimary / HF.wsKnown de settings.lua)
HF.load(HF.user .. "/local.lua")      -- ajustes personales
