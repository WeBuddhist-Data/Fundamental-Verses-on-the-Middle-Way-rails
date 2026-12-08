import io,re,glob
SRC='1-SOURCES/Commentaries/དབུ་མ་རྩ་བ་ཤེས་རབ་ཀྱི་འགྲེལ་བ་འཐད་པའི་རྒྱན།.md'
ROOT=glob.glob('1-SOURCES/Text/དབུ་མ་རྩ་བའི་ཚིག་ལེའུར*.md')[0].replace(chr(92),'/')
A=io.open(SRC,encoding='utf-8',newline='').read()
R=io.open(ROOT,encoding='utf-8').read()
SKIP=set(' \t\r\n\xa0།་༌༔༑')
nz=lambda s:''.join(c for c in s if c not in SKIP)
mp=[i for i,c in enumerate(A) if c not in SKIP]; nb=''.join(A[i] for i in mp)
TRAIL=re.compile(r'(?:[ \t]*\^[\w-]+)+[ \t]*$')
blocks={};lines=[]
for b in re.split(r'\n\s*\n',R):
    b=b.strip()
    m=re.search(r'\^([0-9ab]+-[0-9a-z]+)\s*$',b)
    if not m: continue
    sid=m.group(1)
    ls=[TRAIL.sub('',x) for x in b.split('\n') if not x.startswith('#')]
    blocks[sid]=ls
    v=re.fullmatch(r'([1-9]\d*)-([1-9]\d*)',sid)
    if v:
        for k,l in enumerate(ls):
            lines.append({'c':int(v[1]),'sid':sid,'k':k,'text':l})
def lineno(p): return A.count('\n',0,p)+1
