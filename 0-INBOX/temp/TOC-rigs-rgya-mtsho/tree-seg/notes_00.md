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
