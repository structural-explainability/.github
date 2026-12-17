# Shared Foundations and Interoperability

## Purpose

Develop shared mathematical foundations, specifications,
computational mechanisms, and interoperable components
that support Structural Explainability research.

Build upon existing knowledge wherever possible.
Develop new mechanisms where existing approaches
do not satisfy the research requirements.

This document supplements the
[Structural Explainability Research Charter](charter.md)
and the existing
[Evidence, Correspondence, and Preservation](identity.md)
foundations.

It records development principles, architectural direction,
candidate building blocks, and implementation priorities.
It does not replace existing theoretical foundations
or experimental registrations.

## Research Navigation

The [Research Index](https://github.com/structural-explainability/.github/blob/main/profile/RESEARCH_INDEX.md)
identifies existing definitions, decisions, methods,
implementations, and scientific records across the research program.

[Research Horizons](https://github.com/structural-explainability/.github/blob/main/profile/RESEARCH_HORIZONS.md)
preserves questions and opportunities emerging from these
investigations, including connections among independently
developed research directions.

## Development Philosophy

### The Natural Tree of Understanding

Knowledge develops through exploration, variation,
specialization, competition, collaboration, and recombination.
Independently developed mechanisms may address different
aspects of related problems.
Their diversity provides opportunities for discovery,
interoperability, composition, and reuse.
Structural Explainability seeks to illuminate these
opportunities and develop mechanisms that enable
independently developed structures to work together
without requiring them to become identical.

### Collaborative Competition

Independent development encourages exploration.
Collaboration allows discoveries to accumulate.
Multiple approaches may coexist, each providing
advantages under different requirements and conditions.
The objective is not to replace existing approaches
but to understand their capabilities,
limitations, relationships, and opportunities for composition.

### Build Upon Existing Knowledge

Investigate relevant:

- Mathematical foundations.
- Scientific research.
- Formal specifications.
- Standards and vocabularies.
- Computational mechanisms.
- Software implementations.
- Existing SE components.

Adopt established mechanisms where they satisfy
the declared requirements.
Adapt, extend, or compose existing mechanisms
where appropriate.
Develop new mechanisms where existing approaches
are insufficient for our purposes.
Attribute contributions explicitly.
Distinguish reused mechanisms from original contributions.
Remain open to incorporating stronger approaches
as knowledge advances.
The research is committed to its objectives,
not ownership of all the mechanisms.

## Architectural Principles

### Interoperability

Enable independently developed mechanisms to cooperate.
Preserve native semantics, context, evidence,
and representational distinctions.
Do not introduce artificial equivalence to achieve
interoperability.
Expose translation assumptions, information loss,
unsupported capabilities, and unresolved correspondence.
Retain access to native representations.

### Composition

Develop mechanisms with explicit responsibilities,
interfaces, requirements, and limitations.
Support composition across independently developed
components.
Avoid unnecessary dependencies and commitments
to particular implementation technologies.
Prefer replaceable adapters over tightly coupled
implementations.

### Evolution

Permit components to evolve independently.
Retain components that satisfy established requirements.
Refine, replace, or retire components when evidence
supports doing so.
Do not assume that popularity, longevity,
or breadth of adoption establishes adequacy
for a particular research requirement.
Evaluate fitness relative to declared requirements.

### Scientific Continuity

Evolution of the ecosystem must not compromise
the scientific record.

Retain:

- Native representations.
- Applicable specifications and versions.
- Implementation versions and hashes.
- Evidence and provenance.
- Translation records.
- Declared assumptions and limitations.
- Previously established results.

Retired components remain resolvable where required
by preserved scientific records.
Record limitations on future reproducibility
where dependencies cannot be preserved.
Do not silently replace historical evidence
or reinterpret earlier results.

## Begin with the End in Mind

Design shared mechanisms with explicit requirements
from multiple intended applications.
Consider substantially different domains before
embedding assumptions in the foundational architecture.
Use representative cases to inform design,
implementation, and engineering verification.
Refine the shared foundations as their application
exposes additional requirements or limitations.
Distinguish anticipated generality from demonstrated
generality.
Architectural foresight is not evidence
of successful cross-domain applicability.

## Initial Co-Design Domains

Initial architecture development exercises:

- Software bills of materials (SBOM).
- Data transformations.
- Mathematical mechanisms and correspondence (Math Ops).

SBOM and Math Ops provide materially different
requirements for evidence and correspondence.
Math Ops is an independent research direction,
not a subordinate Identity Preservation domain.
CBOM is an intended investigation domain
and may provide additional development cases.
Scientific models and formal proofs provide
prospective application domains.
Their inclusion as design considerations does not
commit the research program to immediate implementation.

## Architectural Requirements

Use the architectural requirements declared in
[Evidence, Correspondence, and Preservation](identity.md).

Shared foundations must accommodate:

- Entity-local evidence.
- Relational evidence.
- Structured evidence.
- Explicit context and assumptions.
- Comparison and verification.
- Multiple valid mappings.
- Partial correspondence.
- Independent property assessment.
- Counterevidence.
- Correspondence without shared identifiers.
- Correspondence without a known transformation history.

Do not assume that all correspondence relations
are equivalence relations.
Distinguish mapping assertions from their supporting
evidence, constructive witnesses, and verification.

## Candidate Building Blocks

Candidate mechanisms are evaluated individually
against declared requirements.
No candidate is presumed to provide the entire
shared architecture.

### Mapping and Correspondence

| Candidate        | Potential role                                    |
| ---------------- | ------------------------------------------------- |
| SSSOM            | Mapping assertions, metadata, interchange         |
| SEMAPV           | Mapping justification vocabulary                  |
| EDOAL            | Complex correspondence expressions                |
| Alignment API    | Linkkeys, relation algebras, alignment operations |
| MMT              | Mathematical theories, morphisms, alignments      |
| SE MapSpec       | Mapping interoperability and fidelity             |
| LACE / ASPEN     | Declarative entity resolution                     |
| Graph algorithms | Structural correspondence                         |

### Evidence and Derivation

| Candidate            | Potential role                                     |
| -------------------- | -------------------------------------------------- |
| W3C PROV             | Provenance representation and interchange          |
| Provenance semirings | Algebraic representation of evidence contributions |
| CycloneDX            | SBOM and CBOM evidence semantics                   |
| SPDX                 | Software artifact and relationship semantics       |
| Domain standards     | Evidence semantics and verification requirements   |

### Verification and Judgment

| Candidate                 | Potential role                                       |
| ------------------------- | ---------------------------------------------------- |
| SE Identity Ops           | Executable identity commitments and judgments        |
| SE mathematical theories  | Relevant formal foundations                          |
| Lean                      | Formal reasoning and verification                    |
| Constraint solvers        | Satisfiability, counterexamples, entailment analysis |
| Translation validation    | Transformation-specific verification                 |
| Domain verification tools | Specialized verification mechanisms                  |

These are candidates, not established dependencies
or determinations of suitability.
Additional mechanisms may be incorporated as discovered.

## Mapping Interoperability

SE MapSpec should evolve toward supporting interoperability
among existing mapping specifications and mechanisms.
Potential responsibilities include:

- Native mapping references.
- Mapping specification and version declarations.
- Explicit correspondence semantics.
- Common mapping interfaces.
- Import and export adapters.
- Translation capability declarations.
- Information-loss reporting.
- Preservation of mapping context and provenance.
- Structural and semantic validation interfaces.

MapSpec should not silently reduce complex mappings
to simpler representations.
A shared interface need not represent every native
capability directly.
Native structures and specialized semantics
may remain in their originating representations.
The existing MapSpec implementation provides
a starting point rather than a frozen architectural decision.

## Evidence and Judgment Operations

Identity Ops provides an existing foundation
for executable identity-relevant operations.
Retain its established capabilities,
commitment calculus, experimental records,
and verification mechanisms.
Investigate extensions and interoperability
needed to support the broader requirements
declared in identity.md.

Distinguish:

- Evidence representation.
- Evidence semantics.
- Evidence derivation.
- Correspondence construction.
- Correspondence authorization.
- Independence analysis.
- Property assessment.
- Preservation judgments.
- Explanation and uncertainty.

Reuse existing specialized mechanisms
where they satisfy these responsibilities.

## Self-Application

Use Structural Explainability mechanisms
within the SE ecosystem itself.
Potential applications include:

- Repository and component relationships.
- Specification and implementation correspondence.
- Mapping transformations.
- Dependency evolution.
- Evidence and research provenance.
- Replacement of computational mechanisms.
- Migration between specifications.
- Preservation of scientific records.
- Compatibility across component versions.

The SE ecosystem provides a practical engineering
and exploratory investigation domain.

Self-application may expose limitations,
inconsistencies, and missing mechanisms.
Self-application does not independently establish
generality or scientific adequacy.
Retain independent application and evaluation cases.

## SE Manifest

Investigate how SE_MANIFEST.toml and its schema
can support ecosystem-level interoperability,
capability discovery, and evolution.
Potential declarations include:

- Component responsibilities.
- Provided and required capabilities.
- Applicable specifications.
- Supported versions.
- Interoperability interfaces.
- Dependencies and compatibility constraints.
- Known limitations.
- Replacement and migration relationships.

Distinguish declared capabilities from
demonstrated capabilities.
Do not automatically extend the manifest into
a general-purpose evidence or research record.
Use references to appropriate external records
where those records own the relevant semantics.
Changes to the manifest schema require examination
of existing commitments and downstream consumers.

## Candidate Evaluation

For each candidate building block:

1. Identify the declared research requirement.
2. Examine primary sources and existing implementations.
3. Identify established capabilities and limitations.
4. Evaluate representative SBOM, Data, and Math Ops cases,
   where applicable.
5. Examine semantic fidelity and interoperability.
6. Evaluate implementation maturity, licensing,
   maintenance, and reproducibility.
7. Determine an appropriate disposition.
8. Record the evidence supporting the decision.

Possible dispositions include:

- Adopt.
- Adapt.
- Extend.
- Compose.
- Develop.
- Defer.
- Retire.

Distinguish specification inspection,
implementation inspection, executable verification,
and independent empirical evaluation.
A valid representation does not by itself
establish a valid correspondence judgment.

## Development Sequence

### 1. Mapping and Correspondence

Investigate:

- SSSOM and SEMAPV.
- EDOAL and Alignment API.
- MMT.
- Existing SE MapSpec implementation.
- Related mathematical and computational mechanisms.

Identify reusable concepts, representations,
implementations, and interoperability interfaces.

### 2. Evidence and Derivation

Investigate:

- W3C PROV.
- Provenance semirings.
- Relevant domain evidence standards.
- Existing mathematical dependency mechanisms.
- Existing SE evidence and reference foundations.

Determine how evidence observations, witnesses,
context, provenance, and derivations may be represented
and evaluated.

### 3. Judgment and Dependency

Investigate:

- Existing Identity Ops operations.
- Correspondence policy mechanisms.
- Logical entailment.
- Evidence dependency analysis.
- Verification mechanisms.
- Preservation assessment.

Determine which shared computational mechanisms
already exist and which require development.

### 4. Implementation and Self-Application

Implement or integrate foundational capabilities
incrementally.
Exercise them in representative domain cases
and within the SE ecosystem.
Use engineering verification to identify defects
and architectural limitations.
Preserve existing empirical records.
Conduct separately registered investigations
where scientific claims require prospective evaluation.

## Initial Development Cases

### SBOM

Consider:

- Identifier-based correspondence.
- Multiple identifier kinds.
- Incomplete evidence.
- Conditional evidence derivations.
- Relationships and structured evidence.
- Representation changes.
- Preservation targets and methodological dependencies.

### Math Ops

Use existing exploratory investigations,
particularly MO-010B.
Consider:

- Commutativity.
- Closure.
- Generalization and specialization.
- Alternative mathematical constructions.
- Different representations of assumptions.
- Structural correspondence without shared identifiers.

Distinguish source-supported correspondence candidates
from formally verified equivalence.
Do not use alignment identifiers as the correspondence
evidence for validation cases.
Evaluate alignments as a policy under test.

### Data

Consider:

- Record and entity correspondence.
- Schema transformations.
- Unit conversions.
- Composite identifying evidence.
- Derived attributes.
- Semantic preservation despite representational changes.

### SE Ecosystem

Consider:

- Native mapping interoperability.
- Mapping specification migration.
- Manifest declarations.
- Component dependency changes.
- Scientific record continuity.
- Replacement of underlying mechanisms.

## Development Status

Initial architecture discussions: 2026-12-16.

Development status reviewed: 2026-12-17.

| Candidate             | Status                                                                                    |
| --------------------- | ----------------------------------------------------------------------------------------- |
| SSSOM / SEMAPV        | Independent adapter implemented. Initial inspection accounted for 47 native mapping rows. |
| EDOAL / Alignment API | Preliminary specification investigation                                                   |
| MMT                   | Structural adapter developed. Native MMT verification pending.                            |
| SE MapSpec            | Shared adapter interface, discovery, conformance testing, and inspection operational.     |
| W3C PROV              | Identified; detailed investigation pending                                                |
| Provenance semirings  | Identified; detailed investigation pending                                                |
| SE Identity Ops       | Existing implementation partially inspected                                               |
| SE Manifest           | Potential self-application identified                                                     |

The proposed MapSpec interoperability direction
requires further architectural and engineering evaluation.

Candidate implementations have not yet been
systematically exercised against the shared requirements.

The initial
[MMT adapter](https://github.com/structural-explainability/se-adapter-mmt)
performs structural inspection of native MMT source artifacts.
Native interpretation, elaboration,
and mathematical verification remain separate evaluation activities.

The MMT dependency disposition remains provisional.

### Emerging Architectural Questions

Initial SSSOM and MMT investigations have identified several
questions concerning shared representations:

- How should correspondence kinds be distinguished from
  their enclosing structures?
- How should identifiers, references, expressions, and proof
  terms be represented?
- How should native incompleteness be distinguished from
  information lost during projection?
- When does identifier qualification require interpretation?
- Which observations require external dependencies or
  native interpretation?
- How should independently obtained observations be compared
  when implementations have different capabilities?

These questions motivate further investigation of the shared
[MapSpec](https://github.com/structural-explainability/se-mapspec)
abstractions.

Related implementations and engineering records:

- [SSSOM Adapter](https://github.com/structural-explainability/se-adapter-sssom)
- [SSSOM Examples](https://github.com/structural-explainability/se-adapter-sssom/blob/main/examples/README.md)
- [MMT Adapter](https://github.com/structural-explainability/se-adapter-mmt)
- [MMT Examples](https://github.com/structural-explainability/se-adapter-mmt/blob/main/examples/README.md)
- [MapSpec Limitations](https://github.com/structural-explainability/se-adapter-mmt/blob/main/docs/en/mapspec-limitations.md)

See
[Research Horizons](https://github.com/structural-explainability/.github/blob/main/profile/RESEARCH_HORIZONS.md)
for related research opportunities.

No new cross-domain applicability or theoretical
novelty claims are established by these investigations.

## Guiding Question

How can independently developed knowledge,
structures, and mechanisms be connected,
composed, evaluated, and extended without
losing the distinctions and evidence
that make them meaningful?
