import hashlib, json
URL = """32e1cc11637a8d4a:42d0d0c65a101bc8e49a110f81c8ada8
6af4fdcc8cbf2411:b73546c86fb3bff522c0a61fe6091160
d27dee4a4a425b4e:bee35a203d4378bbabe3ff43a0296202
fffc04f5e6538567:42aae13656685b39c783935c1ee9cbc6
5f62fdc3a6acb201:0ad0e6368ceeccf3a1f7e93c5f69a0e8
9f1a9889ec6639f4:3234c1f7175c59fa9e278d739d85d444
5e39a526a08aa69d:85b64eaa3516da840b48dfc6163a45c6
8ef2f6d8a4cf00df:fea84943f90e95ce01a8beaa95a83a6b
02971740c4c9b03b:25987aa6c4e40617fba14433016c9fbd
048b832f3161ea61:dd336ac00a96661d9fc9b7b928534193
13587235d37ca930:ef475461e3121a16a0d28247ebaa4e61
5a5993a83edbfb0c:5bfb962e4522958a0043c09e739da4db"""
por = dict(l.split(':') for l in URL.split('\n'))
HOY = [
 ('inicio', 'Inicio', 'Las casas compiten con los botones: todo tiene el mismo contorno café y el mismo peso. El logo flota encima. El chef es lo menos trabajado y es el protagonista.'),
 ('mapa', 'Mapa', 'Se llama Aventura pero es una tabla. Media pantalla vacía y nada que dé ganas de llegar al Mercado.'),
 ('pre', 'Antes de cocinar', 'Una caja grande con texto. No se siente que ya vas a entrar a la cocina.'),
 ('victoria', 'Victoria', 'El mejor momento es el más oscuro: café y morado apagados, y el confeti tapa los números.'),
 ('equipo', 'Equipo', 'Los dibujos nuevos ya son buenos. El fondo de puntos se repite en 8 pantallas y ninguna se siente un lugar.'),
 ('truck', 'Mi truck', 'El truck flota. Los letreros se eligen por nombre en vez de verlos, y las muestras son chicas.'),
 ('menus', 'Menús', 'La comida se antoja, pero son tres tarjetas iguales. Falta decir "esto vendes tú".'),
 ('tienda', 'Tienda', 'Puro texto. Los cuatro paquetes de chiles se ven idénticos: no se nota cuál rinde más.'),
 ('amigos', 'Amigos', 'Casi vacía. No se ve el truck de tus amigos, que es lo que da ganas de visitarlos.'),
 ('pareja', 'En pareja', 'Cooperativo y Versus se explican con un corazón y un guante. Se entiende mejor con los chefs.'),
 ('chef', 'Arma tu chef', 'Brazos sueltos, sin manos, y los lentes borran los ojos. "Nombre de tu chef" casi no se lee sobre el morado.'),
 ('ajustes', 'Ajustes', 'Cumple. Solo hay que darle el estilo nuevo.'),
]
b, orden, notas = {}, [], {}
def tab(ruta, x, y, w, h, t, pag, inter=False):
    b[ruta] = {'x': x, 'y': y, 'w': w, 'h': h, 'title': t, 'page': pag, **({'is_interactive': True} if inter else {})}
    orden.append(ruta)
FILAS = [
 ('Entrar y jugar', [('Entrada','Entrada'),('Main','Inicio'),('Mapa','Mapa'),('PrePartida','Antes de cocinar')]),
 ('Después de jugar', [('Victoria','Victoria'),('Derrota','Casi, casi')]),
 ('Tu negocio', [('Equipo','Equipo'),('MiTruck','Mi truck: prueba los colores'),('MiCocina','Mi truck por dentro'),('Menus','Menús'),('Tienda','Tienda')]),
 ('Con amigos', [('Amigos','Amigos'),('Visita','Visita'),('EnPareja','En pareja'),('Sala','Sala de espera')]),
 ('Tú', [('Chef','Arma tu chef'),('Ajustes','Ajustes')]),
]
for i, (t, ps) in enumerate(FILAS):
    y = i * 760
    notas[f'fila{i}'] = {'x': 0, 'y': y - 232, 'text': t, 'kind': 'title1', 'maxW': 1700, 'page': 'nuevo'}
    for j, (r, n) in enumerate(ps): tab(f'{r}.dc.html', j * 924, y, 844, 390, n, 'nuevo', True)
tab('Estilo-Truck.dc.html', 0, 0, 1180, 620, 'El truck', 'estilo')
tab('Estilo-Chef.dc.html', 0, 740, 1180, 440, 'El chef', 'estilo')
tab('Estilo-Piezas.dc.html', 1260, 0, 1180, 700, 'Piezas', 'estilo')
for i, (k, t, n) in enumerate(HOY):
    h = hashlib.sha256(open(f'hoy/{k}.jpg', 'rb').read()).hexdigest()[:16]
    x, y = (i % 3) * 1240, (i // 3) * 510
    r = f'Hoy-{k}.dc.html'
    open(f'project/{r}', 'w').write(f'''<!doctype html>
<html lang="es">
<head>
<meta charset="utf-8">
<title>Hoy: {t}</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
<style>
body{{margin:0}}
</style>
</helmet>
<div style="width:844px;height:390px;overflow:hidden">
<img src="/_blob/{por[h]}" alt="Captura de {t} en la versión 0.0.17" style="width:844px;height:390px;display:block">
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{{"$preview":{{"width":844,"height":390}}}}'>
class Component extends DCLogic {{
  renderVals() {{
    return {{}};
  }}
}}
</script>
</body>
</html>
''')
    tab(r, x, y, 844, 390, f'Hoy: {t}', 'hoy')
    notas[f'nota{i}'] = {'x': x + 868, 'y': y, 'w': 300, 'text': n, 'page': 'hoy', 'fill': 'orange', 'size': 'l'}
json.dump({'v': 3, 'createdOnFiles': {'v': 1, 'at': '2026-12-23T15:00:00Z'}, 'title': 'Cocina Max: rediseño de toda la app', 'launch': {'view': 'canvas', 'page': 'nuevo'},
 'pages': [{'id': 'nuevo', 'name': 'Pantallas nuevas'}, {'id': 'estilo', 'name': 'Estilo'}, {'id': 'hoy', 'name': 'Revisión de hoy'}],
 'boards': b, 'order': orden, 'notes': notas, 'designSystems': []}, open('project/canvas.json', 'w'), ensure_ascii=False, indent=1)
print(len(orden))
