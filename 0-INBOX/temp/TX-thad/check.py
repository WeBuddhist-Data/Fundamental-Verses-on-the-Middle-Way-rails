import sys,json
sys.path.insert(0,'0-INBOX/temp/TX-thad')
from common import *
g=sys.argv[1]
J=json.load(io.open(f'0-INBOX/temp/TX-thad/units_{g}.json',encoding='utf-8'))
exp=[l.split('\t')[0] for l in io.open(f'0-INBOX/temp/TX-thad/root_{g}.txt',encoding='utf-8').read().split('\n') if '\t' in l]
L=A.replace('\r\n','\n').split('\n')
i=0;last=(0,-1);bad=0
def err(*a):
    global bad; bad+=1; print('ERR',*a)
for u in J:
    if 'block' in u: key=None
    else:
        if i>=len(exp) or u['first']!=exp[i]: err('expected first',exp[i] if i<len(exp) else None,'got',u['first']); break
        if u['last'] not in exp[i:]: err('bad last',u['last']); break
        i=exp.index(u['last'],i)+1
    n=u['line']; l=L[n-1].replace('\xa0',' '); col=0
    if not l.strip(): err('blank line',n)
    if u.get('phrase'):
        p=u['phrase'].replace('\xa0',' ')
        if l.count(p)!=1: err('phrase count',l.count(p),n,p); continue
        col=l.index(p)
        if col and not l[:col].rstrip().endswith('།'): err('not after shad',n,p)
    if u.get('ooo'): continue
    if (n,col)<last: err('order goes back',n,u)
    last=(n,col)
if i!=len(exp): err('coverage',i,len(exp))
print('units',len(J),'errors',bad)
