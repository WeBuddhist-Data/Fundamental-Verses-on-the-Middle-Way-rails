# Task: editorial subdivisions for chapters of Candrakirti's Prasannapada (Tibetan)

Vault: C:/Users/LENOVO/Obside/Fundamental-Verses-on-the-Middle-Way-rails
Source (read-only, read ONLY this file, never edit it): 0-INBOX/temp/TOC-tshig-gsal/source-snapshot.md  (6667 lines; very long lines)
Chapter titles and start lines: 0-INBOX/དབུ་མ་རྩ་བའི་འགྲེལ་པ་ཚིག་གསལ་བ་ཞེས་བྱ་བ།/ཚིག་གསལ། TOC Tree.md

The text states NO sa bcad of its own. You therefore make an EDITORIAL outline from the content of your chapters.
Read your whole line range carefully, line by line (Read tool with offset/limit, or sed -n 'A,Bp'); do not skim or
sample. Base every node only on what the text says there; no outside knowledge of other outlines.

Structure for each chapter: up to 3 levels below the chapter.
- level 1: the main movements (e.g. opening/purpose, a group of karikas with one theme, the closing sutra citations)
- level 2: each karika or tight karika group / each major debate (objection and reply)
- level 3: only where a long passage has clearly distinct arguments
Titles: short Tibetan noun phrases (about 4-14 syllables), reusing the text's own wording as much as possible,
ending with a shad (ང་ takes ང༌།; after ག ཀ ཤ use a space then །). No ordinals (no དང་པོ་ etc.), no English.
Every node gets [[N]] = the line of the source where that passage begins; pointers never decrease.

Output: write 0-INBOX/temp/TOC-tshig-gsal/parts/<group>.txt, one node per line, exactly:
   c.a[.b[.c]]<TAB>title<TAB>N
where c is the chapter number (e.g. 7.2.1<TAB>...). Do NOT output chapter lines themselves. Siblings are numbered
1,2,3 without gaps; a parent line precedes its children. No other text in the file.
Reply only with the path, the number of nodes, and any doubts (brief).
