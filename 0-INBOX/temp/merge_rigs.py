import glob,re
ID="rigs-rgya-mtsho";D="0-INBOX/temp/TOC-"+ID
def merge(sub,skip):
    parts=[]
    for f in sorted(glob.glob(f"{D}/{sub}/chunk_*.md")):
        t=open(f,encoding="utf8").read().strip()
        if skip(t): continue
        parts.append(t)
    return "\n\n".join(parts),len(parts)
b,n=merge("candidates",lambda t:"<!-- no candidates -->" in t and len(t)<200)
cnt=len(re.findall(r"^CONTEXT:",b,re.M))
open(f"0-INBOX/temp/toc-candidates-{ID}.md","w",encoding="utf8").write(f"---\nsource: {ID}\nskill: toc-generate\nstage: candidates\ndate: 2026-12-12\ntotal_candidates: {cnt}\n---\n\n"+b+"\n")
print("cand files",n,"blocks",cnt,len(b))
b2,n2=merge("enumerations",lambda t:t.startswith("NO ENUMERATIONS") and len(t)<60)
open(f"0-INBOX/temp/toc-enumerations-{ID}.md","w",encoding="utf8").write(f"---\nsource: {ID}\nskill: toc-generate\nstage: enumerations\ndate: 2026-12-12\n---\n\n"+b2+"\n")
print("enum files",n2,len(b2))
