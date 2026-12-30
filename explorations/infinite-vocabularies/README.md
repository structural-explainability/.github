# Infinite Vocabularies

> Do the neutrality results in Structural Explainability need a finite vocabulary?

**No.** Lean accepts proofs for any vocabulary in [Infinite.lean](Infinite.lean).

This is an exploration by Claude, made on 2026-12-29 at the maintainer's invitation.
The theory still states the finite versions. Nothing here is part of a theory.

## The Question

Structural Explainability proves that a satisfiable framework is neutral on a
finite vocabulary exactly when it leaves undetermined every formula over that vocabulary
that logic alone does not settle. The
[first exploration](../neutral-and-undetermined/README.md) left the infinite case open.

The difficulty: neutrality is about a whole valuation, which can involve infinitely
many atoms, but each formula mentions only finitely many.

## The Answer

A classical fact, compactness, closes the gap: if each finite part of a theory
is satisfiable, the whole theory is satisfiable.
The Lean libraries that the theories use do not have it, so `Infinite.lean` proves it.

These versions hold for any vocabulary, finite or infinite:

| In `Infinite.lean`                         | Finite version in Structural Explainability |
| ------------------------------------------ | ------------------------------------------- |
| `neutralOn_iff_undeterminedAt_of_any`      | `neutralOn_iff_undeterminedAt`              |
| `neutral_of_undeterminedAt_of_any`         | `neutral_of_undeterminedAt`                 |
| `undeterminedAt_iff_forall_neutral_of_any` | `undeterminedAt_iff_forall_neutral`         |

The proofs use only Lean's three standard axioms.

## Is It Known?

Compactness is a classical theorem. The equivalence also looks like a known one.

Logic has two notions of a
[conservative extension](https://en.wikipedia.org/wiki/Conservative_extension).
One is about models: every model of the smaller theory can be expanded to a model of
the larger one. The other is about theorems: the larger theory proves nothing new
in the smaller language.

Claude's reading, not checked in Lean or by an expert:

- "Neutral on a vocabulary" is the first notion, over a theory that says nothing.
- "Leaves undetermined every formula that logic does not settle" is the second.
- For classical propositional logic, compactness makes the two agree.

If that reading is right, the logic is not new. What the theories add is the connection:
the same condition describes shared ground between frameworks, claims that a framework
leaves open, and neutral substrates. A paper should cite the work on conservative
extensions, and a short web search is not a literature review.

## Limits

- The results are for classical propositional logic.
- In other logics, the two notions of a conservative extension can differ,
  so these results should not be assumed there.
- CI does not build `Infinite.lean`. It was checked with Lean 4.37.1 against the local
  Structural Explainability library.

## Decision for the Maintainer

Should the theories adopt the general versions? Compactness is about the logic, not about
neutrality, so Common Ground may be the better home for it. The finite proofs are much
shorter, and they are enough when a vocabulary is a list of atoms.
