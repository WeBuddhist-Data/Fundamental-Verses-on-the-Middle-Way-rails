import sys,os,collections
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from common import *
print(len(lines),'root verse lines',len(blocks),'blocks; ROOT',ROOT)
ex=collections.Counter();tot=collections.Counter()
for r in lines:
    tot[r['c']]+=1; ex[r['c']]+= nz(r['text']) in nb
print({c:f'{ex[c]}/{tot[c]}' for c in tot})
for i,l in enumerate(A.split('\n'),1):
    if re.search(r'རབ་ཏུ་བྱེད་པ་.{0,40}པའོ།|རབ་ཏུ་བྱེད་པ.{0,60}(འགྲེལ|བཤད་པ).{0,30}འོ།',l): print(i,l[-130:])
