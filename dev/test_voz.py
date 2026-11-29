#!/usr/bin/env python3
"""Pruebas de la voz sin micrófono ni ventanas: el suelo de ruido de la VAD de hq-dictate (el fallo que dejaba los turnos
de la conversación sin cerrar) y los autotests de hq-voice y hq-ai. No ejecuta nada del escritorio."""
import array
import importlib.machinery
import importlib.util
import pathlib
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
loader = importlib.machinery.SourceFileLoader("hqd", str(ROOT / "scripts/hq-dictate"))
spec = importlib.util.spec_from_loader("hqd", loader)
m = importlib.util.module_from_spec(spec)
loader.exec_module(m)


def pcm(db, n=m.FRAME):
    """Un cuadro de 30 ms de una onda cuadrada a ese nivel (dB respecto al máximo)."""
    amp = int(32767 * 10 ** (db / 20))
    return array.array("h", [amp if i % 2 else -amp for i in range(n)]).tobytes()


def floor_after(start, dbs, warm_first=6):
    f = start
    for i, d in enumerate(dbs):
        f = m.next_floor(f, d, warm=i < warm_first)
    return f


def check(cond, what):
    if not cond:
        print("FALLA:", what)
        sys.exit(1)


# medición de nivel
check(abs(m.frame_db(pcm(-20)) + 20) < 0.5, "frame_db mide el nivel")
check(m.frame_db(b"") == -90.0, "frame_db sin audio")
# un cuarto silencioso (−60 dB) baja el suelo deprisa: la voz se detecta pronto
check(floor_after(-45.0, [-60.0] * 30) < -55, "el suelo baja en un cuarto silencioso")
# un cuarto ruidoso (−37 dB) sube el suelo: el ruido no cuenta como voz para siempre (turnos que no cerraban)
check(floor_after(-45.0, [-37.0] * 200) > -40, "el suelo sube en un cuarto ruidoso")
# tramos mudos al abrir el micrófono: no mueven el suelo; pasada la calibración, el suelo sí baja
check(m.next_floor(-45.0, -90.0, warm=True) == -45.0, "los primeros tramos mudos no cuentan")
check(m.next_floor(-45.0, -90.0, warm=False) < -45.0, "después, un micrófono con puerta de ruido baja el suelo")
# límites del suelo
check(floor_after(-45.0, [-80.0] * 500, 0) >= -80.0, "el suelo no baja de −80")
check(floor_after(-45.0, [-10.0] * 500, 0) <= -32.0, "el suelo no sube de −32")
# la voz no sube el suelo de golpe (sube despacio): los 3 cuadros que tarda en detectarse apenas lo mueven
check(floor_after(-60.0, [-20.0] * 3, 0) < -55, "la voz no sube el suelo de golpe")

for cmd in ([sys.executable, "-I", str(ROOT / "scripts/hq-voice"), "selftest"], [str(ROOT / "scripts/hq-ai"), "selftest"]):
    r = subprocess.run(cmd, capture_output=True, text=True, timeout=120)
    check(r.returncode == 0, f"{pathlib.Path(cmd[-2]).name} selftest: {(r.stdout + r.stderr)[-300:]}")
print("ok: voz (suelo de ruido de la VAD, hq-voice, hq-ai)")
