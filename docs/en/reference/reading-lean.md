# Reading Lean

Lean is a language for writing mathematics in a way
that a computer can check.

Like English, Lean has words, names, symbols,
and rules for putting them together.

Some words and symbols have special meanings in Lean.
We get to choose many names ourselves.

We can read Lean one part at a time.

## Words and Punctuation

| Lean    | Read as         | Meaning                                      |
| ------- | --------------- | -------------------------------------------- |
| `def`   | “Define”        | Introduce a definition.                      |
| `:`     | “is of type”    | Tell us what kind of thing something is.     |
| `Prop`  | “proposition”   | A statement that can be True or False.       |
| `:=`    | “is defined as” | Introduce the definition or value.           |
| `(` `)` | Parentheses     | Group related information together.          |
| `.`     | “'s”            | Access something belonging to a structure.   |
| `,`     | A pause         | Separate related parts of a statement.       |
| `--`    | A comment       | An explanation for people that Lean ignores. |

Some symbols have additional uses in Lean.

## Names We Choose

Imagine we are describing a wooden board puzzle.

We need names for the **kinds of things** we are describing,
specific **examples** of those things,
and **statements** we want to make about them.

| Name             | Describes                                      |
| ---------------- | ---------------------------------------------- |
| `Piece`          | A **type** of thing, a puzzle piece.           |
| `Puzzle`         | A **type** of thing, a puzzle.                 |
| `sunPiece`       | A **particular** piece, the sun piece.         |
| `housePiece`     | A **particular** piece, the house piece.       |
| `sunnyDayPuzzle` | A **particular** puzzle, the Sunny Day Puzzle. |
| `zooTimePuzzle`  | A **particular** puzzle, the Zoo Time Puzzle.  |
| `piece`          | A piece we are talking about.                  |
| `puzzle`         | A puzzle we are talking about.                 |
| `pieces`         | A collection of pieces belonging to a puzzle.  |

A dog is an animal.
The dog piece is a wooden puzzle piece
that represents a dog.
When we write `dogPiece`, we mean
the piece we can lift out of the board.

A sunny day describes the weather.
The Sunny Day Puzzle is the name of a particular wooden puzzle.
We use `sunnyDayPuzzle` to refer to that puzzle.

Capital letters matter in Lean.

`Puzzle` and `puzzle` are different names.

## Type (Capitalized by Convention)

A **type** tells us what kind of thing we are describing.
By convention, we capitalize type names such as `Piece` and `Puzzle`.

```lean
piece : Piece
```

Read this as “piece is of type Piece.”

```lean
puzzle : Puzzle
```

Read this as “puzzle is of type Puzzle.”

We could have chosen different names.

```lean
p : Puzzle
```

Read this as “p is of type Puzzle.”

The shorter name means the same thing in this example,
but the longer name may be easier to understand.

## Proposition (can be True or False)

A **proposition** is a statement that can be True or False.

For example, “The sun piece is in the correct position.”

```lean
IsInTheCorrectPosition sunPiece
```

The statement can be True or False,
depending on where the sun piece is.

Lean uses `Prop` for the sort of propositions.

## Predicates

Consider a sentence with a blank.

> \_\_\_ is in the correct position.

We can fill in the blank with different pieces.

| Lean                                     | English                                     |
| ---------------------------------------- | ------------------------------------------- |
| `IsInTheCorrectPosition sunPiece`        | The sun piece is in the correct position.   |
| `IsInTheCorrectPosition housePiece`      | The house piece is in the correct position. |
| `IsInTheCorrectPosition dogPiece`        | The dog piece is in the correct position.   |
| `IsInTheCorrectPosition treePiece`       | The tree piece is in the correct position.  |

A predicate is like a sentence with a blank.

Supply the missing information
and we have a proposition.

Notice how the order changes.

| Language | First                    | Second                      |
| -------- | ------------------------ | --------------------------- |
| English  | The dog piece            | is in the correct position. |
| Lean     | `IsInTheCorrectPosition` | `dogPiece`                  |

In these English sentences, we name the piece first.
In Lean, we write the predicate first and then supply the piece.

## Definitions

We can give a name to an idea
so we can use it again.

```lean
def SunnyDayPuzzleIsComplete : Prop :=
  IsInTheCorrectPosition sunPiece ∧
  IsInTheCorrectPosition housePiece ∧
  IsInTheCorrectPosition dogPiece ∧
  IsInTheCorrectPosition treePiece
```

Let's read the first line.

| Lean                       | Read as                            |
| -------------------------- | ---------------------------------- |
| `def`                      | “Define”                           |
| `SunnyDayPuzzleIsComplete` | “The Sunny Day Puzzle is complete” |
| `:`                        | “is of type”                       |
| `Prop`                     | “proposition”                      |
| `:=`                       | “is defined as”                    |

The symbol `∧` means “and.”

We say “The Sunny Day Puzzle is complete” when all four statements below are true.

- “The sun piece is in the correct position” **and**
- “The house piece is in the correct position” **and**
- “The dog piece is in the correct position” **and**
- “The tree piece is in the correct position”

All four statements must be True
for this definition of complete to be satisfied.

## Definitions with Parameters

What if we want one definition
that works for many different puzzles?

```lean
def IsComplete (puzzle : Puzzle) : Prop :=
  ∀ piece ∈ puzzle.pieces,
    IsInTheCorrectPosition piece
```

### Line 1 - What Are We Defining?

```lean
def IsComplete (puzzle : Puzzle) : Prop :=
```

| Lean         | Read as                                    |
| ------------ | ------------------------------------------ |
| `def`        | “Define”                                   |
| `IsComplete` | “Is complete”                              |
| `(`          | Begin describing the information we need.  |
| `puzzle`     | “puzzle”                                   |
| `:`          | “is of type”                               |
| `Puzzle`     | “Puzzle”                                   |
| `)`          | Finish describing the information we need. |
| `:`          | “is of type”                               |
| `Prop`       | “proposition”                              |
| `:=`         | “is defined as”                            |

The first `:` tells us the type of the input.
The second `:` tells us the type of the result.
Here the input is a puzzle and the result is a proposition.

The name `puzzle` is a parameter.
It stands for whichever puzzle we supply.

### Line 2 - Which Pieces?

```lean
∀ piece ∈ puzzle.pieces,
```

| Lean     | Read as                                  |
| -------- | ---------------------------------------- |
| `∀`      | “For all”                                |
| `piece`  | “piece”                                  |
| `∈`      | “in”                                     |
| `puzzle` | “the puzzle”                             |
| `.`      | “'s”                                     |
| `pieces` | “pieces”                                 |
| `,`      | A pause before saying what must be true. |

Read `puzzle.pieces` as “the puzzle's pieces.”

A piece can still belong to a puzzle
even when it is sitting on the table.

### Line 3 - What Must Be True?

```lean
IsInTheCorrectPosition piece
```

Remember our sentence with a blank?

| Lean                          | Read as                              |
| ----------------------------- | ------------------------------------ |
| `IsInTheCorrectPosition`      | “\_\_\_ is in the correct position.” |
| `piece`                       | The piece that fills in the blank.   |

### Putting It All Together

A puzzle is complete when every piece
belonging to the puzzle is in the correct position.

We can now use the same definition with different puzzles.

| Lean                        | English                           |
| --------------------------- | --------------------------------- |
| `IsComplete sunnyDayPuzzle` | The Sunny Day Puzzle is complete. |
| `IsComplete zooTimePuzzle`  | The Zoo Time Puzzle is complete.  |

## Reading Mathematical Symbols

Lean uses many of the same symbols
that mathematicians use when writing mathematics.

For their meanings, examples, and ways to remember them,
see [Mathematical Symbols](mathematical-symbols.md).

## Try It Yourself

Would you like to see these ideas in action?

Explore [SE Explore: Puzzles ↗](https://structural-explainability.github.io/se-explore-jigsaw/){ target="_blank" rel="noopener" }
using interactive wooden board puzzles.

Take pieces out, put them back,
and see how the English statements,
Lean expressions, and True and False values correspond.

No installation or programming experience is required.

## Learn More

- [Lean](https://lean-lang.org/)
- [Theorem Proving in Lean 4](https://lean-lang.org/theorem_proving_in_lean4/)
