import sys
from PIL import Image
ns=sys.argv[2:]; filas=(len(ns)+1)//2
o=Image.new('RGB',(1688*2+10,790*filas))
for i,n in enumerate(ns): o.paste(Image.open(f'out/{n}.png').convert('RGB'),((i%2)*1698,(i//2)*790))
o.resize((2260,int(2260*o.height/o.width))).save(sys.argv[1])
