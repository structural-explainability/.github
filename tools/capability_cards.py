"""Write the four cards at the top of the capability map from the map itself.

WHY: The cards repeat numbers that the page states below them. Counting them
     here means that nobody updates them by hand.

Check that the cards match the page:

    uv run python tools/capability_cards.py

Add `--write` to update them.

OBS: To change a card, edit `cards` below, not the page.
"""

import re
import sys
from pathlib import Path

PAGE = Path("docs/en/research/capabilities.md")
BEGIN = "<!-- BEGIN GENERATED CARDS: tools/capability_cards.py -->"
END = "<!-- END GENERATED CARDS -->"


def find(pattern: str, page: str) -> str:
    """Return the one part of the page that a card needs."""
    found = re.findall(pattern, page, re.DOTALL)
    if len(found) != 1:
        # WHY: Stop when a sentence was reworded, so that no card shows a wrong number.
        raise ValueError(f"{PAGE} must match this once: {pattern}")
    return found[0]


def cards(page: str) -> list[tuple[str, str, str]]:
    """Return the number, title, and explanation of each card."""
    # Each capability is a table row that starts with an ID, such as PS-1.
    lines = [
        line for line in page.splitlines() if re.match(r"\| *[A-Z]{2}-\d+ *\|", line)
    ]
    rows = [[cell.strip() for cell in line.strip(" |").split("|")] for line in lines]
    # OBS: The software supply chain rows are the ones whose ID starts with SC.
    supply_chain = sum(row[0].startswith("SC-") for row in rows)
    theory = len(rows) - supply_chain
    in_ci = sum(row[-1] == "Yes" for row in rows)
    if in_ci + sum(row[-1] == "No" for row in rows) != len(rows):
        raise ValueError("The last column of each capability must be Yes or No")

    theories = find(
        r"CI checks the Alloy and Refinery models of \w+ theories:(.*?)\.", page
    )
    agreed = find(r"Both arms agreed on all ([\d,]+) source occurrences", page)
    return [
        (
            str(len(rows)),
            "[Cataloged capabilities](#capabilities-by-theory)",
            f"{theory} related to theories and {supply_chain} for the supply chain.",
        ),
        (
            str(in_ci),
            "[Capabilities supported in CI](#capabilities-by-theory)",
            "Their named support runs automatically.",
        ),
        (
            str(len(re.split(r",\s*(?:and\s+)?", theories.strip()))),
            "[Theories with formal models checked in CI](#shared-tools)",
            "The models are written in Alloy and Refinery.",
        ),
        (
            agreed,
            "[Component occurrences compared](#freeze-04-and-identityops)",
            "Both arms of the Freeze 04 experiment agreed on every one.",
        ),
    ]


def draw(page: str) -> str:
    """Write the cards in the grid format that Zensical displays."""
    lines = [BEGIN, "", '<div class="grid cards" markdown>', ""]
    for number, title, text in cards(page):
        lines += [f'- **{number}**{{ style="font-size: 2.4em" }}', ""]
        lines += [f"    **{title}**", "", f"    {text}", ""]
    return "\n".join([*lines, "</div>", "", END])


def main() -> int:
    """Check the cards, or update them with `--write`."""
    page = PAGE.read_text(encoding="utf-8")
    before, begin, rest = page.partition(BEGIN)
    _, end, after = rest.partition(END)
    if not (begin and end):
        raise ValueError(f"{PAGE} needs both card markers")
    current = before + draw(page) + after
    if current == page:
        print("The cards match the capability map.")
        return 0
    if "--write" in sys.argv[1:]:
        # REQ: Write UTF-8 with LF line endings on every platform.
        PAGE.write_text(current, encoding="utf-8", newline="\n")
        print(f"Updated {PAGE}.")
        return 0
    print("The cards are out of date. Run tools/capability_cards.py with --write.")
    return 1


if __name__ == "__main__":
    sys.exit(main())
