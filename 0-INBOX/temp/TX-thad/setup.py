import sys,json
sys.path.insert(0,'0-INBOX/temp/TX-thad')
from common import *
L=A.split('\n')
cols={}
n=1
for i,l in enumerate(L,1):
    if 'འཐད་པའི་རྒྱན' in l and re.search(r'(བཤད་པའོ)།། །།\s*$',l): cols[n]=i; n+=1
assert n==28,n
G={'g1':[1],'g2':[2,3,4,5,6],'g3':[7,8],'g4':[9,10,11,12,13,14],'g5':[15,16,17],'g6':[18,19,20,21],'g7':[22,23,24],'g8':[25,26,27]}
for g,cs in G.items():
    start=1 if g=='g1' else cols[cs[0]-1]+1
    end=len(L) if g=='g8' else cols[cs[-1]]
    out=[f'# group {g}: chapters {cs}; commentary lines {start}-{end}; chapter colophon lines: '+', '.join(f'ch{c}={cols[c]}' for c in cs),'']
    for c in cs:
        for r in [x for x in lines if x['c']==c]:
            out.append(f"{c}.{r['sid'].split('-')[1]}.{r['k']+1}\t{r['text']}")
    io.open(f'0-INBOX/temp/TX-thad/root_{g}.txt','w',encoding='utf-8').write('\n'.join(out)+'\n')
    print(g,start,end,len(out)-2,len(''.join(L[start-1:end])))
json.dump({'G':G,'cols':cols},open('0-INBOX/temp/TX-thad/groups.json','w'))
print({k:v[:1] for k,v in blocks.items() if not re.fullmatch(r'[1-9]\d*-\d+',k)}.keys())
