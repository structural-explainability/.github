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

## Discovery Sequence

The maintainer asked to preserve this sequence, as an early example of
Reactive Research.

1. The repository census led to a wrong guess: an arrow between two theories.
2. The mistake became a question: do the two theories share anything?
3. The proposed relationship was investigated formally, in Lean.
4. It was proved, with explicit conditions and a counterexample.
5. The formal theory was extended, in Structural Explainability 0.7.0.
6. The new dependency is a real arrow for the theory map.

The wrong guess was not evidence for the theorem. It was a stimulus for discovery.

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
- This exploration did not examine infinite vocabularies.
  [Infinite Vocabularies](../infinite-vocabularies/README.md) does.

The [capability map](../../docs/en/research/capabilities.md) shows how these results
connect with neutrality in Neutral Substrate, and the conditions for reading them.

## Proposed Theorem (Later Proved)

This section keeps the proposal as it was made. What happened next is below it.

It would join two proved results: `neutral_of_neutralOn` in Common Ground and
`neutralOn_iff_undeterminedAt` in Structural Explainability.

Assume classical propositional logic, a finite vocabulary, and a substrate whose
commitments are satisfiable and lie in that vocabulary. Suppose that every admissible framework:

- is satisfiable, and
- leaves undetermined every contingent formula over the vocabulary,
  before any evidence is observed.

Then the substrate is neutral.

This would connect Structural Assurability with substrate neutrality directly.

### What Happened Next

The theorem is `neutral_of_undeterminedAt` in Structural Explainability,
in `NeutralSubstrateAssurability.lean`. It is in the changelog under Unreleased,
and the maintainer has not reviewed it yet. Proving it changed the proposal:

- **One assumption was not needed.** An admissible framework is consistent by definition,
  and in this logic that means satisfiable.
- **The condition is exact for the vocabulary as a whole.** It holds exactly when every
  substrate with satisfiable commitments over the vocabulary is neutral.
- **It is not necessary for one substrate.** A substrate that says "A or B" is neutral
  relative to a framework that says A.
- **Leaving each atom undetermined is still not enough.**

## Observations About Method

The maintainer and Claude proposed interpretations of these results, compared them with
the theorems, and corrected them. These observations came from that work.

- **The formal theory is the authority.** "Our interpretations remain accountable to it."
- **Integration comes through proved relationships, not through one shared definition.**
  Each notion of neutrality keeps its own meaning, scope, and formal setting.
  This is a deliberate choice, and it is not claimed as a new method.
- **Lean checks proofs, not the words around them.** The interpretations were corrected
  because someone went back and read the theorems.

Two corrections show why this matters:

- "Neutrality implies common ground" was first read as a link between Neutral Substrate
  and the Common Ground theory. The theorem is about `ReferentialCommonGround`,
  an assumption within Neutral Substrate.
- The first draft of the proof defined "contingent" as a new concept.
  The theory did not need it, so the released version writes the condition out.

## In the Theory

The results are part of `se-theory-structural-explainability` from version 0.7.0, in
[CommonGroundAssurability.lean](https://github.com/structural-explainability/se-theory-structural-explainability/blob/main/SE/StructuralExplainability/CommonGroundAssurability.lean).
That version adds no new concept: it states "contingent" in full each time.

`Bridge.lean` is the first draft, kept as a record. It is not built in CI.
