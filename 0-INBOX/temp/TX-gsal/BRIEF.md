# Task: place the root verses of Nagarjuna's MMK inside Candrakirti's Prasannapada (Tibetan)

Vault: C:/Users/LENOVO/Obside/Fundamental-Verses-on-the-Middle-Way-rails
Commentary (read ONLY this copy, never edit it): 0-INBOX/temp/TX-gsal/source-snapshot.md  (long lines)
Your root lines + line range: 0-INBOX/temp/TX-gsal/root_<group>.txt
  columns: key, root line, guessed commentary line where the commentary QUOTES that verse line, similarity.
TOC tree of this commentary (editorial outline with [[line]] pointers, drift possible):
  0-INBOX/དབུ་མ་རྩ་བའི་འགྲེལ་པ་ཚིག་གསལ་བ་ཞེས་བྱ་བ།/ཚིག་གསལ། TOC Tree.md

This commentary usually QUOTES each verse as separate verse lines and then explains it. The verse is embedded
immediately BEFORE the commentary's own quotation of it (the quotation stays, untouched). A lead-in such as
"འདིར་སྨྲས་པ། ... བཤད་པར་བྱ་སྟེ།" stays ABOVE the embed. Verify EVERY guess by reading: guesses can be wrong (a gloss, a
re-quotation as proof, a sutra verse, a later citation). For lines marked "-" or with low similarity, find where the
verse is quoted (the translation wording often differs from the root) or, if it is not quoted, where it is
explained (prose), and embed before that explanation. Read your whole range.

Rules
1. Prefer WHOLE stanzas. Split (1-3 lines) only where the commentary quotes/explains the parts in separate places.
   Consecutive stanzas quoted together = one unit.
2. The insertion point is normally the start of a line (phrase = null). If it must be mid-line give "phrase": an exact
   substring of that line, occurring exactly once in it; the text before it MUST end with a shad (།). Never cut elsewhere.
3. Units cover every root line of your group exactly once, in root order; positions never go backwards. If a stanza
   is explained only out of root order, put it at its own place and add "ooo": true.
4. Chapter-end blocks: for each chapter c add {"block":"c-a","line":N,"phrase":...} after the chapter's last verse unit,
   right before the closing colophon "སློབ་དཔོན་ཟླ་བ་གྲགས་པའི་ཞལ་སྔ་ནས་..." (cut after the preceding shad if mid-line).
   g1 also adds first {"block":"0-1"},{"block":"0-2"},{"block":"0-3"} (root titles and translator's homage; see root
   file 1-SOURCES/Text/ lines 1-12) before the commentary's matching opening lines.
   g9 also adds at the end {"block":"a-1"} (dedication stanza "གང་གིས་ཐུགས་བརྩེ་..."), {"block":"a-2"} (author colophon),
   {"block":"b-1"} (translators' colophon), where the commentary treats/quotes them (else before its concluding
   verses, with a note); add "ooo": true if out of root order.

Output: 0-INBOX/temp/TX-gsal/units_<group>.json, a JSON array in order:
 {"first":"14.1.1","last":"14.1.4","line":2830,"phrase":null,"toc":"14.2","note":""}   ("note" only for doubtful ones, English)
Then run from the vault folder: perl 0-INBOX/temp/TX-gsal/check.pl <group>   and fix until "errors 0".
There is NO python. Report only: number of units, errors, doubtful placements (brief).
