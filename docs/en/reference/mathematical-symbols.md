# Mathematical Symbols

Mathematical symbols are a short way of writing ideas.

Many of the ideas are familiar,
even if the symbols are new.

The examples use wooden pieces from the **Sunny Day Puzzle**
and the **Zoo Time Puzzle**.
The name `sunPiece` refers to the wooden piece shaped like the sun.

## Quick Reference

| Symbol | What it looks like                  | Read as                |
| ------ | ----------------------------------- | ---------------------- |
| `∧`    | An upside-down V                    | “and”                  |
| `∨`    | A V                                 | “or”                   |
| `¬`    | A minus sign with one end bent down | “not”                  |
| `∀`    | An upside-down A                    | “for all”              |
| `∃`    | A backwards E                       | “there exists”         |
| `∈`    | A rounded E                         | “is an element of”     |
| `∉`    | An element symbol with a slash      | “is not an element of” |
| `→`    | An arrow pointing to the right      | “implies”              |
| `↔`    | An arrow pointing both ways         | “if and only if”       |
| `=`    | Two parallel lines                  | “is equal to”          |
| `≠`    | An equal sign with a slash          | “is not equal to”      |

## And

**∧** means “and.”

We can join two statements with “and” to make a new statement.

The combined statement is True exactly when
**both** individual statements are True.

```lean
IsInTheCorrectPosition sunPiece ∧
IsInTheCorrectPosition housePiece
```

Read this as:

“The sun piece is in the correct position”
**and**
“The house piece is in the correct position”.

| First statement | Second statement | AND   |
| --------------- | ---------------- | ----- |
| True            | True             | True  |
| True            | False            | False |
| False           | True             | False |
| False           | False            | False |

## Or

**∨** means “or.”

We can join two statements with “or” to make a new statement.

The combined statement is True exactly when
**at least one** of the individual statements is True.
Both may be True.

```lean
IsInTheCorrectPosition sunPiece ∨
IsInTheCorrectPosition housePiece
```

Read this as:

“The sun piece is in the correct position”
**or**
“The house piece is in the correct position”.

Either statement (or both statements) may be True.

| First statement | Second statement | OR    |
| --------------- | ---------------- | ----- |
| True            | True             | True  |
| True            | False            | True  |
| False           | True             | True  |
| False           | False            | False |

## Not

**¬** means “not.”

It looks a little like a minus sign
with one end bent down.

Read this as:

**It is not the case that**
“The sun piece is in the correct position”

We could also say:

“The sun piece is **not** in the correct position.”

This is called negation.

| Statement | Negation |
| --------- | -------- |
| True      | False    |
| False     | True     |

What happens if we negate a statement twice?

```lean
¬ ¬ IsInTheCorrectPosition sunPiece
```

Read this as:

“It is **not** the case that
the sun piece is **not** in the correct position.”

Which is the same as:

"The sun piece **is** in the correct position".

## For All

**∀** looks like an upside-down A, for All.

Read it as “for all”.

```lean
∀ piece ∈ puzzle.pieces,
  IsInTheCorrectPosition piece
```

Read this as “For **all** pieces in the puzzle's collection of pieces,
the piece is in the correct position.”

One piece out of place is enough
to make this statement False.

## There Exists

**∃** looks like a backwards E, for Exists.

Read it as “there exists at least one.”

```lean
∃ piece ∈ puzzle.pieces,
  ¬ IsInTheCorrectPosition piece
```

Read this as “There exists (at least one) piece in the puzzle's collection of pieces
that is not in the correct position.”

**At least one piece out of place** is enough
to make this statement True.

There could be more than one.

## Is an Element Of

**∈** looks like a rounded E, for Element.

Read it as “is an element of,”
“belongs to,” or simply “is in.”

```lean
sunPiece ∈ sunnyDayPuzzle.pieces
```

Read this as “The sun piece belongs to
the Sunny Day Puzzle's collection of pieces.”

Notice that two different questions are possible.

- Does the sun piece belong to the puzzle?
- Is the sun piece in the correct position?

The sun piece can belong to the puzzle
even when it is sitting on the table.

## Is Not an Element Of

**∉** means “is not an element of.”

The slash changes the meaning of the membership symbol.

```lean
sunPiece ∉ zooTimePuzzle.pieces
```

Read this as “The sun piece does not belong to
the Zoo Time Puzzle's collection of pieces.”

## Implies

**→** is an arrow pointing in one direction.

When it connects two propositions,
read it as “implies” or “if ... then ...”

```lean
SunnyDayPuzzleIsComplete →
  IsInTheCorrectPosition sunPiece
```

Read this as “If the Sunny Day Puzzle is complete,
then the sun piece is in the correct position.”

Does it work in the other direction?

If the sun piece is in the correct position,
does that guarantee that the puzzle is complete?

What about the other pieces?

## If and Only If

**↔** is an arrow pointing in both directions.

Read it as “if and only if.”

```lean
IsComplete sunnyDayPuzzle ↔
  ¬ AtLeastOnePieceIsOut sunnyDayPuzzle
```

Read this as “The Sunny Day Puzzle is complete
if and only if it is not the case
that at least one piece is out.”

We can reason in both directions.

- If the puzzle is complete, no piece is out.
- If no piece is out, the puzzle is complete.

The two statements are logically equivalent.

## Equal To

**=** means “is equal to.”

```lean
2 + 2 = 4
```

Read this as “Two plus two is equal to four.”

The expressions on either side
can look different and have the same value.

## Not Equal To

**≠** means “is not equal to.”

```lean
2 + 2 ≠ 5
```

Read this as “Two plus two is not equal to five.”

## Typing These Symbols in Lean

When editing a Lean file in VS Code
with the Lean extension installed,
type the following characters followed by a space.

| Symbol | Type      |
| ------ | --------- |
| `∧`    | `\and`    |
| `∨`    | `\or`     |
| `¬`    | `\not`    |
| `∀`    | `\forall` |
| `∃`    | `\exists` |
| `∈`    | `\in`     |
| `∉`    | `\notin`  |
| `→`    | `\to`     |
| `↔`    | `\iff`    |
| `=`    | `=`       |
| `≠`    | `\ne`     |

You can also copy and paste the symbols.

## Try It Yourself

Would you like to see these ideas in action?

Explore [SE Explore: Puzzles ↗](https://structural-explainability.github.io/se-explore-jigsaw/){ target="\_blank" rel="noopener" }
using interactive wooden board puzzles.

Take pieces out, put them back,
and see how the English statements,
Lean expressions, and True and False values correspond.

No installation or programming experience is required.

## Related References

- [Reading Lean](reading-lean.md)
