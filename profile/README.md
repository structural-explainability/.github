# Structural Explainability

<!-- markdownlint-disable MD024 -->

![Build Status](https://github.com/structural-explainability/.github/actions/workflows/ci-hygiene.yml/badge.svg?branch=main)
[![Check Links](https://github.com/structural-explainability/.github/actions/workflows/links.yml/badge.svg)](https://github.com/structural-explainability/.github/actions/workflows/links.yml)

> A research program investigating identity, correspondence,
> preservation, mathematical mechanisms, and the structures
> and evidence that support defensible judgments.

## Explore the Research

| Document                                                                                                             | Purpose                                                                                                  |
| -------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------- |
| [Research Insights](https://github.com/structural-explainability/.github/blob/main/profile/RESEARCH_INSIGHTS.md)     | Examine emerging observations, structural distinctions, supporting evidence, and verification status.    |
| [Research Index](https://github.com/structural-explainability/.github/blob/main/profile/RESEARCH_INDEX.md)           | Locate existing definitions, decisions, methods, implementations, and scientific records.                |
| [Research Horizons](https://github.com/structural-explainability/.github/blob/main/profile/RESEARCH_HORIZONS.md)     | Explore research questions, emerging connections, and opportunities for investigation.                   |
| [Research Tools](https://github.com/structural-explainability/.github/blob/main/profile/RESEARCH_TOOLS.md)           | Explore tools for formalization, model exploration, automated reasoning, and experimental investigation. |
| [Research Charter](https://github.com/structural-explainability/.github/blob/main/docs/en/research/charter.md)       | Understand research objectives, admission rules, evidence requirements, and scientific standards.        |
| [Shared Foundations](https://github.com/structural-explainability/.github/blob/main/docs/en/research/foundations.md) | Examine shared development principles, interoperability, composition, and evolution.                     |

## Explore and Learn

Investigate structural reasoning, identity, correspondence,
and evidence through interactive explorations and shared references.

| Resource                                                                              | Repository                                                                          | Purpose                                                                                                                                                 |
| ------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------- |
| [SE Explore: Puzzles](https://structural-explainability.github.io/se-explore-jigsaw/) | [se-explore-jigsaw](https://github.com/structural-explainability/se-explore-jigsaw) | Investigate definitions, identity, completeness, and logical reasoning using interactive puzzles.                                                       |
| [SE Explore: SBOM](https://structural-explainability.github.io/se-explore-sbom/)      | [se-explore-sbom](https://github.com/structural-explainability/se-explore-sbom)     | Investigate component correspondence, structural relationships, evidence, and the consequences of assumptions in software bill of materials conversion. |

### Learning Resources

| Resource                                                                                                                         | Purpose                                                                                    |
| -------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------ |
| [Reading Lean](https://github.com/structural-explainability/.github/blob/main/docs/en/reference/reading-lean.md)                 | Learn to read mathematical statements and definitions in Lean, one part at a time.         |
| [Mathematical Symbols](https://github.com/structural-explainability/.github/blob/main/docs/en/reference/mathematical-symbols.md) | Discover what mathematical symbols mean, how to remember them, and how to read them aloud. |

## Overview

Structural Explainability (SE) investigates the structures,
mechanisms, constraints, and evidence that support defensible
judgments about entities, relationships, identity, equivalence,
interpretation, and transformation.

Research questions include:

- What constitutes an entity or distinguishable whole?
- What evidence establishes correspondence between entities?
- What remains equivalent as representations change?
- What mechanisms recur across independently developed constructions?
- What assumptions and constraints authorize particular judgments?
- What can be established, and where must judgment be withheld?
- How can these judgments be made explicit and explainable?

The research combines mathematical formalization,
computational mechanisms, empirical investigation,
and visual exploration.
The objective is to develop useful explanations and methods
whose assumptions, evidence, reasoning, and limitations
can be examined independently.

## Research Directions

Structural Explainability encompasses multiple related
research directions.

| Research direction         | Primary focus                                                                                                                                |
| -------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------- |
| Neutral Substrate          | Common referential records supporting multiple attributed interpretations without adopting one as foundational (interpretive non-commitment) |
| Identity and Individuation | Conditions, criteria, and evidence for distinguishing, identifying, and comparing entities                                                   |
| Identity Preservation      | Evidence, correspondence, independence, and preservation across transformations                                                              |
| Math Ops                   | Discovery and comparison of mathematical mechanisms, constraints, abstractions, structural correspondence, and opportunities for reuse       |
| Structural Assurability    | Evidentiary capabilities, observational limits, and conditions under which structural claims and obligations can be supported and evaluated  |

These research directions may share foundations,
computational mechanisms, and scientific methods.
They retain distinct research questions,
assumptions, semantics, and evidentiary requirements.
No single research direction defines the entirety
of Structural Explainability.

## Core Statement

Structural Explainability seeks to make the basis
of judgments explicit.
Definitions, assumptions, evidence, comparison criteria,
interpretations, and conclusions should remain distinguishable.
Correspondence does not require shared identifiers
or a known transformation history.
Equivalence at one level of abstraction does not establish
identity or equivalence at every other level.
Failure to establish a claim does not establish its negation.
Interpretation is welcome when it is stated,
attributed, and open to dispute.
Disagreement should remain explicit,
attributable, and examinable.

### Neutral Substrate

One foundational research direction investigates how
parties with different interpretations can share
common referential records.
The neutral substrate is designed to be
pre-causal and pre-normative.
It makes no causal or normative claims of its own;
such claims may enter as attributed assertions with a source.
Parties who disagree can share the same records
when the stated assumptions hold.
These foundations are formalized in Lean under
declared assumptions.

See the
[Neutral Substrate Research Charter](../docs/en/research/charter-neutral-substrate.md).

### Identity, Correspondence, and Preservation

Identity research investigates what authorizes judgments
of identity, distinction, correspondence, and preservation.
Evidence may include identifiers, observations,
relationships, structures, mappings, mathematical invariants,
constructive witnesses, and proofs.
The research distinguishes correspondence from preservation
and evaluates dependencies between the evidence used
to establish one judgment and the property evaluated by another.

See
[Identity: Evidence, Correspondence, and Preservation](../docs/en/research/identity.md).

### Research Governance

Research priorities, evidence standards, admission rules,
and scope decisions follow the
[Structural Explainability Research Charter](../docs/en/research/charter.md).

Research limitations and unresolved questions are evaluated
using the shared
[Research Doubts and Open Questions](../docs/en/research/doubts.md)
criteria.

Individual research repositories maintain their own
definitions, assumptions, evidence, results, limitations,
and scientific records.

## Literature and Exploration

Active curation, organization, and structural exploration
of literature across research domains.

[SE Bibliography](https://github.com/structural-explainability/se-bibliography)
provides reusable, domain-independent tools for bibliography analysis,
interactive visualization, relationship networks, and knowledge discovery.
Each collection is independently maintained and curated for a specific scope.
Analysis tooling does not modify source bibliographies.

## Foundational and Related Theory

Lean 4 formalizations of SE concepts, relationships, and mathematical results.
Each repository owns its definitions, scientific claims, evidence,
implementation, documentation, and release information.

- [⭐SE Theory Introduction](https://structural-explainability.github.io/se-leanguish-kit/en/introduction/)

### Mathlib Mini (MM)

[Mathlib Mini](https://github.com/mathlib-mini/mathlib-mini) is a small,
unofficial, Mathlib-inspired foundation for Lean 4.
It provides the limited mathematical primitives needed by Structural
Explainability theory repositories without requiring the full Mathlib library.
Mathlib Mini depends only on Lean core.
Compatibility with corresponding Mathlib definitions and operations is verified separately.

- **Repository:** [mathlib-mini/mathlib-mini](https://github.com/mathlib-mini/mathlib-mini)
- **Documentation:** [Mathlib Mini](https://mathlib-mini.github.io/mathlib-mini/)

Legend: Current research focus:

- ⭐⭐ Primary investigation
- ⭐ Active supporting theory
- Unmarked: maintained and available for ongoing investigation

### Independent Theories

Independent (leaf) theories require no other SE theory repository.
Deps indicates a direct dependency on MM=MathlibMini or "-" for none.

| Deps | Repository                                                                                                              | Read                                                                                                  | Role in Structural Explainability                                                                                                                  |
| ---- | ----------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------- |
| -    | ⭐[se-theory-transformation](https://github.com/structural-explainability/se-theory-transformation)                     | [Leanguish](https://structural-explainability.github.io/se-theory-transformation/leanguish/)          | Structural transformation vocabulary, operators, and intrinsic change semantics.                                                                   |
| MM   | [se-theory-neutral-substrate](https://github.com/structural-explainability/se-theory-neutral-substrate)                 | [Leanguish](https://structural-explainability.github.io/se-theory-neutral-substrate/leanguish/)       | Neutral structural and referential foundations, admissibility, and interpretive boundaries.                                                        |
| MM   | ⭐⭐[se-theory-persistence](https://github.com/structural-explainability/se-theory-persistence)                         | [Leanguish](https://structural-explainability.github.io/se-theory-persistence/leanguish/)             | Identity survival and breakage under change, and the commitment calculus (consistency, required, forbidden, undetermined) other theories build on. |
| MM   | ⭐⭐[se-theory-structural-assurability](https://github.com/structural-explainability/se-theory-structural-assurability) | [Leanguish](https://structural-explainability.github.io/se-theory-structural-assurability/leanguish/) | Claim-relative evidentiary capabilities, observational limits, and conditions for resolving or failing to resolve claims about systems.            |

### Dependent and Integrative Theories

Dependent and integrative theories are built on other theories.
Deps lists direct SE theory dependencies, excluding transitive dependencies.

MM=MathlibMini, NS=neutral substrate, PS=persistence, TR=transformation,
IND=individuation, IR=identity regimes,
sem: identifies additional required semantic dependencies
declared in SE_MANIFEST.toml,
opt: identifies optional semantic dependencies.

| Deps          | Repository                                                                                                                  | Read                                                                                                     | Role in Structural Explainability                                                                                           |
| ------------- | --------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------- |
| MM+NS         | [se-theory-common-ground](https://github.com/structural-explainability/se-theory-common-ground)                             | [Leanguish](https://structural-explainability.github.io/se-theory-common-ground/leanguish/)              | Conditions under which a bounded referential fragment is compatible with a class of interpretive frameworks.                |
| MM+NS+PS      | ⭐⭐[se-theory-individuation](https://github.com/structural-explainability/se-theory-individuation)                         | [Leanguish](https://structural-explainability.github.io/se-theory-individuation/leanguish/)              | Conditions under which a presentation picks out one whole, and same-unit and distinct-unit judgments between presentations. |
| NS+PS sem:IND | ⭐⭐[se-theory-coreference](https://github.com/structural-explainability/se-theory-coreference)                             | [Leanguish](https://structural-explainability.github.io/se-theory-coreference/leanguish/)                | Context-indexed co-reference judgments, the identity they generate, and the distinct-commitments kept separate from them.   |
| PS+TR         | ⭐[se-theory-transformation-persistence](https://github.com/structural-explainability/se-theory-transformation-persistence) | [Leanguish](https://structural-explainability.github.io/se-theory-transformation-persistence/leanguish/) | Connections between transformation classifications and persistence semantics.                                               |
| NS+PS         | [se-theory-identity-regimes](https://github.com/structural-explainability/se-theory-identity-regimes)                       | [Leanguish](https://structural-explainability.github.io/se-theory-identity-regimes/leanguish/)           | Regime-relative identity criteria and their relationships to transformations (ongoing development).                         |
| PS            | ⭐[se-theory-operational-identity](https://github.com/structural-explainability/se-theory-operational-identity)             | [Leanguish](https://structural-explainability.github.io/se-theory-operational-identity/leanguish/)       | Relationships between declared identity semantics and identity behavior induced by implementations.                         |
| opt:NS,TR     | ⭐[se-theory-interpretive-kernel](https://github.com/structural-explainability/se-theory-interpretive-kernel)               | [Leanguish](https://structural-explainability.github.io/se-theory-interpretive-kernel/leanguish/)        | Equivalence relationships and interpretation across distinct carriers.                                                      |
| NS+IR         | [se-theory-structural-explainability](https://github.com/structural-explainability/se-theory-structural-explainability)     | [Leanguish](https://structural-explainability.github.io/se-theory-structural-explainability/leanguish/)  | Integration of foundational SE concepts and their structural relationships.                                                 |

### Theory Infrastructure

| Repository                                                                                      | Role                                                                                                 |
| ----------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------- |
| [se-theory-reference-kit](https://github.com/structural-explainability/se-theory-reference-kit) | Shared validation, documentation, cataloging, and reference-artifact tooling for Lean theories.      |
| [se-protocols-research](https://github.com/structural-explainability/se-protocols-research)     | Scientific source audits, theory construction, independent review, and theory acceptance procedures. |

## Research Papers

Research papers develop and communicate the scientific and mathematical
foundations of Structural Explainability.

| Repository                                                                                                          | Subject                         |
| ------------------------------------------------------------------------------------------------------------------- | ------------------------------- |
| [paper-100-neutral-substrate](https://github.com/structural-explainability/paper-100-neutral-substrate)             | SE-100: Neutral Substrates      |
| [paper-110-common-ground](https://github.com/structural-explainability/paper-110-common-ground)                     | SE-110: Common Ground           |
| [paper-200-identity-regimes](https://github.com/structural-explainability/paper-200-identity-regimes)               | SE-200: Referential Regimes     |
| [paper-210-operational-identity](https://github.com/structural-explainability/paper-210-operational-identity)       | SE-210: Operational Identity    |
| [paper-220-interpretive-kernel](https://github.com/structural-explainability/paper-220-interpretive-kernel)         | SE-220: Interpretive Kernel     |
| [paper-320-structural-assurability](https://github.com/structural-explainability/paper-320-structural-assurability) | SE-320: Structural Assurability |

Formal claims and their verification should be evaluated against the
authoritative sources identified within each research repository.

## Computational and Empirical Research

These investigations develop computational mechanisms,
examine structural correspondence, and evaluate
evidence-based judgments in concrete domains.

### Identity Ops

[se-identity-ops](https://github.com/structural-explainability/se-identity-ops)
investigates executable identity-relevant operations
under explicitly declared criteria.
Its research includes specifying, executing, comparing,
and auditing correspondence and identity judgments.
The project provides a basis for developing reusable
computational mechanisms for evidence representation,
correspondence, independence, and preservation.
Existing capabilities and proposed extensions
are distinguished in the project documentation.

### Math Ops

[se-math-ops](https://github.com/structural-explainability/se-math-ops)
investigates mathematical mechanisms, constraints,
abstractions, and opportunities for cross-domain reuse.
The research examines independently developed
mathematical constructions and investigates whether
they exhibit corresponding structures or mechanisms.
Correspondence may be supported by structural,
functional, semantic, relational, or constructive evidence.
Shared identifiers and transformation histories
are not required.
Math Ops complements Identity Preservation
by investigating correspondence beyond
transformation-based identity judgments.

### Identity Preservation

Identity Preservation investigates the viability,
effectiveness, limitations, and methodological dependencies
of evidence-based correspondence and preservation judgments.
Domain-specific investigations draw upon shared conceptual
foundations and reusable computational mechanisms
while retaining their own evidence semantics,
experimental designs, and scientific records.

| Repository                                                                                                      | Research domain                                              |
| --------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------ |
| [se-identity-preservation-sbom](https://github.com/structural-explainability/se-identity-preservation-sbom)     | Software bills of materials and supply-chain transformations |
| [se-identity-preservation-cbom](https://github.com/structural-explainability/se-identity-preservation-cbom)     | Cryptographic inventories and migration                      |
| [se-identity-preservation-data](https://github.com/structural-explainability/se-identity-preservation-data)     | Data transformations and migrations                          |
| [se-identity-preservation-models](https://github.com/structural-explainability/se-identity-preservation-models) | Scientific and computational model transformations           |
| [se-identity-preservation-proofs](https://github.com/structural-explainability/se-identity-preservation-proofs) | Formal mathematical representations and translations         |

SBOM, CBOM, and Data constitute the initial
Identity Preservation investigation domains.
Math Ops provides an additional opportunity
for early validation of non-identifier-based correspondence.
Models and Proofs are candidate future investigation domains.
Domain generality must be demonstrated rather than inferred
from domain-neutral terminology.
Shared mechanisms are evaluated across materially
different investigation domains.

## Research Pilots

Research pilots explore the applicability, explanatory value,
and limitations of SE concepts against concrete cases
and external evidence.
Pilots may establish feasibility, expose limitations,
inform subsequent investigations, or provide evidence
against proposed assumptions and mechanisms.
Completed pilots retain their scientific records.
Successor investigations may adopt improved methods,
organization, and computational mechanisms
without replacing previously recorded results.

| Repository                                                                                                                                                | Research Role                                                                                                                                                                            |
| --------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| [se-pilot-individuation-comparison](https://github.com/structural-explainability/se-pilot-individuation-comparison)                                       | Source-grounded comparison of independently documented individuation accounts.                                                                                                           |
| [se-pilot-identity-preservation-supply-chain-software](https://github.com/structural-explainability/se-pilot-identity-preservation-supply-chain-software) | Completed exploratory investigation of identity preservation across software supply-chain representations, including SBOM formats. Retained for reference and subsequent investigations. |
| [se-pilot-structural-assurability](https://github.com/structural-explainability/se-pilot-structural-assurability)                                         | Applied investigation of assurance claims, evidence capabilities, and evaluation limitations.                                                                                            |

<!-- markdownlint-disable MD013 line length -->
<!--
| [se-regimes-pilot-education-math-g8](https://github.com/structural-explainability/se-regimes-pilot-education-math-g8) | Educational domain cases examining regime-relative identity and transformation behavior. |
-->

## Verification and Executable Research

These repositories provide executable constructions, independent checks,
or domain-specific verification.

<!-- markdownlint-disable MD013 line length -->

| Repository                                                                                                                    | Role                                                                                 |
| ----------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------ |
| [se-verification-self-similarity](https://github.com/structural-explainability/se-verification-self-similarity)               | Lean 4 mathematical cases testing individuation, co-reference, and persistence.      |
| [se-verification-operational-identity](https://github.com/structural-explainability/se-verification-operational-identity)     | Executable verification of finite Operational Identity constructions and algorithms. |
| [se-verification-vulnerability-matching](https://github.com/structural-explainability/se-verification-vulnerability-matching) | Examination of identity semantics in software vulnerability matching.                |
| [se-verification-judicial-record](https://github.com/structural-explainability/se-verification-judicial-record)               | Structural verification for accountable judicial record systems.                     |
| [se-interpretive-kernel](https://github.com/structural-explainability/se-interpretive-kernel)                                 | Executable finite interpretive-kernel constructions and witnesses.                   |

<!--
| [se-verification-civic-influence-record](https://github.com/structural-explainability/se-verification-civic-influence-record) | Structural verification for civic influence records. |
| [se-regimes](https://github.com/structural-explainability/se-regimes) | Executable identity-regime registry and transformation-response machinery. |
| [se-regimes-explorer](https://github.com/structural-explainability/se-regimes-explorer) | Interactive exploration of regime classifications and identity assumptions. |
-->
<!-- markdownlint-enable MD013 line length -->

## Related Research: Reactive Research

Reactive Research originated within Structural Explainability and is under
active development as an independently implementable approach for use
across research programs, disciplines, and organizations.
It models research objects and their typed relationships so that changes
to definitions, evidence, implementations, or other research artifacts
can generate explicit downstream revalidation obligations.

<!-- markdownlint-disable MD013 line length -->

| Repository                                                                                            | Role                                                                                    |
| ----------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------- |
| [reactive-research-spec](https://github.com/structural-explainability/reactive-research-spec)         | Defines the research-object model, typed relationships, and change-impact semantics.    |
| [reactive-research-registry](https://github.com/structural-explainability/reactive-research-registry) | Provides resolvable research objects, provenance, graph snapshots, and impact tracking. |
| [reactive-research](https://github.com/structural-explainability/reactive-research)                   | Implements extraction, validation, resolution, and impact analysis tools.               |

<!-- markdownlint-enable MD013 line length -->

## SE Manifest Schema

The [SE Manifest Schema](https://github.com/structural-explainability/se-manifest-schema)
provides shared **repository metadata** validation and dependency-graph checks
for the Structural Explainability research program.

## Domain Applications and Mappings

These repositories apply SE structures and mapping concepts to external
domains and information systems.

<!-- markdownlint-disable MD013 line length -->

| Repository                                                                                | Role                                                                        |
| ----------------------------------------------------------------------------------------- | --------------------------------------------------------------------------- |
| [se-df](https://github.com/structural-explainability/se-df)                               | Domain formalization toolkit.                                               |
| [se-mapping-assurance](https://github.com/structural-explainability/se-mapping-assurance) | Structural mappings between assurance frameworks and SE assurance concepts. |

<!--
| [se-mapping-education](https://github.com/structural-explainability/se-mapping-education) | Structural mappings for educational information. |
| [se-mapping-education-math](https://github.com/structural-explainability/se-mapping-education-math) | Mathematics education mapping models. |
| [se-mapping-education-math-g8](https://github.com/structural-explainability/se-mapping-education-math-g8) | Grade 8 mathematics mapping examples. |
| [scheduling-semantic-substrate](https://github.com/structural-explainability/scheduling-semantic-substrate) | Semantic substrate for scheduling records and changes. |
| [schedule-conformance](https://github.com/structural-explainability/schedule-conformance) | Conformance evaluation for scheduling representations. |
-->

<!-- markdownlint-enable MD013 -->

Government-source repositories and other domain resources are available
through the [organization repository index](https://github.com/orgs/structural-explainability/repositories).

## How the Work Connects

Structural Explainability develops through related
but distinct research activities:

- **Papers** develop and communicate scientific arguments.
- **Theory repositories** formalize definitions, assumptions,
  and mathematical consequences.
- **Computational research** develops and evaluates executable
  mechanisms for investigating research questions.
- **Research pilots** explore feasibility, applicability,
  and limitations.
- **Empirical investigations** evaluate hypotheses,
  methods, mechanisms, and their consequences.
- **Mathematical exploration** investigates structures,
  mechanisms, abstractions, and opportunities for reuse.
- **Verification repositories** examine specified formal,
  algorithmic, or implementation properties.
- **Bibliographies** support source-grounded exploration
  and comparison with existing knowledge.
- **Visualizations** expose structures, relationships,
  evidence, and the consequences of research decisions.
- **Research protocols** govern source analysis,
  adversarial review, and scientific acceptance.

For example,
`se-theory-individuation` develops formal constructions
concerning individuation,
while `se-pilot-individuation-comparison` investigates
the source-grounded comparison of individuation accounts.

Identity Ops investigates executable identity operations.
Identity Preservation evaluates correspondence
and preservation judgments in transformation domains.
Math Ops investigates corresponding mechanisms
across independently developed mathematical constructions.
These activities may inform one another
without requiring a single theoretical foundation,
implementation, or research methodology.

## Shared Research Principles

- Declare assumptions and evidence semantics.
- Distinguish correspondence from preservation.
- Distinguish mathematical proof from empirical support.
- Make judgment criteria explicit.
- Preserve uncertainty and counterevidence.
- Evaluate independence rather than assume it.
- Preserve observations, results, and interpretations separately.
- Make results reconstructable and challengeable.
- Design reusable mechanisms against declared requirements.
- Demonstrate generality through cross-domain evaluation.
- Preserve independent scientific records.
- Make claims proportionate to the evidence.

The organization-wide research charter
governs these shared research principles.
Research-specific charters, definitions, and experiment
registrations govern individual investigations.

<!-- markdownlint-enable MD024 -->
