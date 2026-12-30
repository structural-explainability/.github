"""Compare the Lean check with an independent program.

WHO:   Anyone who changes Check.lean, or writes a faster check.
WHAT:  Makes random frameworks, diagnoses each one here, and compares the answers
       with the ones that the Lean check gave.
WHY:   The Lean proofs say that the check matches the definitions. This program tests
       the parts that no proof covers: reading the input and printing the answer.

HOW:   Only the Python standard library is needed.

  python compare.py make cases.txt               Write the random cases.
  lake exe check cases.txt > answers.txt         Run the Lean check.
  python compare.py check cases.txt answers.txt  Compare the answers.

OBS: The method differs from Lean's on purpose. This program finds every satisfying
     valuation once, and then looks at which combinations are missing.
OBS: Evidence is not unique, so it is checked, not compared: the framework must
     rule it out, and must allow it when any one part is left out.
"""

import random
import re
import sys
from itertools import product
from pathlib import Path

SEED = 20261230
CASES = 3000
ATOMS = "abcde"
OPERATIONS = ("~", "&", "!")


def random_formula(rng: random.Random, atoms: str, depth: int) -> str:
    """Write a random formula, with each operation first."""
    kind = rng.random()
    if depth == 0 or kind < 0.25:
        return "!" if rng.random() < 0.03 else rng.choice(atoms)
    if kind < 0.55:
        return f"~ {random_formula(rng, atoms, depth - 1)}"
    left = random_formula(rng, atoms, depth - 1)
    return f"& {left} {random_formula(rng, atoms, depth - 1)}"


def make_cases() -> list[str]:
    """Write the random cases. The same seed always gives the same cases."""
    rng = random.Random(SEED)
    lines = []
    for _ in range(CASES):
        atoms = ATOMS[: rng.randint(1, len(ATOMS))]
        vocabulary = [a for a in atoms if rng.random() < 0.6]
        count = rng.randint(0, 4)
        statements = [
            random_formula(rng, atoms, rng.randint(0, 4)) for _ in range(count)
        ]
        lines.append(";".join([" ".join(vocabulary), *statements]))
    return lines


def holds(words: list[str], world: dict[str, bool]) -> bool:
    """Evaluate a formula from its last word to its first."""
    stack: list[bool] = []
    for word in reversed(words):
        if word == "~":
            stack.append(not stack.pop())
        elif word == "&":
            left, right = stack.pop(), stack.pop()
            stack.append(left and right)
        else:
            stack.append(word != "!" and world[word])
    (value,) = stack
    return value


def satisfying(line: str) -> tuple[list[str], list[dict[str, bool]]]:
    """Return the vocabulary and every satisfying valuation."""
    vocabulary, *statements = (part.split() for part in line.split(";"))
    atoms = list(dict.fromkeys([*vocabulary, *outside(line)]))
    worlds = [
        dict(zip(atoms, values, strict=True))
        for values in product((False, True), repeat=len(atoms))
    ]
    return vocabulary, [w for w in worlds if all(holds(s, w) for s in statements)]


def verdict(line: str) -> str:
    """Diagnose a framework by counting the combinations that it allows."""
    vocabulary, worlds = satisfying(line)
    if not worlds:
        return "inconsistent"
    allowed = {tuple(w[a] for a in vocabulary) for w in worlds}
    return "neutral" if len(allowed) == 2 ** len(vocabulary) else "notNeutral"


def evidence_problem(line: str, parts: list[str]) -> str | None:
    """Say what is wrong with the evidence, if anything is."""
    vocabulary, worlds = satisfying(line)
    evidence = [
        (atom, value == "1") for atom, _, value in (p.partition("=") for p in parts)
    ]
    if len({atom for atom, _ in evidence}) != len(evidence):
        return "repeats an atom"
    if any(atom not in vocabulary for atom, _ in evidence):
        return "uses an atom outside the vocabulary"
    if any(all(w[a] == v for a, v in evidence) for w in worlds):
        return "is allowed by the framework"
    for left_out in evidence:
        rest = [p for p in evidence if p != left_out]
        if not any(all(w[a] == v for a, v in rest) for w in worlds):
            return "has a part that is not needed"
    return None


def outside(line: str) -> list[str]:
    """List the atoms that the statements use and the vocabulary does not hold."""
    vocabulary, *statements = (part.split() for part in line.split(";"))
    used = [
        word for statement in statements for word in statement if word not in OPERATIONS
    ]
    return [atom for atom in dict.fromkeys(used) if atom not in vocabulary]


def problems(cases: list[str], answers: list[str]) -> list[str]:
    """List every disagreement."""
    if len(cases) != len(answers):
        return [f"{len(cases)} cases, but {len(answers)} answers"]
    found = []
    for line, answer in zip(cases, answers, strict=True):
        diagnosis, _, named = answer.partition("; outside the vocabulary: ")
        kind, *parts = diagnosis.split()
        expected = verdict(line)
        if kind != expected:
            found.append(f"{line!r}: expected {expected}, got {answer}")
        elif kind == "notNeutral" and (problem := evidence_problem(line, parts)):
            found.append(f"{line!r}: the evidence {problem}: {answer}")
        elif named.split() != outside(line):
            found.append(f"{line!r}: wrong atoms outside the vocabulary: {answer}")
    return found


def one_atom_at_a_time(line: str, answer: str) -> str:
    """Answer wrongly: look at each atom alone, and miss 'not both'."""
    vocabulary, worlds = satisfying(line)
    if not worlds:
        return "inconsistent"
    for atom in vocabulary:
        for value in (True, False):
            if all(w[atom] != value for w in worlds):
                return f"notNeutral {atom}={int(value)}"
    return "neutral"


def hides_inconsistency(line: str, answer: str) -> str:
    """Answer wrongly: report an inconsistent framework as not neutral."""
    return "notNeutral" if answer == "inconsistent" else answer


def untrimmed(line: str, answer: str) -> str:
    """Answer wrongly: give a whole combination, with parts that are not needed."""
    if not answer.startswith("notNeutral"):
        return answer
    vocabulary, worlds = satisfying(line)
    allowed = {tuple(w[a] for a in vocabulary) for w in worlds}
    missing = next(
        c for c in product((False, True), repeat=len(vocabulary)) if c not in allowed
    )
    pairs = zip(vocabulary, missing, strict=True)
    return " ".join(["notNeutral", *(f"{a}={int(v)}" for a, v in pairs)])


def main() -> int:
    """Make the cases, or compare the answers."""
    match sys.argv[1:]:
        case ["make", cases_file]:
            # REQ: Write UTF-8 with LF line endings on every platform.
            text = "\n".join(make_cases()) + "\n"
            Path(cases_file).write_text(text, encoding="utf-8", newline="\n")
            return 0
        case ["check", cases_file, answers_file]:
            cases = Path(cases_file).read_text(encoding="utf-8").splitlines()
            answers = Path(answers_file).read_text(encoding="utf-8").splitlines()
        case _:
            print(__doc__)
            return 2
    found = problems(cases, answers)
    if len(cases) != len(answers):
        print(*found)
        return 1
    print(*found[:10], sep="\n", end="\n" if found else "")
    for kind in ("inconsistent", "neutral", "notNeutral"):
        print(f"{kind}: {sum(re.match(r'\w+', a)[0] == kind for a in answers)}")
    print(f"cases: {len(cases)}, disagreements: {len(found)}")
    # WHY: A comparison that cannot fail shows nothing, so try wrong checks too.
    caught = True
    for wrong in (one_atom_at_a_time, hides_inconsistency, untrimmed):
        wrong_answers = []
        for line, answer in zip(cases, answers, strict=True):
            # Keep the note about outside atoms, so that only the mistake is counted.
            diagnosis, separator, named = answer.partition(";")
            wrong_answers.append(wrong(line, diagnosis) + separator + named)
        count = len(problems(cases, wrong_answers))
        print(f"wrong check {wrong.__name__}: {count} disagreements")
        caught = caught and count > 0
    count = len(problems(cases, [answer.partition(";")[0] for answer in answers]))
    print(f"wrong check that hides outside atoms: {count} disagreements")
    caught = caught and count > 0
    return 0 if caught and not found else 1


if __name__ == "__main__":
    sys.exit(main())
