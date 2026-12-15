# Structural Explainability: Evidence, Correspondence, and Preservation

## Purpose

This document establishes shared conceptual foundations
for evidence-based judgments of identity, correspondence,
equivalence, independence, and preservation within
the Structural Explainability research program.

It supports investigations of both transformations
and independently developed entities, structures,
and mechanisms.

It operates within the
[Structural Explainability Research Charter](charter.md).

When an entity is transformed, translated, converted, migrated,
reorganized, or represented differently, determining what survives
requires more than comparing input and output values.

We must establish:

- What entities are being compared.
- What evidence authorizes their correspondence.
- What properties and relationships are expected to survive.
- What constitutes acceptable preservation.
- Whether the evidence used to establish correspondence constrains
  the preservation judgment.
- What conclusions the available evidence supports.
- Where judgment must be withheld.

The objective is to make these judgments explicit, reproducible,
examinable, and explainable.

The next empirical investigation is described in Section 22.

## Cross-Domain Validation

Domain generality must be demonstrated rather than inferred
from domain-neutral terminology.

Shared concepts, policies, and computational operations should
be evaluated in materially different investigation domains.

These should include both transformation-based
and discovery-based correspondence investigations.

Reuse across closely related domains provides useful evidence
of applicability but limited evidence of generality.

Early experiments should include at least one substantially
different domain to expose implicit domain-specific assumptions.

Domain-specific semantics must remain explicit.

Abstractions should accommodate demonstrated differences
without erasing them.

Software bills of materials (SBOMs) provide an initial experimental
domain.

Two research directions share requirements for defensible
evidence-based judgments while investigating distinct
scientific questions:

- Identity Preservation investigates continuity and equivalence
  under transformation.
- Math Ops investigates correspondence and potentially reusable
  mechanisms across constructions.

## Projects

| Repository                      | Strategic role                                                                                                                         |
| ------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------- |
| se-identity-ops                 | Shared computational operations for evidence-based correspondence and identity judgments                                               |
| se-math-ops                     | Discovery and comparison of mathematical mechanisms, constraints, abstractions, structural correspondence, and opportunities for reuse |
| se-identity-preservation-sbom   | Primary empirical investigation and ChainSEC preparation                                                                               |
| se-identity-preservation-cbom   | Cryptographic correspondence, preservation, and legitimate replacement                                                                 |
| se-identity-preservation-data   | Cross-domain validation through data transformations and migrations                                                                    |
| se-identity-preservation-models | Behavioral and functional preservation across model transformations                                                                    |
| se-identity-preservation-proofs | Semantic and logical preservation across formal mathematical representations                                                           |

Identity Ops provides a basis for developing reusable
computational mechanisms.

Math Ops investigates correspondence among mathematical structures
and mechanisms, without requiring shared identifiers or a known
transformation history.

Identity Preservation repositories investigate correspondence
and preservation within particular transformation domains.

Models and Proofs are candidate future investigation domains
and are not yet committed.

Math Ops provides an existing domain for early validation
of non-identifier-based correspondence.

## Responsibilities

| Responsibility                                 | Shared | Domain-specific |
| ---------------------------------------------- | :----: | :-------------: |
| Evidence observation model                     |  Yes   |                 |
| Evidence kind registry schema                  |  Yes   |                 |
| Evidence kind definitions                      |        |       Yes       |
| Evidence comparison and verification semantics |        |       Yes       |
| Derivation rule representation                 |  Yes   |                 |
| Applicable derivation rules                    |        |       Yes       |
| Correspondence policy schema                   |  Yes   |                 |
| Correspondence policy definitions              |        |       Yes       |
| Candidate set operations                       |  Yes   |                 |
| Independence analysis mechanisms               |  Yes   |                 |
| Preservation requirements                      |        |       Yes       |
| Judgment vocabulary                            |  Yes   |                 |
| Domain adapters                                |        |       Yes       |
| Experimental datasets                          |        |       Yes       |
| Scientific record conventions                  |  Yes   |                 |
| Experimental registrations and results         |        |       Yes       |
| Visualization primitives                       |  Yes   |                 |
| Domain-specific visualizations                 |        |       Yes       |

## Architecture

```mermaid
---
config:
  layout: elk
  elk:
    mergeEdges: false
    nodePlacementStrategy: BRANDES_KOEPF
  flowchart:
    curve: linear
---
flowchart TD
    FND("Shared Research Foundations")
    OPS("Identity Ops")
    REC("Scientific Record Standards")

    MATH("Math Ops")
    IDP("Identity Preservation")

    SBOM("SBOM")
    CBOM("CBOM")
    DATA("Data")
    MODELS("Models")
    PROOFS("Proofs")

    MATHE("Mathematical Mechanisms and Correspondence")
    SBOME("SBOM Evidence and Experiments")
    CBOME("CBOM Evidence and Experiments")
    DATAE("Data Evidence and Experiments")
    MODELSE("Model Evidence and Experiments")
    PROOFSE("Proof Evidence and Experiments")

    FND --> OPS
    FND --> REC

    OPS --> MATH & IDP
    REC --> MATH & IDP

    IDP --> SBOM & CBOM & DATA & MODELS & PROOFS

    MATH --> MATHE
    SBOM --> SBOME
    CBOM --> CBOME
    DATA --> DATAE
    MODELS --> MODELSE
    PROOFS --> PROOFSE

    classDef box fill:#e3f1fc,stroke:#b9d8f2,color:#0b4f8a
    classDef future fill:#e3f1fc,stroke:#b9d8f2,color:#0b4f8a,stroke-dasharray:5 5

    class FND,OPS,REC,MATH,IDP,SBOM,CBOM,DATA,MATHE,SBOME,CBOME,DATAE box
    class MODELS,PROOFS,MODELSE,PROOFSE future

    linkStyle default stroke:#999,stroke-width:1px
```

Identity Ops provides a basis for developing reusable
computational mechanisms.

Math Ops investigates mathematical mechanisms, structures,
and correspondence without requiring shared identifiers
or a known transformation history.

Identity Preservation investigates correspondence and
preservation across domain-specific transformations.

Models and Proofs are candidate future domains,
indicated by dashed borders.

Arrows represent conceptual relationships and intended reuse,
not necessarily current software dependencies.

NOTE: Math Ops is a sibling of Identity Preservation,
not a subordinate domain within it.
Proofs remains a distinct potential investigation
within Identity Preservation.
Both can inform and exercise Identity Ops.

### Architectural Requirements

Comparison and verification must both be supported.

| Requirement                     | SBOM example                      | Math Ops example                   |
| ------------------------------- | --------------------------------- | ---------------------------------- |
| Entity-local evidence           | Declared PURL                     | Mathematical invariant             |
| Relational evidence             | Documented component mapping      | Isomorphism witness                |
| Structured evidence             | Component dependency graph        | Operational structure              |
| Context                         | Hash algorithm and artifact scope | Definitions, axioms, assumptions   |
| Comparison                      | Canonical identifier equality     | Structural or semantic equivalence |
| Verification                    | Recompute an artifact digest      | Verify a mathematical obligation   |
| Multiple valid mappings         | Duplicate component occurrences   | Structural symmetries              |
| Partial correspondence          | Incomplete component inventory    | Shared substructure                |
| Independent property assessment | PURL retention                    | Additional operational properties  |
| Counterevidence                 | Incompatible artifact evidence    | Mathematical counterexample        |

## Operations

Overview of the judgment pipeline. Section 3 shows the same pipeline in detail.

```mermaid
---
config:
  layout: elk
  elk:
    mergeEdges: false
    nodePlacementStrategy: BRANDES_KOEPF
  flowchart:
    curve: linear
---
flowchart TD
SBOMR("SBOM representations")
CBOMR("CBOM representations")
DATAR("Data representations")

    SBOMA("SBOM adapter")
    CBOMA("CBOM adapter")
    DATAA("Data adapter")
    MATHA("Math Ops adapter")
    REG("Domain-specific registries")

    OBS("Evidence observations")
    POL("Declared policies")
    OPS("Shared judgment operations")

    COR("Correspondence")
    IND("Independence")
    PRE("Preservation")
    REC("Scientific record")

    SBOMR --> SBOMA
    CBOMR --> CBOMA
    DATAR --> DATAA
    MATHR --> MATHA

    SBOMA --> OBS
    CBOMA --> OBS
    DATAA --> OBS
    MATHA --> OBS
    REG --> OBS
    REG --> IND

    OBS --> OPS
    POL --> OPS

    OPS --> COR
    OPS --> IND
    OPS --> PRE

    COR -->|authorized| PRE
    COR --> REC
    IND --> REC
    PRE --> REC

    classDef box fill:#e3f1fc,stroke:#b9d8f2,color:#0b4f8a
    class SBOMR,CBOMR,DATAR,MATHR,SBOMA,CBOMA,DATAA,MATHA,REG,OBS,POL,OPS,COR,IND,PRE,REC box
    linkStyle default stroke:#999,stroke-width:1px

```

## 1. The Fundamental Distinction: C vs P

Two questions must be kept separate.

### Correspondence

What authorizes us to treat an input entity and an output entity
as corresponding entities?

### Preservation

Given an authorized correspondence, what properties, relationships,
or structures remain equivalent under transformation?

These are distinct judgments with distinct evidentiary requirements.

A successful correspondence judgment does not establish preservation.

An unsuccessful correspondence judgment does not establish loss
of identity.

```mermaid
flowchart TD
    A[Input representation] --> C[Correspondence evaluation]
    B[Output representation] --> C
    E[Correspondence evidence] --> C
    CP[Correspondence policy] --> C

    C --> J{Correspondence authorized?}

    J -->|Yes| P[Preservation evaluation]
    J -->|No| U[Withhold preservation judgment]

    T[Preservation target] --> P
    PP[Preservation policy] --> P

    P --> V[Preservation judgment]
```

Schema validity, correspondence, and preservation should not be
conflated.

A representation may be valid while failing to preserve information.

Two representations may contain the same entities while failing
to preserve relationships between those entities.

## 2. Supporting Principles

### 2.1 Correspondence and preservation are separate

Correspondence establishes which entities may legitimately be compared.

Preservation establishes whether specified properties or relationships
remain equivalent across that correspondence.

Neither judgment substitutes for the other.

### 2.2 Evidence has declared meaning

Each evidence kind declares:

- What it identifies or describes.
- How observations of that kind are compared.
- What applicable scheme or verification context it requires.
- What scope it requires.
- Under what conditions comparison is meaningful.

Unknown information remains unknown.

The absence of declared scope does not authorize the investigator
to infer a convenient scope.

### 2.3 Evidence relates to other evidence

Evidence may be derived from other evidence.

Derivation:

- Is directed.
- May be conditional.
- May require multiple inputs.
- May lose information.
- May preserve only selected distinctions.
- May introduce dependencies between subsequent judgments.

These relationships must be represented explicitly.

### 2.4 Independence is a relation

Independence is not an intrinsic property of an identifier
or evidence kind.

It is a relation between the evidence used to establish correspondence
and the property being evaluated for preservation.

Independence is evaluated at two levels:

- Registry level: what could be derived.
- Observation level: what actually was derived, where known.

Independence is conditional on the declared model, available provenance,
and applicable policies.

### 2.5 Policies are explicit and versioned

Correspondence and preservation policies are declared independently.

Policies may be varied deliberately to investigate the consequences
of different evidentiary assumptions.

Each result retains enough information to reconstruct its judgment,
including the evidence and policy versions used.

### 2.6 Judgment has explicit limits

A scientifically defensible system must be able to abstain.

The absence of sufficient evidence is itself an informative result.

An unresolved correspondence does not establish that identity was lost.

An undetermined preservation judgment does not establish a violation.

Unknown must not silently become false, true, or equivalent.

### 2.7 Correspondence does not require identifiers

Identifiers constitute one kind of correspondence evidence.

Correspondence may also be supported by structural, functional,
behavioral, semantic, constructive, relational, or provenance-based
evidence.

Evidence may consist of observations about individual entities
or witnesses concerning relationships between entities.

A correspondence witness may include a mapping, construction,
proof, verified certificate, or other justification.

Shared identifiers are not required.

Correspondence at one level of abstraction does not establish
identity or equivalence at every other level.

The relevant entity level, scope, semantics, assumptions, and
strength of the correspondence judgment must be declared.

### 2.8 Correspondence does not require a transformation history

Correspondence may be investigated between entities that are
related by a known transformation or between independently
developed entities.

Transformation-based investigations examine what survives
a transformation.

Discovery-based investigations examine whether entities,
constructions, or mechanisms exhibit corresponding structures,
properties, or behavior.

A correspondence may be discovered without establishing a
historical or causal relationship between its subjects.

The distinction between correspondence, equivalence, identity,
and historical continuity must remain explicit.

Shared correspondence operations may support both kinds
of investigation.

## 3. Conceptual Architecture

### Process

Detail of the pipeline shown in the Operations overview.

```mermaid
flowchart TD
    A[Domain representations] --> B[Evidence extraction]

    R[Evidence registry] --> B
    B --> O[Evidence observations]

    R --> D[Derivation model]
    O --> Q[Observation provenance]

    D --> I[Independence analysis]
    Q --> I

    O --> C[Correspondence evaluation]
    CP[Correspondence policy] --> C

    C --> P[Preservation evaluation]
    PP[Preservation policy] --> P

    CP --> I
    PP --> I

    I --> J[Qualified judgment]
    P --> J
    C --> J

    J --> S[Scientific record]
    S --> V[Analysis and visualization]
```

These are conceptual responsibilities.

They do not necessarily require separate repositories, packages,
services, or software modules.

Implementation boundaries should emerge from demonstrated requirements
and reuse rather than architectural speculation.

## 4. Evidence Registry

An identifier kind is a registry entry describing the semantics
and requirements of an identification mechanism.

More generally, an evidence kind may describe information that supports
a judgment without itself being an identifier.

Identifiers are one mechanism for supporting correspondence.
They are not a prerequisite for it.

Each evidence kind should declare the following.

| Declaration   | Purpose                                                                    |
| ------------- | -------------------------------------------------------------------------- |
| Kind          | Stable name for the evidence kind                                          |
| Semantics     | What the evidence identifies or describes                                  |
| Entity level  | Artifact, package, occurrence, release, relationship, etc.                 |
| Comparison    | How equivalence is evaluated                                               |
| Normalization | Permitted representational normalization                                   |
| Scheme        | Required standard, algorithm, or applicable scheme or verification context |
| Scope         | Context within which comparison is meaningful                              |
| Requirements  | Conditions for admissibility                                               |
| Derivations   | Relationships to other evidence kinds                                      |
| Limitations   | Known restrictions on interpretation                                       |

Evidence kinds are not restricted to identifiers or scalar values.

An evidence kind may describe:

- An observation about an entity.
- A relationship among entities.
- A structured representation.
- A mathematical invariant.
- An operational or behavioral signature.
- A correspondence mapping.
- A constructive witness.
- A proof or verified certificate.
- A counterexample.

Each evidence kind declares its applicable subject types,
evidence representation, interpretation, comparison or
verification semantics, contextual requirements, and limitations.

An identification scheme is required only where applicable.

Evidence concerning relationships between entities need not
be reducible to independently observed attributes of those entities.

### Example evidence kinds

The following examples are illustrative and require domain-specific
semantic definitions.

| Evidence kind           | Evidentiary meaning and scope             |
| ----------------------- | ----------------------------------------- |
| Content hash            | Particular artifact content               |
| Package URL             | Software package                          |
| Name and version        | Named release under specified conventions |
| CPE                     | Product or platform                       |
| Certificate fingerprint | Certificate artifact                      |
| Document reference      | Entity within a document                  |
| Persistent record key   | Record within an identification regime    |
| Provenance assertion    | Origin or derivation                      |
| Relationship            | Association between entities              |
| Trusted mapping         | Declared correspondence between entities  |

These evidence kinds are not interchangeable.

A package, a binary artifact, and an occurrence of that binary
in an inventory may represent different entity levels.

Evidence sufficient to establish equivalence at one level
may be insufficient at another.

## 5. Evidence Observations and Witnesses

The registry defines evidence kinds.

An evidence item records an observation, assertion,
construction, witness, or other information relevant
to a judgment.

Evidence may concern an individual entity,
multiple entities, relationships, or structures.

A general conceptual evidence item is:

$$
e = (k, S, w, L, \Gamma, \pi)
$$

where:

- $k$ is the evidence kind.
- $S$ is the collection of subjects to which the evidence pertains.
- $w$ is the evidence payload or witness.
- $L$ records evidence locations or references, where applicable.
- $\Gamma$ records the applicable context, assumptions,
  scheme, scope, and verification requirements.
- $\pi$ records the evidence provenance.

The payload may contain a scalar value,
structured representation, relationship, mapping,
mathematical expression, proof, certificate,
or counterexample.

Subject references identify the entities being examined.

They need not themselves constitute correspondence evidence.

A conventional identifier observation is a specialization
of this general model.

It may be represented as:

$$
e_{\mathrm{obs}} = (k, v, l, s, q, \pi)
$$

where:

- $k$ is the evidence kind.
- $v$ is the observed value.
- $l$ is the observation location.
- $s$ is the applicable scheme.
- $q$ is the identification scope.
- $\pi$ is the observation provenance.

The general model accommodates both independently observed
attributes and evidence constructed about relationships
between entities.

The applicable evidence kind determines how its payload
is interpreted, compared, or verified.

Additional attributes may be required for particular domains.

Example:

```toml
kind = "content_hash"
value = "..."
location = "components[14].hashes[0]"
scheme = "SHA-256"
scope = "unknown"
provenance = "declared_in_source_document"
```

The observation says that a hash was declared in a document.

It does not establish that:

- The hash was independently computed.
- The hash refers to a binary rather than a source archive.
- The declared value is correct.
- Another occurrence with the same hash represents the same entity
  at the level being investigated.

These distinctions must remain explicit.

## 6. Evidence Derivation

Evidence kinds may have derivational relationships.

For example, a Package URL may contain information from which
a package name, version, namespace, or ecosystem can be extracted.

The reverse derivation may require additional information.

```mermaid
flowchart TD
    P[PURL] --> E[Ecosystem]
    P --> N[Namespace]
    P --> M[Name]
    P --> V[Version]
    P --> Q[Qualifiers]
    P --> S[Subpath]

    E --> R[Conditional reconstruction]
    N --> R
    M --> R
    V --> R
    Q --> R
    S --> R

    R -.-> P2[Reconstructed PURL]
```

This diagram is illustrative.

Some PURL fields are optional, and reconstruction requires the
appropriate information and scheme-specific rules.

### 6.1 Derivation rules

A derivation rule may be represented as:

$$
d: \{k_1, k_2, \ldots, k_n\}
\xrightarrow{\phi}
k_t
$$

where:

- $k_1, \ldots, k_n$ are required input evidence kinds.
- $k_t$ is the resulting evidence kind.
- $\phi$ specifies the conditions under which derivation is valid.

A derivation rule should declare:

- Required inputs.
- Output kind.
- Preconditions.
- Applicable schemes and scopes.
- Transformation semantics.
- Information loss.
- Reversibility, where established.

An ordinary directed graph can represent simple one-input derivations.

Multi-input derivations require additional structure, such as
directed hyperedges or explicit inference rules.

### 6.2 Derivation closure

Given evidence kinds $E$ and a set of applicable derivation rules $D$,
define the derivation closure:

$$
\operatorname{Cl}_D(E)
$$

as the set containing $E$ and all evidence kinds derivable from $E$
through applicable rules.

For example:

$$
E = \{\text{PURL}\}
$$

might yield:

$$
\operatorname{Cl}_D(E)
=
\{
\text{PURL},
\text{Name},
\text{Version},
\text{Ecosystem}
\}
$$

subject to the availability of those fields and applicable rules.

Closure computation must respect multi-input requirements,
conditions, and scope compatibility.

Simple graph reachability may otherwise overstate what is derivable.

## 7. Transformation Model

Let the input and output representations be attributed graphs:

$$
G_{\mathrm{in}}
=
(V_{\mathrm{in}}, E_{\mathrm{in}}, A_{\mathrm{in}})
$$

$$
G_{\mathrm{out}}
=
(V_{\mathrm{out}}, E_{\mathrm{out}}, A_{\mathrm{out}})
$$

where:

- $V$ contains entities or occurrences.
- $E$ contains relationships.
- $A$ contains attributes and observations.

A transformation is represented as:

$$
\tau: G_{\mathrm{in}} \rightarrow G_{\mathrm{out}}
$$

The transformation may alter:

- Representation.
- Serialization.
- Entity ordering.
- Document-local references.
- Attributes.
- Relationships.
- Granularity.
- Entity multiplicity.
- Available identification evidence.

A transformation need not preserve every property.

The relevant preservation requirements must be declared.

NOTE: Attributed graphs are one useful representation,
not a mandatory representation of every domain.

## 8. Correspondence

NOTE: Eligible candidate pairs should be distinguished
from authorized correspondences.
A pair satisfying a comparison predicate is not necessarily
authorized when global constraints or ambiguity apply.

Let $C$ be a declared correspondence policy.

The policy specifies what evidence is admissible and what conditions
authorize a correspondence judgment.

The resulting correspondence relation is:

$$
R_C
\subseteq
V_{\mathrm{in}} \times V_{\mathrm{out}}
$$

For an input occurrence $x$, define the candidate set:

$$
M_C(x)
=
\{
y \in V_{\mathrm{out}}
:
C(x,y)
\}
$$

For a policy requiring exactly one eligible target candidate:

$$
|M_C(x)| = 1
$$

authorizes a correspondence under that policy.

Authorization is relative to the policy.

It is not independent proof of ground-truth identity.

### 8.1 Correspondence outcomes

Possible outcomes include:

| Outcome               | Meaning                                                      |
| --------------------- | ------------------------------------------------------------ |
| Authorized            | Correspondence satisfies the declared policy                 |
| Ambiguous             | Multiple eligible correspondences remain                     |
| No matching target    | Admissible evidence exists but establishes no eligible match |
| No source anchor      | Required source evidence is unavailable                      |
| Incompatible evidence | Available evidence cannot validly be compared                |
| Conflicting evidence  | Admissible observations support incompatible conclusions     |
| Undetermined          | Available information is insufficient for judgment           |

The first four outcomes
(Authorized, Ambiguous, No matching target, No source anchor)
correspond to the existing Freeze 04 statuses
(authorized, ambiguous, no_matching_target, no_source_anchor).

Incompatible evidence, Conflicting evidence, and Undetermined are
proposed extensions that are not part of Freeze 04.
Each requires a declared definition before use.

A unique candidate for each source occurrence does not necessarily
establish a globally one-to-one mapping.

Some investigations may require reciprocal uniqueness,
injectivity, bijectivity, or other structural constraints.

Other transformations may legitimately merge, split, or duplicate
representational entities.

### 8.2 Constructive and structural correspondence

Correspondence need not be established by comparing identifiers
or independently observed attribute values.

A correspondence policy may instead construct or evaluate
a candidate mapping between entities or structures.

Let two structures be:

$$
\mathcal A = (X,\mathcal O_A)
$$

$$
\mathcal B = (Y,\mathcal O_B)
$$

where the operation families describe relevant aspects
of the structures.

A candidate mapping is:

$$
f:X\rightarrow Y
$$

For corresponding binary operations, a correspondence
criterion may require:

$$
f(a\star_A b)=f(a)\star_B f(b)
$$

for all applicable operands.

```mermaid
flowchart TD
    A["Structure A"] --> M["Candidate mapping"]
    B["Structure B"] --> M

    M --> W["Construct or obtain witness"]
    W --> E["Evaluate declared obligations"]

    C["Correspondence policy"] --> E
    G["Context and assumptions"] --> E

    E --> J{"Correspondence authorized?"}

    J -->|Yes| R["Qualified correspondence"]
    J -->|No| U["Unestablished correspondence"]
    J -->|Multiple candidates| A2["Ambiguous correspondence"]
```

Different investigations may require different mappings,
relations, abstractions, or verification obligations.

An isomorphism, homomorphism, simulation, equivalence proof,
or other witness authorizes only the correspondence claims
supported by its declared semantics.

Correspondence criteria must not silently promote partial
structural agreement to unrestricted identity.

Properties required or entailed by correspondence authorization
must be considered when evaluating independence of subsequent
property judgments.

## 9. Correspondence Policy Composition

Let:

$$
M_e(x)
$$

denote the set of candidates supported by evidence kind $e$.

Different policies may combine these sets differently.

### Union

Accept candidates supported by at least one selected evidence kind.

$$
M_{\mathrm{any}}(x)
=
\bigcup_{e \in E} M_e(x)
$$

### Intersection

Require support from every selected evidence kind.

$$
M_{\mathrm{all}}(x)
=
\bigcap_{e \in E} M_e(x)
$$

### Threshold

Require support from at least $k$ selected evidence kinds.

$$
M_k(x)
=
\left\{
y:
\sum_{e \in E}
\mathbf{1}[y \in M_e(x)]
\geq k
\right\}
$$

### Exclusion

Remove candidates contradicted by specified evidence.

$$
M_{\mathrm{eligible}}(x)
=
M_{\mathrm{supported}}(x)
\setminus
M_{\mathrm{excluded}}(x)
$$

### Ordered fallback

Evaluate criteria in a declared order, with explicitly specified
conditions permitting movement to the next criterion.

Ordered fallback must distinguish between:

- Evidence unavailable.
- Evidence incompatible.
- No match.
- Multiple matches.
- Contradictory evidence.

These conditions are not equivalent.

### Example

```mermaid
flowchart LR
    S[Source occurrence]

    S --> N[Name and version]
    S --> H[Content hash]
    S --> P[PURL]

    N --> A[Candidate A]
    N --> B[Candidate B]
    N --> C[Candidate C]

    H --> B
    H --> D[Candidate D]

    P --> B
    P --> C
```

In this example:

| Policy           | Candidates |
| ---------------- | ---------- |
| Name and version | A, B, C    |
| Content hash     | B, D       |
| PURL             | B, C       |
| Any of the three | A, B, C, D |
| All three        | B          |
| At least two     | B, C       |

Combining evidence changes the resulting correspondence judgments.

Whether those changes improve correctness is an empirical question.

Multiple observations derived from the same assertion must not
automatically be treated as independent corroboration.

## 10. Preservation

Let $T$ be a preservation target.

Let $\sim_T$ denote the equivalence criterion appropriate to
that target.

For an authorized correspondence $(x,y)$, evaluate:

$$
P_T(x,y)
=
\left[
T_{\mathrm{in}}(x)
\sim_T
T_{\mathrm{out}}(y)
\right]
$$

The preservation policy specifies what equivalence means.

Depending on the target, preservation may require:

- Literal equality.
- Canonical equality.
- Semantic equivalence.
- Structural equivalence.
- Behavioral equivalence.
- Numerical agreement within a declared tolerance.
- Information retention.
- Retention in a required location.
- Continued usability by a specified consuming system.

The presence of information somewhere in an output representation
does not necessarily establish that it remains operationally usable.

### 10.1 Preservation outcomes

Possible outcomes include:

| Outcome         | Meaning                                                    |
| --------------- | ---------------------------------------------------------- |
| Preserved       | Declared preservation criterion satisfied                  |
| Dropped         | Required information is absent                             |
| Relocated       | Information survives outside a required location           |
| Altered         | Information changed incompatibly                           |
| Unanchorable    | Required correspondence could not be authorized            |
| Underdetermined | Preservation cannot be established from available evidence |
| Not applicable  | Preservation requirement does not apply                    |
| Unsupported     | Evaluation capability is unavailable                       |

The Freeze 04 status codes
(PRESERVED, VIOLATED_DROPPED, VIOLATED_RELOCATED,
VIOLATED_ALTERED, UNANCHORABLE, UNDERDETERMINED,
NOT_APPLICABLE, UNSUPPORTED) correspond one to one to these outcomes
and remain the recorded codes.

These outcomes describe the result of an investigation
under declared policies.

They do not automatically establish practical harm.

Operational consequences require their own evidence.

## 11. Independence

Independence is a relation between correspondence evidence
and a preservation target.

The central concern is that the correspondence criterion
may constrain, predetermine, or conceal the outcome
of the preservation investigation.

### 11.1 Direct dependency

Consider an experiment that:

1. Matches components using PURL equality.
2. Evaluates whether the matched components have equal PURLs.

PURL equality is already required for inclusion
in the evaluated population.

The experiment cannot establish unconditional PURL value preservation.

It can establish certain conditional results, such as:

- PURL preservation among successfully matched components.
- Whether matching PURLs occupy the required locations.
- Preservation of other independently assessable properties.

### 11.2 Derivational dependency

Dependency can also arise indirectly.

Suppose correspondence uses a package name derived from a PURL.

Evaluating name preservation is then constrained by the
correspondence evidence.

Conversely, matching on package name and version may constrain
part of a PURL preservation judgment without determining
the entire PURL.

The direction and information content of derivation matter.

### 11.3 Initial formal rule

Let $E_C$ denote the evidence kinds used by correspondence policy $C$.

A necessary registry-level condition for structural independence
is that the preservation target is not directly selected
or derivable from those evidence kinds:

$$
T \notin \operatorname{Cl}_D(E_C)
$$

A second registry-level condition addresses reverse derivation.
The correspondence evidence must not be derivable from the target:

$$
E_C \cap \operatorname{Cl}_D(\{T\}) = \emptyset
$$

For example, name and version are derivable from a PURL.
Matching on name and version while evaluating PURL preservation
violates this condition, although the PURL is not in
$\operatorname{Cl}_D(E_C)$.

Together these conditions remain insufficient to establish independence.

Additional dependencies may arise when:

- Correspondence evidence is derived from the preservation target.
- Correspondence evidence constrains a projection of the target.
- Evidence and target share a derivational source.
- Comparison semantics impose additional constraints.
- A fallback policy conditionally uses the preservation target.
- Actual observations have shared or dependent provenance.

The analysis must therefore consider both derivation directions,
partial information, shared derivations, and applicable conditions.

NOTE: Kind-level derivation conditions
should be treated as conservative dependency checks,
rather than universally necessary conditions
for predicate-level independence.
Derivable information does not necessarily
determine the property being investigated.
For example, distinguishing PURL **value** preservation
from PURL **location** preservation
illustrates why the precise predicate matters.

### 11.4 Predicate-level dependency

Let:

$$
C(x,y)
$$

denote satisfaction of the correspondence criterion.

Let:

$$
P_T(x,y)
$$

denote satisfaction of the preservation criterion.

Let $\Gamma$ represent declared background constraints.

If:

$$
\Gamma \models
C(x,y) \Rightarrow P_T(x,y)
$$

then the preservation predicate is entailed by the correspondence
criterion under those constraints.

Consequently, observing preservation among authorized
correspondences cannot independently establish the entailed claim.

Partial dependency may occur when the correspondence criterion
entails only a projection or subproperty of the preservation target.

This analysis depends on the actual comparison predicates,
not merely the names of evidence kinds.

For example, requiring PURL value equality does not necessarily
entail preservation of PURL location.

### 11.5 Independence classifications

| Classification | Interpretation                                                |
| -------------- | ------------------------------------------------------------- |
| Direct         | Preservation target participates directly in correspondence   |
| Derivational   | A declared information dependency constrains the judgment     |
| Independent    | No relevant dependency is identified under the declared model |
| Unknown        | Available semantics or provenance are insufficient            |

These classifications are proposed starting points.

Additional reason codes may distinguish:

- Complete entailment.
- Partial entailment.
- Reverse derivation.
- Shared derivation.
- Conditional dependency.
- Unknown provenance.

Structural independence under a declared model does not establish
statistical independence or independently verified provenance.

## 12. Registry-Level and Observation-Level Independence

The registry describes possible derivations.

Observation provenance describes actual derivations, where known.

For example, two name observations may have identical values
but different origins.

```mermaid
flowchart TD
    PM[Package manager] --> N1[Declared name observation]
    P[PURL observation] --> N2[Derived name observation]

    N1 --> K[Evidence kind: Name]
    N2 --> K

    N1 --> I1[Provenance evaluation]
    N2 --> I2[Provenance evaluation]

    I1 --> J1[Potentially separate evidence source]
    I2 --> J2[Known dependency on PURL]
```

Both observations have the same evidence kind.

Their evidentiary relationships may differ substantially.

### Registry-level analysis

Performed before executing an experiment.

Determines:

- Potential derivational dependencies.
- Scheme compatibility requirements.
- Scope compatibility requirements.
- Potential methodological circularity.
- Conditions requiring observation-level evaluation.

### Observation-level analysis

Performed using the actual observations and available provenance.

Determines:

- Which evidence was actually used.
- Which derivations actually occurred.
- Whether the required conditions were satisfied.
- Whether dependencies remain unresolved.

Where provenance is insufficient, the result remains unknown.

### Proposed evaluation process

```mermaid
flowchart TD
    C[Correspondence policy] --> R[Registry-level analysis]
    T[Preservation target] --> R
    D[Declared derivations] --> R

    R --> S[Potential dependency classification]

    S --> O[Observation-level analysis]
    E[Actual evidence used] --> O
    P[Observation provenance] --> O

    O --> J{Qualified independence judgment}

    J --> A[Direct]
    J --> B[Derivational]
    J --> F[Independent under declared model]
    J --> U[Unknown]
```

The registry and observation-level classifications should both
be retained.

An observation-level judgment may refine a potential registry-level
dependency without discarding the original analysis.

## 13. Generated Experimental Design

The evidence registry and declared policies provide the basis
for generating an experiment grid.

Let:

$$
\mathcal{C}
=
\{C_1,C_2,\ldots,C_m\}
$$

be the set of correspondence policies.

Let:

$$
\mathcal{T}
=
\{T_1,T_2,\ldots,T_n\}
$$

be the set of preservation targets.

Let:

$$
\mathcal{D}
=
\{D_1,D_2,\ldots,D_r\}
$$

be the set of datasets or transformation conditions.

The candidate experiment space is:

$$
\mathcal{X}
=
\mathcal{C}
\times
\mathcal{T}
\times
\mathcal{D}
$$

Each experimental cell receives an independence classification:

$$
I(C_i,T_j,D_k)
$$

with subsequent refinement based on actual observations.

```mermaid
flowchart TD
    R[Evidence registry] --> G[Experiment generator]
    C[Correspondence policies] --> G
    T[Preservation targets] --> G
    D[Datasets and transformations] --> G

    G --> A[Candidate experimental cells]

    A --> I[Independence analysis]
    A --> F[Feasibility analysis]

    I --> Q[Qualified experiment grid]
    F --> Q

    Q --> E[Selected experimental conditions]
    E --> X[Experiment execution]
    X --> S[Scientific record]
```

### Illustrative experiment matrix

| Correspondence evidence | PURL value | Name | Hash value | Dependency |
| ----------------------- | ---------- | ---- | ---------- | ---------- |
| PURL                    | D          | P    | I          | I          |
| Name and version        | P          | D    | I          | I          |
| Content hash            | I          | I    | D          | I          |
| PURL and hash           | D          | P    | D          | I          |
| Unknown provenance      | U          | U    | U          | U          |

Legend:

- D: Direct dependency.
- P: Potential derivational dependency.
- I: Independent under the simplified declared model.
- U: Unknown.

This matrix is illustrative, not a computed or empirical result.

Actual classifications require declared semantics, applicable
derivation rules, comparison predicates, and observation provenance.

### Feasibility and independence are separate

An experimental cell may be:

- Independent but infeasible because evidence is unavailable.
- Dependent but useful for a conditional investigation.
- Independent and feasible.
- Unknown pending additional information.

Dependent experiments should not necessarily be discarded.

Their conclusions must be qualified appropriately.

Automatically generating the experiment space does not imply
that every possible experiment must be executed.

Experimental selection remains a scientific decision.

## 14. Controlled Perturbation

Registry analysis predicts potential dependencies.

Provenance analysis investigates actual dependencies.

Controlled perturbation examines their consequences.

Given independently established ground-truth correspondence,
modify a preservation target while holding that correspondence fixed.

Then evaluate how different correspondence policies respond.

```mermaid
flowchart TD
    A[Baseline representation] --> B[Controlled transformation]

    B --> C[Preserved target]
    B --> D[Dropped target]
    B --> E[Relocated target]
    B --> F[Altered target]

    C --> G[Apply correspondence policies]
    D --> G
    E --> G
    F --> G

    H[Independent ground-truth mapping] --> I[Evaluate judgments]
    G --> I

    I --> J[Measure correspondence sensitivity]
    I --> K[Measure preservation detection]
    I --> L[Measure concealed failures]
```

### Example: target-dependent matching

Suppose an input contains a PURL.

A controlled transformation removes that PURL while preserving
the underlying artifact and independently recorded correspondence.

| Correspondence policy                   | Potential result                      |
| --------------------------------------- | ------------------------------------- |
| PURL equality                           | Correspondence becomes unestablished  |
| Admissible independent content evidence | Correspondence remains established    |
| PURL and hash required                  | Correspondence becomes unestablished  |
| PURL or hash                            | Correspondence may remain established |

The missing PURL may therefore become undetectable to a preservation
evaluator that considers only PURL-matched occurrences.

The relevant phenomenon is not specific to PURLs.

A provisional name for this phenomenon is:

**Correspondence sensitivity to target perturbation.**

### Correspondence retention

Let $R^*$ be independently established ground-truth correspondence.

Let $R_C$ be the correspondence produced under baseline conditions.

Let $R_C^\delta$ be the correspondence produced after perturbation.

Define the set of originally correct correspondences:

$$
B_C = R_C \cap R^*
$$

Correspondence retention under perturbation is:

$$
\rho_C(\delta)
=
\frac{
|B_C \cap R_C^\delta|
}{
|B_C|
}
$$

when the denominator is nonzero and the perturbation does not
change the ground-truth correspondence.

A low value indicates sensitivity to the perturbation.

It does not, by itself, establish that the correspondence
policy is inappropriate for every purpose.

### Preservation failure detection

Let $F_T^*$ be the independently established set of preservation
failures introduced by a controlled perturbation.

Let $\widehat{F}_{C,T}$ be the failures detected by the investigation.

Detection recall is:

$$
\operatorname{Recall}_{C,T}
=
\frac{
|\widehat{F}_{C,T} \cap F_T^*|
}{
|F_T^*|
}
$$

when the denominator is nonzero.

The denominator should include failures for which the correspondence
policy abstains.

Otherwise, the investigation may exclude the failures that its
correspondence criterion makes difficult to detect.

## 15. Structural Preservation

Preservation targets need not be individual attributes.

They may include relationships and larger structures.

Consider the following transformation.

```mermaid
flowchart LR
    subgraph Input
        A1[A] --> B1[B]
        A1 --> C1[C]
        B1 --> D1[D]
        C1 --> D1
    end

    subgraph Output
        A2[A] --> B2[B]
        A2 --> C2[C]
        B2 --> D2[D]
        C2 -. Missing relationship .-> D2
    end
```

Every entity may be preserved.

Every identifier may be preserved.

The dependency structure is nevertheless altered.

Let an input relationship be:

$$
(x_i,r,x_j)
\in E_{\mathrm{in}}
$$

where $r$ denotes relationship semantics.

Let authorized correspondences establish:

$$
(x_i,y_i) \in R_C
$$

and:

$$
(x_j,y_j) \in R_C
$$

Relationship preservation requires an equivalent relationship:

$$
(y_i,r',y_j)
\in E_{\mathrm{out}}
$$

such that:

$$
r \sim_E r'
$$

where $\sim_E$ specifies relationship equivalence.

For an investigation requiring direct edge preservation,
an equivalent path through intermediate entities may be insufficient.

For an investigation requiring reachability preservation,
that path may be acceptable.

The preservation requirement must be explicit.

Potential structural preservation targets include:

- Dependency relationships.
- Containment relationships.
- Provenance chains.
- Cryptographic dependencies.
- Reachability.
- Ordering constraints.
- Cardinality.
- Multiplicity.
- Functional relationships.
- Graph topology.
- Mathematical invariants.

## 16. Policy Evaluation

Correspondence policies should be evaluated empirically rather
than ranked solely through intuition.

Different policies may offer different trade-offs.

### Example criteria

| Criterion          | Potential advantage                   | Potential limitation                            |
| ------------------ | ------------------------------------- | ----------------------------------------------- |
| Name and version   | Availability and simplicity           | Collisions and naming variations                |
| Package identifier | Package-aware semantics               | Missing or altered identification evidence      |
| Content hash       | Evidence of artifact-content equality | Scope, availability, and occurrence ambiguity   |
| Combined evidence  | Additional constraints                | Reduced coverage or dependent corroboration     |
| Structural context | Richer relational evidence            | Complexity and sensitivity to structural change |
| Trusted mapping    | Explicit correspondence assertion     | Trust and mapping availability                  |

These are hypotheses about potential advantages and limitations.

Actual effectiveness must be investigated.

### Evaluation dimensions

| Dimension               | Question                                                   |
| ----------------------- | ---------------------------------------------------------- |
| Viability               | Can the policy be executed with available evidence?        |
| Coverage                | How many occurrences receive an authorized correspondence? |
| Correctness             | How often are authorized correspondences correct?          |
| Ambiguity               | How often do multiple candidates remain?                   |
| Abstention              | How often must the policy withhold authorization?          |
| Robustness              | How sensitive is correspondence to transformation?         |
| Independence            | Does correspondence constrain the preservation judgment?   |
| Detection effectiveness | How many actual preservation failures are identified?      |
| Explainability          | Can individual judgments be reconstructed and understood?  |
| Computational cost      | What resources does evaluation require?                    |
| Practical relevance     | Do the evaluated conditions occur in contemporary systems? |

### Coverage

For a declared input population $V_{\mathrm{in}}$:

$$
\operatorname{Coverage}(C)
=
\frac{
|\{x \in V_{\mathrm{in}} :
x \text{ receives authorized correspondence}\}|
}{
|V_{\mathrm{in}}|
}
$$

### Correspondence precision

Given independently established ground-truth correspondence $R^*$:

$$
\operatorname{Precision}(C)
=
\frac{|R_C \cap R^*|}{|R_C|}
$$

### Correspondence recall

$$
\operatorname{Recall}(C)
=
\frac{|R_C \cap R^*|}{|R^*|}
$$

Metrics with zero denominators remain undefined.

Precision and recall require sufficiently established ground truth.

Coverage, ambiguity, and abstention can be measured without
complete ground truth.

Agreement between correspondence policies is informative,
but agreement alone does not establish correctness.

## 17. Visualization

Visualization should expose the structure of judgments,
not merely summarize their outcomes.

Potential visualizations include:

- Input-output correspondence maps.
- Candidate correspondence graphs.
- Evidence derivation graphs.
- Independence matrices.
- Policy comparison matrices.
- Before-and-after dependency graphs.
- Individual occurrence histories.
- Policy transition diagrams.
- Perturbation sensitivity plots.
- Preservation outcome distributions.
- Evidence availability by producer or transformation.

### Correspondence visualization

```mermaid
flowchart LR
    subgraph Source
        A[Occurrence A]
        B[Occurrence B]
        C[Occurrence C]
        D[Occurrence D]
        E[Occurrence E]
    end

    subgraph Target
        A2[Occurrence A']
        B2[Occurrence B']
        C2[Candidate C']
        C3[Candidate C'']
        E2[Occurrence E']
    end

    A -->|Authorized| A2
    B -->|Authorized| B2
    C -. Possible .-> C2
    C -. Possible .-> C3
    D --> U[Unestablished]
    E -->|Authorized| E2

    E2 --> F[Property preservation failure]
```

An interactive visualization could allow an investigator to change:

- Admitted evidence kinds.
- Admitted algorithms.
- Scope requirements.
- Evidence combination operators.
- Authorization requirements.
- Preservation targets.
- Preservation criteria.

The investigator could then observe changes in individual judgments.

The objective is to make the consequences of evidentiary
and methodological choices visible.

Visualization should help distinguish:

- Incorrect correspondence.
- Ambiguous correspondence.
- Unestablished correspondence.
- Established preservation.
- Detected preservation failure.
- Preservation that cannot be independently assessed.

## 18. Scientific Record

Every result must retain sufficient information to reconstruct,
examine, reproduce, and challenge the judgment.

A result should identify:

- Experiment registration.
- Input representation.
- Output representation.
- Transformation implementation and version.
- Dataset or freeze identifier.
- Evidence registry version.
- Correspondence policy version.
- Preservation policy version.
- Admitted observations.
- Excluded observations and reasons.
- Applicable derivation rules.
- Available observation provenance.
- Candidate correspondence set.
- Authorization outcome.
- Independence classification.
- Preservation outcome.
- Explanation and limitations.
- Execution environment.

Policies and evidence registries may evolve.

Previously reported results must remain associated with the
definitions under which they were produced.

A new interpretation must not silently rewrite an earlier
experimental result.

```mermaid
flowchart TD
    A[Research question] --> B[Experiment registration]
    B --> C[Input freeze]
    B --> P[Versioned policies]
    C --> X[Experiment execution]
    P --> X

    X --> R[Recorded results]
    R --> V[Visualization]
    R --> I[Interpretation]

    I --> H[New hypotheses]
    H --> N[New experiment registration]

    R --> S[Preserved scientific record]
    I --> S
```

The scientific record distinguishes:

- Observations.
- Computed results.
- Interpretations.
- Hypotheses.
- Subsequent corrections.
- Subsequent experiments.

## 19. Application Domains

The framework applies wherever transformation assessment requires
correspondence between input and output entities, and wherever
correspondence between independently developed entities
requires evidence.

It is particularly relevant when the evidence used to establish
correspondence may itself be affected by the transformation.

| Domain               | Transformation               | Potential preservation targets                  |
| -------------------- | ---------------------------- | ----------------------------------------------- |
| SBOM                 | Format conversion            | Identifiers, licenses, dependencies, provenance |
| CBOM                 | Inventory conversion         | Algorithms, certificates, keys, relationships   |
| Databases            | Schema migration             | Records, keys, relationships, constraints       |
| Data analytics       | ETL                          | Observations, units, semantics                  |
| Cybersecurity        | Asset inventory migration    | Assets, controls, vulnerabilities               |
| Software engineering | Refactoring                  | Interfaces, behavior, dependencies              |
| Mathematics          | Formal representation change | Definitions, theorems, proof obligations        |
| Scientific computing | Model conversion             | Parameters, assumptions, behavior               |
| Digital archives     | Format migration             | Content, metadata, provenance                   |

Each domain requires its own definitions of:

- Entities.
- Evidence kinds.
- Comparison semantics.
- Admissibility.
- Correspondence.
- Preservation.
- Relevant transformations.
- Ground truth.

Shared infrastructure should not erase domain-specific distinctions.

## 20. Relationship to Structural Explainability Research

The broader research program investigates the structures
that make identity and preservation judgments defensible.

```mermaid
flowchart TD
    SE[Structural Explainability]

    SE --> F[Foundational investigation]
    SE --> O[Computational operations]
    SE --> E[Empirical investigations]
    SE --> V[Explainability and visualization]

    F --> M[Evidence semantics]
    F --> D[Evidence derivation]
    F --> J[Judgment relations]

    O --> C[Correspondence operations]
    O --> I[Independence operations]
    O --> P[Preservation operations]

    E --> S[SBOM investigations]
    E --> B[CBOM investigations]
    E --> T[Other transformation domains]
    E --> MO[Math Ops investigations]

    V --> G[Evidence graphs]
    V --> X[Interactive experiments]
    V --> R[Reconstructable judgments]
```

These research areas may share conceptual foundations
and computational mechanisms.

Whether particular operations should become shared software
infrastructure is an empirical and engineering question.

Reuse should follow demonstrated commonality rather than
anticipated generality.

## 21. Transition from the Original SBOM Pilot

The original SBOM pilot should be preserved as a completed
scientific investigation.

Its organizational limitations do not invalidate its role
in developing the research program.

The pilot contributed:

- A concrete motivating problem.
- Experimental observations.
- Identification of evidence limitations.
- Experience with correspondence authorization.
- Experience with preservation classification.
- Questions about algorithm admissibility.
- Questions about artifact scope.
- Questions about ambiguity.
- External scientific feedback.
- Requirements for subsequent investigations.

The original scientific record should remain accessible.

Preserve, where available:

- Source code and repository history.
- Frozen input and output representations.
- Experiment definitions.
- Execution instructions.
- Recorded results.
- Published or submitted manuscripts.
- Interpretations and limitations.
- Subsequent corrections and their relationship to earlier results.

Archiving should not delete, reinterpret, or silently replace
previously reported experimental evidence.

Subsequent SBOM investigations can adopt the improved organization
developed during CBOM experimental planning.

The new investigation should explicitly distinguish
what is inherited, what is corrected, and what is newly introduced.

## 22. Next Empirical Investigation

The next SBOM investigation should be deliberately bounded.

Its objective is to evaluate whether explicitly declared
correspondence policies improve the defensibility and usefulness
of preservation investigations.

### Initial correspondence conditions

Candidate policies:

- Name and version.
- Package URL.
- Admitted content hashes.
- Restricted hash algorithm policy.
- Selected combinations of evidence.

### Initial preservation targets

Candidate targets:

- PURL value.
- PURL location.
- Other available component identifiers.
- Selected dependency relationships.

Final targets should be selected after examining their availability
and semantics in the experimental population.

### Execution plan

The investigation builds on existing Identity Ops, SBOM,
CBOM, and Math Ops work.

Prior experiments provide recorded cases, methodological
requirements, and opportunities for cross-domain validation.

Initial architecture validation uses SBOM, Data, and Math Ops.

CBOM remains an intended investigation domain
but is not required for this initial validation.

#### 1. Declare the SBOM evidence registry

Begin with Identity Ops Experiment B rather than
constructing the registry from scratch.

Extract existing definitions for:

- Content hashes.
- Hash algorithms.
- Package URLs.
- Evidence comparison semantics.
- Evidence scope requirements.
- Correspondence authorization.
- Preservation requirements.
- Evidence limitations.

Declare applicable derivation rules.

Use Experiment D to inform PURL comparison and normalization
semantics, including differences among implementations.

Distinguish existing definitions from newly proposed ones.

Retain references to the originating experiments.

#### 2. Declare the data-domain registry

Declare a registry for a substantially different domain
using the same evidence registry schema.

Include evidence and preservation targets that challenge
assumptions inherited from SBOM investigations.

Candidate conditions include:

- Persistent record keys.
- Composite identifying attributes.
- Measurement units.
- Referential relationships.
- Derived attributes.
- Data lineage.
- Semantic equivalence despite numerical differences.

Record which definitions are domain-specific and which
mechanisms can be shared.

Record any changes required to the shared schema.

#### 3. Declare a non-identifier-based Math Ops case

Select a structural correspondence case from MO-010B,
such as closure or commutativity.

Use the same evidence registry schema.

The selected case must not depend on shared theorem numbers,
Wikidata identifiers, or equivalent alignment identifiers
as the basis for establishing correspondence.

The case should exercise:

- Structured evidence.
- Relational evidence.
- Correspondence witnesses.
- Context-dependent comparison.
- Verification obligations.
- Correspondence at a declared abstraction level.
- Limits on correspondence claims.
- Independence of subsequent property judgments.

Investigate whether the schema accommodates mappings
that are partial, many-to-one, or one-to-many.

The objective is to expose implicit assumptions inherited
from identifier-based correspondence.

Record schema limitations and architectural questions
separately in private development notes.

The validation case does not require a comprehensive
Math Ops implementation.

#### 4. Pre-register the investigation

Before executing the new evaluations, declare:

- Research questions.
- Evidence registry versions.
- Derivation rules.
- Correspondence policies.
- Preservation policies.
- Experimental populations.
- Expected outcomes.
- Evaluation metrics.
- Criteria for interpreting results.
- Adversarial cases and failure criteria.
- Evidence class of each case (foundational, construction,
  adversarial, independent application).
- Known limitations.

Commit `expected.toml` before generating results.

Verify the Git history establishes the required
commit order.

Previously observed results must be identified as
reference cases rather than prospective predictions.

Do not silently revise predictions after observing results.

Any subsequent revision requires a recorded amendment
or a new experiment registration.

#### 5. Compute registry-level independence

Record where the computation is implemented and why the
existing Identity Ops checks are insufficient for it.

Generate the policy-target experiment grid.

Evaluate both derivation conditions from Section 11.3:

- Forward derivation from correspondence evidence
  to the preservation target.
- Reverse derivation from the preservation target
  to correspondence evidence.

Treat these conditions as conservative registry-level
dependency checks.

Evaluate predicate-level dependencies where the
declared semantics support such evaluation.

Distinguish potential dependencies from established
dependencies.

Use Identity Ops Experiment B as a recorded reference case.

Experiment B establishes correspondence using SHA-256
hash evidence and evaluates PURL preservation.

The expected independence classification depends on
the declared evidence semantics, applicable derivation rules,
artifact scope, and comparison predicates.

Independence must not be assumed solely because
content hashes and PURLs are distinct evidence kinds.

The PURL specification permits an optional checksum qualifier
containing algorithm-specific digest values.

This introduces a potential conditional derivation
from a PURL to a declared checksum.

Applicability depends on qualifier presence,
algorithm compatibility, artifact scope,
and comparison semantics.

Evaluate conditions with and without this derivation
and declare the expected classifications before computation.

Distinguish potential registry-level dependencies
from dependencies established through actual observations
and their provenance.

Evaluate the computed classification against the
recorded experimental design.

Repeat the registry-level evaluation for the data-domain
and Math Ops validation cases.

The computed matrix supersedes the illustrative matrix
as an experimental result.

Retain the illustrative matrix as documentation of the
original conceptual design.

#### 6. Execute the experimental populations

Execute the populations in the declared order:

1. Controlled transformations with independently
   established correspondence.

2. Deliberately perturbed representations with known
   preservation outcomes.

3. Contemporary real-world representations processed
   using explicitly recorded transformation tooling.

Record the evaluation measures defined in Sections 14
and 16.

Preserve experimental denominators, including occurrences
for which correspondence cannot be established.

Evaluate correspondence correctness separately from
correspondence coverage.

Do not interpret agreement among correspondence policies
as independent evidence of correctness.

Distinguish controlled detection effectiveness from
the observed prevalence of preservation failures
in contemporary systems.

#### 7. Evaluate observation-level dependencies

Extend registry-level analysis using the actual
observations and available provenance.

Investigate:

- Evidence derived from the preservation target.
- Evidence contributing to the preservation target.
- Shared sources.
- Shared derivation paths.
- Dependent observations.
- Conditional policy execution.
- Unknown or incomplete provenance.

Treat common sources and lineage as potential evidentiary
dependencies.
Do not count multiple observations derived from the same
assertion as independent corroboration.
Distinguish shared provenance from demonstrated
predicate-level dependency.

Retain both registry-level and observation-level
classifications.
Where provenance is insufficient, retain uncertainty.

#### 8. Analyze and visualize results

Generate visualizations from recorded experimental results.

Prioritize:

- Evidence availability.
- Candidate correspondence sets.
- Correspondence authorization.
- Ambiguity and abstention.
- Independence classifications.
- Policy transitions.
- Correspondence retention under perturbation.
- Preservation failure detection.
- Structural preservation.
- Producer-specific and transformation-specific differences.

Make individual judgments inspectable.

Distinguish empirical results from illustrative examples,
hypotheses, and explanatory models.

#### 9. Prepare the ChainSEC poster

Base empirical claims on computed and recorded results.

Communicate:

- The distinction between correspondence and preservation.
- The semantics and limitations of admissible evidence.
- The effects of alternative correspondence policies.
- Methodological dependencies.
- Correspondence sensitivity to target perturbation.
- Preservation failures detectable under each policy.
- Contemporary practical relevance.
- Unresolved questions.

Address the reviewers' concerns through evidence,
clarification, and explicit limitations.

Include Math Ops only where its inclusion supports
the intended scientific communication.

Do not claim cross-domain generality beyond what
the validation cases establish.

### Experimental populations

Use complementary populations:

1. Controlled transformations with independently established
   correspondence.

2. Deliberately perturbed representations with known preservation
   outcomes.

3. Contemporary real-world representations processed using
   explicitly recorded transformation tooling.

Controlled experiments establish behavior under known conditions.

Contemporary real-world experiments investigate practical relevance.

Neither population substitutes for the other.

### Research questions

- Which correspondence policies are viable with available evidence?
- Which establish correct correspondences?
- Which produce ambiguous or unsupported judgments?
- Which remain effective under target perturbation?
- Which preservation failures are concealed by target-dependent
  correspondence?
- Which combinations of evidence improve or reduce effectiveness?
- What additional evidence would resolve currently unresolved cases?
- How do evidence producers affect correspondence coverage?
- What are the practical and computational costs?
- Can the resulting judgments be reconstructed and explained?

### Scope restriction

The initial investigation does not require:

- A comprehensive universal evidence registry.
- A complete theory of identity.
- A new generalized software package.
- Exhaustive evaluation of every SBOM property.
- Integration with every other research repository.
- Implementation of every proposed mathematical operation.

Develop the minimum infrastructure required to execute
a rigorous and informative investigation.

Generalize from demonstrated results.

### Non-identifier-based generality test

Early validation should include a correspondence investigation
that does not depend on shared identifiers.

A candidate mathematical example should involve independently
defined structures or mechanisms and an explicit correspondence
hypothesis.

The investigation should exercise:

- Evidence concerning relationships between entities.
- Structured evidence and correspondence witnesses.
- Context-dependent comparison or verification.
- Construction or evaluation of a candidate mapping.
- Explicit limits on correspondence claims.
- Independence of subsequent property judgments.
- Reconstructable evidence and authorization decisions.

The objective is to expose assumptions inherited from
identifier-based correspondence before those assumptions
become embedded in shared infrastructure.

This test does not require a comprehensive Math Ops
implementation or a new mathematical research repository.

### Evaluating Generality

<!-- markdownlint-disable MD013 line length -->

| Initial example                 | What it tests                                                                |
| ------------------------------- | ---------------------------------------------------------------------------- |
| SBOM conversion                 | Identifier-based correspondence with incomplete evidence                     |
| Data transformation             | Semantic preservation despite changes in values or representation            |
| Mathematical closure mechanisms | Non-identifier-based correspondence between independently defined structures |

<!-- markdownlint-enable MD013 line length -->

## 23. Relationship to Existing Research

The framework intersects with established research areas,
including:

- Entity resolution.
- Record linkage.
- Data provenance.
- Information lineage.
- Semantic interoperability.
- Schema and model transformation.
- Graph matching.
- Equivalence relations.
- Information preservation.
- Information loss.
- Transformation verification.
- Measurement validity.
- Selection bias.
- Missing-data mechanisms.
- Scientific reproducibility.

The relationship between the proposed framework and established
theory requires systematic investigation.

No claim of theoretical novelty is made solely from the
formulations in this document.

Potential contributions may emerge from:

- Explicit formalization of evidence dependencies.
- Executable correspondence and preservation policies.
- Automated qualification of experimental independence.
- Controlled investigation of target-dependent correspondence.
- Reconstructable evidence-based judgments.
- Empirical demonstrations across transformation domains.
- Visual explanations of the consequences of evidentiary choices.

These are research opportunities, not established contributions.

## 24. Open Questions

- What is the minimal sufficient representation of an evidence kind?
- How should entity level and identification scope be formalized?
- Which derivation relationships require hypergraphs or inference rules?
- How should conditional and partial dependencies be represented?
- How can predicate-level dependencies be evaluated computationally?
- How should independently produced but semantically overlapping
  observations be treated?
- How should conflicting evidence affect authorization?
- When is reciprocal uniqueness required?
- How should legitimate merges and splits be represented?
- How should structural and behavioral preservation be evaluated?
- What constitutes adequate ground truth for different domains?
- Which operations are genuinely reusable across domains?
- Which visualizations most effectively communicate the
  limitations of a judgment?
- Where can the framework provide practical value beyond
  existing methods?

## 25. Guiding Principles

- Separate correspondence from preservation.
- Declare evidence semantics.
- Declare identification scope.
- Represent derivation explicitly.
- Preserve observation provenance.
- Evaluate independence rather than assume it.
- Version policies.
- Make uncertainty visible.
- Permit abstention.
- Distinguish observations from interpretations.
- Evaluate effectiveness empirically.
- Preserve the scientific record.
- Generalize only where supported.
- Prefer clarity over unnecessary abstraction.
- Make judgments reconstructable and challengeable.

## Summary

The investigation concerns more than whether an identifier
survives conversion.

It concerns the relationship among:

- Entities.
- Representations.
- Transformations.
- Evidence.
- Derivation.
- Correspondence.
- Independence.
- Preservation.
- Judgment.

The central question is:

**What can we justifiably claim has survived a transformation,
given the evidence available?**

The objective of Structural Explainability is to expose the
structure underlying those claims.

SBOM conversion provides an initial experimental domain.

The broader opportunity is to develop and evaluate explicit,
reproducible, and explainable methods for reasoning about
identity and preservation across transformations.
