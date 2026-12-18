# Research Tools

Tools for formalizing, exploring, testing, and evaluating
Structural Explainability (SE) theories and their applications.

This page describes existing and prospective research tools,
their intended roles, and the kinds of evidence they produce.

## Formal Methods and Experimental Tools

| Tool                                                 | Role                       | Produces                                        |
| ---------------------------------------------------- | -------------------------- | ----------------------------------------------- |
| [Lean](https://lean-lang.org/)                       | Formal authority           | Definitions, theorems, proofs                   |
| [Z3](https://github.com/Z3Prover/z3)                 | Constraint analysis        | Satisfying assignments, conflicting constraints |
| [Alloy](https://alloytools.org/)                     | Structural exploration     | Instances, counterexamples                      |
| [Refinery](https://refinery.tools/)                  | Partial model exploration  | Possible completions of incomplete models       |
| [Datalog (Soufflé)](https://souffle-lang.github.io/) | Derivation analysis        | Derived relations, explanations                 |
| [Python](https://www.python.org/)                    | Experimental investigation | Observations, measurements, comparisons         |

## Research Questions

| Tool     | Representative question                                      |
| -------- | ------------------------------------------------------------ |
| Lean     | What follows necessarily from the stated assumptions?        |
| Z3       | Can these commitments be satisfied simultaneously?           |
| Alloy    | Does a structure exist that violates this assertion?         |
| Refinery | Which completions of this partial structure remain possible? |
| Datalog  | What follows from these facts and derivation rules?          |
| Python   | What happens when we apply this method to actual artifacts?  |

## Scope and Purpose

### Lean

Formalize definitions, predicates, assumptions, and theorems.
Verify proofs against explicitly declared assumptions.

Lean source files remain authoritative for formal theory semantics.

### Z3

Express commitments, constraints, and candidate claims
as logical formulas.

Investigate consistency, necessity, possibility, ambiguity,
uniqueness, and conflicting assumptions.

Potential applications include identity commitments,
component correspondence, and evidentiary sufficiency.

### Alloy

Describe structures and relationships using relational logic.

Generate admissible instances, investigate structural constraints,
and search for counterexamples to candidate assertions.

Potential applications include identity regimes,
structural transformations, and composition properties.

### Refinery

Represent partial structures and investigate their possible
completions under declared constraints.

Potential applications include incomplete observations,
missing relationships, and unresolved correspondence.

### Datalog

Express facts and rules and derive their logical consequences.

Potential applications include dependency analysis,
evidence derivation, reachability, provenance,
and change-impact analysis.

### Python

Implement experimental procedures, process research artifacts,
execute computational models, and collect reproducible results.

Python also provides interfaces to external reasoning tools,
including Z3.

## Repository Organization

Theory-specific models and experiments may live alongside
the Lean theory they investigate.

| Location           | Purpose                                |
| ------------------ | -------------------------------------- |
| `SE/`              | Authoritative Lean theory sources      |
| `models/alloy/`    | Alloy models                           |
| `models/refinery/` | Refinery models                        |
| `models/datalog/`  | Standalone Datalog programs            |
| `models/z3/`       | Standalone SMT-LIB models              |
| `src/`             | Python implementations and experiments |
| `tests/`           | Automated tests                        |
| `reference/`       | Theory reference specifications        |
| `refs/`            | Research literature                    |
| `refs/models/`     | Model-associated research literature   |

Directories are created as needed.

Reusable infrastructure shared across research repositories
may be maintained separately.

## Exploratory Formal Models

Exploratory formal models support structural investigation,
counterexample discovery, and evaluation of candidate
definitions and properties.

Each model documents, where applicable:

- Research question.
- Corresponding Lean declarations.
- Representation and encoding.
- Additional assumptions and constraints.
- Analysis scope and bounds.
- Expected properties.
- Tool version and execution instructions.

Models may have independent execution semantics.
Their correspondence with the Lean theory must be established
explicitly.

A counterexample warrants investigation.
It may expose a limitation in a proposed theory,
an encoding error, or an unstated assumption.

The absence of a counterexample within a bounded search
does not establish a general theorem.

## Interpreting Results

### Z3 Outcomes

Z3 reports one of three outcomes.

| Outcome   | Interpretation                               |
| --------- | -------------------------------------------- |
| `sat`     | A satisfying assignment exists.              |
| `unsat`   | No satisfying assignment exists.             |
| `unknown` | The solver did not determine satisfiability. |

These outcomes can be combined to investigate the SE
commitment calculus.

Let $C$ encode the commitments and admissibility conditions.
Let $P$ represent the claim under investigation.

First check $C$ for consistency.

| Z3 check $C$ | Interpretation                            |
| ------------ | ----------------------------------------- |
| `sat`        | Proceed with claim evaluation.            |
| `unsat`      | The encoded commitments are inconsistent. |
| `unknown`    | Consistency remains unresolved.           |

For consistent commitments:

| Z3 check $C \land P$ | Z3 check $C \land \neg P$ | SE classification |
| -------------------- | ------------------------- | ----------------- |
| `sat`                | `unsat`                   | Required          |
| `unsat`              | `sat`                     | Forbidden         |
| `sat`                | `sat`                     | Undetermined      |

**Undetermined** means that both the claim and its negation
are compatible with the commitments.

**Unknown** means that the solver did not resolve a query.

The classification depends on the fidelity of the encoding
to the corresponding formal theory.

See the Lean definitions and correspondence theorems in
[Persistence Commitment Status](https://github.com/structural-explainability/se-theory-persistence/blob/main/SE/Persistence/Commitment/Status.lean).

### Conflicting Commitments

Named assertions and assumptions allow Z3 to identify
an unsatisfiable subset of constraints (an unsatisfiable core).

An unsatisfiable core identifies a sufficient source of conflict.
It may contain redundant constraints.

Core minimization and the distinction between subset-minimal
and minimum-cardinality conflicts should be documented
when relevant to the investigation.

## Reproducibility

Computational investigations record, where applicable:

- Tool and dependency versions.
- Input artifacts and identifiers.
- Model and encoding versions.
- Assumptions and constraints.
- Search bounds and resource limits.
- Random seeds.
- Execution commands.
- Solver outcomes and supporting artifacts.
- Interpretation and limitations.

Results are interpreted within their declared scope.
