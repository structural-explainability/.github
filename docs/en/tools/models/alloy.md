# Alloy

[Official Website](https://alloytools.org/) |
[Documentation](https://alloytools.org/documentation.html) |
[Language Specification](https://alloytools.org/spec.html)

Alloy is a **declarative modeling language** based on relational logic.

The Alloy Analyzer supports automated exploration of structures,
relationships, constraints, and properties.

Alloy is particularly useful for investigating whether proposed
definitions admit unintended structures or exclude intended ones.

## Purpose

Alloy describes a collection of possible structures through
declarations and logical constraints.

The Alloy Analyzer searches for structures satisfying those constraints
and for counterexamples to proposed assertions.

Structural Explainability (SE) applications include:

- Investigating structural and referential assumptions.
- Exploring admissible identity relations.
- Identifying ambiguous correspondence.
- Investigating preservation under transformation.
- Evaluating composition properties.
- Discovering unintended consequences of formal definitions.
- Generating small counterexamples to proposed assertions.
- Investigating structural change over time.

## Mathematical Foundations

Alloy is based on relational logic, incorporating concepts from
set theory, first-order logic, and relational algebra.

Alloy 6 also supports temporal logic for reasoning about
structures that change over time.

### Atoms

An atom is an individual, indivisible element of a modeled universe.

For example, three distinct component occurrences might be
represented by atoms labeled `A`, `B`, and `C`.

An atom has no internal structure unless relationships
or properties are explicitly modeled.

### Sets

A set is a collection of atoms.

For example, a set of component occurrences may contain
three distinct elements.

$$
C = \{A, B, C\}
$$

### Relations

A relation is a set of tuples.

A binary relation between component occurrences and identifiers
may contain the following pairs.

$$
R = \{(A,x), (B,x), (B,y), (C,y)\}
$$

| Component | Identifier |
| --------- | ---------- |
| A | x |
| B | x |
| B | y |
| C | y |

The relation associates component A with identifier x,
component B with identifiers x and y,
and component C with identifier y.

Relations provide a common representation for associations,
attributes, mappings, dependencies, and structural connections.

### Relational Logic

Relational logic supports statements about sets,
relationships, and their properties.

Representative questions include:

- Does every component have an identifier?
- Can two components share an identifier?
- Can a component have multiple identifiers?
- Does sharing an identifier establish identity?
- Is a proposed correspondence relation transitive?

Alloy expresses these questions as executable specifications.

## Fundamental Concepts

| Concept | Meaning |
| ------- | ------- |
| Atom | An individual element of the modeled universe. |
| Universe | The collection of atoms available to a model. |
| Signature | A declaration describing a set of atoms. |
| Field | A relation associated with a signature. |
| Multiplicity | A restriction on the number of permitted elements. |
| Fact | A constraint that every admissible instance must satisfy. |
| Predicate | A named logical condition. |
| Function | A named expression that returns a relational value. |
| Assertion | A proposed property submitted for analysis. |
| Instance | A structure satisfying the applicable declarations and constraints. |
| Counterexample | An instance that violates a proposed assertion. |
| Scope | A bound on the structures considered during analysis. |
| Trace | A sequence of states representing behavior over time. |

## Working with Alloy

Alloy models are stored in plain-text files
with the `.als` extension.

The Alloy Analyzer provides an environment for editing models,
executing commands, and visualizing resulting instances.

The following examples introduce signatures, relations,
constraints, predicates, assertions, and counterexamples.

The examples are cumulative unless otherwise indicated.

### 1. Declare a signature

```alloy
sig Component {}
```

The `sig` keyword declares a signature named `Component`.

An instance may contain zero or more component atoms,
subject to the specified scope and additional constraints.

The empty braces indicate that no fields have been declared.

### 2. Generate an instance

```alloy
run {} for exactly 3 Component
```

The `run` command requests an instance satisfying
the applicable declarations and constraints.

The empty command body introduces no additional constraints.

The scope requires exactly three component atoms.

An example instance contains:

- `Component$0`
- `Component$1`
- `Component$2`

The Alloy Analyzer assigns atom labels automatically.

These labels distinguish atoms within an instance.
They do not establish persistent identity across instances.

### 3. Declare a second signature

```alloy
sig Identifier {}
```

The model now contains two distinct kinds of atoms.

- Components.
- Identifiers.

Declaring both signatures establishes no relationship
between their elements.

### 4. Declare a relationship

Replace the original `Component` declaration
with the following declaration.

```alloy
sig Component {
    identifiers: set Identifier
}
```

The field `identifiers` defines a relation
from components to identifiers.

The multiplicity `set` permits each component
to have zero, one, or multiple identifiers.

The corresponding mathematical relation has the form

$$
identifiers \subseteq Component \times Identifier
$$

Generate an instance containing exactly three components
and two identifiers.

```alloy
run {} for exactly 3 Component, exactly 2 Identifier
```

An admissible instance may contain components
without identifiers.

The declaration also permits multiple components
to share the same identifier.

Neither completeness nor uniqueness has been required.

### 5. Add a constraint

```alloy
fact EveryComponentHasAnIdentifier {
    all c: Component | some c.identifiers
}
```

The `fact` keyword introduces a constraint
that applies to every admissible instance.

The expression can be interpreted as follows.

| Expression | Meaning |
| ---------- | ------- |
| `all` | For every element under consideration |
| `c: Component` | Let `c` range over component atoms |
| `c.identifiers` | The identifiers associated with `c` |
| `some c.identifiers` | At least one associated identifier exists |

The complete statement requires every component
to have at least one identifier.

Multiple identifiers remain permitted.

### 6. Define a predicate

```alloy
pred SharesIdentifier[a, b: Component] {
    some (a.identifiers & b.identifiers)
}
```

The `pred` keyword introduces a named logical condition.

The predicate accepts two component atoms.

The `&` operator computes set intersection.

The predicate holds when the two components
have at least one identifier in common.

Mathematically, the condition is

$$
identifiers(a) \cap identifiers(b) \neq \varnothing
$$

Declaring a predicate does not require it to hold.
A predicate contributes a constraint when it is invoked.

### 7. Search for a particular structure

```alloy
run {
    some disj a, b: Component |
        SharesIdentifier[a, b]
} for exactly 3 Component, exactly 2 Identifier
```

The expression `some disj a, b` requires the existence
of two distinct component atoms.

The command requests an instance in which
two distinct components share at least one identifier.

Expected result:

```text
Instance found.
```

The model permits distinct components
to share an identifier.

This result establishes that shared identifiers
and distinct component atoms are compatible
under the declared constraints.

### 8. Propose an assertion

Consider the claim that an identifier
can belong to at most one component.

```alloy
assert UniqueIdentifierOwnership {
    all disj a, b: Component |
        no (a.identifiers & b.identifiers)
}
```

The `assert` keyword introduces a proposed property.

The expression `no` requires an empty set.

The assertion states that distinct components
cannot share identifiers.

An assertion introduces a property for investigation.
It does not constrain the structures admitted by the model.

### 9. Check the assertion

```alloy
check UniqueIdentifierOwnership
    for exactly 3 Component, exactly 2 Identifier
```

The `check` command searches for a counterexample
to the assertion.

Expected result:

```text
Counterexample found.
```

A possible counterexample is:

| Component | Identifiers |
| --------- | ----------- |
| A | x |
| B | x |
| C | y |

All three components have at least one identifier.

Components A and B share identifier x.

The instance satisfies the declared facts
and violates the proposed uniqueness property.

The existing constraints are insufficient
to establish unique identifier ownership.

## Facts, Predicates, and Assertions

The distinction between facts, predicates, and assertions
is fundamental to formal model exploration.

| Construct | Purpose | Effect on admissible instances |
| --------- | ------- | ------------------------------ |
| `fact` | Declare a requirement. | Restricts all instances. |
| `pred` | Define a reusable condition. | Restricts instances when invoked as a constraint. |
| `assert` | Propose a property for investigation. | Introduces no additional restriction. |
| `run` | Search for a satisfying instance. | Applies the specified query and scope. |
| `check` | Search for a counterexample. | Searches for an instance violating the assertion. |

A property under investigation should remain distinguishable
from the assumptions used to investigate it.

Declaring the proposed property as a fact
prevents the Analyzer from generating instances
that violate that property.

## Investigating Relational Properties

Relations used to express identity, correspondence,
and structural similarity may have different mathematical
properties.

| Property | Meaning |
| -------- | ------- |
| Reflexivity | Every element is related to itself. |
| Symmetry | If A is related to B, then B is related to A. |
| Transitivity | If A is related to B and B is related to C, then A is related to C. |
| Antisymmetry | If A is related to B and B is related to A, then A equals B. |
| Equivalence | The relation is reflexive, symmetric, and transitive. |

Alloy supports independent investigation
of each proposed property.

### Reflexivity

```alloy
assert SharingIsReflexive {
    all a: Component |
        SharesIdentifier[a, a]
}
```

```alloy
check SharingIsReflexive for 5
```

Expected result:

```text
No counterexample found.
```

The fact `EveryComponentHasAnIdentifier` requires
every component to have at least one identifier.

Each component therefore shares at least one identifier
with itself.

The result depends on the completeness constraint.

Removing that constraint permits components
without identifiers and introduces possible counterexamples.

### Symmetry

```alloy
assert SharingIsSymmetric {
    all a, b: Component |
        SharesIdentifier[a, b] implies
        SharesIdentifier[b, a]
}
```

```alloy
check SharingIsSymmetric for 5
```

Expected result:

```text
No counterexample found.
```

Set intersection is commutative.

If two components share an identifier,
reversing their order preserves that relationship.

### Transitivity

```alloy
assert SharingIsTransitive {
    all a, b, c: Component |
        (SharesIdentifier[a, b] and
         SharesIdentifier[b, c]) implies
        SharesIdentifier[a, c]
}
```

```alloy
check SharingIsTransitive
    for exactly 3 Component, exactly 2 Identifier
```

Expected result:

```text
Counterexample found.
```

A possible counterexample is:

| Component | Identifiers |
| --------- | ----------- |
| A | x |
| B | x, y |
| C | y |

The resulting relationships are:

| Relationship | Result | Shared identifiers |
| ------------ | ------ | ------------------ |
| A and B | True | x |
| B and C | True | y |
| A and C | False | None |

Component B provides a connection between A and C.

However, A and C have no identifier in common.

The shared-identifier relation fails to satisfy transitivity.

### Interpretation

Under the declared constraints,
the shared-identifier relation is reflexive and symmetric
but fails to be transitive.

Consequently, this relation does not establish
an equivalence relation.

For SE investigations, the example illustrates an important
distinction between evidence of correspondence
and an identity relation derived from that evidence.

Pairwise evidence may support individual correspondence judgments
without supporting their unrestricted composition.

## Investigating Additional Assumptions

Alloy supports investigation of conditions
under which a previously violated property may hold.

Consider the additional requirement that every component
has exactly one identifier.

```alloy
pred ExactlyOneIdentifier {
    all c: Component | one c.identifiers
}
```

The expression `one` requires exactly one element.

The additional requirement can be evaluated conditionally
without changing the original facts.

```alloy
assert SingleIdentifierSharingIsTransitive {
    ExactlyOneIdentifier implies
    (
        all a, b, c: Component |
            (SharesIdentifier[a, b] and
             SharesIdentifier[b, c]) implies
            SharesIdentifier[a, c]
    )
}
```

First establish that the additional assumption is satisfiable.

```alloy
run ExactlyOneIdentifier
    for exactly 3 Component, exactly 2 Identifier
```

Then investigate the conditional assertion.

```alloy
check SingleIdentifierSharingIsTransitive for 5
```

Expected result:

```text
No counterexample found.
```

When each component has exactly one identifier,
sharing an identifier corresponds to equality
of the associated identifier values.

Equality is transitive.

The additional assumption removes the structure
responsible for the earlier counterexample.

It does not establish that identifiers are unique
to individual components or that identifier equality
is scientifically sufficient for an identity judgment.

## Complete Example

The following standalone model combines the preceding
declarations and investigations.

Save the model as `identifier_sharing.als`.

```alloy
module identifier_sharing

sig Identifier {}

sig Component {
    identifiers: set Identifier
}

fact EveryComponentHasAnIdentifier {
    all c: Component | some c.identifiers
}

pred SharesIdentifier[a, b: Component] {
    some (a.identifiers & b.identifiers)
}

pred ExactlyOneIdentifier {
    all c: Component | one c.identifiers
}

assert UniqueIdentifierOwnership {
    all disj a, b: Component |
        no (a.identifiers & b.identifiers)
}

assert SharingIsReflexive {
    all a: Component |
        SharesIdentifier[a, a]
}

assert SharingIsSymmetric {
    all a, b: Component |
        SharesIdentifier[a, b] implies
        SharesIdentifier[b, a]
}

assert SharingIsTransitive {
    all a, b, c: Component |
        (SharesIdentifier[a, b] and
         SharesIdentifier[b, c]) implies
        SharesIdentifier[a, c]
}

assert SingleIdentifierSharingIsTransitive {
    ExactlyOneIdentifier implies
    (
        all a, b, c: Component |
            (SharesIdentifier[a, b] and
             SharesIdentifier[b, c]) implies
            SharesIdentifier[a, c]
    )
}

run {} for exactly 3 Component, exactly 2 Identifier

run {
    some disj a, b: Component |
        SharesIdentifier[a, b]
} for exactly 3 Component, exactly 2 Identifier

check UniqueIdentifierOwnership
    for exactly 3 Component, exactly 2 Identifier

check SharingIsReflexive for 5

check SharingIsSymmetric for 5

check SharingIsTransitive
    for exactly 3 Component, exactly 2 Identifier

run ExactlyOneIdentifier
    for exactly 3 Component, exactly 2 Identifier

check SingleIdentifierSharingIsTransitive for 5
```

### Expected Results

| Command | Expected result |
| ------- | --------------- |
| `run {}` | Instance found |
| `run` with shared identifiers | Instance found |
| `check UniqueIdentifierOwnership` | Counterexample found |
| `check SharingIsReflexive` | No counterexample found |
| `check SharingIsSymmetric` | No counterexample found |
| `check SharingIsTransitive` | Counterexample found |
| `run ExactlyOneIdentifier` | Instance found |
| `check SingleIdentifierSharingIsTransitive` | No counterexample found |

The Analyzer may generate different satisfying instances
or counterexamples across executions.

The scientific interpretation depends on the relationships
within an instance and the constraints it satisfies.

## Interpreting Results

Alloy commands answer different logical questions.

| Command | Result | Interpretation |
| ------- | ------ | -------------- |
| `run` | Instance found | At least one structure satisfies the specified constraints. |
| `run` | No instance found | No structure satisfies the specified constraints within the analyzed scope. |
| `check` | Counterexample found | At least one admissible structure violates the assertion. |
| `check` | No counterexample found | No violation was found within the analyzed scope. |

These interpretations assume that the analysis
completed successfully.

An interrupted, failed, or incomplete analysis
does not establish the absence of an instance
or counterexample.

### Consistency Before Property Checking

A model with contradictory facts admits no instances.

Every assertion then holds vacuously
because no admissible structure exists to violate it.

A satisfiability check should precede property evaluation
within the relevant scope.

```alloy
run {} for 5
```

Conditional assertions also require attention
to the satisfiability of their antecedents.

A conditional property may hold vacuously
when its antecedent cannot be satisfied.

### Counterexample Interpretation

A counterexample may reveal:

- An incorrect proposed property.
- A missing assumption.
- An unintended relationship.
- An overly permissive declaration.
- An encoding error.
- A distinction between the formal model and its intended interpretation.

A counterexample should be examined before additional
constraints are introduced to exclude it.

## Scopes and Bounded Analysis

A scope limits the structures considered by the Analyzer.

```alloy
run {} for 5
```

The command permits up to five atoms
for each ordinary top-level signature.

It does not require five atoms to exist.

```alloy
run {} for exactly 5 Component, exactly 3 Identifier
```

The command requires exactly five component atoms
and three identifier atoms.

| Scope | Meaning |
| ----- | ------- |
| `for 3` | Up to three atoms per ordinary top-level signature. |
| `for 5` | Up to five atoms per ordinary top-level signature. |
| `for 5 but exactly 2 Component` | Exactly two components, with the default scope of five for other applicable signatures. |
| `for exactly 3 Component, exactly 2 Identifier` | Exactly three components and two identifiers. |

Increasing the scope permits investigation
of larger structures and additional interactions.

The absence of a counterexample within a finite scope
does not establish a general theorem over arbitrary structures.

### The Small Scope Hypothesis

The small scope hypothesis proposes that many errors
in structural specifications can be demonstrated
using relatively small examples.

Small scopes support rapid exploration
and often produce counterexamples that are easier to interpret.

The hypothesis provides a practical modeling strategy.
It does not guarantee that every error has a small counterexample.

## Visualizing Structures

The Alloy Analyzer provides graphical and textual
representations of satisfying instances and counterexamples.

Graphical representations can support inspection of:

- Individual atoms.
- Relationships between atoms.
- Shared references.
- Missing relationships.
- Cycles.
- Alternative structural arrangements.
- Counterexamples involving multiple interacting constraints.

Visualization settings can be customized
to emphasize relationships relevant to an investigation.

Visual inspection supports interpretation.
The underlying relational instance provides the formal evidence.

## Structural Change and Temporal Logic

Alloy 6 supports mutable signatures, mutable fields,
and temporal operators.

These features enable investigation of structures
whose relationships change over time.

### Mutable relationships

```alloy
sig Component {
    var links: set Component
}
```

The `var` keyword permits the relation `links`
to change between states.

A mutable declaration permits change.
Additional constraints determine which changes are admissible.

### Temporal properties

```alloy
fact NoSelfLinks {
    always (
        all c: Component |
            c not in c.links
    )
}
```

The temporal operator `always` requires the enclosed condition
to hold in every state of a trace.

Without an appropriate temporal operator,
a fact constraining mutable state ordinarily applies
to the initial state.

### Temporal operators

| Expression | Meaning |
| ---------- | ------- |
| `always P` | P holds in the current and every future state. |
| `eventually P` | P holds in the current or some future state. |
| `after P` | P holds in the next state. |
| `P until Q` | P holds until Q occurs, and Q eventually occurs. |
| `historically P` | P holds in the current and every preceding state. |
| `once P` | P holds in the current or some preceding state. |
| `before P` | P holds in the preceding state, if one exists. |
| `r'` | The value of relation r in the next state. |

Potential SE applications include:

- Persistence of structural relationships.
- Identity survival under change.
- Evolution of evidence.
- Preservation of invariants.
- Appearance and disappearance of admissible interpretations.
- Composition of successive transformations.

Alloy 6 supports bounded temporal analysis
and, with compatible model-checking backends,
complete temporal analysis over finite structural scopes.

Unbounded temporal analysis does not remove
the structural bounds on the modeled universe.

## Alloy Quick Reference

### Declarations

| Expression | Meaning |
| ---------- | ------- |
| `sig A {}` | Declare a signature. |
| `abstract sig A {}` | Declare an abstract signature. |
| `sig B extends A {}` | Declare a subtype disjoint from sibling extensions. |
| `sig B in A {}` | Declare a subset signature. |
| `one sig A {}` | Require exactly one instance of A. |
| `sig A { r: set B }` | Declare a relation from A to zero or more elements of B. |
| `var sig A {}` | Declare a mutable signature. |
| `var r: set B` | Declare a mutable field within a signature. |

### Multiplicity

| Expression | Meaning |
| ---------- | ------- |
| `set A` | Zero or more elements of A |
| `some A` | One or more elements of A |
| `lone A` | Zero or one element of A |
| `one A` | Exactly one element of A |
| `no A` | No elements of A |

A field declaration such as `r: B` defaults to exactly
one associated element when B is a unary signature.

### Set and Relational Operations

| Expression | Meaning |
| ---------- | ------- |
| `A + B` | Union |
| `A & B` | Intersection |
| `A - B` | Difference |
| `A in B` | Subset |
| `A = B` | Equality |
| `A -> B` | Cartesian product |
| `a.r` | Relational join |
| `~r` | Transpose |
| `^r` | Transitive closure of a binary relation |
| `*r` | Reflexive transitive closure of a binary relation |
| `#A` | Cardinality |
| `iden` | Identity relation over the universe |
| `univ` | Universal set of atoms |
| `none` | Empty set |

### Logical Operations

| Expression | Meaning |
| ---------- | ------- |
| `not P` | Negation |
| `P and Q` | Conjunction |
| `P or Q` | Inclusive disjunction |
| `P implies Q` | Logical implication |
| `P iff Q` | Logical equivalence |
| `P and Q or R` | Conjunction and disjunction subject to operator precedence |

### Quantification

| Expression | Meaning |
| ---------- | ------- |
| `all a: A \| P` | Every element satisfies P. |
| `some a: A \| P` | At least one element satisfies P. |
| `no a: A \| P` | No element satisfies P. |
| `one a: A \| P` | Exactly one element satisfies P. |
| `lone a: A \| P` | At most one element satisfies P. |
| `all disj a, b: A \| P` | P holds for every pair of distinct elements. |

### Analysis Commands

| Expression | Meaning |
| ---------- | ------- |
| `run {}` | Search for an admissible instance. |
| `run P` | Search for an instance satisfying predicate P. |
| `check A` | Search for a counterexample to assertion A. |
| `run {} for 5` | Search within a scope of five. |
| `check A for 5` | Check an assertion within a scope of five. |

## Scope and Limitations

Alloy results are relative to the declared signatures,
relations, multiplicities, facts, and analysis scopes.

- A satisfying instance establishes existence within the model.
- A counterexample establishes failure of the assertion within the model.
- An assertion may hold vacuously when no admissible instance exists.
- An unsuccessful bounded counterexample search does not establish a general theorem.
- Increasing the scope may reveal previously undiscovered counterexamples.
- Integer bitwidth and arithmetic overflow settings may affect results.
- Undeclared constraints permit additional structures.
- Distinct atoms may represent distinct occurrences of the same underlying entity.

The interpretation assigned to atoms and relationships
must be documented explicitly.

## Relationship to Formal Theory

Lean source files remain authoritative for SE formal theory semantics.

Alloy provides complementary investigation of structural definitions,
candidate properties, admissibility conditions,
and relationships between assumptions.

Correspondence between an Alloy model and its associated
formal theory must be established explicitly.

A counterexample to an Alloy assertion warrants investigation
of both the assertion and its encoding.

Agreement on individual examples does not establish
general semantic equivalence between formalizations.

## Reproducibility

Computational investigations document the following information
where applicable.

- Research question.
- Corresponding formal definitions and theorems.
- Signatures and their intended interpretations.
- Relations and multiplicities.
- Facts and additional assumptions.
- Predicates and assertions.
- Structural scopes.
- Temporal bounds.
- Integer bitwidth and overflow settings.
- Alloy Analyzer version.
- Solver configuration.
- Model source files.
- Execution commands.
- Expected and observed outcomes.
- Generated instances and counterexamples.
- Interpretation and limitations.

Machine-readable instances may be exported
for subsequent analysis and comparison.

## References

- [Alloy](https://alloytools.org/)
- [Alloy Analyzer Repository](https://github.com/AlloyTools/org.alloytools.alloy)
- [Alloy Documentation](https://alloytools.org/documentation.html)
- [Alloy Language Specification](https://alloytools.org/spec.html)
- [Alloy 6 Temporal Modeling](https://alloytools.org/alloy6.html)
- [Alloy Quick Guide](https://alloytools.org/quickguide/)
- [Practical Alloy](https://practicalalloy.github.io/)
- Jackson, Daniel. *Software Abstractions: Logic, Language, and Analysis*. MIT Press.
