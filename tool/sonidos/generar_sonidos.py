"""Genera los sonidos y la música de Cocina Max (síntesis, sin archivos de
terceros): efectos cortos en WAV y la música de marimba en M4A.

    python3 tool/sonidos/generar_sonidos.py

Deja todo en assets/sonidos/. Necesita macOS (usa `afconvert` para el M4A).
"""
import math
import os
import random
import struct
import subprocess
import wave

FS = 22050
SALIDA = os.path.join(os.path.dirname(__file__), '..', '..', 'assets', 'sonidos')
random.seed(7)


def vacio(seg):
    return [0.0] * int(FS * seg)


def mezclar(buf, sonido, inicio=0.0, vol=1.0, envolver=False):
    i0 = int(inicio * FS)
    n = len(buf)
    for k, v in enumerate(sonido):
        j = i0 + k
        if j >= n:
            if not envolver:
                break
            j %= n
        buf[j] += v * vol


def tono(f, dur, armonicos=((1, 1.0),), caida=6.0, ataque=0.004, glide=None):
    """Seno con armónicos y caída exponencial; [glide] = frecuencia final."""
    n = int(FS * dur)
    out = []
    fase = [0.0] * len(armonicos)
    for k in range(n):
        t = k / FS
        fk = f if glide is None else f + (glide - f) * (t / dur)
        env = min(1.0, t / ataque) * math.exp(-t * caida)
        v = 0.0
        for idx, (mult, amp) in enumerate(armonicos):
            fase[idx] += 2 * math.pi * fk * mult / FS
            v += amp * math.sin(fase[idx])
        out.append(v * env)
    return out


def ruido(dur, caida=8.0, paso_alto=0.0, paso_bajo=1.0, ataque=0.002):
    """Ruido con filtros de un polo (paso_alto/paso_bajo entre 0 y 1)."""
    n = int(FS * dur)
    out = []
    lp = 0.0
    prev = 0.0
    hp = 0.0
    for k in range(n):
        t = k / FS
        x = random.uniform(-1, 1)
        lp += paso_bajo * (x - lp)
        hp = paso_alto * (hp + lp - prev) if paso_alto else lp
        prev = lp
        env = min(1.0, t / ataque) * math.exp(-t * caida)
        out.append(hp * env)
    return out


def sierra(f, dur, caida=4.0, vibrato=0.0, glide=None):
    n = int(FS * dur)
    out = []
    fase = 0.0
    lp = 0.0
    for k in range(n):
        t = k / FS
        fk = (f if glide is None else f + (glide - f) * t / dur) * (
            1 + vibrato * math.sin(2 * math.pi * 7 * t))
        fase = (fase + fk / FS) % 1.0
        x = 2 * fase - 1
        lp += 0.15 * (x - lp)
        env = min(1.0, t / 0.01) * math.exp(-t * caida)
        out.append(lp * env)
    return out


def marimba(f, dur=0.9, vol=1.0):
    return [v * vol for v in tono(f, dur, ((1, 1.0), (4, .22), (10, .06)), caida=7.0, ataque=0.002)]


def campana(f, dur=0.8):
    return tono(f, dur, ((1, 1.0), (2.01, .5), (3.02, .25), (5.4, .12)), caida=5.0)


def nota(nombre):
    notas = {'C': 0, 'C#': 1, 'D': 2, 'D#': 3, 'E': 4, 'F': 5, 'F#': 6, 'G': 7,
             'G#': 8, 'A': 9, 'A#': 10, 'B': 11}
    n, o = nombre[:-1], int(nombre[-1])
    return 440.0 * 2 ** ((notas[n] + 12 * (o - 4) - 9) / 12)


def guardar(nombre, buf, vol=0.85):
    pico = max(1e-6, max(abs(v) for v in buf))
    ruta = os.path.join(SALIDA, nombre + '.wav')
    with wave.open(ruta, 'w') as w:
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(FS)
        w.writeframes(b''.join(
            struct.pack('<h', int(max(-1, min(1, v / pico * vol)) * 32767)) for v in buf))
    return ruta


def efectos():
    # Al poner algo en un plato o en la charola: "plop".
    b = vacio(.16)
    mezclar(b, tono(620, .12, caida=28, glide=260))
    mezclar(b, ruido(.03, caida=120, paso_bajo=.5), vol=.25)
    guardar('poner', b, .7)

    # Carne cruda a la plancha: plop + chisporroteo corto.
    b = vacio(.45)
    mezclar(b, tono(300, .1, caida=30, glide=160), vol=.8)
    mezclar(b, ruido(.4, caida=7, paso_alto=.92, paso_bajo=.9), inicio=.02, vol=.5)
    guardar('carne', b, .7)

    # Chisporroteo en bucle mientras hay algo en la lumbre.
    b = vacio(2.0)
    base = ruido(2.0, caida=0, paso_alto=.95, paso_bajo=.85)
    mezclar(b, base, vol=.18, envolver=True)
    for _ in range(70):
        t = random.uniform(0, 2.0)
        mezclar(b, ruido(.012, caida=300, paso_alto=.8), inicio=t,
                vol=random.uniform(.3, .9), envolver=True)
    guardar('chisporroteo', b, .5)

    # Entregar: zumbido corto y campanita.
    b = vacio(.75)
    mezclar(b, ruido(.12, caida=18, paso_alto=.6, paso_bajo=.4), vol=.4)
    mezclar(b, campana(nota('E6'), .6), inicio=.06, vol=.8)
    mezclar(b, campana(nota('B6'), .5), inicio=.12, vol=.4)
    guardar('entrega', b, .8)

    # Monedas.
    b = vacio(.45)
    for k, f in enumerate((nota('C7'), nota('E7'), nota('G7'))):
        mezclar(b, tono(f, .18, ((1, 1), (2.7, .4)), caida=22), inicio=k * .07, vol=.7)
    guardar('monedas', b, .75)

    # Propina: destellos que suben.
    b = vacio(.6)
    for k, n in enumerate(('C6', 'E6', 'G6', 'C7')):
        mezclar(b, campana(nota(n), .3), inicio=k * .06, vol=.6)
    guardar('propina', b, .7)

    # Combo: cada entrega seguida suena una nota más arriba (pentatónica),
    # con su quinta para que brille.
    escala = ('D5', 'E5', 'G5', 'A5', 'C6', 'D6', 'E6')
    quintas = ('A5', 'B5', 'D6', 'E6', 'G6', 'A6', 'B6')
    for k, (n1, n2) in enumerate(zip(escala, quintas)):
        b = vacio(.6)
        mezclar(b, marimba(nota(n1), .5), vol=.9)
        mezclar(b, marimba(nota(n2), .5), inicio=.07, vol=.7)
        if k >= 3:
            mezclar(b, campana(nota(n2), .4), inicio=.12, vol=.3)
        guardar(f'combo{k + 2}', b, .75)

    # Cliente enojado: gruñido que baja.
    b = vacio(.55)
    mezclar(b, sierra(150, .5, caida=3, vibrato=.06, glide=90))
    guardar('enojado', b, .75)

    # Se quemó: siseo y golpe sordo.
    b = vacio(.5)
    mezclar(b, ruido(.45, caida=6, paso_alto=.9, paso_bajo=.8), vol=.6)
    mezclar(b, tono(95, .25, caida=12), vol=.9)
    guardar('quemado', b, .75)

    # A la basura: golpe y traqueteo.
    b = vacio(.35)
    mezclar(b, tono(80, .2, caida=18), vol=1)
    mezclar(b, ruido(.2, caida=20, paso_alto=.5, paso_bajo=.6), inicio=.02, vol=.4)
    guardar('basura', b, .75)

    # No se puede: dos pitidos graves.
    b = vacio(.3)
    for k in range(2):
        mezclar(b, tono(220, .09, ((1, 1), (3, .35)), caida=25), inicio=k * .12)
    guardar('error', b, .6)

    # Estrella ganada a media partida.
    b = vacio(1.1)
    for k, n in enumerate(('C5', 'E5', 'G5', 'C6')):
        mezclar(b, marimba(nota(n), .9 if k == 3 else .4), inicio=k * .09)
    mezclar(b, campana(nota('C7'), .6), inicio=.3, vol=.4)
    guardar('estrella', b, .85)

    # Power-up.
    b = vacio(.5)
    mezclar(b, tono(300, .45, ((1, 1), (2, .4)), caida=4, glide=1200), vol=.6)
    mezclar(b, ruido(.4, caida=6, paso_alto=.95), vol=.15)
    guardar('powerup', b, .7)

    # Cuenta regresiva y arranque.
    guardar('cuenta', tono(880, .14, ((1, 1), (2, .3)), caida=18), .6)
    b = vacio(.5)
    mezclar(b, tono(1320, .45, ((1, 1), (2, .4), (3, .2)), caida=5))
    mezclar(b, tono(1760, .4, caida=6), inicio=.02, vol=.4)
    guardar('arranque', b, .7)

    # Rush: alarma corta.
    b = vacio(.6)
    for k in range(3):
        mezclar(b, tono(988, .1, ((1, 1), (3, .4)), caida=10), inicio=k * .17)
    guardar('rush', b, .65)

    # Victoria: fanfarria de marimba.
    b = vacio(2.2)
    for k, n in enumerate(('C5', 'E5', 'G5', 'C6', 'E6')):
        mezclar(b, marimba(nota(n), .6), inicio=k * .1)
    for n in ('C5', 'E5', 'G5', 'C6'):
        mezclar(b, marimba(nota(n), 1.6, .8), inicio=.6)
    mezclar(b, campana(nota('G6'), 1.2), inicio=.6, vol=.35)
    guardar('victoria', b, .85)

    # Derrota: "wa wa wa waaa".
    b = vacio(2.0)
    for k, n in enumerate(('G3', 'F#3', 'F3')):
        mezclar(b, sierra(nota(n), .35, caida=3, vibrato=.01), inicio=k * .32)
    mezclar(b, sierra(nota('E3'), 1.0, caida=1.6, vibrato=.03), inicio=.96)
    guardar('derrota', b, .75)


def musica(nombre, bpm, melodia, bajo, sacudidor=True, vol_mel=1.0):
    corchea = 60.0 / bpm / 2
    compases = len(melodia)
    largo = compases * 8 * corchea
    b = vacio(largo)
    for c, compas in enumerate(melodia):
        for k, n in enumerate(compas):
            if n == '-':
                continue
            t = (c * 8 + k) * corchea
            acento = 1.0 if k % 2 == 0 else .75
            mezclar(b, marimba(nota(n), .8, vol_mel * acento), inicio=t, envolver=True)
    # Bajo de guitarrón en los tiempos 1 y 3.
    for c, (n1, n2) in enumerate(bajo):
        for k, n in ((0, n1), (4, n2)):
            t = (c * 8 + k) * corchea
            mezclar(b, tono(nota(n), .7, ((1, 1), (2, .5), (3, .15)), caida=4),
                    inicio=t, vol=.9, envolver=True)
    # Acordes suaves en 2 y 4 (marimba de acompañamiento).
    acordes = {'C': ('C4', 'E4', 'G4'), 'F': ('F4', 'A4', 'C5'), 'G': ('G4', 'B4', 'D5')}
    for c, (n1, _) in enumerate(bajo):
        raiz = n1[0]
        for k in (2, 6):
            t = (c * 8 + k) * corchea
            for n in acordes[raiz]:
                mezclar(b, marimba(nota(n), .4, .28), inicio=t, envolver=True)
    if sacudidor:
        for k in range(compases * 8):
            t = k * corchea
            mezclar(b, ruido(.05, caida=60, paso_alto=.97), inicio=t,
                    vol=.12 if k % 2 else .06, envolver=True)
    ruta = guardar(nombre, b, .7)
    m4a = ruta[:-4] + '.m4a'
    subprocess.run(['afconvert', '-f', 'm4af', '-d', 'aac', '-b', '48000', ruta, m4a], check=True)
    os.remove(ruta)


def efectos_fiesta():
    """Lo de la piñata. Va al final para no mover el azar de los demás."""
    # ¡En su punto!: chispazo y tres notas brillantes.
    b = vacio(.75)
    mezclar(b, ruido(.12, caida=26, paso_alto=.93), vol=.35)
    for k, n in enumerate(('G5', 'B5', 'E6')):
        mezclar(b, marimba(nota(n), .5), inicio=k * .06, vol=.8)
    mezclar(b, campana(nota('B6'), .5), inicio=.18, vol=.45)
    guardar('enSuPunto', b, .8)

    # Se prende un pico de la piñata: tilín.
    b = vacio(.4)
    mezclar(b, campana(nota('A6'), .35), inicio=.0, vol=.7)
    mezclar(b, campana(nota('D7'), .3), inicio=.05, vol=.5)
    guardar('pico', b, .7)

    # La piñata se llenó: arpegio que sube y se queda.
    b = vacio(1.3)
    for k, n in enumerate(('C5', 'E5', 'G5', 'C6', 'E6', 'G6')):
        mezclar(b, marimba(nota(n), .7), inicio=k * .075, vol=.9)
    for n in ('C6', 'E6', 'G6'):
        mezclar(b, campana(nota(n), .7), inicio=.48, vol=.3)
    guardar('pinataLlena', b, .85)

    # Se rompe la piñata: palazo, barro que truena y dulces que caen.
    b = vacio(1.4)
    mezclar(b, tono(150, .2, caida=16, glide=70), vol=1.0)
    mezclar(b, ruido(.3, caida=14, paso_alto=.55, paso_bajo=.7), inicio=.01, vol=.9)
    for _ in range(22):
        t = random.uniform(.12, 1.0)
        mezclar(b, tono(random.uniform(1500, 3600), .07, caida=45), inicio=t,
                vol=random.uniform(.12, .4))
    for k, n in enumerate(('G5', 'C6', 'E6', 'G6')):
        mezclar(b, marimba(nota(n), .6), inicio=.16 + k * .08, vol=.7)
    guardar('pinataRota', b, .9)


MELODIA_PARTIDA = [
    ['G5', 'E5', 'C5', 'E5', 'G5', 'A5', 'G5', 'E5'],
    ['A5', 'F5', 'C5', 'F5', 'A5', 'C6', 'A5', 'F5'],
    ['B5', 'G5', 'D5', 'G5', 'B5', 'D6', 'B5', 'G5'],
    ['C6', 'G5', 'E5', 'G5', 'C6', '-', 'E6', 'D6'],
    ['E6', 'D6', 'C6', 'G5', 'E5', 'G5', 'C6', 'E6'],
    ['F6', 'E6', 'D6', 'C6', 'A5', 'C6', 'F6', 'A5'],
    ['G5', 'B5', 'D6', 'G6', 'F6', 'D6', 'B5', 'G5'],
    ['C6', 'E6', 'G6', 'E6', 'C6', 'G5', 'C6', '-'],
]
BAJO_PARTIDA = [('C3', 'G2'), ('F2', 'C3'), ('G2', 'D3'), ('C3', 'G2'),
                ('C3', 'G2'), ('F2', 'C3'), ('G2', 'D3'), ('C3', 'G2')]

MELODIA_MENU = [
    ['E5', '-', 'G5', '-', 'C6', '-', 'G5', '-'],
    ['F5', '-', 'A5', '-', 'C6', '-', 'A5', '-'],
    ['D5', '-', 'G5', '-', 'B5', '-', 'G5', '-'],
    ['E5', '-', 'G5', '-', 'C6', 'D6', 'E6', '-'],
]
BAJO_MENU = [('C3', 'G2'), ('F2', 'C3'), ('G2', 'D3'), ('C3', 'G2')]

# La Hora de fiesta: más rápida y aguda, para sus 6 segundos.
MELODIA_FIESTA = [
    ['C6', 'E6', 'G6', 'E6', 'C6', 'E6', 'G6', 'A6'],
    ['A6', 'F6', 'C6', 'F6', 'A6', 'G6', 'F6', 'E6'],
    ['D6', 'G6', 'B6', 'G6', 'D6', 'G6', 'B6', 'A6'],
    ['G6', 'E6', 'C6', 'E6', 'G6', 'E6', 'C6', 'G5'],
]
BAJO_FIESTA = [('C3', 'G2'), ('F2', 'C3'), ('G2', 'D3'), ('C3', 'G2')]

if __name__ == '__main__':
    os.makedirs(SALIDA, exist_ok=True)
    efectos()
    musica('musica_partida', 140, MELODIA_PARTIDA, BAJO_PARTIDA)
    musica('musica_menu', 104, MELODIA_MENU, BAJO_MENU, sacudidor=False, vol_mel=.8)
    musica('musica_fiesta', 176, MELODIA_FIESTA, BAJO_FIESTA, vol_mel=1.1)
    efectos_fiesta()
    print('Listo:', sorted(os.listdir(SALIDA)))
