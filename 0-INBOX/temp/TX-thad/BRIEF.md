# Task: place the root verses of Nagarjuna's MMK inside the commentary འཐད་པའི་རྒྱན (word-commentary)

Vault: C:/Users/LENOVO/Obside/Fundamental-Verses-on-the-Middle-Way-rails
Commentary (read ONLY this exact file, never glob the folder, never edit it):
  1-SOURCES/Commentaries/དབུ་མ་རྩ་བ་ཤེས་རབ་ཀྱི་འགྲེལ་བ་འཐད་པའི་རྒྱན།.md
Your root lines + your commentary line range: 0-INBOX/temp/TX-thad/root_<group>.txt  (key = chapter.stanza.line)
TOC tree (sa bcad) of this commentary: 0-INBOX/དབུ་མ་རྩ་བ་ཤེས་རབ་ཀྱི་འགྲེལ་བ་འཐད་པའི་རྒྱན།/འཐད་པའི་རྒྱན། TOC Tree.md
  (a version with approximate source line pointers [[N]]: 0-INBOX/temp/toc-tree-thad-pa-rgyan.md — the commentary was re-paragraphed since, so pointers drift by up to ~60 lines)

The commentary does not usually quote the verses; it weaves the root words into its explanation
(e.g. "དང་པོ་ནི། བལྟ་བྱ་གཟུགས་དང་ལྟ་བའི་..."). READ your whole line range carefully, and for every root line decide
which passage explains it. The verse is embedded immediately BEFORE that passage, so the reader sees the root
then its explanation. Block quotations from sutras or other treatises are not root verses.

Rules
1. Prefer WHOLE stanzas. Split a stanza (1, 2 or 3 lines) only where the commentary really explains its parts in
   separate passages / separate sa bcad nodes. Several stanzas explained together in one passage = one unit.
2. A unit starts at the paragraph where the explanation of those lines begins — including the short lead-in of
   that sa bcad node (e.g. "གཉིས་པ་ནི།", the objection that introduces the verse stays ABOVE the verse if it is a
   separate preceding sentence that ends by asking for the answer). Do not place a verse at the parent node's
   enumeration of sub-parts; place it where the child section is actually explained.
3. Usually the insertion point is the start of a line (phrase = null). Only if the explanation begins in the middle
   of a line give "phrase": an exact substring of that line, occurring exactly once in it, at which the text will be
   cut. The text before it MUST end with a shad (།). Never cut anywhere else.
4. Units cover every root line of your group exactly once, in root order, and positions never go backwards.
   If one passage explains lines out of order, merge them into one unit.
5. Chapter-end root lines: for each chapter c in your group add {"block":"c-a","line":N,"phrase":...} placed after
   that chapter's last verse unit, right before the commentary's closing sentence/colophon of the chapter
   (cut before "དབུ་མ་རྩ་བའི་འགྲེལ་པ་འཐད་པའི་རྒྱན..." which follows a shad).
   Group g1 also adds, first: {"block":"0-1"...},{"block":"0-2"...},{"block":"0-3"...} (root title in Sanskrit/Tibetan
   and translator's homage — put them where the commentary begins explaining the title / translator's homage; read
   those blocks in 1-SOURCES/Text/ root file, lines 1-20).
   Group g8 also adds, at the end: {"block":"a-1"} (dedication stanza "གང་གིས་ཐུགས་བརྩེ་..."), {"block":"a-2"} (author colophon),
   {"block":"b-1"} (translators' colophon), each where the commentary treats it (in root order unless the commentary
   treats the dedication stanza before the ch.27 colophon — then say so in a note).

Output: write 0-INBOX/temp/TX-thad/units_<group>.json — a JSON array in order, verse units as
 {"first":"14.1.1","last":"14.1.4","line":1954,"phrase":"དང་པོ་ནི།","toc":"2.2.2.14.2.1","note":""}
("toc" = decimal of the sa bcad node it falls under; "note" only for doubtful placements, in English).
Then run from the vault folder:  python -I -X utf8 0-INBOX/temp/TX-thad/check.py <group>
and fix until it prints "errors 0". Report only: number of units, errors, and the doubtful placements (brief).
