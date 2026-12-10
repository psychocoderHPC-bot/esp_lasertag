from pathlib import Path
import json
from collections import defaultdict
p=Path(__file__).resolve().parent;d=json.loads((p/'verdrahtung.json').read_text())
used=defaultdict(list)
for wid,a,b,net,c in d['wires']:
 for h in [a,b]:used[h].append(wid)
for n,v,a,b in d['parts']:
 for h in [a,b]:used[h].append(n)
for n,h in d['components'].items():used[h].append(n)
assert not {h:v for h,v in used.items() if len(v)>1}, {h:v for h,v in used.items() if len(v)>1}
def block(h):
 if ':' not in h or h.startswith('OLED:'):return h
 b,v=h.split(':');c,r=v[0],int(v[1:]);half='F' if b=='B1' else 'E'
 assert 1<=r<=(30 if b=='B1' else 63)
 assert c in ('ABCDEFGHIJKL' if b=='B1' else 'ABCDEFGHIJ')
 return b+('left' if c<=half else 'right')+str(r)
for pairing in ['vertical','horizontal']:
 parent={}
 def find(x):
  x=block(x)
  while x in parent:x=parent[x]
  return x
 def join(a,b):
  a,b=find(a),find(b)
  if a!=b:parent[a]=b
 for wid,a,b,net,c in d['wires']:join(a,b)
 for r in [44,50,56]:
  if pairing=='vertical':join(f'B2:E{r}',f'B2:E{r+2}');join(f'B2:F{r}',f'B2:F{r+2}')
  else:join(f'B2:E{r}',f'B2:F{r}');join(f'B2:E{r+2}',f'B2:F{r+2}')
 expected={
 '3V3':['B1:K18','B2:E1','B2:E32','OLED:VCC'],
 'GND':['B1:K17','B2:C12','B2:D20','B2:C26','B2:E26','B2:A26','OLED:GND','B2:F46','B2:F52','B2:F58'],
 'TX':['B1:C12','B2:E16'],'RX':['B1:C13','B2:C25'],
 'BASE':['B2:C11','B2:E11','B2:D11'],
 'COLLECTOR':['B2:C10','B2:C6'],'ANODE':['B2:C5','B2:E5'],
 'VS_FILTER':['B2:D27','B2:C27','B2:E27','B2:A27'],
 'FIRE':['B1:C11','B2:E44'],'RELOAD':['B1:C9','B2:E50'],'RESET':['B1:C10','B2:E56'],
 'SDA':['B1:K8','OLED:SDA'],'SCL':['B1:K5','OLED:SCL']}
 roots={}
 for name,holes in expected.items():
  group={find(h) for h in holes};assert len(group)==1,(pairing,name,group)
  root=group.pop();assert root not in roots,(pairing,name,roots.get(root));roots[root]=name
 print('PASS:',pairing,'Tasterpaarung; alle 13 Netze korrekt und getrennt')
print('PASS: keine doppelt belegten Stecklöcher; alle Koordinaten im Boardraster')
