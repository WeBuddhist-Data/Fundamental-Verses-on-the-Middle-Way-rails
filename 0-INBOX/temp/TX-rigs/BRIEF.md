# Task: place the root verses of Nagarjuna's MMK inside Tsongkhapa-style commentary རིགས་པའི་རྒྱ་མཚོ

Vault: C:/Users/LENOVO/Obside/Fundamental-Verses-on-the-Middle-Way-rails
Commentary (read ONLY this exact file, never glob the folder, NEVER edit it):
  1-SOURCES/Commentaries/དབུ་མ་རྩ་བའི་ཚིག་ལེའུར་བྱས་པ་ཤེས་རབ་ཅེས་བྱ་བའི་རྣམ་བཤད་རིགས་པའི་རྒྱ་མཚོ།.md
Your root lines + your commentary line range: 0-INBOX/temp/TX-rigs/root_<group>.txt  (key = chapter.stanza.line)
TOC tree (sa bcad) of this commentary: 0-INBOX/དབུ་མ་རྩ་བའི་ཚིག་ལེའུར་བྱས་པ་ཤེས་རབ་ཅེས་བྱ་བའི་རྣམ་བཤད་རིགས་པའི་རྒྱ་མཚོ།/རིགས་པའི་རྒྱ་མཚོ། TOC Tree.md
  Lines carry approximate source line pointers [[N]] (the commentary was slightly re-edited since, drift up to ~20 lines). Study the nodes of your chapters closely: they tell you which stanzas each section explains.

The commentary often does not quote verses whole; it weaves the root words into its explanation
(look for "དང་པོ་ནི།", "ཞེས་པ་ནི", "ཞེས་གསུངས་ཏེ" and the root words). Lines are very long paragraphs: read them fully
(Read tool with small limits, or sed -n 'Np'). For every root line decide which passage explains it.
The verse is embedded immediately BEFORE that passage, so the reader sees the root then its explanation.
Quotations from sutras or other treatises are not root verses. A verse quoted later as proof is not its explanation.

Rules
1. Prefer WHOLE stanzas. Split a stanza (1, 2 or 3 lines) only where the commentary really explains its parts in
   separate passages / separate sa bcad nodes. Several stanzas explained together in one passage = one unit.
2. A unit starts where the explanation of those lines begins — including the short lead-in of that sa bcad node
   (e.g. "གཉིས་པ་ནི།"; an objection that ends by asking for the answer stays ABOVE the verse). Do not put a verse at
   the parent node's enumeration of sub-parts; put it where the child section is actually explained.
3. The insertion point is normally the start of a line (phrase = null). Because lines are long, often the
   explanation begins mid-line: then give "phrase": an exact substring of that line, occurring exactly once in it,
   at which the text will be cut. The text before the cut MUST end with a shad (།). Never cut anywhere else.
4. Units cover every root line of your group exactly once, in root order, positions never go backwards.
   If the commentary explains some stanza out of root order, still put it before its OWN explanation and add
   "ooo": true to that unit (do not merge many stanzas into one unit to avoid this).
5. Chapter-end blocks: for each chapter c in your group add {"block":"c-a","line":N,"phrase":...} after that
   chapter's last verse unit, placed right before the commentary's closing sentence/colophon of the chapter
   (the sentence "... བརྟག་པ་ཞེས་བྱ་བ་... རབ་ཏུ་བྱེད་པ་... པའི་རྣམ་པར་བཤད་པའོ" — cut after the preceding shad).
   Group g1 also adds first {"block":"0-1"},{"block":"0-2"},{"block":"0-3"} (root title in Sanskrit/Tibetan and the
   translator's homage; read those blocks in the root file 1-SOURCES/Text/ lines 1-12), placed where the commentary
   explains the title / translator's homage.
   Group g9 also adds at the end {"block":"a-1"} (dedication stanza "གང་གིས་ཐུགས་བརྩེ་..."), {"block":"a-2"} (author
   colophon), {"block":"b-1"} (translators' colophon), each where the commentary treats it (if out of root order,
   add "ooo": true). If the commentary does not treat one, place it right before the commentary's own concluding
   verses and say so in a note.

Output: write 0-INBOX/temp/TX-rigs/units_<group>.json — a JSON array in order; verse units as
 {"first":"14.1.1","last":"14.1.4","line":2260,"phrase":"དང་པོ་ནི།","toc":"2.2.2.14.2.1","note":""}
("toc" = decimal of the sa bcad node; "note" only for doubtful placements, in English).
Then run from the vault folder:  perl 0-INBOX/temp/TX-rigs/check.pl <group>
and fix until it prints "errors 0". There is NO python on this machine. Report only: number of units, errors,
and the doubtful placements (brief).
