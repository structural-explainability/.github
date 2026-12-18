# Lean

[Official Website](https://lean-lang.org/) |
[Language Reference](https://lean-lang.org/doc/reference/latest/) |
[Theorem Proving in Lean 4](https://lean-lang.org/theorem_proving_in_lean4/)

Lean is a **functional programming language** and **interactive theorem prover**
based on dependent type theory.

Lean supports the formalization of mathematical definitions,
logical propositions, assumptions, and machine-checked proofs.

Lean source files serve as the formal authority
for Structural Explainability (SE) theory semantics.

## Purpose

Lean provides an environment for expressing mathematical statements
and verifying proofs of those statements against explicitly
declared definitions and assumptions.

Structural Explainability applications include:

- Defining structural objects and relationships.
- Formalizing identity and correspondence criteria.
- Establishing necessary and sufficient conditions.
- Investigating preservation under transformation.
- Proving properties of composition.
- Establishing relationships between formal definitions.
- Constructing formal counterexamples.
- Identifying assumptions required to establish a result.
- Distinguishing established results from unresolved proof obligations.

## Mathematical Foundations

Lean is based on dependent type theory,
specifically a version of the Calculus of Inductive Constructions.

Its logical foundations support mathematical objects,
propositions, functions, relations, and proofs
within a common formal language.

### Types

A type describes the kinds of values an expression may have.

| Lean type | Interpretation      |
| --------- | ------------------- |
| `Nat`     | Natural numbers     |
| `Int`     | Integers            |
| `Bool`    | Boolean values      |
| `String`  | Character strings   |
| `Prop`    | Propositions        |
| `Type`    | A universe of types |

For example:

```lean
#check (3 : Nat)
#check true
#check "identity"
```

The `#check` command reports the type of an expression.

### Terms

A term is an expression having a type.

```lean
def componentCount : Nat := 3
```

The declaration introduces a named natural number
with the value three.

| Expression       | Meaning                            |
| ---------------- | ---------------------------------- |
| `def`            | Introduce a definition.            |
| `componentCount` | Name of the definition.            |
| `Nat`            | Type of the defined value.         |
| `:=`             | Introduce the defining expression. |
| `3`              | Value of the expression.           |

### Propositions

A proposition is a statement that may be proved or disproved.

```lean
#check (2 + 2 = 4)
```

The expression has type `Prop`.

A proposition can describe a mathematical claim
regardless of whether a proof is currently available.

### Proofs

A proof is a term whose type is the proposition being established.

```lean
theorem additionExample : 2 + 2 = 4 := by
  rfl
```

The theorem establishes that two plus two equals four.

The tactic `rfl` succeeds because both sides reduce
to definitionally equal expressions.

### Propositions as Types

Lean follows the propositions-as-types correspondence,
also known as the Curry–Howard correspondence.

| Logical concept          | Type-theoretic interpretation                |
| ------------------------ | -------------------------------------------- |
| Proposition              | Type of its proofs                           |
| Proof                    | Term inhabiting the proposition              |
| Implication              | Function from one proof to another           |
| Conjunction              | Proofs of both propositions                  |
| Disjunction              | Proof of at least one alternative            |
| Universal quantification | Dependent function                           |
| Existence                | Witness together with proof of its property  |
| Negation                 | Function from a proposition to contradiction |

This correspondence permits Lean to verify mathematical proofs
through type checking.

### Dependent Types

A dependent type is a type that depends on a value.

```lean
def firstIndex : Fin 3 := ⟨0, by decide⟩
```

The type `Fin 3` represents natural numbers
strictly less than three.

The declaration contains:

- A natural number.
- A proof that the number satisfies the required bound.

Dependent types allow mathematical restrictions
to become part of the representation itself.

## Fundamental Concepts

| Concept          | Meaning                                                                      |
| ---------------- | ---------------------------------------------------------------------------- |
| Type             | Classification of a term.                                                    |
| Term             | An expression having a type.                                                 |
| Proposition      | A statement represented in `Prop`.                                           |
| Definition       | A named expression with a declared or inferred type.                         |
| Predicate        | A function returning a proposition.                                          |
| Relation         | A predicate involving two or more arguments.                                 |
| Hypothesis       | An assumption available within a proof.                                      |
| Axiom            | A declared proposition accepted without a proof.                             |
| Theorem          | A named proposition accompanied by a proof.                                  |
| Lemma            | A theorem typically used to establish another result.                        |
| Goal             | A proposition remaining to be proved.                                        |
| Tactic           | An instruction that constructs or advances a proof.                          |
| Witness          | A value establishing an existential claim together with supporting evidence. |
| Kernel           | The component responsible for checking formal declarations and proof terms.  |
| Elaboration      | Translation of source expressions into terms suitable for kernel checking.   |
| Proof obligation | A proposition requiring justification.                                       |

## Working with Lean

Lean source files use the `.lean` extension.

The following examples introduce propositions, hypotheses,
implications, predicates, relations, and proofs.

The examples use Lean 4 core functionality.

### 1. Declare a proposition

```lean
variable (P : Prop)

#check P
```

The declaration introduces an arbitrary proposition `P`.

The proposition may represent a claim such as:

- Two components have the same identity.
- A transformation preserves a property.
- Available evidence satisfies a criterion.

Declaring a proposition does not establish its truth.

### 2. Introduce a hypothesis

```lean
example (P : Prop) (h : P) : P := by
  exact h
```

The declaration introduces:

- An arbitrary proposition `P`.
- A hypothesis `h` establishing `P`.
- A goal requiring a proof of `P`.

The tactic `exact h` supplies an existing proof
of the required proposition.

| Expression   | Meaning                                         |
| ------------ | ----------------------------------------------- |
| `example`    | Introduce an anonymous result for verification. |
| `(P : Prop)` | Declare an arbitrary proposition.               |
| `(h : P)`    | Assume a proof of P is available.               |
| `: P`        | Specify the proposition to establish.           |
| `by`         | Begin a tactic proof.                           |
| `exact h`    | Supply the existing proof h.                    |

The result establishes that an available hypothesis
can discharge the corresponding proof obligation.

### 3. Prove an implication

```lean
theorem identityImplication (P : Prop) : P → P := by
  intro h
  exact h
```

The symbol `→` represents logical implication.

The theorem states that if `P` holds, then `P` holds.

The tactic `intro h` introduces the antecedent
as a hypothesis.

The remaining goal is `P`.

The tactic `exact h` completes the proof.

The theorem applies to every proposition `P`.

### 4. Observe the proof state

Consider the following proof.

```lean
example (P Q : Prop) : P ∧ Q → P := by
  intro h
  exact h.left
```

Before the first tactic, the goal is:

```text
P Q : Prop
⊢ P ∧ Q → P
```

After `intro h`, the proof state becomes:

```text
P Q : Prop
h : P ∧ Q
⊢ P
```

The symbol `⊢` separates the available context
from the proposition that remains to be established.

The expression `h.left` extracts the proof of `P`
from the conjunction.

After `exact h.left`, no goals remain.

### 5. Construct a conjunction

```lean
example (P Q : Prop) (hp : P) (hq : Q) : P ∧ Q := by
  constructor
  · exact hp
  · exact hq
```

The proposition `P ∧ Q` requires proofs
of both constituent propositions.

The tactic `constructor` separates the original goal
into two proof obligations.

The centered dot `·` focuses on an individual goal.

An equivalent term-style proof is:

```lean
example (P Q : Prop) (hp : P) (hq : Q) : P ∧ Q :=
  ⟨hp, hq⟩
```

Both proofs establish the same proposition.

### 6. Establish a logical consequence

```lean
example (P Q : Prop) (hp : P) (h : P → Q) : Q := by
  exact h hp
```

The available hypotheses establish:

- Proposition `P`.
- The implication `P → Q`.

Applying the implication to the proof of `P`
produces a proof of `Q`.

This reasoning corresponds to modus ponens.

### 7. Establish a contradiction

```lean
example (P : Prop) (hp : P) (hn : ¬ P) : False := by
  exact hn hp
```

The expression `¬ P` represents logical negation.

In Lean, negation is defined through implication
to `False`.

$$
\neg P \equiv P \rightarrow \mathrm{False}
$$

Applying `hn` to `hp` produces a contradiction.

The result establishes that the two hypotheses
cannot hold simultaneously.

## Boolean Values and Propositions

Lean distinguishes computational Boolean values
from logical propositions.

| Expression | Type   | Meaning                        |
| ---------- | ------ | ------------------------------ |
| `true`     | `Bool` | Boolean true                   |
| `false`    | `Bool` | Boolean false                  |
| `True`     | `Prop` | Trivially provable proposition |
| `False`    | `Prop` | Contradiction                  |
| `2 == 2`   | `Bool` | Boolean equality test          |
| `2 = 2`    | `Prop` | Proposition asserting equality |

A Boolean expression computes a value.

A proposition expresses a statement for which
a proof may be required.

### Evaluating Boolean Expressions

```lean
#eval 2 == 2
#eval 2 == 3
```

Expected output:

```text
true
false
```

### Proving Propositions

```lean
example : 2 = 2 := by
  rfl

example : 2 ≠ 3 := by
  decide
```

The tactic `decide` uses a decidability instance
to establish a proposition through computation.

### Decidability

A proposition is decidable when an applicable procedure
can produce either a proof of the proposition
or a proof of its negation.

```lean
#eval decide (2 < 3)
```

Expected output:

```text
true
```

Lean permits propositions for which no computational
decision procedure has been supplied.

The absence of a decision procedure does not establish
the negation of a proposition.

## Functions, Predicates, and Relations

### Functions

A function maps an input to an output.

```lean
def double (n : Nat) : Nat :=
  n + n
```

```lean
#eval double 4
```

Expected output:

```text
8
```

### Predicates

A predicate maps an input to a proposition.

```lean
def IsZero (n : Nat) : Prop :=
  n = 0
```

The expression `IsZero 0` represents the proposition
that zero equals zero.

```lean
example : IsZero 0 := by
  rfl
```

### Binary Relations

A binary relation accepts two arguments
and returns a proposition.

```lean
def SameValue (a b : Nat) : Prop :=
  a = b
```

The type of this relation is:

```lean
#check SameValue
```

```text
SameValue : Nat → Nat → Prop
```

A relation need not be defined using equality.

Relations may represent correspondence, reachability,
compatibility, evidence, or persistence.

## Generalizing Across Types

Lean supports generic definitions that apply
to arbitrary types.

```lean
def Related {α : Type} (R : α → α → Prop)
    (a b : α) : Prop :=
  R a b
```

| Expression         | Meaning                                 |
| ------------------ | --------------------------------------- |
| `α`                | An arbitrary type.                      |
| `{α : Type}`       | An implicit type parameter.             |
| `R : α → α → Prop` | A binary relation over α.               |
| `a b : α`          | Two elements of α.                      |
| `R a b`            | The proposition that a is related to b. |

Generic definitions permit formal investigation
independently of a particular application domain.

A relation may subsequently be instantiated
over components, observations, datasets,
models, mathematical expressions, or other objects.

## Investigating Relational Properties

Relations proposed for identity or correspondence
may satisfy different mathematical properties.

| Property     | Mathematical condition                                   |
| ------------ | -------------------------------------------------------- |
| Reflexivity  | $\forall a,\ R(a,a)$                                     |
| Symmetry     | $\forall a,b,\ R(a,b) \rightarrow R(b,a)$                |
| Transitivity | $\forall a,b,c,\ R(a,b) \land R(b,c) \rightarrow R(a,c)$ |
| Equivalence  | Reflexivity, symmetry, and transitivity                  |

These properties can be defined independently.

```lean
def IsReflexive {α : Type} (R : α → α → Prop) : Prop :=
  ∀ a, R a a

def IsSymmetric {α : Type} (R : α → α → Prop) : Prop :=
  ∀ a b, R a b → R b a

def IsTransitive {α : Type} (R : α → α → Prop) : Prop :=
  ∀ a b c, R a b → R b c → R a c
```

The declarations specify mathematical requirements.

Additional proofs establish whether particular relations
satisfy those requirements.

## Example: Shared Identifiers

Consider a collection of component occurrences,
each associated with zero or more identifiers.

Two components share an identifier when at least one identifier
is associated with both components.

The corresponding relation can be investigated independently
of the number of components or identifiers.

### Declare the participating types

```lean
variable {Component Identifier : Type}
```

The declaration introduces two arbitrary types.

No assumption about their cardinality is required.

### Define identifier sharing

```lean
def SharesIdentifier
    (hasId : Component → Identifier → Prop)
    (a b : Component) : Prop :=
  ∃ i, hasId a i ∧ hasId b i
```

The relation `hasId` records which identifiers
are associated with each component.

The expression `∃ i` requires the existence of a witness.

The complete definition states that an identifier exists
that is associated with both components.

Mathematically:

$$
SharesIdentifier(a,b)
\iff
\exists i,\ HasId(a,i) \land HasId(b,i)
$$

### Prove symmetry

```lean
theorem sharingIsSymmetric
    (hasId : Component → Identifier → Prop)
    (a b : Component)
    (h : SharesIdentifier hasId a b) :
    SharesIdentifier hasId b a := by
  obtain ⟨i, ha, hb⟩ := h
  exact ⟨i, hb, ha⟩
```

The hypothesis provides:

- An identifier `i`.
- A proof that component `a` has identifier `i`.
- A proof that component `b` has identifier `i`.

The same identifier establishes the relationship
in the reverse direction.

No additional assumptions are required.

### Prove conditional reflexivity

```lean
theorem sharingIsReflexive
    (hasId : Component → Identifier → Prop)
    (complete : ∀ a, ∃ i, hasId a i)
    (a : Component) :
    SharesIdentifier hasId a a := by
  obtain ⟨i, ha⟩ := complete a
  exact ⟨i, ha, ha⟩
```

The additional hypothesis `complete` requires every component
to have at least one identifier.

The proof uses that identifier as a witness
for the component's relationship with itself.

Without this hypothesis, a component with no identifiers
would violate reflexivity.

### Investigate transitivity

Consider three components and two identifiers.

| Component | Identifiers |
| --------- | ----------- |
| A         | x           |
| B         | x, y        |
| C         | y           |

The resulting relationships are:

| Claim                          | Result |
| ------------------------------ | ------ |
| A shares an identifier with B. | True   |
| B shares an identifier with C. | True   |
| A shares an identifier with C. | False  |

This structure provides a counterexample to transitivity.

The same structure is investigated computationally
in the [Alloy research guide](../models/alloy.md).

### Define a finite counterexample

```lean
inductive ExampleComponent where
  | a
  | b
  | c

inductive ExampleIdentifier where
  | x
  | y
```

The `inductive` keyword introduces a type
through its constructors.

The first declaration defines exactly three
component values.

The second declaration defines exactly two
identifier values.

Define the association relation.

```lean
def exampleHasId :
    ExampleComponent → ExampleIdentifier → Prop
  | .a, .x => True
  | .b, .x => True
  | .b, .y => True
  | .c, .y => True
  | _, _ => False
```

The final pattern covers all remaining combinations.

### Establish the individual relationships

```lean
theorem aSharesWithB :
    SharesIdentifier exampleHasId .a .b := by
  exact ⟨.x, True.intro, True.intro⟩

theorem bSharesWithC :
    SharesIdentifier exampleHasId .b .c := by
  exact ⟨.y, True.intro, True.intro⟩

theorem aDoesNotShareWithC :
    ¬ SharesIdentifier exampleHasId .a .c := by
  intro h
  obtain ⟨i, ha, hc⟩ := h
  cases i with
  | x => exact hc
  | y => exact ha
```

The final proof considers every possible identifier.

- Identifier x is unavailable to component C.
- Identifier y is unavailable to component A.

Neither identifier can establish the proposed relationship.

### Prove failure of transitivity

```lean
theorem exampleSharingIsNotTransitive :
    ¬ IsTransitive (SharesIdentifier exampleHasId) := by
  intro h
  have hac := h .a .b .c aSharesWithB bSharesWithC
  exact aDoesNotShareWithC hac
```

Assuming transitivity produces a relationship
between components A and C.

The previously established theorem excludes that relationship.

The contradiction establishes that the example relation
is not transitive.

The finite counterexample also refutes any unrestricted claim
that every shared-identifier relation is transitive.

### Establish a sufficient condition for transitivity

Consider the additional requirement that each component
has at most one identifier.

```lean
def AtMostOneIdentifier
    (hasId : Component → Identifier → Prop) : Prop :=
  ∀ a i j, hasId a i → hasId a j → i = j
```

This condition permits components without identifiers.

It excludes components associated with multiple
distinct identifiers.

The following theorem establishes transitivity
under this condition.

```lean
theorem sharingIsTransitive
    (hasId : Component → Identifier → Prop)
    (uniqueId : AtMostOneIdentifier hasId)
    (a b c : Component)
    (hab : SharesIdentifier hasId a b)
    (hbc : SharesIdentifier hasId b c) :
    SharesIdentifier hasId a c := by
  obtain ⟨i, ha, hbi⟩ := hab
  obtain ⟨j, hbj, hc⟩ := hbc
  have hij : i = j := uniqueId b i j hbi hbj
  subst j
  exact ⟨i, ha, hc⟩
```

The first relationship supplies an identifier `i`
shared by components A and B.

The second relationship supplies an identifier `j`
shared by components B and C.

The uniqueness condition requires B's two identifiers
to be equal.

Substitution establishes a common identifier
for components A and C.

The proof applies to arbitrary component and identifier types.

No finite cardinality bound is required.

### Interpret the assumptions

| Property     | Sufficient assumption                        |
| ------------ | -------------------------------------------- |
| Symmetry     | No additional assumption                     |
| Reflexivity  | Every component has at least one identifier. |
| Transitivity | Every component has at most one identifier.  |
| Equivalence  | Every component has exactly one identifier.  |

The assumptions establish mathematical properties
of the shared-identifier relation.

They do not establish that a particular identifier scheme
provides scientifically adequate evidence of identity.

The distinction between mathematical sufficiency
and domain-specific adequacy remains explicit.

## Definitional and Propositional Equality

Lean distinguishes definitional equality
from propositional equality.

### Definitional Equality

Two expressions are definitionally equal when Lean's
computation and reduction rules establish their equivalence.

```lean
example : 2 + 3 = 5 := by
  rfl
```

### Propositional Equality

Propositional equality is expressed using `=`.

Proving equality may require an established theorem.

```lean
example (a b : Nat) : a + b = b + a := by
  exact Nat.add_comm a b
```

The theorem `Nat.add_comm` establishes the commutativity
of natural-number addition.

### Equality and Domain-Specific Identity

Lean's built-in equality expresses equality
of terms of the same type.

An SE identity criterion may instead define a relation
between distinct occurrences or representations.

```lean
variable {Occurrence : Type}

variable (SameIdentity : Occurrence → Occurrence → Prop)
```

The proposition `SameIdentity a b` may hold
even when the occurrences `a` and `b` are distinct.

The relationship between formal equality,
equivalence, correspondence, and identity
must be declared explicitly.

## Structures and Invariants

Lean structures group related data and properties
into a single type.

```lean
structure IdentityCriterion (α : Type) where
  relates : α → α → Prop
  reflexivity : ∀ a, relates a a
  symmetry : ∀ a b, relates a b → relates b a
  transitivity :
    ∀ a b c, relates a b → relates b c → relates a c
```

The structure contains:

- A binary relation.
- A proof of reflexivity.
- A proof of symmetry.
- A proof of transitivity.

Any constructed instance of `IdentityCriterion`
must supply all four fields.

The structure therefore makes its mathematical requirements
explicit and available to downstream proofs.

This example illustrates a criterion requiring equivalence.
Other identity frameworks may impose different requirements.

## Proof Styles

Lean supports multiple ways to express proofs.

### Term-Style Proof

```lean
theorem swapAndTerm (P Q : Prop) :
    P ∧ Q → Q ∧ P :=
  fun h => ⟨h.right, h.left⟩
```

The expression directly constructs the required proof term.

### Tactic-Style Proof

```lean
theorem swapAndTactic (P Q : Prop) :
    P ∧ Q → Q ∧ P := by
  intro h
  constructor
  · exact h.right
  · exact h.left
```

The tactic sequence constructs a proof term
through a series of intermediate proof states.

### Automated Proof

```lean
theorem swapAndAuto (P Q : Prop) :
    P ∧ Q → Q ∧ P := by
  intro h
  exact And.symm h
```

Established library results can discharge proof obligations
without reconstructing their underlying arguments.

Additional automation is available through tactics
such as `simp`, `grind`, and `omega`.

The Lean kernel checks the resulting proof terms.

## Lean Quick Reference

### Declarations

| Expression  | Meaning                                                 |
| ----------- | ------------------------------------------------------- |
| `def`       | Introduce a named definition.                           |
| `abbrev`    | Introduce a reducible abbreviation.                     |
| `theorem`   | Declare a named theorem with a proof.                   |
| `example`   | Verify an anonymous declaration.                        |
| `lemma`     | Introduce a supporting theorem where available.         |
| `axiom`     | Introduce an assumption without a proof.                |
| `variable`  | Declare variables available to subsequent declarations. |
| `inductive` | Define a type through constructors.                     |
| `structure` | Define a type through named fields.                     |
| `class`     | Define a structure supporting typeclass inference.      |
| `instance`  | Supply a typeclass instance.                            |
| `namespace` | Group declarations under a common name.                 |
| `section`   | Establish a local declaration context.                  |
| `import`    | Import declarations from another module.                |

### Logical Operations

| Lean       | Meaning                    | LaTeX-style keyboard input |
| ---------- | -------------------------- | -------------------------- |
| `¬ P`      | Negation                   | `\not`                     |
| `P ∧ Q`    | Conjunction                | `\and`                     |
| `P ∨ Q`    | Disjunction                | `\or`                      |
| `P → Q`    | Implication                | `\to`                      |
| `P ↔ Q`    | Logical equivalence        | `\iff`                     |
| `∀ x, P x` | Universal quantification   | `\forall`                  |
| `∃ x, P x` | Existential quantification | `\exists`                  |
| `a ≠ b`    | Inequality                 | `\ne`                      |
| `α`        | Greek letter alpha         | `\alpha`                   |
| `⟨a, b⟩`   | Constructor notation       | `\langle`, `\rangle`       |
| `⊢`        | Proof goal                 | `\vdash`                   |

### Common Tactics

| Tactic          | Purpose                                                                       |
| --------------- | ----------------------------------------------------------------------------- |
| `intro`         | Introduce a hypothesis or variable.                                           |
| `intros`        | Introduce multiple hypotheses or variables.                                   |
| `exact`         | Supply a term matching the current goal.                                      |
| `apply`         | Reduce a goal to the premises of an applicable result.                        |
| `constructor`   | Apply an appropriate constructor.                                             |
| `obtain`        | Extract witnesses or components from a hypothesis.                            |
| `cases`         | Perform case analysis.                                                        |
| `induction`     | Establish a result by induction.                                              |
| `have`          | Establish an intermediate result.                                             |
| `show`          | Specify the current goal explicitly.                                          |
| `rfl`           | Establish reflexive equality through definitional reduction.                  |
| `rw`            | Rewrite using an equality or equivalence.                                     |
| `simp`          | Simplify using applicable simplification rules.                               |
| `subst`         | Substitute using an equality.                                                 |
| `contradiction` | Resolve a contradictory context.                                              |
| `decide`        | Establish a decidable proposition through computation.                        |
| `grind`         | Apply automated reasoning using multiple proof procedures.                    |
| `omega`         | Solve supported linear arithmetic problems over natural numbers and integers. |
| `done`          | Verify that no goals remain.                                                  |

### Inspection Commands

| Command              | Purpose                                                 |
| -------------------- | ------------------------------------------------------- |
| `#check expression`  | Display the type of an expression.                      |
| `#eval expression`   | Evaluate a computational expression.                    |
| `#reduce expression` | Reduce an expression using kernel reduction.            |
| `#print name`        | Display a declaration.                                  |
| `#print axioms name` | Report axioms on which a declaration depends.           |
| `#check @name`       | Display a declaration with implicit parameters exposed. |

## Axioms and Proof Trust

A theorem depends on its definitions,
hypotheses, imported results, and underlying axioms.

Lean provides facilities for inspecting these dependencies.

```lean
#print axioms sharingIsTransitive
```

The command reports the axioms used directly
or transitively by the declaration.

### Common Foundational Axioms

| Axiom              | Purpose                                                                          |
| ------------------ | -------------------------------------------------------------------------------- |
| `propext`          | Establish equality of logically equivalent propositions.                         |
| `Classical.choice` | Select an element from an inhabited type expressed through `Nonempty`.           |
| `Quot.sound`       | Establish equality of quotient representatives related by the quotient relation. |

These axioms form the standard permitted axiom set
for SE theory repositories.

Individual projects may explicitly document additional
foundational assumptions when required.

### Incomplete Proofs

Lean permits temporary proof placeholders through `sorry`.

```lean
example (P : Prop) : P := by
  sorry
```

This declaration illustrates an unresolved proof obligation.

The placeholder introduces dependence on `sorryAx`.

A declaration containing an unresolved placeholder
does not establish the proposed result from the intended foundations.

Release validation should detect unresolved proof placeholders
and unexpected axiom dependencies.

### Kernel Verification

Lean's elaborator translates declarations and tactic proofs
into formal expressions.

The kernel checks the resulting expressions
against the declared types and logical environment.

This architecture permits sophisticated proof-search procedures
while retaining a comparatively small trusted checking component.

The trust assessment of a formal result also depends on:

- The axioms admitted by the development.
- The correctness of the definitions.
- The correspondence between formal statements
  and their intended interpretations.
- The verification environment.
- Any additional trusted computation mechanisms.

## Lean Ecosystem

| Tool                                                                                           | Purpose                                                               |
| ---------------------------------------------------------------------------------------------- | --------------------------------------------------------------------- |
| [Lean](https://lean-lang.org/)                                                                 | Language, elaborator, compiler, and proof checker                     |
| [Elan](https://github.com/leanprover/elan)                                                     | Lean toolchain management                                             |
| [Lake](https://lean-lang.org/doc/reference/latest/Build-Tools-and-Distribution/Lake/)          | Project builds and dependency management                              |
| [Mathlib](https://github.com/leanprover-community/mathlib4)                                    | Community-maintained formal mathematics library                       |
| [Lean VS Code Extension](https://marketplace.visualstudio.com/items?itemName=leanprover.lean4) | Interactive proof development                                         |
| [Axiom Audit](https://github.com/leanprover-community/axiom-audit)                             | Inspection of compiled declarations for unexpected axiom dependencies |

## Project Organization

A typical Lean theory repository contains the following artifacts.

| Location             | Purpose                                    |
| -------------------- | ------------------------------------------ |
| `lean-toolchain`     | Declared Lean toolchain version            |
| `lakefile.toml`      | Project configuration and dependencies     |
| `lake-manifest.json` | Resolved Lake dependency information       |
| `SE/`                | SE formal theory source files              |
| `SETest/`            | Theory-specific test declarations          |
| `.lake/`             | Generated build artifacts and dependencies |

### Common Commands

Run the following commands from the repository root.

```shell
lean --version
lake --version
```

Build the declared project targets.

```shell
lake build
```

Build the project and treat reported warnings as failures.

```shell
lake build --wfail
```

Run the configured test driver.

```shell
lake test
```

Check an individual Lean source file
within the project environment.

```shell
lake env lean Example.lean
```

Inspect the kernel-checking environment
for a compatible SE project.

```shell
lake env leanchecker SE SETest
```

Additional validation procedures depend on
the repository configuration and its upstream dependencies.

## Relationship to Other Research Tools

| Tool                              | Representative question                                | Evidence produced                             |
| --------------------------------- | ------------------------------------------------------ | --------------------------------------------- |
| [Z3](../models/z3.md)             | Can the constraints be satisfied simultaneously?       | Satisfying models or unsatisfiability results |
| [Alloy](../models/alloy.md)       | Does an admissible structure violate the assertion?    | Instances and counterexamples                 |
| [Refinery](../models/refinery.md) | Which completions of a partial structure are possible? | Consistent completions                        |
| [Datalog](../logic/datalog.md)    | What consequences follow from these facts and rules?   | Derived facts and explanations                |
| Lean                              | Does the claim follow from the declared assumptions?   | Machine-checked proof                         |

Exploratory models can identify candidate distinctions,
missing assumptions, and counterexamples.

Lean can formalize the resulting definitions
and establish general consequences.

Conclusions transferred between reasoning systems
require explicit justification of the correspondence
between their representations and semantics.

## Scope and Limitations

A verified Lean theorem establishes a formal proposition
relative to its declared assumptions and foundations.

Successful verification does not independently establish:

- Scientific adequacy of the selected definitions.
- Correctness of the interpretation assigned to a formal object.
- Completeness of the modeled evidence.
- Applicability to a particular empirical system.
- Consistency of arbitrary additional axioms.
- Correspondence with an independently implemented algorithm.

A formally verified implication may hold vacuously
when its assumptions are inconsistent or impossible to satisfy.

A definition may be mathematically coherent
while remaining inadequate for its intended scientific application.

The distinction between formal correctness,
interpretive adequacy, and empirical support
is fundamental to Structural Explainability.

## Reproducibility

Formal investigations document the following information
where applicable.

- Research question.
- Formal definitions.
- Theorem statements.
- Explicit hypotheses.
- Foundational assumptions.
- Imported modules.
- Lean toolchain version.
- Resolved dependencies.
- Repository revision.
- Build and verification commands.
- Axiom audit results.
- Outstanding proof obligations.
- Interpretation and limitations.

## References

- [Lean](https://lean-lang.org/)
- [Lean Language Reference](https://lean-lang.org/doc/reference/latest/)
- [Theorem Proving in Lean 4](https://lean-lang.org/theorem_proving_in_lean4/)
- [Functional Programming in Lean](https://lean-lang.org/functional_programming_in_lean/)
- [Mathematics in Lean](https://leanprover-community.github.io/mathematics_in_lean/)
- [Lean Community](https://leanprover-community.github.io/)
- [Mathlib Documentation](https://leanprover-community.github.io/mathlib4_docs/)
- [Lean Source Repository](https://github.com/leanprover/lean4)
- [The Lean Theorem Prover (System Description)](https://doi.org/10.1007/978-3-319-21401-6_26)
