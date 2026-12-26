# Structural Explainability Research Horizons

> What might be investigated next?

Structural Explainability investigates the structures,
mechanisms, constraints, and evidence that support defensible
judgments and useful explanations.

Research frequently reveals questions extending beyond
the investigation that uncovered them.

This document preserves those opportunities for future consideration,
including connections among research directions that might otherwise
develop independently.

A question may remain valuable even when the means to investigate
it are unavailable.

## Related Documents

- [Organization Overview](README.md)
- [Research Index](RESEARCH_INDEX.md)
- [Research Charter](../docs/en/research/charter.md)
- [Shared Foundations and Interoperability](../docs/en/research/foundations.md)
- [Research Doubts and Open Questions](../docs/en/research/doubts.md)

## Purpose

Preserve promising research questions, possibilities,
connections, and directions for exploration.

Inclusion establishes neither scientific validity nor a commitment
to undertake the work.

Research priorities, admission decisions, experimental commitments,
and scientific conclusions are established separately.

## 1. Identity and Individuation

What makes something distinguishable as an entity,
and under what conditions does it remain the same entity?

- Which structures support individuation independently of naming?
- How do identity criteria arise, compete, and change?
- When can multiple identity judgments coexist consistently?
- When does disagreement reflect different criteria?
- When does disagreement reveal insufficient evidence?
- What distinguishes persistence from replacement,
  succession, reconstruction, or duplication?
- How should identity be investigated when entities split,
  merge, disappear, or reappear?
- Can the limits of available identity evidence be established
  independently of a particular matching algorithm?

Related work:

- [Evidence, Correspondence, and Preservation](../docs/en/research/identity.md)
- [IdentityOps](https://github.com/structural-explainability/se-identity-ops)
- [Individuation Comparison](https://github.com/structural-explainability/se-pilot-individuation-comparison)

## 2. Correspondence and Preservation

What survives a transformation, and what evidence establishes
that it survived?

- Which properties can be evaluated only after correspondence
  has been established?
- How sensitive are preservation judgments to the correspondence
  policy used?
- When do independent evidence policies converge or disagree?
- Which judgments become indeterminate after transformation?
- Can information loss be demonstrated through distinct admissible
  sources that produce indistinguishable outputs?
- Which transformations preserve a particular judgment across
  every admissible input?
- How do preservation guarantees compose across multiple
  transformations?
- When does a transformation introduce apparent evidence
  that was absent from its source?

Related work:

- [Correspondence and Preservation](../docs/en/research/identity.md)
- [Software Supply Chain Pilot](https://github.com/structural-explainability/se-pilot-identity-preservation-supply-chain-software)
- [Cryptographic Migration Pilot](https://github.com/structural-explainability/se-pilot-identity-preservation-cryptographic-migration)

## 3. Evidence, Derivation, and Independence

What evidence is sufficient, and how can its limitations
be established?

- When are two observations genuinely independent?
- How does shared derivation affect evidentiary value?
- How should evidence derived through multiple transformation
  paths be evaluated?
- What constitutes circular evidence for a particular judgment?
- How can independence be evaluated at both the evidence-kind
  level and the individual observation level?
- Can the minimum sufficient evidence for a judgment be identified?
- Can the additional evidence needed to resolve an indeterminate
  judgment be identified constructively?
- Which conclusions remain supported when particular observations,
  assumptions, or derivation rules are removed?

Related work:

- [Evidence Registry](../docs/en/research/identity.md#4-evidence-registry)
- [Evidence Derivation](../docs/en/research/identity.md#6-evidence-derivation)
- [Independence](../docs/en/research/identity.md#11-independence)
- [Evidence and Judgment Operations](../docs/en/research/foundations.md#evidence-and-judgment-operations)

## 4. Interpretation and Neutral Substrate

What can be shared across interpretations without prematurely
adopting the commitments of any one interpretation?

- Which referential structures can support incompatible
  attributed interpretations?
- What commitments are unavoidable when constructing a
  shared representation?
- Where does apparently neutral infrastructure introduce
  hidden interpretive assumptions?
- How can interpretations evolve while preserving their
  attribution and historical context?
- Under what conditions can interpretations be compared,
  combined, translated, or challenged?
- Can multiple communities reuse a common substrate while
  retaining independent semantic authority?
- Can existing ontology technologies realize these requirements?

Related work:

- [Neutral Substrate Research Charter](../docs/en/research/charter-neutral-substrate.md)
- [Neutral Substrate Theory](https://github.com/structural-explainability/se-theory-neutral-substrate)

## 5. Mapping and Interoperability

How can independently developed representations communicate
while retaining the information needed to interpret them?

- What is the smallest useful shared representation of correspondence?
- Which information must remain accessible through native representations?
- How can correspondence kinds be distinguished from the
  structures within which correspondences occur?
- How should identifiers, references, expressions, and proof terms
  be represented as correspondence endpoints?
- When does constructing a qualified identifier require interpretation?
- Which correspondences are explicit, implicit, inferred, or derived?
- What information survives translation between mapping standards?
- Under what conditions can correspondence relations be composed?
- Can the limits of a proposed translation be established before
  executing it?

### Emerging investigation cases

| Origin        | Research opportunity                                                                                 |
| ------------- | ---------------------------------------------------------------------------------------------------- |
| SSSOM         | Distinguish parser acceptance, native field checks, and projection completeness.                     |
| MMT           | Distinguish explicit assignments, contextual interpretation, and elaborated mathematical structures. |
| SSSOM and MMT | Investigate the role of enclosing mapping structures and contextual dependencies.                    |
| EDOAL         | Investigate expressive correspondences involving structured entities and relations.                  |
| SE MapSpec    | Investigate the limitations and evolution of shared correspondence representations.                  |

Related work:

- [Mapping Interoperability](../docs/en/research/foundations.md#mapping-interoperability)
- [MapSpec](https://github.com/structural-explainability/se-mapspec)
- [SSSOM Adapter](https://github.com/structural-explainability/se-adapter-sssom)
- [MMT Adapter](https://github.com/structural-explainability/se-adapter-mmt)
- [MapSpec Limitations](https://github.com/structural-explainability/se-adapter-mmt/blob/main/docs/en/mapspec-limitations.md)

## 6. Observation, Completeness, and Verification

What can be established from a representation alone,
and what additional interpretive machinery is required?

- Can an incomplete native construction be completely accounted for?
- How can native omissions be distinguished from information
  lost during parsing or projection?
- What can independent inspection establish about a parser's behavior?
- When do two implementations provide comparable observations?
- When does one implementation provide additional information
  beyond another's observational capabilities?
- Which properties depend on external definitions, imported
  theories, resolution rules, or execution environments?
- How should disagreement among implementations be investigated?
- What conclusions remain justified when verification cannot
  be completed?

Related work:

- [Structural Assurability Pilot](https://github.com/structural-explainability/se-pilot-structural-assurability)
- [MapSpec](https://github.com/structural-explainability/se-mapspec)
- [Shared Foundations and Interoperability](../docs/en/research/foundations.md)

## 7. Mathematical Mechanisms and Discovery

Which mechanisms, constraints, abstractions, and constructions
recur across independently developed mathematics?

### Mechanism identity

- Can a mathematical mechanism be identified through its
  interfaces, constraints, and effects across different constructions?
- Which structural features remain invariant when definitions,
  notation, foundations, or proof strategies change?
- When do superficially different constructions implement
  the same underlying mechanism?
- What evidence would distinguish shared mechanisms from
  coincidental structural similarity?

### Discovery and reuse

- Can computational investigations identify opportunities
  for reuse that have never been explicitly recorded?
- Can existing constructions be recombined into useful
  mechanisms or abstractions?
- Can a mechanism developed in one mathematical domain
  reveal an overlooked construction in another?
- Can recurring obstacles expose a missing abstraction?
- Can differences among independently developed libraries
  reveal alternative assumptions or unnecessary dependencies?
- Can proposed connections generate useful conjectures,
  counterexamples, or new proofs?

### Boundaries and consequences

- Which dependencies are essential to a result?
- Which dependencies arise from implementation choices?
- How do changes in assumptions affect the availability
  of mathematical constructions?
- What makes a discovered connection mathematically useful?
- How can apparent novelty be evaluated against existing
  mathematical knowledge?

Related work:

- [Math Ops](https://github.com/structural-explainability/se-math-ops)
- [Math Ops Methodology](https://github.com/structural-explainability/se-math-ops/blob/main/docs/en/methodology.md)
- [Foundational and Related Theory](README.md#foundational-and-related-theory)

## 8. Explanation and Understanding

What makes an explanation useful, examinable, and defensible?

- Which structures explain why a judgment holds?
- What information would allow another investigator to challenge it?
- Which assumptions are essential to a particular conclusion?
- Can an explanation identify the smallest change that would
  alter a judgment?
- How can competing explanations be compared?
- How should uncertainty, ambiguity, and withheld judgments
  be communicated?
- When does a visualization reveal a mechanism that is difficult
  to recognize from a formal representation alone?
- Can explanations remain useful across audiences with different
  backgrounds and objectives?
- How can source-linked mathematical readings support navigation
  through definitions, types, assumptions, and theorems?
- Can interactive investigations reveal why a formal definition
  accepts or excludes a particular situation?
- Which structural reasoning mechanisms can be embodied in
  reusable, cross-domain illuminators?

Related work:

- [Research Charter](../docs/en/research/charter.md)
- [Visualization](../docs/en/research/identity.md#17-visualization)
- [Structural Assurability Pilot](https://github.com/structural-explainability/se-pilot-structural-assurability)

## 9. Scientific Continuity and Self-Application

Can Structural Explainability support the examination and
evolution of its own scientific record?

- Which research conclusions depend on a particular definition,
  assumption, dataset, implementation, or policy?
- When a dependency changes, which conclusions require reexamination?
- Can the consequences of a change be traced across repositories?
- Can research commitments remain independently executable
  as the surrounding ecosystem evolves?
- How can superseded interpretations remain discoverable
  without being mistaken for current conclusions?
- Can research records expose forgotten decisions, duplicated
  investigations, or opportunities for collaboration?
- Can the research ecosystem identify gaps between its declared
  responsibilities and its actual implementations?
- Can SE mechanisms be evaluated through their application
  to SE itself?

Related work:

- [Scientific Record Preservation](RESEARCH_INDEX.md#2-scientific-record-preservation)
- [Self-Application](../docs/en/research/foundations.md#self-application)
- [Reactive Research](README.md#related-research-reactive-research)
- [SE Manifest Schema](https://github.com/structural-explainability/se-manifest-schema)

## 10. Cross-Domain Investigation

Which findings generalize across independently developed systems?

| Domain                   | Initial investigation opportunities                                             |
| ------------------------ | ------------------------------------------------------------------------------- |
| Software                 | Component correspondence, dependency changes, and SBOM conversion               |
| Cryptographic migration  | Preservation of declared evidence and security-relevant judgments               |
| Data                     | Entity resolution, schema changes, units, and transformations                   |
| Models                   | Model identity, lineage, behavior, and replacement                              |
| Mathematics              | Theorem correspondence, mechanisms, proofs, and reuse                           |
| Knowledge representation | Ontologies, mappings, interpretation, and semantic interoperability             |
| Scientific research      | Evidence, revisions, provenance, and dependent conclusions                      |
| SE ecosystem             | Repository identity, evolving contracts, and scientific continuity              |
| Puzzles                  | Individuation, connectivity, completeness, orientation, and partial observation |
| Energy systems           | Claim settlement and decision sensitivity under uncertain future conditions     |

Questions include:

- Which mechanisms transfer across domains without modification?
- Which require domain-specific semantics?
- Which apparent similarities fail under closer examination?
- Which independent examples challenge the existing abstractions?
- What evidence would justify a claim of cross-domain generality?

## Maintaining Research Horizons

Record a question when it may be useful beyond the investigation
that revealed it.

Include its origin, related work, or motivating observation
when available.

Preserve enough context for another investigator to understand
why the question is worth asking.

When a question becomes a defined investigation,
link to the responsible project or scientific record.

When evidence addresses a question, link to that evidence
and retain any remaining uncertainty.

Concerns about the validity of existing scientific claims
belong in the applicable research doubts register.
