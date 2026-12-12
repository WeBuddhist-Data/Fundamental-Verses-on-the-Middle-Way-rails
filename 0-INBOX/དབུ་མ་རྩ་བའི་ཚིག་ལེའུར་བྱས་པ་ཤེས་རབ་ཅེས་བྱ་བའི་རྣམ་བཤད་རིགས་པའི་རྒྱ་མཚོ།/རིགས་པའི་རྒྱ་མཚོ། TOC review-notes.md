# རིགས་པའི་རྒྱ་མཚོ། TOC Tree བསྐྱར་ཞིབ་ཐོ

ལས་བྱེད་རེ་རེས་ཐིག་ ༡༠༠ རེའི་ཐིག་གྲངས་བསྣན་སྐབས་མཐོང་བའི་ཐོ་འགོད། ཐིག་གྲངས་ནི་ཚེག་ཡིག་ཁོ་ན་དང་འབྲེལ།


---

## seg_00 (ཚན་ཐིག་ 1–100)

# notes_00 — pointer notes for seg_00 (ptr_00)

No node was marked `[[?]]`; every node has a pointer. Pointers for a parent and its first child often share a line because the source announces a whole nested division in one long line (e.g. L60, L228, L306, L409, L815).

## (a) Doubted pointers
- 1.3.1.1 / 1.3.1.2 (L103): both are announced inside the single line L103; no separate ordinal lines.
- 1.3.2 (L148): no ordinal "གཉིས་པ" found; taken from the first prose line after the 1.3.1 verse block (L148 begins the "ཡོད་མེད་ཀྱི་མཐར་ལྟ་བ་སྤོང་བའི་ལམ" topic).
- 2.2.2.1.1.2 (L336): ordinal "གཉིས་པ་ནི། དགག་བྱ་འཛིན་པའི་རྟོག་པ…" matched to title "དགག་བྱ་ལ་ཁྱད་པར་སྦྱར་བའི་ཚུལ"; wording differs, content (qualifiers on the negandum) fits.
- 2.2.2.1.2 (L392): ordinal "གཉིས་པ་ནི། དེ་ལྟར་ཡིན་ལུགས་ཀྱི་དོན་རིག་པ…"; title is only paraphrased there.
- 2.2.2.2 / 2.2.2.2.1 (L407): section is announced mid-line right after the end of 2.2.2.1.2 ("གཉིས་པ་ལ་གསུམ། རྟེན་འབྱུང་རང་བཞིན་གྱིས་སྟོང་པར་བསྟན་པ…"); there is no separate ordinal line for 2.2.2.2 itself.
- 2.2.2.2.1.1.1.1.1.1.1.2.2.2 (L583): begins "དེ་ལྟར་ན་མྱུ་གུ…མཐའ་བཞིའི་སྐྱེ་བ་མེད་པ" (no ordinal) — taken as the start of "མཐའ་བཞི་བཀག་པས་གྲུབ་པའི་དོན་རྩོད་སྤང་དང་བཅས་པ".
- 2.2.2.2.1.1.1.1.1.1.1.1.2.* (L422/L439/L458/L476): titles "འཕྲོས་པའི་དོན" and its sub-nodes are located by the child-count announcement lines (L422, L439, L458) whose ordinal "གཉིས་པ" belongs to the node itself; 2.2.2…2.2.2.2 at L476 ("གཉིས་པ་ནི། འདིར་མྱུ་གུ…").
- 2.2.2.2.1.1.1.2.1.1.1.1.2 (L831): the ordinal is in the announcement "གཉིས་པ་ལ་གཉིས། ཕྱོགས་སྔ་མ་དགོད་པ…"; the unnumbered L817–829 text is placed under 2.2.2.2.1.1.1.2.1.1.1.1.1.
- 2.2.2.2.1.1.1.2.1.1.1.4.1 (L890): its ordinal "དང་པོ་ནི" at L890; the parent 1.1.1.4 is announced at L888 (end of L888 "བཞི་པ་ལ་གཉིས").

## (b) Announced counts vs. children in the slice
- Node 2 (L206): "གཉིས་པ་ལ་གསུམ། མཚན་གྱི་དོན། གཞུང་གི་དོན། མཇུག་གི་དོན" — 3 parts; slice has only 2.1, 2.2 (2.3 མཇུག་གི་དོན presumably in a later segment, or missing).
- Node 2.2 (L228): 3 parts (བསྟོད་པ / རྟེན་འབྱུང་མཐའ་བརྒྱད་དང་བྲལ་བར་འགྲེལ་པ / དེ་ལྟར་སྟོན་པའི་བཀའ་དྲིན་རྗེས་སུ་དྲན་པའི་ཕྱག) — slice has 2.2.1 and 2.2.2 only (2.2.3 བཀའ་དྲིན་རྗེས་དྲན likely in a later segment, or missing).
- Node 2.2.2.2 (L407): 3 parts (རྟེན་འབྱུང་རང་བཞིན་གྱིས་སྟོང་པར་བསྟན་པ / དེ་རྟོགས་མ་རྟོགས་ལས་འཁོར་བའི་འཇུག་ལྡོག་བྱེད་ལུགས / རྟེན་འབྱུང་རྟོགས་ན་ལྟ་བ་ངན་པ་ལྡོག་ཚུལ) — slice has only 2.2.2.2.1.
- Node 2.2.2.2.1.1 (L409): 2 parts (དངོས་ཀྱི་དོན / དེ་ལ་རྩོད་པ་སྤང་བ) — slice has only .1.
- Node 2.2.2.2.1.1.1 (tree title "བདག་མེད་གཉིས་མདོར་བསྟན་པ"): L409 says "དང་པོ་ལ་གཉིས། བདག་མེད་གཉིས་མདོར་བསྟན་པ་དང་། རྒྱས་པར་བཤད་པ" — i.e. the tree node "མདོར་བསྟན་པ" has the sibling "རྒྱས་པར་བཤད་པ" (not in this slice; check next segment). Its own 2 children (རྒྱུ་འབྲས།/འགྲོ་འོང་) are present.
- Node 2.2.2.2.1.1.1.2 (L813): 3 parts (རབ་བྱེད་ཀྱི་གཞུང་བཤད་པ / ངེས་དོན་གྱི་ལུང་དང་སྦྱར་བ / དོན་བསྡུས་ཏེ་མཚན་བསྟན་པ) — slice has only 2.1 (the other two follow in the next segment; ངེས་དོན་གྱི་ལུང་ text begins L910, དོན་བསྡུས་ later).
- All other announced counts (1, 1.3, 1.3.1, 2.2.1, 2.2.1.1, 2.2.1.1.3, 2.2.2, 2.2.2.1, 2.2.2.1.1, 2.2.2.2.1.1.1, …1.1.1.1 (3), …1.1.1.1.1 (2), …1.2 (3), 1.2.1 (2), 1.2.2 (4), 1.2.3 (3), 2.1 (2), 2.1.1 (2), 1.1.1 (4), 1.3 (5), 1.4 (2), etc.) match the tree.

---

## seg_01 (ཚན་ཐིག་ 101–200)

# notes_01 (seg_01, 100 nodes, all attested; no `[[?]]`)

Convention used: a node's pointer is the line where its own section begins. Where a parent's announcement line (`X ལ་གསུམ། … དང་པོ་ནི།`) cascades into its first child, parent and first child share the line (e.g. 977, 981, 1119, 1184, 1263, 1343, 1349, 1458).

## (a) Doubted nodes (line numbers are 1-based source lines)

Tree lines are numbered by line of `seg_01`.

- seg line 1-2 (`…1.2.2` ངེས་དོན་ལུང་ / `…1.2.3` དོན་བསྡུས): belong to the previous section (chapter on འགྲོ་འོང་). 910 = `གཉིས་པ་ནི། དེ་ལྟར་འགྲོ་འོང་…ངེས་དོན་གྱི་ལུང་དང་སྦྱོར…`; 961 = `གསུམ་པ་ནི། འགྲོ་བ་པོ་གང་ཡིན་…`. Fairly sure, but only the line content, not a title restatement, attests node 2.
- seg line 19 (`…1.1.2` བདག་གམ་རྣམ་ཤེས་ལྟ་བའི་བྱེད་པ་པོ་དགག): 1026 (`འདིར་མིག་ལྟ་བ་པོ་ཡིན་ནོ་ཞེས་པ་བཞག་ནས་བདག་གམ་རྣམ་ཤེས་ལྟ་བ་པོ་ཡིན་…`) has no ordinal; text starts mid-line after a verse-citation sentence. Lines 1019-1025 may be the real start (a verse quotation).
- seg line 20 (`…1.2` ལྟ་བའི་ལས་དང་བྱ་བ་དགག): 1030 (`གཉིས་པ་ནི། གང་གི་ཚེ་ལྟ་བ་ལ་ལྟོས་མ་ལྟོས་ཀྱི་ལྟ་བ་པོ…`). Content fits (བལྟ་བྱ་དང་ལྟ་བ་), but title wording is not restated; inferred by position.
- seg lines 44, 45, 46, 47 — ORDER PROBLEM (pointers decrease at line 46):
  - 44 = 1206, 45 = 1216, 46 = 1204, 47 = 1206.
  - In the source the three-way split of the nam-mkha' section is: མཚན་མཚོན་དགག (1184-1204: མཚན་གཞི་དགག 1184-1200, མཚན་ཉིད་དགག 1202, མཇུག་བསྡུ་བ 1204), then `གཉིས་པ་ལ་གཉིས། དངོས་ཀྱི་དོན་དང༌། རྩོད་པ་སྤང་བའོ། ། ` (1206), with `དངོས་ཀྱི་དོན` at 1206 and `རྩོད་པ་སྤང་བ` at 1216, then `གསུམ་པ` (1237).
  - So `དངོས་ཀྱི་དོན` / `རྩོད་པ་སྤང་བ` (tree lines 44-45) are the children of `དངོས་པོ་དང་དངོས་མེད་དུ་གྲུབ་པ་དགག` (tree line 47, which has no children in the tree), not of `མཚན་ཉིད་དགག` (line 43). They are mis-nested in the tree (should follow line 47, and 46 `མཇུག་བསྡུ་བ` should come before 47). Pointers given are the true source lines; they are non-monotone because of this tree error.
- seg line 42 (`…1.1.2.2` དེས་མཚན་གཞི་ཁེགས་པར་བསྟན་པ): 1200 (`གཉིས་པ་ནི། ཅི་སྟེ་ཡང་མཚན་གཞི་ལ་མཚན་ཉིད་འཇུག་པ…`); matched by position/content, not by title words.
- seg line 43 (`…1.2` མཚན་ཉིད་དགག): 1202 (`གཉིས་པ་ནི། གལ་ཏེ་ཁྱོད་ཀྱིས་མཚན་ཉིད་འཇུག་པ་བཀག་གི་མཚན་ཉིད་ནི་མ་བཀག་པ…`). Position/content only.
- seg line 50 (`ཡོད་མེད་ཀྱི་མཐར་ལྟ་བ་སྨད་པ`): 1246 (`གཉིས་པ་ནི། ཆོས་རྣམས་བཞི་པོ་དེར་…བློ་ཆུང་གང་དག`); title wording not restated, position only. (1250 is the ངེས་དོན་ལུང་ node.)
- seg lines 86, 87, 89 (`…3.2.1.2` དེ་དགག་པ, `…3.2.2` ཐལ་བ་གཉིས་པའི་སྐྱོན་སྤོང་དགག, `…3.2.2.2` དེ་དགག་པ): 86 = 1375 (`གཉིས་པ་ནི། གལ་ཏེ་སྐྱེ་བའི་སྐྱེ་བས་རྩ་བའི་སྐྱེ་བ…`, refutation); 87/88 = 1379 (`གཉིས་པ་ལ་གཉིས། སྐྱོན་སྤོང་བརྗོད། དེ་དགག་པའོ།`); 89 = 1381. See (b).
- seg lines 90-93 (`…1.2` སོ་སོར་དགག, དཔེ་དགག, དམ་བཅའ་ལ་གནོད་པ…, གཏན་ཚིགས་མ་ངེས་པ…): 90, 91, 92 all = 1381 (`གཉིས་པ་ལ་གཉིས། དཔེ་དགག །དོན་དགག་པའོ། །དང་པོ་ལ་གཉིས། དམ་བཅའ་ལ་གནོད་པ་བརྗོད་པས་དགག །གཏན་ཚིགས་མ་ངེས་པར་བསྟན་པས་དགག་པའོ།`). 93 = 1383 is a guess: line 1383 has no ordinal or title restatement; the 1381 paragraph runs on to the `དམ་བཅའ་` part and 1383-1393 hold the rest (འཇོམས་/མ་ཕྲད་ lamp arguments).
- seg line 94-95 (`དོན་དགག`, `དངོས་ཀྱི་དོན་བསྟན་པ`): both 1395 (`གཉིས་པ་ལ་གསུམ། དངོས་ཀྱི་དོན་བསྟན་པ། སྔར་བཤད་པ་རྣམས་ཀྱི་ཤེས་བྱེད་དགོད་པ། ཤེས་བྱེད་ཀྱི་མདོའི་དོན་བཤད་པའོ།`); 96 = 1397; 97 = 1440 (`གསུམ་པ་ནི། གལ་ཏེ་གཉེན་པོ་ཡེ་ཤེས་ཀྱིས་སྤང་བྱ་སྤོང་བ…`). Line 1454 (`གཉིས་པ་ནི། གཞན་ཡང་སྐྱེ་བ་འདིས་རང་ཉིད…`) is a leaf-style `གཉིས་པ་ནི` that I could not place under any node; I treated it as inside node 97 / before node 98 (98 pointed to its announcement line 1458). Possible alternative start for node 98 = 1454.
- seg line 98-100: 98 (`ཁྱད་པར་གྱི་མཚན་ཉིད་དགག་པ`), 99, 100 all at 1458 (`གཉིས་པ་ལ་གསུམ། སྐྱེ་བ་རང་བཞིན་གྱིས་གྲུབ་པ་དགག །གནས་པ་… །འཇིག་པ་…། དང་པོ་ལ་གསུམ། བསྐྱེད་བྱ་ལ་དུས་གསུམ་དུ་དཔྱད་ནས་དགག …`) — cascade, no own line.
- seg lines 26-28 (གཟུགས་ཕུང་ … nodes): 26 = 1121 (the `དང་པོ་ལ་གཉིས།` line), 24/25 = 1119 (announcement of 24 with 25's 'དང་པོ་ནི། འདིར་སྨྲས་པ…'); 28 = 1125 matched by ordinal and position (content: འབྱུང་བ་གཟུགས་ཀྱི་རྒྱུ་, གཉིས་ལས་མི་འདའ་).

## (b) Count mismatches between title/announcement and number of tree children

Only parents whose children are all inside this slice can be compared.

- seg line 43 (`མཚན་ཉིད་དགག`) has 2 children (`དངོས་ཀྱི་དོན`, `རྩོད་པ་སྤང་བ`) but the source announces `གཉིས་པ་ལ་གཉིས། དངོས་ཀྱི་དོན…རྩོད་པ་སྤང་བ` (line 1206) under `དངོས་པོ་དང་དངོས་མེད་དུ་གྲུབ་པ་དགག` (seg line 47), which has 0 children in the tree. Mis-nesting, see (a). Count of the three siblings under nam-mkha' (མཚན་མཚོན་དགག / དངོས་པོ་དང་དངོས་མེད་… / བཀག་པ་རྣམས་ཀྱི་མཇུག་བསྡུ་བ) = 3 ✓.
- seg lines 87-91 region (node `…3.2.2.2` དེ་དགག་པ vs `…1.2.1.1.2` སོ་སོར་དགག): in the source the announcement `གཉིས་པ་ལ་གཉིས། དཔེ་དགག །དོན་དགག་པའོ།` (line 1381) follows directly after `ཐལ་བ་གཉིས་པའི་སྐྱོན་སྤོང` / `སྐྱོན་སྤོང་བརྗོད` (1379), so it could be the children of `དེ་དགག་པ` (seg line 89), not of a separate `སོ་སོར་དགག`. The 1349 announcement does list `སོ་སོར་དགག` as sibling of `མཚན་ཉིད་གསུམ་ཐུན་མོང་དུ་དགག`, so the node is likely real but its own start line (an independent `གཉིས་པ…` line) was not found; 89, 90, 91, 92 share line 1381. Possible duplicated or missing node.
- All other announced counts in this slice match children in the tree: 977 `ལ་ལྔ` (only child 1 of 5 present in slice, rest in later slices), 1261 `ལ་གསུམ` (children 1-2 present, child 3 `རྒྱུ་ལས་དང་བྱེད་པ་པོ་ཡོད་པ་དགག` at 1679 in a later slice), 1343 `ལ་གསུམ` (child 1 `རབ་བྱེད…` here; `ངེས་དོན་གྱི་ལུང་` 1647 and `དོན་བསྡུས` 1677 later), 1349 (`ལ་གསུམ`: 1 present, the other two later), 1458 (`ལ་གསུམ`: skye present, གནས་པ/འཇིག་པ later; `དང་པོ་ལ་གསུམ` children after node 100 are in the next slice).
- Slice ends at node 100 mid-section (line 1458); the siblings of 99-100 continue in seg_02 (`ཡོད་མེད་གསུམ་དུ་དཔྱད་ནས་དགག`, `འགག་བཞིན་པ་ཡིན་མིན་…`).

---

## seg_02 (ཚན་ཐིག་ 201–300)

# notes_02 (seg_02, source lines ~1458-1962)

Line numbers below = node line index within seg_02 (1-100), then the node number tail.

## (a) Nodes marked [[?]] (all are attested in the source, but at a line that would break non-decreasing order, i.e. the draft tree nests them under the wrong parent)

| seg line | node | attested at source line | note |
|---|---|---|---|
| 23 | ...3.3.1 དང་པོ་དངོས་ཀྱི་དོན | 1573 | In the source, "དངོས་ཀྱི་དོན / རྩོད་པ་སྤངས་པ" are the two parts of node 18 (གནས་སྐབས་རང་གཞན, "གསུམ་པ་ལ་གཉིས" at 1573). Their texts: 1573 and 1575. The real two children of node 22 (འཇིག་པ་རྒྱུ་མེད་དུ་འདོད་པ་དགག་པ) are "ཚིག་གསལ་ལས་འབྱུང་བ" (1605) and "རིགས་པ་དྲུག་ཅུ་པའི་འགྲེལ་པ་ལས་འབྱུང་བ" (1619). |
| 24 | ...3.3.2 གཉིས་པ་རྩོད་པ་སྤངས་པ | 1575 | same as above |
| 27 | ...2.3.1 དང་པོ་ཚིག་གསལ་ལས་འབྱུང་བ | 1605 | the source announces these two at 1605 as parts of node 22, not of node 26 (1643). Node 26 (ལུང་དང་འགལ་བ་སྤང་བ, 1643-1645) has no announced children. |
| 28 | ...2.3.2 གཉིས་པ་རིགས་པ་དྲུག་ཅུ་པ | 1619 | same as above |
| 83 | ...1.1.1.1.2.1.2 གཉིས་པ་རང་བཞིན་གྱིས་ཐ་དད་ན་ཤིང་དང་མི་ཕྲད་པར་འགྱུར་བ | 1884 | attested at 1884 ("གཉིས་པ་ལ་གཉིས། དངོས་ཀྱི་དོན...", body 1884-1891). Marked ? only because its (mis-nested) preceding nodes 81/82 are already at 1884/1886. |
| 88 | ...1.2.1 དང་པོ་དུས་གསུམ་དུ་དཔྱད་ནས་ལྟོས་པ་དགག | 1893 | In the source 1893 announces "འདི་དགག་པ་ལ་གསུམ" = these three (88, 93, 94) as children of node 85 (ལྟོས་པའི་སྒྲུབ་བྱེད་དགག), NOT of node 87. Node 87 (སྔར་བཤད་པའི་རིགས་པས་དགག) = 1907 has no children. |
| 89 | ...1.2.1.1 དུས་སྔ་ཕྱི་ལ་ལྟོས་པ་དགག | 1893 | child of 88 (text from 1893) |
| 90 | ...1.2.1.2 དུས་མཉམ་པ་ལ་ལྟོས་པ་དགག་པ | 1899 | "གཉིས་པ་ནི" |
| 91 | ...1.2.1.2.1 དངོས་ཀྱི་དོན | not attested | no announcement of these two subparts in 1899-1903; best guess 1899 |
| 92 | ...1.2.1.2.2 དེ་ལ་མ་ངེས་པ་སྤང་བ | not attested | best guess 1899-1901 |
| 93 | ...1.2.2 ལྟོས་ཆོས་ཡོད་མེད་ལ་དཔྱད་ནས་ལྟོས་པ་དགག | 1901 | "གཉིས་པ་ནི། མེའི་དངོས་པོ..." |
| 94 | ...1.2.3 ལྟོས་མ་ལྟོས་གཉིས་ཀ་དགག་པ | 1903 | "གསུམ་པ་ནི" |

Doubted but pointed (not ?):
- 81, 82 (དངོས་ཀྱི་དོན / དེ་ལ་མ་ངེས་པ་སྤང་བ, children of node 80): pointed to 1884 / 1886, but in the source these are the children of node 83 (announced at 1884). Node 80 itself (1873) has no announced sub-parts. Probably mis-nested in the draft tree (should be under 83).
- 3 (1466), 6 (1488), 40 (1689), 47 (1701), 48 (1705): taken from the "གཉིས་པ་ནི" ordinal sentence; verified by content.
- Parents whose own sentence is the announcement line share the line with their first child (e.g. 1,2 = 1458; 14,15 = 1565; 32 = 1679; 33-36 = 1681; 37-39 = 1683; 45,46 = 1699; 53 = 1764; 54-57 = 1773; 63,64 = 1804; 68-70 = 1863; 71-73 = 1865; 74-77 = 1867; 84,85 = 1893).
- 78 pointed to 1869 (the "དང་པོ་ནི" body) while its announcement is at 1867.
- 100 title says "གཏན་ཚིགས"; the announcing line 1962 says "རྟགས" (1863 says "གཏན་ཚིགས"). Pointed to 1962.

## (b) Announced counts vs tree children

Counts that match: 1458 (3/3, 3/3, 2/2), 1468 (2/2), 1514 (3/3), 1565 (3/3, five parts 5/5), 1679 (3/3), 1681 (3, 2, 2, 2 all match), 1683 (2, 2, 2), 1699 (2/2), 1764 (top 2/2), 1773 (3/3, 2/2, 3/3, 2/2, 2/2, 2/2), 1863 (2/2, 3/3), 1865 (3/3, 3/3, 2/2), 1867 (2/2 x3), 1893 (2/2 for 84).

Mismatches / possible missing or invented nodes:
1. Node 18 (གནས་སྐབས་རང་གཞན, 1573) announces 2 parts (དངོས་ཀྱི་དོན, རྩོད་པ་སྤངས་པ) but has 0 children in the tree; same-titled nodes 23/24 sit under node 22 instead.
2. Node 22 (འཇིག་པ་རྒྱུ་མེད་དུ་འདོད་པ་དགག་པ, 1605) announces 2 parts (ཚིག་གསལ་ལས་འབྱུང་བ, རིགས་པ་དྲུག་ཅུ་པའི་འགྲེལ་པ་ལས་འབྱུང་བ) but the tree gives it 23/24 with other titles; the matching nodes 27/28 sit under node 26. So the children titles of 18, 22 and 26 look rotated.
3. Node 26 (1643) has 2 children in the tree (27, 28) but announces none.
4. Node 80 has 2 children (81, 82) in the tree but its source text (1873-1882) announces none; the announcement "གཉིས་པ་ལ་གཉིས། དངོས་ཀྱི་དོན...མ་ངེས་པ་སྤང་བ" at 1884 belongs to node 83, which has 0 children in the tree.
5. Node 85 (ལྟོས་པའི་སྒྲུབ་བྱེད་དགག, 1893) announces 3 parts (88, 93, 94 titles) but has 0 children; those titles hang under node 87 (which announces nothing). Node 87's tree children 89-92 follow from 88 (89/90 announced at 1893: 2/2 ok); 91/92 under 90 have no source announcement.
6. Node 53 (གང་ཟག་རང་བཞིན་གྱིས་གྲུབ་པ་དགག, 1764) announces "དང་པོ་ལ་གསུམ: རབ་བྱེད་ཀྱི་གཞུང་བཤད་པ (1764) / ངེས་དོན་གྱི་ལུང་དང་སྦྱར་བ (1859) / དོན་བསྡུས་ཏེ་མཚན་བསྟན་པ (1861)" and under the first "ཕྱོགས་སྔ་མ་བརྗོད་པ (1764) / དེ་སུན་དབྱུང་བ (1773)". The tree has none of these 5 wrapper nodes: 54/66/67 hang directly under 53. Possibly missing nodes (analogous to 32/50/51 and 70/98/99 which are present for other sections).
7. Node 1 context: its parent group "དང་པོ་ལ་གསུམ" at 1458 matches (1, 8, 9 are the three; nodes 1/4/7 under node 1's own announcement "ཐུན་མོང་དང་བྱེ་བྲག...བཀག་པ་ལ་རྩོད་པ་སྤང་...ཁས་བླངས་ནས་ཀྱང་དགག" = 3, matched).
8. Node 29/30 (1647, 1677) are the 2nd/3rd of the trio announced at 1343 (first node is in the previous segment) - consistent.

---

## seg_03 (ཚན་ཐིག་ 301–400)

# notes_03 (seg_03, source lines 1962-2494)

Convention: the pointer is the line holding the node's own ordinal sentence (དང་པོ་ནི / གཉིས་པ་ནི / གསུམ་པ་ནི, or the `ལ་གཉིས/གསུམ` announcement). Several ordinals sit mid-line, so many nodes share a line. No node is `[[?]]`.

## (a) Doubted nodes
- `2.2.2.2.1.1.2.2.2.1.1.1.2.1.3.2.2` (མ་གྲུབ་པའི་སྐྱོན་སྤང་བ): set to 2259. No ordinal marks it. The reply to the "ma nges" fault ends in line 2257, and 2259 (དེ་ཡང་མི་རིགས་ཏེ…) looks like the reply to the "ma grub" fault. It could instead sit in 2257.
- `2.2.2.2.1.1.2.2.2.1.1.2` (དེས་ཕྲད་བཞིན་པ་ལ་སོགས་པའང་ཁེགས་པར་བསྟན་པ): set to 2280 because it mentions ཕྲད་བཞིན་པ. Line 2278 also begins "གཉིས་པ་ནི" (about རེག་པ་ and the three-way gathering). So 2278 is the alternative, and may be an unlisted sub-part of the preceding node.
- `2.2.2.2.1.1.2.2.2.1.1.1.2.2` (གཅིག་དང་ཐ་དད་…): set to 2274 (གཉིས་པ་ནི at the start of the line). Its internal sub-divisions are not in the tree.
- `2.2.2.2.1.1.2.1.2.2.2.1.1.1`, `…1.1.1.1`, `…1.1.1.2`: the title strings of the "དང་པོ་" announcements (1962/1964) are matched to their announcing line. The section body of `…1.1.1.2` starts at 1995, and its children `…2.1` and `…2.2` start at 1995 and 2002.
- `2.2.2.2.1.1.2.2.2.3.1.1.1` and `…1.1.1.1` (ch. 16): set to 2436, where the opponent's statement and the "དང་པོ་" body begin. 2434 holds only the announcements. `…3.1.1` is set to 2434.
- Nodes `…2.1.1.1.1.2`, `…2.1.1.1.2`, `…2.1.1.1.3` (ch. 15): 2323 is a mid-line "གཉིས་པ་ནི" (pos 549). 2354 and 2360 begin with གཉིས་པ་ནི / གསུམ་པ་ནི.
- `2.2.2.2.1.1.2.2.1.1.1` (title 'གཞན་ལ་གྲགས་པའི་ལུང་གིས…'): shares line 2142 with its announcement. The body continues through 2146.
- Titles in the tree are paraphrases of the source announcements. Only about 20 titles are literal substrings of the source, so matching was done by ordinal position and announcement lists.

## (b) Count mismatches
- `2.2.2.2.1.1.2.2.2.3` (བཅིངས་ཐར་རང་བཞིན་གྱིས་ཡོད་པ་དགག་པ་, line 2434) announces 2 parts: དངོས་ཀྱི་དོན and དེའི་སྒྲུབ་བྱེད་དགག. The tree shows only `…3.1` (དངོས་ཀྱི་དོན). `…3.2` (དེའི་སྒྲུབ་བྱེད་དགག) is absent from this slice. It may be missing, or it may fall in the next segment.
- Same node, line 2434: `…3.1` announces 3 parts, "རབ་བྱེད་ཀྱི་གཞུང་བཤད་པ / ངེས་དོན་གྱི་ལུང་དང་སྦྱར་བ / དོན་བསྡུས་ཏེ་མཚན་བསྟན་པ". In the tree, `…3.1` instead has the 3 children `…3.1.1` འཁོར་འདས, `…3.1.2` བཅིངས་ཐར and `…3.1.3` མྱང་འདས… (the sub-parts of the first announced part). The tree is therefore missing a level. A node "རབ་བྱེད་ཀྱི་གཞུང་བཤད་པ" should sit between them, with the ངེས་དོན (about line 2500) and དོན་བསྡུས nodes as its siblings. Those fall after line 2494, so they are probably in the next segment.
- The other announcements checked match their child counts: lines 1962, 1964, 1995, 2002, 2076, 2078, 2089, 2142, 2161, 2167, 2207, 2220, 2245, 2247, 2249, 2255, 2257, 2310, 2362, 2434 (the 2- and 3-part sub-announcements), 2436, 2450, 2482 and 2484.

---

## seg_04 (ཚན་ཐིག་ 401–500)

# notes_04 (seg_04 -> ptr_04)

No node is marked `[[?]]`; all 100 titles were attested.

## (a) Doubted nodes / ordering
- Line 43 (`...2.1.2.3` རང་བཞིན་མེད་པས་བྱ་བ་བྱེད་པ་དཔེས་བསྟན་པ): pointer 2609 is the ordinal "གསུམ་པ་ནི། གལ་ཏེ་ཁྱོད་ཀྱིས་དངོས་པོ་..." (third child of the ལན announced at 2561). The near-verbatim title text "གཞན་ཡང་རང་བཞིན་མེད་པས་བྱ་བ་བྱེད་པ" (the dpe) is at 2615, so 2609-2613 may be a preceding objection and reply. Alternative: 2615.
- Lines 98, 99 (རྒྱུ་འབྲས་ངོ་བོ་གཅིག་པ / ཐ་དད་པའི་ཕྱོགས་དགག་པ): the titles are attested only at 3016 and 3018. There they belong to the source's 2nd branch under 91, "རྒྱུ་ཉིད་ལས་སྐྱེ་བ་དགག" (announced at 2998, starting 3016). In the tree they sit under node 97 (ཚོགས་པ་ལས་བརྒྱུད་ནས་སྐྱེ་བ་དགག་པ, 3006-3010). The tree is probably misplaced or invented here. As a result, pointers are NOT non-decreasing: line 100 (དུས་མཉམ་པའི་ཚོགས་པ་ལས་སྐྱེ་བ་དགག) is at 3012, before 98 (3016) and 99 (3018). Node 100's true next sibling "ཚོགས་པ་ཕྱི་མ་ལས་སྐྱེ་བ་དགག" is at 3014, and it should precede 98/99. Node 97's own text (3006-3010) has no clear gcig/tha dad split.
- Lines 6-9 (ལས་ཀྱི་རབ་ཏུ་དབྱེ་བ, མདོར་བསྟན་པ, རྒྱས་པར་བཤད་པ, ལས་གཉིས་ལ་ལས་གསུམ་དུ་དབྱེ་བ): pointers are the announcement lines (2520, 2522). The ordinal "དང་པོ་ནི" body follows on the same or next line.
- Lines 2-3 and 4-5 share 2512 / 2514 because one source line carries several nested announcements. The parent-first-child same-line rule applies.
- Lines 49-51: 2651 is the only announcing line. 48 (2642) has two children (49, 56), but "ལ་གཉིས" appears only at 2651 and is phrased for 50/55.
- Line 52 (2667) and 56 (2679): nodes start at the "གཉིས་པ་ལ་གཉིས" line that announces their children.

## (b) Announced counts vs tree children
- Node 78 (དུས་ངོ་བོ་ཉིད་ཀྱིས་གྲུབ་པ་དགག, line 78): source 2899 says "དང་པོ་ལ་གསུམ། རབ་བྱེད་ཀྱི་གཞུང་བཤད་པ། ངེས་དོན་གྱི་ལུང་དང་སྦྱར་བ། དོན་བསྡུས་ཏེ་མཚན་བསྟན་པ". The tree gives 78 three children (79, 85, 88) which are really the 3 sub-parts of the first of these ("འདི་དགག་པ་ལ་གསུམ"). The wrapper "རབ་བྱེད་ཀྱི་གཞུང་བཤད་པ" is missing, and so are the sibling nodes ངེས་དོན་གྱི་ལུང་དང་སྦྱར་བ (source line 2965) and དོན་བསྡུས་ཏེ་མཚན་བསྟན་པ (source line 2988). Possible missing nodes.
- Node 90 (དུས་འབྲས་བུ་འབྱུང་བའི་ལྷན་ཅིག་བྱེད་རྐྱེན་ཡིན་པ་དགག): source 2990 says "ལ་གསུམ" (gzhung bshad 91 / nges don lung / don bsdus). The slice holds only 91. The other two (source 3049 and 3068) fall outside the slice.
- Node 89 (2990): "ལ་གཉིས" (90, and དུས་འབྲས་བུ་འབྱུང་འཇིག་གི་རྒྱུ་ཡིན་པ་དགག་པ at 3070). The second falls outside the slice.
- Node 91 (2998): "ལ་གསུམ" (92; རྒྱུ་ཉིད་ལས་སྐྱེ་བ་དགག at 3016; རྒྱུ་རྐྱེན་ཚོགས་པ་ལས་སྐྱེ་བ་འགོག་པའི་རིགས་པ་གཞན། later). Only 92 is in the slice. 98/99 are probably the children of the 2nd (see (a)).
- Node 92 (2998): "ལ་གསུམ" (93; 100; ཚོགས་པ་ཕྱི་མ་ལས་སྐྱེ་བ་དགག་པ at 3014). The third falls outside the slice, after 100.
- Node 14/15, 79/80, 85, 93/94/95/97, 62/66 and 68-72: announced counts (2, 3, 2, 2, 2, 5) match the tree children.
- Node 44/45 (ངེས་དོན་གྱི་ལུང་དང་སྦྱར་བ, དོན་བསྡུས་ཏེ་མཚན་བསྟན་པ) match the "ལ་གསུམ" of 2512.
- Node 26 (སྐྱེ་བའི་ཚུལ, 2555) and 27 (འགག་པའི་ཚུལ, inline "བཞི་པ་ནི" in 2557): counts match ("ལ་བཞི" at 2549). Node 27's ordinal is mid-line, not line-initial.

---

## seg_05 (ཚན་ཐིག་ 501–600)

# notes_05 — seg_05 pointer pass (source lines 3014–3351)

## (a) Nodes marked `[[?]]` or doubted

Marked `[[?]]`:
- 2.2.2.2.1.1.2.5.2.1.1.5.2 (gti mug gi rgyu rang bzhin gyis grub pa dgag pa): no restatement or ordinal found. The text of .5.1 (from line 3287, with the quoted verse at 3289-3292, then lines 3294-3296 on mutual dependence of sdug/mi sdug) runs straight into 2.5.2.1.2 at line 3298. No gti mug passage between them.
- 2.2.2.2.1.1.2.5.2.1.2.2.3.2 (spong ba rang gi mtshan nyid kyis khas blangs pa'i sgo nas skyon brjod pa): no marker. Line 3335 (.3, with .3.1 "sngar bshad pa") ends at "...bdag dang gzhan tshogs pa las kyang skye ba min na". The next marker, 3337, is already .2.3. Possible candidate: line 3341 ("gnyis pa ni: gal te de lta na ma rig pa la sogs pa'i nyon mongs spong ba rnams rang bzhin gyis yod..."), but that would break document order after 3337/3339.

Doubted (a pointer is given):
- 2.5.1.1.1.1.2 and 2.5.1.1.1.1.3 (phung po la brten nas btags pa; mjug bsdu) -> [[3167]]. No ordinal or announcement. Lines 3161-3167 run on from .1.1 (gcig/tha dad). 3167 is the only place where the "rang bzhin gyis tha dad/gcig ma grub" conclusion appears. Both pointers are guesses.
- 2.5.1.1.2 / 2.5.1.1.3 -> [[3187]] / [[3191]]. The ordinals in this stretch are 3185 gsum, 3187 gnyis, 3191 gsum, 3193 gnyis, 3219 gsum, 3235 bzhi. I read 3185 as 1.1.1.3, 3187 as 1.1.2, 3191 as 1.1.3 (with 3193/3219 as unannounced sub-parts) and 3235 as 1.1.4. The alternative reading is 1.1.2 = 3193 and 1.1.3 = 3219 (the "log par bzung ba'i nyes dmigs" verses, "gang dag nga la gzugs su mthong"), with 3187/3191 being sub-parts of 1.1.1.3. 3219 matches the title of .1.1.3 well, so this node is a real candidate for correction.
- 2.2.2.2.1.1.2.4.2.1.1.2 (rgyu nyid las skye ba dgag) -> [[3016]]. See (b).
- 2.5.2.1.2.4 -> [[3339]]. 3341 has a further "gnyis pa ni" with no tree node (probably a sub-part of .4).
- 2.5.2.2 -> [[3345]]. 3341 and 3345 are both "gnyis pa ni"; I took 3345 because it is the nges don lung passage, and 3349 "gsum pa ni" is then the don bsdu.
- Nodes sharing the announcement line (parent and child on the same line, e.g. 3072, 3257, 3298, 3333, 3351): the line pointed to is the one that announces the node, not necessarily where its running text begins.

## (b) Count / structure mismatches

- 2.2.2.2.1.1.2.4.2.1.1.2 (line 3016): the source says "gnyis pa la gnyis: rgyu 'bras ngo bo gcig pa'i phyogs dgag pa dang, rgyu 'bras ngo bo tha dad pa'i phyogs dgag pa". The tree has 2 children here, but they are rgyus 'bras bu skye ba'i bya ba sbyor bar byed pa dgag (.2.1) and rgyu nyid rang bzhin gyis yod pa dgag (.2.2). In the source these two are the sub-parts of the *tha dad* branch (announced at 3018, "gnyis pa la gnyis"). So the tree appears to be missing the "ngo bo gcig pa'i phyogs dgag" node and a "ngo bo tha dad" level (they may sit in the previous segment, or have been collapsed).
- 2.2.2.2.1.1.2.4.2.1.1.1 (line 2998): "dang po la gsum: tshogs pa snga ma las skye dgag / dus mnyam pa'i tshogs pa las skye dgag / tshogs pa phyi ma las skye dgag". The tree node shown (.1.3) is the third; the first two are outside this slice.
- 2.2.2.2.1.1.2.5.2.1 (line 3255, rab byed kyi gzhung bshad pa): I found no count announcement for its two children (.1 nyon mongs rang bzhin yod dgag; .2 sgrub byed spong ba'i thabs dgag). Line 3257 announces only the 5 children of .1.1, which match the tree. The 2-way split is implicit.
- 2.2.2.2.1.1.2.5.1.1.1.1 (line 3161): announces 3 children (rdzas su yod dgag / brten nas btags dgag / mjug bsdu), and the tree has 3. But only the first has a source marker; see (a).
- All other announced counts match the number of children in the tree: 2.1.1.2.1 has 7 (3018); 2.2.1 has 2 (3072); 2.2.1.1.1 has 3 (3072/3086); 2.2.1.2 has 3 (3104); 2.2.1.2.2 has 2 (3111); 2.5 has 2; 2.5.1 has 3; 2.5.1.1 has 4 (3159); 2.5.1.1.1.2 has 2 (3169); 2.5.1.1.1.2.1 has 4 (3169); 2.5.2.1.1 has 5 (3257); 2.5.2.1.1.5 has 2 (3287); 2.5.2.1.2 has 4 (3298); 2.5.2.1.2.1 has 3; 2.5.2.1.2.2 has 3 (3331); 2.2.2.2.1.2 announces 2 (3351: bden pa brtag pa and myang 'das brtag pa), and this slice ends inside the first.
- 2.5.2.1.2.2.2 has 3 children (gyur zin / ma gyur / gyur bzhin). All three are discussed inside the single line 3333, which is why they share that pointer.

---

## seg_06 (ཚན་ཐིག་ 601–700)

# notes_06 (seg_06 pointers)

Convention used: pointer = source line holding the node's own announcement/body (inline sa bcad paragraphs: a node's "དང་པོ་ལ་N" children-announcement line counts as its start). Parent and first child often share a line.

## (a) `[[?]]` and doubtful nodes

- `[[?]]` 2.2.2.2.1.2.1.1.2.1.1.2.1 དང་པོ་དངོས་ཀྱི་དོན; `...2.2` གཉིས་པ་རྩོད་པ་སྤང་བ; `...2.2.1` ཇི་ལྟ་བ་གཟིགས་པ་…; `...2.2.2` ཇི་སྙེད་པ་གཟིགས་པ་… (seg lines 28-31).
  These four titles are attested verbatim, but NOT under their tree parent (2.2.2.2.1.2.1.1.2.1.1.2, source line 3598, which has only a short body, no such sub-division). They sit in the source under the node `...1.2.2.2 གཉིས་པ་དོན་དམ་བདེན་པའི་མཚན་ཉིད་བཤད་པ` (seg line 20, src 3483):
  - line 3483: `གཉིས་པ་ལ་གཉིས། དངོས་ཀྱི་དོན་དང་། རྩོད་པ་སྤང་བའོ། །` then `དང་པོ་ནི།` (= tree node ...2.1)
  - line 3494: `གཉིས་པ་ལ་གཉིས། ཇི་ལྟ་བ་གཟིགས་པ་མི་འཐད་པའི་རྩོད་པ་སྤང་བ་དང་། ཇི་སྙེད་པ་…` (= node ...2.2, first child `དང་པོ་ནི` right after)
  - line 3522: `གཉིས་པ་ནི། ལུགས་འདི་ལ་སངས་རྒྱས་ཀྱི་སར་ཇི་སྙེད་པ་…` (= node ...2.2.2)
  So the tree likely misplaces these as children of ...1.1.2 instead of children of ...1.2.2.2 (node 20 has no children in the tree but source announces 2). Giving the real lines would violate non-decreasing order, hence `[[?]]`.
- Seg line 8 (`...1.1.1`) and 9: node 8 text starts at 3371 (announced) but its own "དང་པོ་ལ་གཉིས" children-announcement is at 3373; set 8 and 9 to 3373. Nodes 5, 6, 7 are all in the dense announcement line 3371.
- Lines 1-3: all three disputes are announced in line 3351 (also the first dispute's body begins there); 2 -> 3353, 3 -> 3363 are the bodies.
- Seg line 12/13: node 12 body begins 3392 (`དང་པོ་ནི།`), with the actual root-verse commentary at 3394; 13 -> 3403.
- Seg line 18/19: 18 and 19 both set to 3470 (children announcement + `དང་པོ་ནི`).
- Seg line 39 (`...3.1`): shares 3644 with its parent 38 (announcement + `དང་པོ་ནི`).
- Seg line 41 (`...3.3`): `གསུམ་པ་ནི། འབྲས་བུ་བཞི་དང་…` is mid-paragraph in line 3652 (not at line start).
- Seg line 22 (`...2.3` བདེན་པ་གཉིས་ཀྱི་གྲངས་ངེས་བསྟན་པ): 3561 starts `གསུམ་པ་ནི། ཀུན་རྫོབ་ཙམ་དང་བདེན་པའི་ཁྱད་པར་…`; explicit `གྲངས་ངེས` wording only at 3563. Ordinal position fits, moderately confident.
- Seg line 85 (`...1.1.1.2` བཀག་པའི་མཇུག་བསྡུ་བ): 3894 is `གཉིས་པ་ནི། སྔར་བཤད་པ་དེ་ལྟར…`; ordinal-based, no title wording repeated.
- Seg lines 96, 97: 3957 / 3965 matched by ordinal and content (ངེས་དོན་ལུང་ / དོན་བསྡུས), no title wording repeated.
- Seg lines 70, 71: 70 -> 3830 (`དང་པོ་ནི`), its children announcement (`འདི་སྟོན་པ་ལ་གཉིས`) is in 3840; 71/72 -> 3840.

## (b) Announced part counts vs tree children

All other announced counts in this slice match the tree children (checked: 1.2.1.1.1 -> 3; 7 -> 3; 6 -> 2; 5 -> 4; 38 -> 6; 10 -> 5; 13 -> 3; 14 -> 3; 18 -> 3; 47 -> 3; 48 -> 2; 50 -> 4; 53 -> 3; 54 -> 3; 55 -> 4; 63 -> 2; 69 -> 2; 70 -> 2; 71 -> 2; 76 -> 3; 79 -> 2; 80 -> 4; 81 -> 2; 89 -> 2; 92 -> 2, etc.).

Only mismatch:
- Node `2.2.2.2.1.2.1.1.2.1.1.1.2.1.2.2.2` (seg line 20, དོན་དམ་བདེན་པའི་མཚན་ཉིད་བཤད་པ, src 3483) announces `གཉིས་པ་ལ་གཉིས། དངོས་ཀྱི་དོན་དང་། རྩོད་པ་སྤང་བ` but has 0 children in the tree; the matching 2 children (+2 grandchildren) appear instead under node `...1.1.2` (seg lines 28-31). See (a).
- Corollary: node `2.2.2.2.1.2.1.1.2.1.1.2` (seg line 27, src 3598) has 4 descendants in the tree that are not attested under it.
