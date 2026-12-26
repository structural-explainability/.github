# Research Tools

Tools for formalizing, exploring, testing, and evaluating
Structural Explainability (SE) theories and their applications.

This page describes existing and prospective research tools,
their intended roles, and the kinds of evidence they produce.

Tool names link to SE research guides.
Official links provide access to external documentation.

## Formal Modeling Tools

| Tool                                            | Official                                                   | Produces                                        | Role                      |
| ----------------------------------------------- | ---------------------------------------------------------- | ----------------------------------------------- | ------------------------- |
| [Z3](../docs/en/tools/models/z3.md)             | [Guide](https://microsoft.github.io/z3guide/)              | Satisfying assignments, conflicting constraints | Constraint analysis       |
| [Alloy](../docs/en/tools/models/alloy.md)       | [Documentation](https://alloytools.org/documentation.html) | Instances, counterexamples                      | Structural exploration    |
| [Refinery](../docs/en/tools/models/refinery.md) | [Guide](https://refinery.tools/learn/)                     | Possible completions of partial models          | Partial model exploration |

## Formal Proof Tools

| Tool                                    | Official                                                 | Produces                               | Role             |
| --------------------------------------- | -------------------------------------------------------- | -------------------------------------- | ---------------- |
| [Lean](../docs/en/tools/proofs/lean.md) | [Reference](https://lean-lang.org/doc/reference/latest/) | Definitions, theorems, verified proofs | Formal authority |

## Formal Reading Tools

| Tool                                                                       | Documentation                                                                  | Produces                                            | Role                 |
| -------------------------------------------------------------------------- | ------------------------------------------------------------------------------ | --------------------------------------------------- | -------------------- |
| [Leanguish](https://github.com/structural-explainability/se-leanguish-kit) | [Documentation](https://structural-explainability.github.io/se-leanguish-kit/) | Source-linked English readings of Lean declarations | Mathematical reading |

## Logic Programming Tools

| Tool                                                   | Official                                            | Produces                                   | Role                |
| ------------------------------------------------------ | --------------------------------------------------- | ------------------------------------------ | ------------------- |
| [Datalog (Soufflé)](../docs/en/tools/logic/datalog.md) | [Tutorial](https://souffle-lang.github.io/tutorial) | Derived relations, derivation explanations | Derivation analysis |

## Research Questions

| Tool      | Representative question                                      |
| --------- | ------------------------------------------------------------ |
| Z3        | Can these commitments be satisfied simultaneously?           |
| Alloy     | Does a structure exist that violates this assertion?         |
| Refinery  | Which completions of this partial structure remain possible? |
| Lean      | What follows necessarily from the stated assumptions?        |
| Leanguish | What does this formal mathematical statement mean?           |
| Datalog   | What follows from these facts and derivation rules?          |

## Scope and Purpose

### Z3

Z3 represents commitments, constraints, and candidate claims
as logical formulas.

It supports investigation of consistency, necessity, possibility,
ambiguity, uniqueness, and conflicting assumptions.

Potential applications include identity commitments,
component correspondence, and evidentiary sufficiency.

### Alloy

Alloy describes structures and relationships using relational logic.

It supports generation of admissible instances,
investigation of structural constraints,
and discovery of counterexamples to candidate assertions.

Potential applications include identity regimes,
structural transformations, and composition properties.

### Refinery

Refinery represents partial structures and investigates
their possible completions under declared constraints.

Potential applications include incomplete observations,
missing relationships, and unresolved correspondence.

### Lean

Lean supports formal definitions, predicates, assumptions,
theorems, and machine-checked proofs.

Lean source files remain authoritative for SE formal theory semantics.

### Leanguish

**Leanguish** generates structured English readings from
supported Lean expressions and declarations.

Readings preserve correspondence with the formal source.
Readers may inspect referenced definitions and types to
develop their understanding of a mathematical statement.

A reading communicates meaning.
It does not establish truth, prove a theorem,
or independently validate scientific assumptions.

Human-maintained descriptions, generated readings,
and interpretive explanations remain distinguishable.

### Datalog

Datalog represents facts and rules and derives
their logical consequences.

Potential applications include dependency analysis,
evidence derivation, reachability, provenance,
and change-impact analysis.

## Repository Organization

Shared research guides reside in the organization repository.
Theory-specific models and experiments may reside alongside
the Lean theories they investigate.

### Organization Repository

| Location                    | Purpose                  |
| --------------------------- | ------------------------ |
| `profile/RESEARCH_TOOLS.md` | Research tool directory  |
| `docs/en/tools/models/`     | Formal modeling guides   |
| `docs/en/tools/proofs/`     | Formal proof guides      |
| `docs/en/tools/logic/`      | Logic programming guides |

### Theory Repositories

| Location                         | Purpose                                  |
| -------------------------------- | ---------------------------------------- |
| `SE/`                            | Authoritative Lean theory sources        |
| `src/<package>/`                 | Python package: reusable implementations |
| `src/<package>/models/z3/`       | Z3Py and SMT-LIB models                  |
| `src/<package>/models/alloy/`    | Alloy models                             |
| `src/<package>/models/refinery/` | Refinery models                          |
| `src/<package>/models/datalog/`  | Datalog programs                         |
| `tests/`                         | Automated tests                          |
| `reference/`                     | Theory reference specifications          |
| `refs/`                          | Research literature                      |
| `refs/models/`                   | Model-associated research literature     |

Code lives under `src/`.
`<package>` is the repository's Python package name,
for example `se_theory_persistence`.
Keeping models inside the package lets them be imported,
run with `uv run python -m <package>.models.<tool>.<module>`,
and checked by the test suite.

Directories are created as needed.

Reusable infrastructure shared across research repositories
may be maintained separately.

### Model Documentation

| File             | Purpose                                                     |
| ---------------- | ----------------------------------------------------------- |
| `README.md`      | Environment preparation and execution instructions          |
| `EXPERIMENTS.md` | Research questions, experimental design, and interpretation |

Shared tool documentation remains in the organization repository
to reduce duplication across theory repositories.

## Exploratory Formal Models

Exploratory formal models support structural investigation,
counterexample discovery, and evaluation of candidate
definitions and properties.

Each model documents the following information where applicable.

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

## Interpretation and Limitations

Computational results are interpreted within their declared scope,
assumptions, and representation.

A satisfying assignment establishes existence within the encoding.
Additional analysis may establish necessity or uniqueness.

A counterexample warrants investigation.
It may expose a limitation in a proposed theory,
an encoding error, or an unstated assumption.

The absence of a counterexample within a bounded search
does not establish a general theorem.

Failure to establish a claim does not establish its negation.

## Reproducibility

Computational investigations record the following information
where applicable.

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
