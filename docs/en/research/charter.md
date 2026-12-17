# Structural Explainability Research Charter

## Charter Purpose

This charter governs the Structural Explainability research program.

It establishes shared principles for research direction,
scientific evaluation, evidence, architecture, and decision-making.

It records what is frozen, what is tested, and what new work must show.

Individual research directions may maintain supplementary charters
that declare their specific objectives, obligations, research questions,
and evaluation criteria.

It is a decision document rather than an overview.

It is read at the start of each working session,
together with the organization profile/README.md,
the boundaries index, and any applicable research-specific charter.

## Research Objective

Investigate the structures, mechanisms, constraints, and evidence
that support defensible judgments about entities, relationships,
identity, equivalence, interpretation, and transformation.

Develop mathematical foundations, computational mechanisms,
empirical investigations, and explanatory representations
that make these judgments explicit, reproducible,
examinable, and challengeable.

Research objectives and contributions are independent of
any particular implementation technology.

## Research Directions

Structural Explainability encompasses multiple related
research directions.
The research directions and their primary focus
are listed in the organization README.

These directions may share mathematical foundations,
computational mechanisms, and research methods.

They retain distinct research questions, semantics,
evidentiary requirements, and scientific records.

No single research direction defines the entirety
of Structural Explainability.

```mermaid
flowchart TD
    SE["Structural Explainability"]

    SE --> NS["Neutral Substrate"]
    SE --> II["Identity and Individuation"]
    SE --> IP["Identity Preservation"]
    SE --> MO["Math Ops"]
    SE --> SA["Structural Assurability"]

    NS --> F["Shared Foundations and Research Standards"]
    II --> F
    IP --> F
    MO --> F
    SA --> F

    classDef box fill:#e3f1fc,stroke:#b9d8f2,color:#0b4f8a
    class SE,NS,II,IP,MO,SA,F box
    linkStyle default stroke:#999,stroke-width:1px
```

Arrows represent conceptual relationships,
not software or formal theory dependencies.

## Supporting Research Documents

- [Neutral Substrate Research Charter](charter-neutral-substrate.md)
- [Identity: Evidence, Correspondence, and Preservation](identity.md)
- [Shared Foundations and Interoperability](foundations.md)
- [Research Doubts and Open Questions](doubts.md)

The following organization-wide documents support research
navigation and continuity:

- [Research Index](https://github.com/structural-explainability/.github/blob/main/profile/RESEARCH_INDEX.md)
  identifies existing definitions, decisions, methods,
  implementations, and scientific records.

- [Research Horizons](https://github.com/structural-explainability/.github/blob/main/profile/RESEARCH_HORIZONS.md)
  preserves emerging questions and opportunities for investigation.

These navigation documents confer no additional scientific
authority or admission status.
Additional research-specific charters may be established
when distinct governance or research obligations require them.

## Shared Research Questions

Research across the organization may investigate:

- What entities, structures, or mechanisms are being considered?
- What distinctions and equivalences are meaningful?
- What evidence supports a judgment?
- What assumptions and constraints are necessary?
- What remains equivalent under transformation?
- What mechanisms recur across independently developed constructions?
- What information is lost, altered, or made inaccessible?
- What can be established mathematically?
- What can be supported empirically?
- What conclusions remain undetermined?
- What explanatory or computational mechanisms are useful?
- Which mechanisms are reusable across domains?

Individual investigations select and refine the questions
appropriate to their objectives.

## Motivation Status

Research motivations, hypotheses, and anticipated contributions
are not established findings.

Claims about the existence, prevalence, consequences, or novelty
of a phenomenon require appropriate evidence.

## Obligations Under Test

Each investigation declares the specific definitions,
hypotheses, obligations, or claims it evaluates.

Obligations belonging to a particular theory or research direction
remain associated with that theory or direction.

Experimental results must identify the assumptions,
evidence, and criteria under which their conclusions apply.

A successful construction establishes realizability
under its stated conditions.

It does not establish universal realizability,
scientific adequacy across all domains,
or theoretical novelty.

## Three Criteria

Every result states which criterion it bears on:

- **Mathematical correctness**: what is proved under the stated assumptions.
- **Scientific adequacy**: whether real designs can justify those assumptions and satisfy the constraints.
- **Theoretical contribution**: what the constraints establish beyond existing knowledge.

Representing attributed claims in an existing technology is not itself a contribution.
Precise, independently justified conditions that
separate compliant from noncompliant designs could be.

## Frozen Foundations

Foundations explicitly designated as frozen are treated as given
within the investigations that depend on them.

Existing frozen foundations retain their status.

A new research direction does not automatically reopen
or extend an existing foundation.

Frozen foundations are reopened only in response to documented
evidence of a defect, limitation, or inadequate assumption.

The issue is recorded in the owning repository's `DOUBTS.md`.
Discussion or implementation preference alone does not reopen a foundation.

See: each theory repository's `DOUBTS.md`.

## Admission Rule

### Experiments

Every experiment states the following before work begins:

- The research question, hypothesis, obligation, or mechanism
  being investigated.
- The relevant repository, definitions, assumptions, and policies.
- The domain, the sources it uses, and
  whether those sources are constructed or independent.
- The expected observations or outcomes, where applicable.
- The results that would support, weaken, contradict,
  or leave the investigated claim undetermined.
- The evaluation criteria and limitations.

Prospective predictions and failure criteria are committed
before generating the corresponding experimental results.

Previously observed results used for regression,
reproduction, or architectural validation are identified
as such.

Experiments use existing mechanisms unless a demonstrated
limitation prevents the investigation.

Shared mechanisms may be designed to accommodate explicit
requirements from multiple research domains.

Their generality must subsequently be evaluated.

### Components

A new component, language, or tool must show why existing
components are insufficient for the declared requirements.

Shared components may be designed from explicit requirements
identified across multiple investigations.

Designing for declared generality does not establish generality.

Shared components must be evaluated in materially different
research domains.

A component is retained when it supports an established
research or engineering requirement.

If the purpose, requirements, or evaluation criteria
cannot be stated, the work may be parked.

## Evidence Rules

Evidence is kept in separate classes:

- Foundational sources.
- Construction cases.
- Adversarial cases.
- Independent application cases.

Adversarial cases and failure criteria are written
before any mapping or experiment is run.
Engineering validation is not held-out evidence.

Regression and reproduction of previously observed results
do not constitute prospective empirical confirmation.

Evidence must be evaluated according to its semantics,
scope, assumptions, provenance, and applicable criteria.

Multiple observations derived from a shared source
must not automatically be treated as independent corroboration.

Evidence used to authorize one judgment may constrain
a subsequent judgment.

Such dependencies must be identified and disclosed.

Unknown evidence, unresolved correspondence,
and undetermined conclusions remain explicit.

Absence of supporting evidence does not by itself
establish a contrary conclusion.

Policies declared by the analyst are not independent systems that disagree.
Results apply only within the hypotheses stated where they are proved.

## Support and Failure

A mechanism gains empirical support for cross-domain applicability
when the same core semantics operate unchanged
in two or more independently documented domains.

Support is subject to each domain's declared assumptions
and limitations.

It is not a proof of general domain neutrality.

Reuse across closely related domains provides limited evidence
of generality.

Constructed examples, regression cases, architectural validation,
and independent application cases provide different kinds
of evidence and must be distinguished.

### General Failure Conditions

Failures to investigate include:

- Unsupported assumptions.
- Incorrect definitions or mathematical reasoning.
- Unsupported identity or correspondence judgments.
- Unjustified equivalence claims.
- Unrecognized evidence dependencies.
- Commitments or constraints introduced silently.
- Loss of required information or relationships.
- Failure to distinguish ambiguity from non-equivalence.
- Failure to retain uncertainty.
- Results that cannot be reconstructed.
- Mechanisms that fail under their declared requirements.

Individual research directions declare additional
domain-specific failure conditions.

### Failure Attribution

A failure is diagnosed at its own layer.

Adapter and implementation failures are not automatically
theoretical doubts.

Failure to establish an assumption does not necessarily
refute a conditional theorem.

A counterexample satisfying a theorem's assumptions
and contradicting its conclusion challenges that theorem
or its formalization.

A failure that bears on a foundation is recorded
in the owning repository's `DOUBTS.md`.

See: [Research Doubts and Open Questions](doubts.md).

## Reporting and Evaluation

Research reports distinguish:

- Definitions and assumptions.
- Mathematical results.
- Observations and evidence.
- Computed results.
- Interpretations.
- Hypotheses.
- Limitations and unresolved questions.

Judgments remain associated with the evidence,
criteria, policies, and assumptions under which
they were established.

Independent evaluations may assess correctness,
conformance, effectiveness, or other declared properties.

Evaluations remain attributed.

An evaluation does not automatically become
a foundational commitment.

Neutral Substrate investigations additionally follow
their declared requirements for interpretive non-commitment.

## Layering

Upstream theories do not mention downstream ones.
Pilots, verification, and tools depend on theories in one direction only.

See: the dependency tables in the organization README.

## Boundaries Index

The boundaries index lists exclusions, standing rules, and
doubts across the repositories.
Each entry carries its source repository, location, and link.
Existing identifiers and statuses are preserved where provided.
Resolved doubts include a one-line resolution.
Status comes from the source heading, such as open or resolved.
A resolved item also carries a one-line resolution.
The index is generated from the repositories, not written by hand.
No item is treated as open without checking its recorded status.

## Retiring Components

A component that fails the admission rule is archived, not deleted.
A component pinned by a frozen record stays resolvable at the pinned commit.

## Session Start

Read the organization README, this charter,
and the boundaries index.

Identify the research direction and investigation
relevant to the proposed work.

Consult the Research Index for existing definitions,
decisions, methods, implementations, and scientific records
relevant to the investigation.

Read any applicable research-specific charter,
experiment registration, and standing rules.

When considering new research directions, consult
Research Horizons for related questions and prior motivations.

Check proposed work against the admission rule
before building it.
