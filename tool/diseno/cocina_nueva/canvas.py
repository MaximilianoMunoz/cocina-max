# La página "La cocina nueva": capturas reales de la 0.0.18.
import json
B={'accion':'953c5d17f19bc00406c92edd597988ce','inicio':'91ea34d98f3053c6142ca787fe937bb8','fiesta':'6a383c25a7e1c448497bea28bc3ea825','hotdogs':'7dcd8a6d5318fc38321e6a56f5b9bdd4','tacos':'8e0671fb59b5c7a35d7acd21d3c267c7','tutorial':'36efa9e79ea61f588535145dbb4314fb'}
P=[('inicio','Con el equipo de inicio','La mesa se ve desde el lado del cocinero: atrás los aparatos y la tabla de armar, enfrente lo que se agarra. Comal de barro, cazo de cobre y jarras.'),
('accion','Con el equipo de lujo','Las mismas estaciones y del mismo tamaño, ahora de acero: lo que compras en Equipo es lo que ves al jugar.'),
('fiesta','Hora de fiesta','La calle se hace de noche y la mesa cambia de color sin que nada se mueva de lugar.'),
('hotdogs','Hot dogs','La misma cocina con salchichas y bollos.'),
('tacos','Tacos al pastor','El trompo ocupa el lugar de la freidora, y las salsas van en molcajete.'),
('tutorial','El primer nivel','Solo está lo que se usa. La mano señala lo que sigue.')]
d=json.load(open('project/canvas.json'))
d['pages'].insert(1,{'id':'cocina','name':'La cocina nueva'})
for i,(k,t,n) in enumerate(P):
    r=f'Cocina-{k}.dc.html'; x,y=(i%2)*1240,(i//2)*510
    open(f'project/{r}','w').write(f'''<!doctype html>
<html lang="es">
<head>
<meta charset="utf-8">
<title>{t}</title>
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
<img src="/_blob/{B[k]}" alt="Captura de la partida en la versión 0.0.18: {t.lower()}" style="width:844px;height:390px;display:block">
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
    d['boards'][r]={'x':x,'y':y,'w':844,'h':390,'title':t,'page':'cocina'}; d['order'].append(r)
    d['notes'][f'cocina{i}']={'x':x+868,'y':y,'w':300,'text':n,'page':'cocina','fill':'orange','size':'l'}
json.dump(d,open('project/canvas.json','w'),ensure_ascii=False,indent=1)
