"""Update a Lean lint driver from Batteries.Tactic.Lint to Batteries.Linter.

usage: python migrate_lint.py REPO [REPO ...]

Changes only the lint driver of each repository. Running it again changes nothing.
"""
import re
import sys
from pathlib import Path

NOTE = """
OBS: This file has no `module` header, on purpose. A file without the header
sees the bodies of all imported definitions and proofs. With the header, even
`import all` of the root module hides the bodies in its submodules, and the
linters skip those declarations without a message.
"""

HAVES = """
OBS: `unusedHavesSuffices` finds nothing at present. Batteries v4.37.0 has
turned its test off because of false positives. It stays in the list so that
it works again when Batteries restores it.
"""

def migrate(text):
    if "import Batteries.Linter" in text and not re.search(r"^module\b", text, re.M):
        return text
    text = text.replace("Batteries.Tactic.Lint", "Batteries.Linter")
    had_header = re.search(r"^module\b", text, re.M)
    text = re.sub(r"^module\b[^\n]*\n\n?", "", text, count=1, flags=re.M)
    text = re.sub(r"^public meta import ", "import ", text, flags=re.M)
    text = re.sub(r"^import all ", "import ", text, flags=re.M)
    text = re.sub(r"^public (meta )?def ", "def ", text, flags=re.M)
    text = re.sub(r"(def docBlameSource) : Linter where", r"\1 : Batteries.Linter where", text)
    note = (NOTE if had_header else "") + (HAVES if "\n  unusedHavesSuffices\n" in text else "")
    end = text.index("-/", text.index("/-!"))
    text = text[:end] + note + text[end:]
    return re.sub(r"\A(/-\nCopyright.*?-/\n)(?=\S)", r"\1\n", text, flags=re.S)

for root in map(Path, sys.argv[1:]):
    drivers = [p for p in [*root.glob("lint/*Lint.lean"), *root.glob("*Lint.lean")] if "#lint" in p.read_text(encoding="utf-8")]
    if len(drivers) != 1:
        sys.exit(f"{root}: expected one lint driver, found {len(drivers)}")
    old = drivers[0].read_text(encoding="utf-8")
    new = migrate(old)
    if new != old:
        drivers[0].write_text(new, encoding="utf-8", newline="\n")
    print(("updated  " if new != old else "unchanged"), drivers[0])
