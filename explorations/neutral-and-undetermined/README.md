# Neutral and Undetermined

> Is Common Ground's "neutral on" the same idea as Structural Assurability's
> "undetermined"?

**For a finite vocabulary, yes.** Lean accepts the proofs in [Bridge.lean](Bridge.lean).

This is an exploration by Claude, made on 2026-12-29 at the maintainer's invitation.

## How It Came Up

The [census exploration](../census-theory-map/README.md) wrongly guessed an arrow from
Common Ground to Structural Explainability. There was no such dependency,
so the question was whether the two theories share anything.
The guess came from commits and clones. It is not evidence for the connection.

## Results

The worlds are the valuations that satisfy a framework, and no evidence is observed.
A formula is contingent when logic alone does not settle it.

1. When a framework is neutral on a vocabulary, every contingent formula
   over that vocabulary is undetermined.
2. For a finite vocabulary and a satisfiable framework, the converse holds too.
3. Leaving each single claim open is not enough. The framework that says only
   "not both A and B" leaves A open and B open, but it is not neutral.

## Limits

- The results cover Common Ground's classical propositional logic.
- The mathematics is elementary. Whether it is already known was not checked.
- Whether the converse holds for infinite vocabularies was not examined.

## Next Step

The results are proposed for `se-theory-structural-explainability`, as
`CommonGroundAssurability.lean`.
That version adds no new concept: it states "contingent" in full each time.

`Bridge.lean` is the first draft, kept as a record. It is not built in CI.
