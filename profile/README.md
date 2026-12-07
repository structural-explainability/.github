# Structural Explainability

<!-- markdownlint-disable MD024 -->

![Build Status](https://github.com/structural-explainability/.github/actions/workflows/ci-hygiene.yml/badge.svg?branch=main)
[![Check Links](https://github.com/structural-explainability/.github/actions/workflows/links.yml/badge.svg)](https://github.com/structural-explainability/.github/actions/workflows/links.yml)

> A research program on how records stay the same,
> or stop being the same, as they change,
> built on a foundation that
> makes no causal or normative claims of its own.

## Overview

Structural Explainability (SE) is a research program on how a record stays the
same thing, or stops being it, as it changes:
forks, revisions, merges, replications,
a body of law like 40 CFR whose parts change while the whole persists.
People mostly agree on these verdicts in practice.
The aim is to find out how they decide,
and to write the rules down explicitly enough that
two defensible rules can be compared and
their disagreement traced to specific commitments,
instead of being buried in an identifier.

The foundation is a neutral substrate,
designed to be pre-causal and pre-normative.
It makes no causal or normative claims of its own;
such claims can enter only as attributed assertions with a source.
Parties who disagree can still share the same records when the stated assumptions hold.
This foundation is formalized in Lean under stated assumptions.

What is open is which kinds of things need distinct identity treatment,
and why they must differ.
That remains active research.
Papers, specifications, and other repositories
written before this work may use an older inventory of
kinds and are being revised as the theory settles.

## Core Statement

SE distinguishes shared structural and referential commitments from
interpretive claims about identity, transformation, and change.
The neutral substrate does not adopt those interpretive claims as its own;
they remain attributed to their sources.

Structural Explainability is not anti-interpretation;
it is anti-implicit interpretation.
Interpretation is welcome when it is stated, attributed, and open to dispute,
so disagreement remains explicit, attributable, and contestable over time.

SE supports independently developed accounts of identity and change
without requiring a single authority, ontology, or interpretation.

Research priorities, evidence standards, and scope decisions follow the
[Structural Explainability Research Charter](../docs/en/research/charter.md).

## Literature and Exploration

Active curation, organization, and structural exploration
of literature across research domains.

[SE Bibliography](https://github.com/structural-explainability/se-bibliography)
provides reusable, domain-independent tools for bibliography analysis,
interactive visualization, relationship networks, and knowledge discovery.

| Bibliography                                                                                                     | Focus                                                                        | Repository                                                                             |
| ---------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------- | -------------------------------------------------------------------------------------- |
| [⭐ Mathematical Operations](https://structural-explainability.github.io/se-bibliography-math-ops/)              | Mathematical reasoning, abstraction, composition, and cross-domain reuse     | [Source](https://github.com/structural-explainability/se-bibliography-math-ops)        |
| [Professional Computing Practices](https://structural-explainability.github.io/se-bibliography-cs-professional/) | Authentic learning, professional computing practices, and reproducibility    | [Source](https://github.com/structural-explainability/se-bibliography-cs-professional) |
| [Professional Security Practices](https://structural-explainability.github.io/se-bibliography-cs-security/)      | Secure software development, supply chain assurance, and computing education | [Source](https://github.com/structural-explainability/se-bibliography-cs-security)     |

Each collection is independently maintained and curated for a specific scope.
Analysis tooling does not modify source bibliographies.

## Foundational and Related Theory

Lean 4 formalizations of SE concepts, relationships, and mathematical results.

Each repository owns its definitions, scientific claims, evidence,
implementation, documentation, and release information.

### Mathlib Mini (MM)

[Mathlib Mini](https://github.com/mathlib-mini/mathlib-mini) is a small,
unofficial, Mathlib-inspired foundation for Lean 4.

It provides the limited mathematical primitives needed by Structural
Explainability theory repositories without requiring the full Mathlib library.

Mathlib Mini depends only on Lean core.
Compatibility with corresponding Mathlib definitions and operations is verified separately.

- **Repository:** [mathlib-mini/mathlib-mini](https://github.com/mathlib-mini/mathlib-mini)
- **Documentation:** [Mathlib Mini](https://mathlib-mini.github.io/mathlib-mini/)

### Independent Theories

Independent (leaf) theories require no other SE theory repository.
Deps indicates a direct dependency on MM=MathlibMini or "-" for none.

| Deps | Repository                                                                                                          | Role in Structural Explainability                                                                                                                  |
| ---- | ------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------- |
| -    | [se-theory-transformation](https://github.com/structural-explainability/se-theory-transformation)                   | Structural transformation vocabulary, operators, and intrinsic change semantics.                                                                   |
| MM   | [se-theory-neutral-substrate](https://github.com/structural-explainability/se-theory-neutral-substrate)             | Neutral structural and referential foundations, admissibility, and interpretive boundaries.                                                        |
| MM   | [se-theory-persistence](https://github.com/structural-explainability/se-theory-persistence)                         | Identity survival and breakage under change, and the commitment calculus (consistency, required, forbidden, undetermined) other theories build on. |
| MM   | [se-theory-structural-assurability](https://github.com/structural-explainability/se-theory-structural-assurability) | Claim-relative evidentiary capabilities, observational limits, and conditions for resolving or failing to resolve claims about systems.            |

### Dependent and Integrative Theories

Dependent and integrative theories are built on other theories.
Deps lists direct SE theory dependencies, excluding transitive dependencies.

MM=MathlibMini, NS=neutral substrate, PS=persistence, TR=transformation,
IND=individuation, IR=identity regimes,
sem: identifies additional required semantic dependencies
declared in SE_MANIFEST.toml,
opt: identifies optional semantic dependencies.

| Deps          | Repository                                                                                                                | Role in Structural Explainability                                                                                           |
| ------------- | ------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------- |
| MM+NS         | [se-theory-common-ground](https://github.com/structural-explainability/se-theory-common-ground)                           | Conditions under which a bounded referential fragment is compatible with a class of interpretive frameworks.                |
| MM+NS+PS      | [se-theory-individuation](https://github.com/structural-explainability/se-theory-individuation)                           | Conditions under which a presentation picks out one whole, and same-unit and distinct-unit judgments between presentations. |
| NS+PS sem:IND | [se-theory-coreference](https://github.com/structural-explainability/se-theory-coreference)                               | Context-indexed co-reference judgments, the identity they generate, and the distinct-commitments kept separate from them.   |
| PS+TR         | [se-theory-transformation-persistence](https://github.com/structural-explainability/se-theory-transformation-persistence) | Connections between transformation classifications and persistence semantics.                                               |
| NS+PS         | [se-theory-identity-regimes](https://github.com/structural-explainability/se-theory-identity-regimes)                     | Regime-relative identity criteria and their relationships to transformations.                                               |
| PS            | [se-theory-operational-identity](https://github.com/structural-explainability/se-theory-operational-identity)             | Relationships between declared identity semantics and identity behavior induced by implementations.                         |
| opt:NS,TR     | [se-theory-interpretive-kernel](https://github.com/structural-explainability/se-theory-interpretive-kernel)               | Equivalence relationships and interpretation across distinct carriers.                                                      |
| NS+IR         | [se-theory-structural-explainability](https://github.com/structural-explainability/se-theory-structural-explainability)   | Integration of foundational SE concepts and their structural relationships.                                                 |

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

## Research Pilots

Research pilots evaluate the applicability, explanatory value, and limitations
of SE concepts against concrete cases and external evidence.

| Repository                                                                                                                                                | Research Role                                                                                                       |
| --------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------- |
| [se-pilot-individuation-comparison](https://github.com/structural-explainability/se-pilot-individuation-comparison)                                       | Source-grounded comparison of independently documented individuation accounts.                                      |
| [se-pilot-identity-preservation-supply-chain-software](https://github.com/structural-explainability/se-pilot-identity-preservation-supply-chain-software) | Identity-preservation conformance across software supply-chain representations, including SBOM formats.             |
| [se-pilot-structural-assurability](https://github.com/structural-explainability/se-pilot-structural-assurability)                                         | Applied investigation of assurance claims, evidence capabilities, and evaluation limitations.                       |
| [se-identity-ops](https://github.com/structural-explainability/se-identity-ops)                                                                           | Experimental language for specifying, executing, and auditing identity-relevant operations under declared criteria. |

<!-- markdownlint-disable MD013 -->
<!--
| [se-regimes-pilot-education-math-g8](https://github.com/structural-explainability/se-regimes-pilot-education-math-g8) | Educational domain cases examining regime-relative identity and transformation behavior. |
-->
<!-- markdownlint-enable MD013 -->

## Verification and Executable Research

These repositories provide executable constructions, independent checks,
or domain-specific verification.

| Repository                                                                                                                    | Role                                                                                 |
| ----------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------ |
| [se-verification-self-similarity](https://github.com/structural-explainability/se-verification-self-similarity)               | Lean 4 mathematical cases testing individuation, co-reference, and persistence.      |
| [se-verification-operational-identity](https://github.com/structural-explainability/se-verification-operational-identity)     | Executable verification of finite Operational Identity constructions and algorithms. |
| [se-verification-vulnerability-matching](https://github.com/structural-explainability/se-verification-vulnerability-matching) | Examination of identity semantics in software vulnerability matching.                |
| [se-verification-judicial-record](https://github.com/structural-explainability/se-verification-judicial-record)               | Structural verification for accountable judicial record systems.                     |
| [se-interpretive-kernel](https://github.com/structural-explainability/se-interpretive-kernel)                                 | Executable finite interpretive-kernel constructions and witnesses.                   |

<!-- markdownlint-disable MD013 -->
<!--
| [se-verification-civic-influence-record](https://github.com/structural-explainability/se-verification-civic-influence-record) | Structural verification for civic influence records. |
| [se-regimes](https://github.com/structural-explainability/se-regimes) | Executable identity-regime registry and transformation-response machinery. |
| [se-regimes-explorer](https://github.com/structural-explainability/se-regimes-explorer) | Interactive exploration of regime classifications and identity assumptions. |
-->
<!-- markdownlint-enable MD013 -->

## Related Research: Reactive Research

Reactive Research originated within Structural Explainability and is under
active development as an independently implementable approach for use
across research programs, disciplines, and organizations.

It models research objects and their typed relationships so that changes
to definitions, evidence, implementations, or other research artifacts
can generate explicit downstream revalidation obligations.

| Repository                                                                                            | Role                                                                                    |
| ----------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------- |
| [reactive-research-spec](https://github.com/structural-explainability/reactive-research-spec)         | Defines the research-object model, typed relationships, and change-impact semantics.    |
| [reactive-research-registry](https://github.com/structural-explainability/reactive-research-registry) | Provides resolvable research objects, provenance, graph snapshots, and impact tracking. |
| [reactive-research](https://github.com/structural-explainability/reactive-research)                   | Implements extraction, validation, resolution, and impact analysis tools.               |

## SE Manifest Schema

The [SE Manifest Schema](https://github.com/structural-explainability/se-manifest-schema)
provides shared **repository metadata** validation and dependency-graph checks
for the Structural Explainability research program.

## Domain Applications and Mappings

These repositories apply SE structures and mapping concepts to external
domains and information systems.

| Repository                                                                                | Role                                                                        |
| ----------------------------------------------------------------------------------------- | --------------------------------------------------------------------------- |
| [se-df](https://github.com/structural-explainability/se-df)                               | Domain formalization toolkit.                                               |
| [se-mapping-assurance](https://github.com/structural-explainability/se-mapping-assurance) | Structural mappings between assurance frameworks and SE assurance concepts. |

<!-- markdownlint-disable MD013 -->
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

Structural Explainability develops through related but distinct activities:

- **Papers** develop and communicate scientific arguments.
- **Theory repositories** formalize definitions, assumptions, and mathematical consequences.
- **Research pilots** investigate whether proposed concepts apply to independently documented cases.
- **Verification repositories** examine specified formal, algorithmic, or implementation properties.
- **Research protocols** govern source analysis, adversarial review, and scientific acceptance.

For example,
`se-theory-individuation` develops formal constructions concerning individuation,
while `se-pilot-individuation-comparison` investigates the
source-grounded comparison of individuation accounts.

<!-- markdownlint-enable MD024 -->
