# Operational Capability Map

> Which results of the theories can be run today, and what supports each one?

<!-- BEGIN GENERATED CARDS: tools/capability_cards.py -->

<div class="grid cards" markdown>

- **35**{ style="font-size: 2.4em" }

    **[Cataloged capabilities](#capabilities-by-theory)**

    26 related to theories and 9 for the supply chain.

- **29**{ style="font-size: 2.4em" }

    **[Capabilities supported in CI](#capabilities-by-theory)**

    Their named support runs automatically.

- **7**{ style="font-size: 2.4em" }

    **[Theories with formal models checked in CI](#shared-tools)**

    The models are written in Alloy and Refinery.

- **8,386**{ style="font-size: 2.4em" }

    **[Component occurrences compared](#freeze-04-and-identityops)**

    Both arms of the Freeze 04 experiment agreed on every one.

</div>

<!-- END GENERATED CARDS -->

This page connects declarations in the Structural Explainability theories
to the programs that carry them out.
It was written from the source of each repository on 2026-12-27.
PS-6, PS-7, and the compiled vectors of OI-3 were added the same day.
Versions were checked on 2026-12-29.

It records what exists.
It does not authorize new repositories, components, or experiments.
The [Research Index](https://github.com/structural-explainability/.github/blob/main/profile/RESEARCH_INDEX.md)
lists where subjects are addressed.

## Reading the Map

### Relationship to the Theory

| Term          | Meaning                                                                   |
| ------------- | ------------------------------------------------------------------------- |
| Lean          | The program is itself a Lean definition in the theory.                    |
| Imported      | The program uses the theory's Lean package or an SE Python package.       |
| Reimplemented | Separate code follows the theory's definitions.                           |
| Conceptual    | The program addresses the same question and does not follow a definition. |

### Kinds of Support

These are different kinds of support.
One does not stand in for another.

| Term               | Meaning                                                               |
| ------------------ | --------------------------------------------------------------------- |
| General proof      | Lean proves the statement for every case that it covers.              |
| Verified procedure | A Lean program runs, and a theorem says that its answer is correct.   |
| Bounded model      | Alloy, Refinery, or Z3 examined cases up to a stated size.            |
| Exhaustive test    | A test compared every case of a small size.                           |
| Sampled test       | A test compared generated or selected cases.                          |
| Experiment         | A preserved run on real data, within the limits stated in its report. |

Agreement between two implementations is a test result.
It is not a proof about either one.

## Summary

- Verified procedures decide whether a system's treatment is faithful
  to a declared relation, and whether an identity criterion is coherent
  with an interpretation.
  They also compute the consistency of recorded commitments
  and the required, forbidden, or undetermined status of a pair.
  Others decide questions about the fixed list of transformation operators.
- Continuous integration (CI) compares operational programs with compiled Lean
  in two places: the pair statuses of IdentityOps,
  and the generated vectors for Operational Identity.
- Neutral Substrate and Common Ground have no operational implementation.

## Capabilities by Theory

"CI" says whether the named support runs automatically in that repository.

### Persistence

| ID   | Capability                                                         | Declarations                                                              | Implementation                                                                                                         | Relationship                  | Support                                                                               | CI  |
| ---- | ------------------------------------------------------------------ | ------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------- | ----------------------------- | ------------------------------------------------------------------------------------- | --- |
| PS-1 | Status of a pair under recorded commitments                        | `Consistent`, `Required`, `Forbidden`, `Undetermined`                     | [se-identity-ops](https://github.com/structural-explainability/se-identity-ops): `src/se_identity_ops/relation.py`     | Reimplemented                 | Exhaustive test for 3 and 4 items, also against PS-7; sampled test for 5 and 6        | Yes |
| PS-2 | Meaning of a program that judges, proposes, and applies            | The declarations of PS-1, with `Extend`                                   | [se-identity-ops](https://github.com/structural-explainability/se-identity-ops): `SE/IdentityOps/Semantics.lean`       | Imported, Persistence v0.11.0 | General proof about the semantics; `step` and `run` cannot be run                     | Yes |
| PS-3 | Program interpreter with explanations                              | None directly; follows PS-2                                               | [se-identity-ops](https://github.com/structural-explainability/se-identity-ops): `src/se_identity_ops/interpreter.py`  | Reimplemented                 | Sampled test; exhaustive test end to end for 3 items                                  | Yes |
| PS-4 | Status by satisfiability, with an optional limit on classes        | The declarations of PS-1, with `AdmitsClasses`                            | [se-theory-persistence](https://github.com/structural-explainability/se-theory-persistence): `models/z3/encoding.py`   | Reimplemented                 | Bounded model                                                                         | Yes |
| PS-5 | Search for examples and counterexamples                            | Commitment and status declarations                                        | [se-theory-persistence](https://github.com/structural-explainability/se-theory-persistence): Alloy and Refinery models | Reimplemented                 | Bounded model                                                                         | Yes |
| PS-6 | Consistency, and status of a pair, for finite lists of commitments | `consistentCheck`, `requiredCheck`, `forbiddenCheck`, `undeterminedCheck` | [se-theory-persistence](https://github.com/structural-explainability/se-theory-persistence): `Commitment/Finite.lean`  | Lean                          | Verified procedure: `forbiddenCheck_eq_true_iff` and one theorem for each other check | Yes |
| PS-7 | One status for a pair, including `inconsistent`                    | The checks of PS-6                                                        | [se-identity-ops](https://github.com/structural-explainability/se-identity-ops): `SE/IdentityOps/Finite.lean`          | Imported, PS-6                | Verified procedure: `statusCheck_eq_status`; compiled and run in tests                | Yes |

### Operational Identity

| ID   | Capability                                        | Declarations                             | Implementation                                                                                                                                                         | Relationship                 | Support                                                              | CI  |
| ---- | ------------------------------------------------- | ---------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------- | -------------------------------------------------------------------- | --- |
| OI-1 | Faithfulness, a divergence witness, and a verdict | `faithfulCheck`, `findWitness`, `audit`  | [se-theory-operational-identity](https://github.com/structural-explainability/se-theory-operational-identity): `Finite.lean`, `Verdict.lean`                           | Lean                         | Verified procedure: `faithfulCheck_eq_true_iff`, `audit_eq_pass_iff` | Yes |
| OI-2 | Audit by three separate methods                   | `Faithful`, `DivergenceWitness`, `audit` | [se-verification-operational-identity](https://github.com/structural-explainability/se-verification-operational-identity): `audit_oracle`, `audit_fast`, `audit_edges` | Reimplemented from the paper | Exhaustive test for 3 and 4 records; sampled test; planted faults    | Yes |
| OI-3 | Python audits restated as Lean theorems           | `audit` and the divergence positions     | [se-verification-operational-identity](https://github.com/structural-explainability/se-verification-operational-identity): `audit_lean.py`                             | Generated for the theory     | 48 selected vectors for 3 and 4 records compile against v0.2.0       | Yes |
| OI-4 | Audit of a Grype result                           | The same declarations as OI-2            | [se-verification-vulnerability-matching](https://github.com/structural-explainability/se-verification-vulnerability-matching): `data/validation/demo/`                 | Imported, OI-2 v0.1.0        | A demonstration that is run by hand                                  | No  |

### Interpretive Kernel

| ID   | Capability                                                       | Declarations                                             | Implementation                                                                                                              | Relationship                | Support                                                            | CI  |
| ---- | ---------------------------------------------------------------- | -------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------- | --------------------------- | ------------------------------------------------------------------ | --- |
| IK-1 | Whether a criterion is coherent, with a witness when it is not   | `WitnessOn`, `coherent_or_witness`                       | [se-theory-interpretive-kernel](https://github.com/structural-explainability/se-theory-interpretive-kernel): `Witness.lean` | Lean                        | Verified procedure: `not_coherent_iff_witnessOn`                   | Yes |
| IK-2 | Kernel, coherence, and witnesses                                 | `kernelRel`, `Coherent`, `IncompatibilityWitness`        | [se-interpretive-kernel](https://github.com/structural-explainability/se-interpretive-kernel): `kernel.py`, `witness.py`    | Reimplemented               | Exhaustive test for each small table, with a second literal method | Yes |
| IK-3 | Least identifications that a criterion forces                    | `liftRel`, `threshold`, `admissible_iff_threshold_finer` | [se-interpretive-kernel](https://github.com/structural-explainability/se-interpretive-kernel): `generated.py`, `explain.py` | Reimplemented               | The same tests as IK-2                                             | Yes |
| IK-4 | Whether a comparison of structured outputs obeys the needed laws | `GeneralizedUltrametric`                                 | [se-interpretive-kernel](https://github.com/structural-explainability/se-interpretive-kernel): `lifting.py`                 | Reimplemented               | Exhaustive test for small cases                                    | Yes |
| IK-5 | Effect of a missing-value policy on forced identifications       | `liftRel`                                                | Supply chain pilot, Freeze 03: `comparison/freeze_03_run_l4.py`                                                             | Imported, IK-3 at `e895ace` | Experiment                                                         | No  |

### Transformation, Transformation Persistence, and Identity Regimes

| ID   | Capability                                             | Declarations                             | Implementation                                                                                                                                     | Relationship | Support                                             | CI  |
| ---- | ------------------------------------------------------ | ---------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------- | ------------ | --------------------------------------------------- | --- |
| TR-1 | Whether two kinds of change affect the same dimensions | `overlapB`, `EffectsDisjoint`            | [se-theory-transformation](https://github.com/structural-explainability/se-theory-transformation): `Effect/Orthogonality.lean`                     | Lean         | Verified procedure; no program uses it              | Yes |
| TP-1 | Whether one or two kinds of change block another       | `SingleBlocks`, `PairBlocks`             | [se-theory-transformation-persistence](https://github.com/structural-explainability/se-theory-transformation-persistence): `Blocking.lean`         | Lean         | Verified procedure; bounded model                   | Yes |
| IR-1 | Response of each regime to each kind of change         | `classificationMatrix`, `derivedVerdict` | [se-theory-identity-regimes](https://github.com/structural-explainability/se-theory-identity-regimes): `Transform/Core.lean`, `DerivedMatrix.lean` | Lean         | 90 stated entries, 6 of them derived; bounded model | Yes |
| IR-2 | Checking cases against regime responses                | None; it keeps its own tables            | [se-regimes](https://github.com/structural-explainability/se-regimes): `engine.py`, `data/regimes.toml`                                            | Conceptual   | Sampled test                                        | Yes |

`se-regimes` uses 3 transformation families and the values `PRS`, `BRK`, and `INH`.
The Lean matrix uses 10 transformations and the values `PRS`, `BRK`, and `IGN`.
The two tables have not been compared.

### Individuation and Coreference

| ID   | Capability                                         | Declarations                                | Implementation                                                                                                                     | Relationship  | Support                            | CI  |
| ---- | -------------------------------------------------- | ------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- | ------------- | ---------------------------------- | --- |
| IN-1 | Units, and sameness of units                       | `WholeConditions`, `Succeeds`, `SameUnit`   | [se-theory-individuation](https://github.com/structural-explainability/se-theory-individuation): Alloy and Refinery models         | Reimplemented | Bounded model                      | Yes |
| IN-2 | Comparing two written accounts of what one unit is | None                                        | [se-pilot-individuation-comparison](https://github.com/structural-explainability/se-pilot-individuation-comparison): `compare.py`  | Conceptual    | Sampled test                       | Yes |
| CO-1 | Consistency of co-reference judgments in a context | `ContextConsistent`, `PooledConsistent`     | [se-theory-coreference](https://github.com/structural-explainability/se-theory-coreference): Alloy and Refinery models             | Reimplemented | Bounded model                      | Yes |
| SS-1 | Tests of three theories on self-similar structures | Individuation, Coreference, and Persistence | [se-verification-self-similarity](https://github.com/structural-explainability/se-verification-self-similarity): `SEVerification/` | Imported      | Lean proofs that CI does not build | No  |

### Neutral Substrate, Common Ground, and Structural Explainability

There is no operational implementation.

- `Neutral`, `ExtensionStability`, `ReferentialCommonGround`, `Contestability`,
  and `FoundationalLayerRestrictedToPermittedClasses` are stated and used in proofs.
- Common Ground's `NeutralOn` and `Permits` are stated for classical propositional logic.
  A finite check appears feasible there, and none exists.
- General proofs state what a check would need to establish.
  Neutrality is extension stability (`neutral_iff_extensionStability`).
  `neutral_of_neutralOn` covers every framework that is neutral on a vocabulary.
- The [Neutral Substrate Investigation](investigation-neutral-substrate.md)
  records which conditions a program could check, and what that requires.
- Structural Explainability proves that Persistence and Structural Assurability agree
  on when answers to sameness queries settle a claim
  (`guaranteesSettlement_iff_claimResolvedBy`).
  It also proves which queries resolve an open claim (`claimResolvedBy_iff_exists_joins`).
- It proves the same agreement for Operational Identity's judgments from observed values.
  Looking at the values of any chosen records is guaranteed to resolve sameness
  exactly when the commitments do not leave it undetermined
  (`claimResolvedBy_values_iff_not_undetermined`).
- It proves that neutrality in Common Ground and undetermined claims in Structural
  Assurability correspond, for finite vocabularies and satisfiable frameworks
  (`neutralOn_iff_undeterminedAt`). Leaving each atom undetermined is not enough for
  neutrality (`exists_undeterminedAt_atoms_and_not_neutralOn`).
- These are general proofs, not programs, in Structural Explainability v0.7.0:
  [Persistence](https://github.com/structural-explainability/se-theory-structural-explainability/blob/main/SE/StructuralExplainability/PersistenceAssurability.lean),
  [Operational Identity](https://github.com/structural-explainability/se-theory-structural-explainability/blob/main/SE/StructuralExplainability/OperationalIdentityAssurability.lean), and
  [Common Ground](https://github.com/structural-explainability/se-theory-structural-explainability/blob/main/SE/StructuralExplainability/CommonGroundAssurability.lean).

#### How the Neutrality Results Connect

The word "neutral" has two meanings here, at two levels.
In Neutral Substrate, a substrate is neutral relative to its admissible frameworks.
In Common Ground, a framework is neutral on a vocabulary.
Each meaning is kept, and theorems connect them.

```mermaid
flowchart TB
    ES["Extension stability"]
    SN["Substrate neutrality,<br/>relative to frameworks"]
    FN["Framework neutrality<br/>on a vocabulary"]
    UN["Every contingent formula over the vocabulary<br/>is undetermined, before any evidence"]
    ES <-->|"1"| SN
    FN -->|"2"| SN
    FN <-->|"3"| UN
```

The diagram shows proved relationships between ideas.
It does not show which repositories depend on each other.
Every relationship is proved in Lean.

1. **Within-theory equivalence**, in Neutral Substrate
   ([`neutral_iff_extensionStability`](https://github.com/structural-explainability/se-theory-neutral-substrate/blob/main/SE/NeutralSubstrate/Neutrality/PropertyRelation.lean)).
   A substrate is neutral exactly when it satisfies extension stability.
   This holds for every consequence system that Neutral Substrate allows.
2. **Cross-theory implication**, in Common Ground
   ([`neutral_of_neutralOn`](https://github.com/structural-explainability/se-theory-common-ground/blob/main/SE/CommonGround/Result/Neutrality.lean)).
   A substrate is neutral when its commitments are satisfiable and lie in a vocabulary,
   and every admissible framework is neutral on that vocabulary.
3. **Cross-theory equivalence**, in Structural Explainability
   ([`neutralOn_iff_undeterminedAt`](https://github.com/structural-explainability/se-theory-structural-explainability/blob/main/SE/StructuralExplainability/CommonGroundAssurability.lean)).
   For a finite vocabulary and a satisfiable framework, the framework is neutral on the
   vocabulary exactly when every contingent formula over it is undetermined.

When reading these results:

- Say which meaning of "neutral" is intended: a substrate, or a framework on a vocabulary.
- Results 2 and 3 are for classical propositional logic.
- Result 2 goes one way. Its converse is not proved.
- Result 3 is about all contingent formulas over the vocabulary together.
  One undetermined claim does not make a framework neutral.
- A formula is contingent when it is true under some valuation and false under another.
- For an infinite vocabulary, only one direction of result 3 is proved:
  neutrality leaves every contingent formula undetermined.
- None of these results is about the Neutral Substrate assumption `ReferentialCommonGround`,
  which is a different idea from the Common Ground theory.

### Structural Assurability

| ID   | Capability                                     | Declarations                                  | Implementation                                                                                                                          | Relationship  | Support                                 | CI  |
| ---- | ---------------------------------------------- | --------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------- | ------------- | --------------------------------------- | --- |
| SA-1 | Whether the available evidence settles a claim | `claimResolvedBy`, `ResolutionFailureWitness` | [se-theory-structural-assurability](https://github.com/structural-explainability/se-theory-structural-assurability): `framework.py`     | Reimplemented | Exhaustive test within each small model | Yes |
| SA-2 | The same question for one published example    | None directly                                 | [se-pilot-structural-assurability](https://github.com/structural-explainability/se-pilot-structural-assurability): `query_violation.py` | Conceptual    | Sampled test                            | Yes |

The theory also has Refinery models that CI checks.

## Software Supply Chain Capabilities

These programs address identity questions about software components.
The supply chain pilot is `se-pilot-identity-preservation-supply-chain-software`.

| ID   | Capability                                               | Related theory                    | Implementation                                                                                                                                                             | Relationship                | Support                                  | CI  |
| ---- | -------------------------------------------------------- | --------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------- | ---------------------------------------- | --- |
| SC-1 | Reading SPDX and CycloneDX documents                     | None                              | Supply chain pilot: `evaluator/formats.py`                                                                                                                                 | Conceptual                  | Sampled test; Experiment                 | Yes |
| SC-2 | Canonical form of a Package URL (PURL)                   | None                              | Supply chain pilot: `evaluator/purl_canonical.py`                                                                                                                          | Uses `packageurl-python`    | Sampled test; Experiment                 | Yes |
| SC-3 | One, several, or no counterpart by content hash          | Persistence, Coreference          | Supply chain pilot, Freeze 04: `freeze_04_reference.py`                                                                                                                    | Conceptual                  | Experiment                               | No  |
| SC-4 | The same question, with IdentityOps doing one part       | Persistence                       | Supply chain pilot, Freeze 04: `freeze_04_identityops.py`                                                                                                                  | Imported, PS-3 at `7060cd0` | Experiment                               | No  |
| SC-5 | Whether a PURL was preserved, moved, altered, or dropped | Persistence                       | Supply chain pilot: `evaluator/evaluate.py`                                                                                                                                | Conceptual                  | Sampled test; Experiment                 | Yes |
| SC-6 | Correspondence and conformance from a declaration        | Persistence, Operational Identity | [se-pilot-executable-identity-obligations](https://github.com/structural-explainability/se-pilot-executable-identity-obligations): `p300_obligation_evaluation/`           | Conceptual                  | Under development; nothing committed yet | No  |
| SC-7 | Components told apart by hashes and connections          | None                              | [se-explore-sbom](https://github.com/structural-explainability/se-explore-sbom): `refine.py`                                                                               | Conceptual                  | Sampled test; exploratory analysis       | Yes |
| SC-8 | Expected and observed scanner behavior                   | Operational Identity              | [se-verification-vulnerability-matching](https://github.com/structural-explainability/se-verification-vulnerability-matching): `audit.py`, `witness.py`, `adjudication.py` | Conceptual                  | Sampled test                             | Yes |
| SC-9 | Reading Grype and Trivy results                          | None                              | [se-verification-vulnerability-matching](https://github.com/structural-explainability/se-verification-vulnerability-matching): `adapters/`                                 | Conceptual                  | Sampled test                             | Yes |

### Freeze 03 and the Interpretive Kernel

Freeze 03 imports `se-interpretive-kernel` at commit `e895ace`.
It uses `load_artifact`, `Partition`, and `generated`.
The kernel's source code has not changed since that commit.

Each route is one conversion of a source document into a target document.
The frames are component occurrences, the one probe is the canonical PURL,
and the criterion is the correspondence that shared hashes authorize.
The experiment compares two policies for missing values.

Across 19 completed routes, the policies produced the same results.
The case of interest needed a missing value in both documents,
and no source occurrence had one.
The run shows that the kernel can process this evidence.
It does not test the difference between the policies.

### Freeze 04 and IdentityOps

Freeze 04 imports `se-identity-ops` at commit `7060cd0`.
The source code has not changed since that commit.

IdentityOps computed the relation within each hash algorithm and the coverage checks.
A Python script did the rest, because the language has no construct for it:

- combine candidates across algorithms;
- count the candidates of each occurrence;
- apply the exactly-one rule;
- write the classification.

Both arms agreed on all 8,386 source occurrences under both policies.
That supports the encoding.
It does not show that IdentityOps can express the correspondence question by itself.

Both freezes are preserved records.
Their programs verify pins and digests, refuse to overwrite results,
and are run by command rather than by CI.

## Shared Tools

| Repository                                    | What it provides                                                           | Boundary                                                      |
| --------------------------------------------- | -------------------------------------------------------------------------- | ------------------------------------------------------------- |
| `se-formal-model-kit-java`                    | Runs Alloy and Refinery scenarios and compares them with expected outcomes | Results hold within the stated scope                          |
| `se-theory-reference-kit`                     | Checks the theory tables against the Lean source                           | Checks names and coverage, not programs                       |
| `se-leanguish-kit`                            | English readings and pages for the theories                                | Readings do not run anything                                  |
| `se-explore-jigsaw`                           | Interactive introduction to formal reasoning                               | Teaching                                                      |
| `se-explore-sbom`                             | Interactive views of supply chain evidence                                 | Marks each result as registered, exploratory, or hypothetical |
| `se-visualization-kit`, `se-illumination-kit` | Early structure for reusable visualization                                 | Few or no components yet                                      |
| `se-formal-contract`                          | Earlier export of proof status to other repositories                       | Archived in 2026; historical reference only                   |

CI checks the Alloy and Refinery models of seven theories:
Coreference, Identity Regimes, Individuation, Operational Identity,
Persistence, Structural Assurability, and Transformation Persistence.

## Input Assumptions and Limitations

- **Finite and complete lists.** OI-1 and IK-1 are correct when the list
  contains every record, or every frame and probe.
  A shorter list gives an answer only about what it lists.
- **Declared inputs.** No program selects the right identity criterion,
  regime, probe, or evidence policy.
- **Inconsistent commitments.** Persistence's `Forbidden` holds for every pair
  when commitments are inconsistent.
  IdentityOps reports `inconsistent` in that case.
- **Different state.** The IdentityOps interpreter keeps a log and snapshots.
  Its Lean semantics does not.
- **Direct and indirect sharing.** SC-3 and SC-6 require a direct shared hash.
  PS-1 also joins items through intermediate items.
  These are different relations, and results should not be exchanged between them.
- **Older versions.** OI-3 compiles against Operational Identity v0.2.0.
  The current version is v0.4.0.
- **Renamed modules.** OI-4 uses module names from v0.1.0 of OI-2.
  Those modules have since been renamed.

## Results Without an Executable Form

| Result                                                           | Declaration                                                     | What is missing                                |
| ---------------------------------------------------------------- | --------------------------------------------------------------- | ---------------------------------------------- |
| State after a program that judges, proposes, and applies         | `step`, `run`                                                   | A computable form                              |
| Whether answering certain questions must settle a pair           | `GuaranteesSettlement`, `guaranteesSettlement_iff_exists_joins` | Any program                                    |
| Least identifications that a criterion forces                    | `liftRel`, `threshold`                                          | A verified procedure                           |
| Co-reference statuses in a context                               | `ContextConsistent`                                             | A program beyond the bounded models            |
| Which units exist, and which presentations share one             | `Succeeds`, `SameUnit`                                          | A program beyond the bounded models            |
| Whether an observer detects every identity-breaking change       | `auditable_iff_forall_not_blocksOp`                             | A program that accepts a user's classification |
| Whether a finite statement set is neutral across interpretations | `NeutralOn`, `ExtensionStability`                               | Any program                                    |

## Reuse

- **Generated equivalence.** PS-1, OI-2, and IK-3 each compute the smallest
  equivalence relation that contains given pairs.
  Persistence owns the name `Generated`. Its definition is `EqvGen` in
  `mathlib-mini`, which is proved to agree with Mathlib's.
  PS-6 computes it and could serve as a reference for all three.
- **Separate implementations have value.** The differential tests in OI-2 and IK-2
  depend on independence. Shared code would remove that support.
- **Correspondence by shared evidence.** SC-3, SC-5, and SC-6 each contain it.
  They differ in how they normalize algorithm names and in which hashes they admit,
  so those choices would need to be declared before any extraction.
- **Reading documents and results.** SC-1, SC-2, and SC-9 do not depend on a theory.
  They are the most self-contained candidates for extraction.
- **Frozen programs stay in place.** An extraction would copy from a freeze
  and compare its results with the preserved ones.

## Maintaining This Map

Update a row when its declaration, implementation, or support changes.
Name the kind of support that was observed.
Then run `uv run python tools/capability_cards.py --write` to update the cards.
An unbuilt proof, a test that does not run in CI,
and a planned component are recorded as such.
