from pathlib import Path
import json,re,os,tempfile
os.environ.setdefault('MPLCONFIGDIR', tempfile.mkdtemp(prefix='lasertag-mpl-'))
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle,Circle,FancyBboxPatch
P=Path(__file__).resolve().parents[2]
# All coordinates name actual breadboard holes. Rails deliberately unused.
wires=[
('W01','B1:L18','B2:A1','3V3','red'),('W02','B1:L17','B2:F2','GND','black'),
('W03','B1:A12','B2:A16','TX / GPIO26','orange'),('W04','B1:A13','B2:A25','RX / GPIO27','purple'),
('W05','B1:A11','B2:B44','Feuer / GPIO25','green'),('W06','B1:A9','B2:B50','Laden / GPIO32','blue'),('W07','B1:A10','B2:B56','Neustart / GPIO33','brown'),
('W08','B1:L8','OLED:SDA','SDA / GPIO21','teal'),('W09','B1:L5','OLED:SCL','SCL / GPIO22','goldenrod'),
('W10','B2:H1','OLED:VCC','3V3','red'),('W11','B2:H2','OLED:GND','GND','black'),
('W12','B2:B1','B2:F1','3V3-Bruecke','red'),('W13','B2:G1','B2:B32','3V3 fuer R4','red'),
('W14','B2:A6','B2:A10','LED-K nach C','orange'),('W15','B2:A12','B2:H14','Emitter nach GND','black'),
('W16','B2:E20','B2:F20','R3 nach GND','black'),('W17','B2:D26','B2:H26','TSOP nach GND','black'),
('W18','B2:J2','B2:J14','GND-Verteiler','black'),('W19','B2:I14','B2:J20','GND-Verteiler','black'),
('W20','B2:I20','B2:J26','GND-Verteiler','black'),('W21','B2:I26','B2:J32','GND-Verteiler','black'),
('W22','B2:I32','B2:J46','GND fuer S1','black'),('W23','B2:I46','B2:J52','GND fuer S2','black'),('W24','B2:I52','B2:J58','GND fuer S3','black')]
parts=[('R1','180 Ω','B2:E1','B2:E5'),('D1','TSAL6200 A / K','B2:C5','B2:C6'),('R2','1 kΩ','B2:E11','B2:E16'),('R3','10 kΩ','B2:D11','B2:D20'),('R4','180 Ω','B2:E27','B2:E32'),('C1','100 nF','B2:E26','B2:E27'),('C2','100 µF: − / +','B2:A26','B2:A27')]
# R4 and C1 cannot share E27: move R4 endpoint to D27.
parts=[(n,v,('B2:D27' if n=='R4' else a),b) for n,v,a,b in parts]
components={'Q1 C':'B2:C10','Q1 B':'B2:C11','Q1 E':'B2:C12','TSOP 1 OUT':'B2:C25','TSOP 2 GND':'B2:C26','TSOP 3 VS':'B2:C27'}
for n,r in [('S1',44),('S2',50),('S3',56)]:
 for c,k in [('E',r),('F',r),('E',r+2),('F',r+2)]:components[f'{n} {c}{k}']=f'B2:{c}{k}'
left=['EN','VP','VN','D34','D35','D32','D33','D25','D26','D27','D14','D12','D13','GND','Vin']
right=['D23','D22','TX0','RX0','D21','D19','D18','D5','TX2','RX2','D4','D2','D15','GND','3V3']
for i in range(15):components['ESP '+left[i]+' links']=f'B1:C{i+4}';components['ESP '+right[i]+' rechts']=f'B1:K{i+4}'
(Path(__file__).resolve().parent/'verdrahtung.json').write_text(json.dumps({'wires':wires,'parts':parts,'components':components},indent=2,ensure_ascii=False))
plt.rcParams.update({'font.family':'DejaVu Sans','font.size':10})
COLORS={'red':'#cf3542','black':'#313f4c','orange':'#dc770c','purple':'#8644b0','green':'#20834f','blue':'#236bb1','brown':'#8f5832','teal':'#008b89','goldenrod':'#b38a05'}
def xy(ref):
 b,h=ref.split(':');c=h[0];r=int(h[1:]);cols='ABCDEFGHIJKL' if b=='B1' else 'ABCDEFGHIJ';i=cols.index(c);half=6 if b=='B1' else 5
 return i+(2 if i>=half else 0),r

def base(b,lo,hi,title,width=10):
 fig,ax=plt.subplots(figsize=(width,max(6,(hi-lo+6)*.24)))
 nc=12 if b=='B1' else 10;half=nc//2;cols='ABCDEFGHIJKL'[:nc]
 ax.set_xlim(-4,nc+13);ax.set_ylim(hi+2,lo-4);ax.set_aspect('equal');ax.axis('off')
 ax.add_patch(FancyBboxPatch((-1,lo-1.2),nc+3,hi-lo+2.4,boxstyle='round,pad=.1',fc='#f1f4f4',ec='#9dabb2'))
 for r in range(lo,hi+1):
  ax.text(-1.5,r,str(r),ha='right',va='center',fontsize=8)
  ax.text(nc+2.5,r,str(r),ha='left',va='center',fontsize=8)
  for off in [0,half+2]:ax.plot([off,off+half-1],[r,r],color='#d3dfe2',lw=3,zorder=1)
  for c in cols:
   x,y=xy(b+':'+c+str(r));ax.plot(x,y,'o',ms=3,color='#82929b',zorder=2)
 for c in cols:
  x,_=xy(b+':'+c+str(lo));ax.text(x,lo-1.7,c,ha='center',fontsize=10,weight='bold')
 ax.text(-3,lo-3.3,title,fontsize=14,weight='bold',color='#154d65')
 ax.text(half+.5,(lo+hi)/2,'M I T T E L R I N N E',rotation=90,fontsize=7,color='#b0b9bd',ha='center',va='center')
 return fig,ax

def dot(ax,p,color):ax.plot(*p,'o',ms=5,color=COLORS[color],zorder=7)
def wire(ax,a,b,col,label=None,route=None):
 p=xy(a);q=xy(b);pts=[p]+(route or [])+[q]
 ax.plot(*zip(*pts),color='white',lw=4.8,zorder=3);ax.plot(*zip(*pts),color=COLORS[col],lw=2.4,zorder=4)
 dot(ax,p,col);dot(ax,q,col)
 if label:ax.text((p[0]+q[0])/2+.18,(p[1]+q[1])/2,label,fontsize=7,color=COLORS[col],bbox={'fc':'white','ec':'none','alpha':.85,'pad':.4},zorder=8)
def label(ax,ref,text,col='black',x=16):
 p=xy(ref);end=(x-.2,p[1]);ax.plot([p[0],end[0]],[p[1],end[1]],color=COLORS[col],lw=1,zorder=5);dot(ax,p,col)
 ax.text(x,p[1],text,va='center',fontsize=8,color=COLORS[col],zorder=8,bbox={'fc':'white','ec':'none','alpha':.9,'pad':.5})
def save(fig,name):
 for ext in ['png','svg']:fig.savefig(P/'tutorial/assets/img'/f'{name}.{ext}',dpi=180,bbox_inches='tight',facecolor='white')
 plt.close(fig)
def devices(ax,lo,hi):
 for n,v,a,b in parts:
  pa,pb=xy(a),xy(b)
  if not(lo<=pa[1]<=hi and lo<=pb[1]<=hi):continue
  ax.plot([pa[0],pb[0]],[pa[1],pb[1]],color='#44515a',lw=2,zorder=5)
  mid=((pa[0]+pb[0])/2,(pa[1]+pb[1])/2)
  if n.startswith('R'):
   ax.add_patch(Rectangle((mid[0]-.3,mid[1]-.65),.6,1.3,fc='#e9c795',ec='#75572f',zorder=6))
  elif n=='D1':ax.add_patch(Circle(mid,.65,fc='#9c73ba',ec='#42304f',zorder=6))
  else:ax.add_patch(Rectangle((mid[0]-.25,mid[1]-.25),.5,.5,fc='#5997bc' if n=='C2' else '#d4a331',ec='#333',zorder=6))
  for p in [pa,pb]:ax.plot(*p,'o',ms=5,mfc='white',mec='#212b32',zorder=7)
 # show 3-pin devices by pin positions, no physical dimension promise
 for rows,name,pins in [([10,11,12],'Q1 BC337',['C','B','E']),([25,26,27],'U2 TSOP',['1 OUT','2 GND','3 VS'])]:
  if not(lo<=rows[0] and rows[-1]<=hi):continue
  for r,txt in zip(rows,pins):
   x,y=xy('B2:C'+str(r));ax.add_patch(Rectangle((x-.24,y-.24),.48,.48,fc='#252f35',zorder=7));ax.text(x-.45,y,txt,ha='right',va='center',fontsize=7,zorder=8,bbox={'fc':'white','ec':'none','alpha':.9,'pad':.2})
 for n,r in [('S1',44),('S2',50),('S3',56)]:
  if not(lo<=r and r+2<=hi):continue
  x,y=xy('B2:E'+str(r));xf,_=xy('B2:F'+str(r));ax.add_patch(Rectangle((x-.25,y-.3),xf-x+.5,2.6,fc='#cdd3d8',ec='#333',zorder=5));ax.add_patch(Circle(((x+xf)/2,y+1),.6,fc='#333',zorder=6))
  for c in 'EF':
   for rr in [r,r+2]:dot(ax,xy(f'B2:{c}{rr}'),'black')

def drawb2(lo,hi,name,title):
 f,a=base('B2',lo,hi,title)
 for wid,p,q,net,col in wires:
  if p.startswith('B2:') and q.startswith('B2:') and lo<=xy(p)[1]<=hi and lo<=xy(q)[1]<=hi:wire(a,p,q,col,wid)
 devices(a,lo,hi)
 # compact pin-specific notes positioned individually
 notes=[(1,'3V3: A1 von B1:L18', 'red'),(2,'GND: F2 von B1:L17','black'),(5,'D1 A=C5 · R1 E1–E5','orange'),(6,'D1 K=C6 → W14 → C-Knoten','orange'),(10,'Q1 C=C10','black'),(11,'Q1 B=C11; R2 E11–E16','black'),(12,'Q1 E=C12 → GND','black'),(16,'A16 ← B1:A12 / GPIO26','orange'),(20,'R3 D11–D20 → GND','black'),(25,'OUT C25; A25 → B1:A13','purple'),(26,'GND C26 · C1 E26 · C2 A26 (−)','black'),(27,'VS C27 · C1 E27 · C2 A27 (+)','red'),(30,'R4 D27–E32 = 180 Ω','red'),(32,'B32 ← G1 (3V3)','red'),(44,'S1: E44/F44/E46/F46','green'),(46,'B44 ← B1:A11 · GND via F46','green'),(50,'S2: E50/F50/E52/F52','blue'),(52,'B50 ← B1:A9 · GND via F52','blue'),(56,'S3: E56/F56/E58/F58','brown'),(58,'B56 ← B1:A10 · GND via F58','brown')]
 for r,txt,c in notes:
  if lo<=r<=hi:a.text(15,r,txt,fontsize=8,va='center',color=COLORS[c])
 # inputs clearly at actual endpoint, label port ID inside circle-ish tag
 for wid,p,q,net,col in wires:
  for endpoint,other in [(p,q),(q,p)]:
   if endpoint.startswith('B2:') and not other.startswith('B2:') and lo<=xy(endpoint)[1]<=hi:
    x,y=xy(endpoint);dot(a,(x,y),col);a.text(x-.4,y-.35,wid,fontsize=6,color=COLORS[col],zorder=9,bbox={'fc':'white','ec':'none','pad':.2})
 save(f,name)

f,a=base('B1',1,22,'B1 · BB-408P · ESP32: Antenne oben, USB unten',12)
a.add_patch(Rectangle((1.25,2.5),11.5,17,fc='#1d4d51',ec='#153039',zorder=3))
a.add_patch(Rectangle((4,3),5,2,fc='#162a2e',zorder=4));a.text(6.5,4,'ANTENNE',ha='center',color='white',fontsize=9,zorder=5)
a.add_patch(Rectangle((4,6),5,5,fc='#b4b9bb',ec='#ddd',zorder=4));a.text(6.5,8.5,'ESP32\nWROOM',ha='center',va='center',fontsize=10,zorder=5)
a.add_patch(Rectangle((5,18.5),3,1.5,fc='#babdc1',ec='#333',zorder=4));a.text(6.5,19.3,'USB-C',ha='center',fontsize=8,zorder=5)
for i,(l,r) in enumerate(zip(left,right)):
 row=i+4
 for ref,txt,x,ha in [(f'B1:C{row}',l,2.4,'left'),(f'B1:K{row}',r,11.6,'right')]:
  xx,yy=xy(ref);a.plot(xx,yy,'s',color='#e5c75c',ms=5,zorder=6);a.text(x,yy,txt,ha=ha,va='center',color='white',fontsize=7,zorder=6)
for wid,p,q,net,col in wires:
 if p.startswith('B1:'):
  x,y=xy(p);hx=xy('B1:C'+str(int(y)))[0] if x==0 else xy('B1:K'+str(int(y)))[0]
  a.plot([x,hx],[y,y],color=COLORS[col],lw=2,zorder=7);dot(a,(x,y),col)
  if x==0:
   a.text(-.4,y,f'{p[3:]} {wid}',ha='right',va='center',fontsize=7,color=COLORS[col],zorder=8,bbox={'fc':'white','ec':'none','pad':.2})
  else:a.text(16,y,f'{p[3:]} {wid} → {q}',va='center',fontsize=8,color=COLORS[col])
a.text(16,21,'C4–C18 / K4–K18: ESP-Pins\nA und L: freie Kabelkontakte\nStromschienen bleiben unbenutzt.',fontsize=9)
save(f,'05_esp32_steckposition')
drawb2(1,60,'06_breadboard_gesamt','B2 · BREADBOARD1 830 · Gesamtbestückung (Zeilen 1–60)')
drawb2(1,21,'07_sender_steckplan','Sender · vergrößerte Steckansicht')
drawb2(24,33,'08_empfaenger_steckplan','Empfänger · vergrößerte Steckansicht')
drawb2(42,60,'09_taster_steckplan','Drei Taster · vergrößerte Steckansicht')
print('6 diagram pairs generated')

# Cable harness view: each line has the exact endpoints written out.
f,a=plt.subplots(figsize=(13,8));a.set_xlim(0,100);a.set_ylim(13,0);a.axis('off')
a.text(0,.2,'Verbindungskabel · von Loch zu Loch / OLED-Pin',fontsize=19,weight='bold',color='#154d65')
for i,(wid,p,q,net,col) in enumerate(wires[:11],1):
 a.text(0,i,wid,va='center',fontsize=11,weight='bold');a.text(8,i,p,va='center',fontsize=12)
 a.plot([30,57],[i,i],color=COLORS[col],lw=3);a.plot([30,57],[i,i],'o',color=COLORS[col],ms=6)
 a.text(60,i,q,va='center',fontsize=12);a.text(79,i,net,va='center',fontsize=10,color=COLORS[col])
a.text(0,12.3,'B1 = BB-408P mit ESP32 · B2 = 830er-Breadboard · OLED über vier Buchsen-/Steckerkabel',fontsize=11)
save(f,'10_verbindungskabel')
