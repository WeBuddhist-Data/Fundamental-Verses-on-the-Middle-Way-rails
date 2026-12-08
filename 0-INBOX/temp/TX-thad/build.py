import sys,json,os,collections
sys.path.insert(0,'0-INBOX/temp/TX-thad')
from common import *
T='0-INBOX/temp/TX-thad/'
assert A==io.open(T+'source-snapshot.md',encoding='utf-8',newline='').read(),'commentary changed since placement'
d='0-INBOX/དབུ་མ་རྩ་བ་ཤེས་རབ་ཀྱི་འགྲེལ་བ་འཐད་པའི་རྒྱན།'
out=d+'/འཐད་པའི་རྒྱན།-transcluded.md'
copy=d+'/རྩ་བ། འཐད་པའི་རྒྱན་གྱི་ཚིགས་བཅད་ཕྱེད།.md'
rev=d+'/འཐད་པའི་རྒྱན།-review-notes.md'
for f in (out,copy,rev): assert not os.path.exists(f),f
U=[u for g in range(1,9) for u in json.load(io.open(T+f'units_g{g}.json',encoding='utf-8'))]
nl='\r\n' if '\r\n' in A else '\n'
L=A.split(nl)
keys=[f"{r['c']}.{r['sid'].split('-')[1]}.{r['k']+1}" for r in lines]
txt={k:r['text'] for k,r in zip(keys,lines)}
stan=collections.OrderedDict()
for k in keys: stan.setdefault(k.rsplit('.',1)[0].replace('.','-'),[]).append(k)
def pos(u):
    n=u['line'];col=0
    if u.get('phrase'):
        l=L[n-1].replace('\xa0',' ');p=u['phrase'].replace('\xa0',' ')
        assert l.count(p)==1,(n,p); col=l.index(p)
        if not L[n-1][:col].strip(): col=0
        assert col==0 or L[n-1][:col].rstrip(' \xa0').endswith('།'),('shad',n,p)
    assert L[n-1].strip(),n
    return (n,col)
# fixed ordering rank = root order
rank={'0-1':0,'0-2':1,'0-3':2}
for i,k in enumerate(keys): rank[k]=10+i*10
for c in range(1,28):
    rank[f'{c}-a']=max(rank[k] for k in keys if k.startswith(f'{c}.'))+1
rank.update({'a-1':10**6,'a-2':10**6+1,'b-1':10**6+2})
items=[];seen=[];blks=[]
for u in U:
    p=pos(u)
    if 'block' in u:
        blks.append(u['block']); items.append((p,rank[u['block']],'block',u['block'],u))
    else:
        i,j=keys.index(u['first']),keys.index(u['last']); assert i<=j
        ks=keys[i:j+1];seen+=ks
        items.append((p,rank[ks[0]],'verse',ks,u))
assert sorted(seen,key=keys.index)==keys,('coverage',len(seen),len(keys))
want=['0-1','0-2','0-3']+[f'{c}-a' for c in range(1,28)]+['a-1','a-2','b-1']
assert sorted(blks)==sorted(want),set(want)^set(blks)
for b in want: assert re.search(r'\^'+b+r'[ \t]*\r?$',R,re.M),b
items.sort(key=lambda x:(x[0],x[1]))
# merge verse runs at the same position when contiguous
merged=[]
for it in items:
    if merged and it[2]=='verse' and merged[-1][2]=='verse' and merged[-1][0]==it[0] and keys.index(it[3][0])==keys.index(merged[-1][3][-1])+1:
        merged[-1]=(it[0],merged[-1][1],'verse',merged[-1][3]+it[3],it[4])
    else: merged.append(it)
pieces=collections.defaultdict(list);parts=[]
for p,_,kind,val,u in merged:
    if kind=='block': parts.append((p,[('root',val)])); continue
    runs=[]
    for k in val:
        s=k.rsplit('.',1)[0].replace('.','-')
        if runs and runs[-1][0]==s: runs[-1][1].append(k)
        else: runs.append((s,[k]))
    ll=[]
    for s,ks in runs:
        if ks==stan[s]: ll.append(('root',s))
        else: pieces[s].append(ks); ll.append(('copy',(s,tuple(ks))))
    parts.append((p,ll))
pid={};cb=[]
for s in stan:
    if s not in pieces: continue
    for n,ks in enumerate(sorted(pieces[s],key=lambda x:keys.index(x[0]))):
        pid[(s,tuple(ks))]=s+'abcd'[n]
        ls=[txt[k] for k in ks]; cb.append('\n'.join(ls[:-1]+[ls[-1].rstrip()+f' ^{s}{"abcd"[n]}']))
ins={}
for p,ll in parts:
    links=[f'![[{ROOT}#^{v}]]' if t=='root' else f'![[{copy}#^{pid[v]}]]' for t,v in ll]
    g=ins.setdefault(p[0],{})
    g.setdefault(p[1],[]).extend(links)
res=[]
for i,l in enumerate(L,1):
    if i not in ins: res.append(l); continue
    cols=sorted(ins[i]);cuts=cols+[len(l)]
    if cols[0]>0: res.append(l[:cols[0]].rstrip())
    for n,col in enumerate(cols):
        if res and res[-1].strip(): res.append('')
        res+=ins[i][col]+['',l[col:cuts[n+1]].rstrip()]
t=nl.join(res)
strip=lambda s:re.sub(r'\s+','',re.sub(r'!\[\[[^\]]*\]\]','',s))
assert strip(t)==strip(A),'commentary text changed'
# every root line embedded exactly once
cm={v:list(k[1]) for k,v in pid.items()};got=[]
for f,b in re.findall(r'!\[\[([^\]#]*)#\^([\w-]+)\]\]',t):
    if f==ROOT: got+=stan.get(b,[])
    else: got+=cm[b]
assert sorted(got,key=keys.index)==keys,'embed coverage'
fm='---\nderived_from: '+ROOT+'\nnote: only the stanzas that the commentary explains in separate places, split into pieces; every other stanza is transcluded from the source file itself\nstatus: draft\n---\n\n'
io.open(copy,'w',encoding='utf-8',newline='\n').write(fm+'\n\n'.join(cb)+'\n')
io.open(out,'w',encoding='utf-8',newline='').write(t)
esc=lambda s:str(s).replace('|','/').replace('\n',' ')
ooo=[u for u in U if u.get('ooo')]
rows=lambda us:'\n'.join(f"| {u.get('block') or u['first']+'–'+u['last']} | {u['line']} | {esc(u.get('note',''))} |" for u in us)
big=sum(len(v) for v in pieces.values())
io.open(rev,'w',encoding='utf-8',newline='\n').write(
f"# Review notes — འཐད་པའི་རྒྱན། (root transclusion)\n\nPlaced by reading the commentary against the root and the TOC tree. Not checked by a human. Line numbers refer to `1-SOURCES/Commentaries/` as of this build.\n\n## Placed out of root order (the commentary explains these early or late)\n\n| Root | Line | Note |\n|---|---|---|\n{rows(ooo)}\n\n## Doubtful placements\n\n| Root | Line | Note |\n|---|---|---|\n{rows([u for u in U if u.get('note') and not u.get('ooo')])}\n")
print('units',len(U),'embeds',len(re.findall(r'!\[\[',t)),'root lines',len(got),'split stanzas',len(pieces),'pieces',big,'ooo',len(ooo),'noted',sum(1 for u in U if u.get('note') and not u.get('ooo')))
