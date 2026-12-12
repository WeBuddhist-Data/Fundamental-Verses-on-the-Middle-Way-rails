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
