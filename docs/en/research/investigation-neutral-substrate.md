# Neutral Substrate Investigation

> Can parties who disagree share one unchanged record,
> and which conditions for that can a program check?

This page records a proposal, its prerequisites, and first findings.
It was written on 2026-12-27 under the
[Neutral Substrate Research Charter](charter-neutral-substrate.md).
It creates no repository and authorizes no experiment.
No frozen experiment was changed or rerun.

## Scope

This investigation evaluates the structural properties of evidence representations.
It does not assess the security of any product, the reliability of any vendor,
or the relative merits of competing standards or tools.

## Findings

1. **One condition does most of the work.**
   If the record's statements are consistent, and every framework leaves
   the record's own statements open, then the record is neutral
   for all of those frameworks.
   Lean accepts a proof of this. It is not yet part of a theory.
2. **Keeping the verdict out of the record matters.**
   In a small exhaustive model, the record that says who asserted what
   is compatible with every framework of that kind.
   The record that also states a verdict is not.
3. **Consistency alone is not enough to select frameworks.**
   Endorsing every cited party is a consistent position,
   and it conflicts with a record of two opposed assertions.
   It is kept as a counterexample that marks the boundary of the guarantee.
4. **The preserved SBOM evidence contains no vulnerability statement.**
   Case 1 needs its assertions from another source.
5. **An identity question comes before the neutrality question.**
   The public statement that accompanies one preserved SBOM
   links to a different SBOM serial number.
   Whether both refer to the same component is undetermined.
6. **The preserved hash policies do not disagree.**
   One supports a correspondence and the other is silent.
   Case 2 needs a party that asserts difference.
7. **Neutrality and common ground coincide under the foundational restriction.**
   Neutrality is also the same condition as extension stability,
   with no further assumption.
   These connect existing concepts, and no claim of novelty is made.

## Kinds of Support

These answer different questions.
One does not stand in for another.

| Kind                                 | Question that it answers                                | Status here                                      |
| ------------------------------------ | ------------------------------------------------------- | ------------------------------------------------ |
| Mathematically verified computation  | Does the program's answer follow from the definition?   | None yet; five general statements proved in Lean |
| Tested implementation conformance    | Does this program agree with an independent one?        | None yet                                         |
| Scientific justification of criteria | Are these the right statements, frameworks, and claims? | Open; people must supply it, and no test can     |

The charter's three criteria still apply.
The findings above bear on mathematical correctness,
except for findings 4 to 6, which bear on scientific adequacy.

## Terms

| Term              | Meaning here                                                                                        |
| ----------------- | --------------------------------------------------------------------------------------------------- |
| Record            | The shared foundational representation. It is the same bytes for every party.                       |
| Record statements | What the record can say: which component entry it holds, and which party asserted what.             |
| Claim             | What the parties judge, such as "CVE-2020-25649 applies to this component as used in this product." |
| Framework         | One party's position: its own commitments, combined with the record to reach a judgment.            |
| Neutral framework | A framework that leaves the record statements open. This is `NeutralOn` in Common Ground.           |

A neutral framework may use the record.
"If the supplier says that the claim does not apply, then it does not apply"
is neutral, because it does not decide what the supplier said.

## Conditions

| Condition                                                                 | What a program can check                                                             | What is proved                                                                                            | What people must justify                                                                        |
| ------------------------------------------------------------------------- | ------------------------------------------------------------------------------------ | --------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------- |
| Referential fixing: `ReferentialFixing`                                   | The document's hash, one entry at the stated location, and links that resolve        | Nothing about a real record                                                                               | That these facts settle what is being discussed                                                 |
| Permitted attribution: `PermittedAttributionProposition`                  | Each assertion names a source document, its hash, a location, and an asserting party | A permitted attribution commits the record to "A asserted this" and not to "this"                         | That the document really expresses that party's assertion                                       |
| Foundational restriction: `FoundationalLayerRestrictedToPermittedClasses` | Each recorded statement is of a permitted kind, or follows from those that are       | Under restriction, neutrality and common ground are equivalent                                            | That the permitted kinds are the right ones                                                     |
| Common ground: `ReferentialCommonGround`                                  | Each declared framework is compatible with the record                                | It holds for every framework that is neutral on the record statements, and it is necessary for neutrality | How the admissible framework class is described, including frameworks outside the neutral class |
| Contestability: `Contestability`                                          | For each listed contested claim, one admissible framework refutes it                 | Such a framework rules out every design-time guarantee that the claim is invariant                        | That the list holds every contested claim, and that each refuting framework is well grounded    |
| Extension stability: `ExtensionStability`                                 | The record stays consistent with each declared framework                             | It holds for the whole neutral class, and it is equivalent to neutrality                                  | The same class decision as for common ground                                                    |

### Distinctions

| Kind of result             | What it covers here                                                                                      |
| -------------------------- | -------------------------------------------------------------------------------------------------------- |
| Direct check               | Hashes, locations, links, kinds of statement, and consistency with each listed framework                 |
| Bounded demonstration      | The four-statement model below. It covers every framework over those four statements and nothing larger. |
| Required assumption        | Referential fixing, faithful attribution, admissibility of frameworks, and the choice of framework class |
| Proved semantic neutrality | `Neutral`, for one record and one framework class, in classical propositional logic                      |
| Neutrality by design       | `NeutralByDesign`. It also needs a permitted basis, fixed at design time, that establishes neutrality.   |

Checking a list of frameworks shows compatibility with that list.
It does not show neutrality for frameworks that nobody listed.
Only the general proof reaches those, and only within its hypotheses.

### Neutrality, Common Ground, and Extension Stability

Neutral Substrate proves that foundational restriction and
Referential Common Ground together give neutrality.
The converse also holds: every neutral record satisfies common ground.
Two equivalences follow:

- **Under the foundational restriction,**
  a record is neutral exactly when Referential Common Ground holds.
- **Without further assumptions,**
  a record is neutral exactly when it is extension stable.

The restriction cannot be dropped from the first.
In the small model below, the referential part of the record that states a verdict
is compatible with all 6,561 neutral frameworks.
The whole record is compatible with 4,374 of them.

The second equivalence states what a program would need to establish:
the whole record stays consistent with every admissible framework.
The first helps to explain a result,
because it traces neutrality to what is referentially fixed.

**The open difficulty is the word "every."**
A program can check a finite selection of frameworks.
Compatibility with the entire admissible class needs a general proof,
and a justified description of that class.

Neither equivalence establishes neutrality by design.

### Design-Time Support

A record format could support neutrality by design.
If a format admits only record statements that can always hold together,
the general proof covers every record in that format before any is written.
The theory still requires someone to declare which design-time bases are permitted.
That choice is not made here.

## Case 1. One Component, Different Judgments

The case was planned with a fixed component.
The evidence does not yet fix it, so identity is the first step.
Two parties may judge differently whether a vulnerability applies to it.
The question is one of applicability:

> Does CVE-2020-25649 apply to this component as used in this product?

The record holds each party's answer with its source.
It gives no answer of its own.

### Source Terminology

Each source's original term is kept.
CycloneDX includes the term `exploitable`, OpenVEX includes `affected`,
and CSAF includes `known_affected`.
Treating such terms as equivalent is itself an interpretation,
so any mapping between them is recorded with its author and its reason.

### Evidence

| Role             | Item                                                                                                                                                                                                                                                                             |
| ---------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Preserved SBOM   | [gen-cyclonedx-9dcf635da297](https://github.com/structural-explainability/se-pilot-identity-preservation-supply-chain-software/blob/main/generalization/sources/gen-cyclonedx-9dcf635da297.cdx.json), SHA-256 `9dcf635da297fbc9ce6c2d4d78c6998ac1b00ef44514d771ad8663510ef444be` |
| Component        | `/components/0`: `pkg:maven/com.fasterxml.jackson.core/jackson-databind@2.10.0?type=jar`, with eight recorded hashes                                                                                                                                                             |
| Public statement | [VEX/vex.json](https://github.com/CycloneDX/bom-examples/blob/7d9172d00c88c05a8f1ccb90589d111870fc9d86/VEX/vex.json) at the same upstream revision as the SBOM, SHA-256 `45594a106740d33c13ceca5a91168327b3aec7842587526506221dacce025900`                                       |

The hash of the preserved SBOM equals the hash of the upstream file.
None of the preserved CycloneDX and SPDX documents contains
a vulnerability entry or a security reference.
The public statement is therefore an addition, and it is cited rather than copied.

The statement covers CVE-2020-25649.
Its analysis says `not_affected`, because the vulnerable code is not reachable.
Its recommendation is to upgrade to 2.10.5.1 or higher.
The product named in the SBOM, `com.example/example-app`, is fictional.

Three limits apply:

- **The link names another SBOM.**
  The statement refers to SBOM serial number `3e671687-395b-41f5-a30f-a58921a69b79`.
  The SBOM beside it is `5f0f0da9-c03d-47d8-b38d-009e6df67094`.
  The next section describes what this leaves open.
- **The two parts may not disagree.**
  "The vulnerability is reported for this component version" and
  "the vulnerability applies to the component as used in this product"
  are different claims. Both can hold.
  The case needs two parties who judge the same claim.
- **It is a published example.**
  It was constructed by its authors to illustrate the format.
  It was not constructed for this investigation, and it is not a real dispute.

### Identity Before Neutrality

The statement's `affects` field identifies the component only by a link.
Its prose names the library and does not say which occurrence it means.
The link holds an SBOM serial number and an entry reference.
The entry reference has the spelling of a package URL (PURL).
The statement has no field declared to contain a PURL, and it records no hash.
In the SBOM, the same text appears both as the entry reference
and in the field declared to contain a PURL.

Four things are kept apart:

- The reference texts match.
- The SBOM serial numbers differ.
  This does not establish that the components are distinct.
- A coordinate-based interpretation may support correspondence
  under stated assumptions.
- Correspondence between the particular component occurrences,
  and their use in the product, remains undetermined.

Whether a matching PURL is sufficient depends on what is being identified.

| Intended referent                          | Is a matching PURL sufficient?        | What this evidence offers                                |
| ------------------------------------------ | ------------------------------------- | -------------------------------------------------------- |
| Package coordinate                         | Potentially, under a stated criterion | Matching text, read as a PURL                            |
| Exact binary artifact                      | Not necessarily                       | Hashes in the SBOM, and none in the statement to compare |
| Particular component occurrence in an SBOM | Not necessarily                       | Different SBOM serial numbers                            |
| Particular component deployed in a product | Not necessarily                       | Nothing direct                                           |

Two reviewers can then work from the same record with different objectives:

- **Reviewer 1 investigates correspondence by PURL.**
  The criterion is declared, and every result is conditional on it.
  Reaching the applicability question also needs a stated premise
  that connects the coordinate with its use in the product.
- **Reviewer 2 investigates component matching evidence.**
  On this evidence, correspondence is undetermined.
  That is not a finding that the components are different.

The record keeps both references and does not say that they correspond.
Each criterion belongs to the reviewer who declares it.
The reviewers are constructed to show the method.
They are not independent sources that disagree.

### Small Model

The model has four statements: the component entry is recorded,
party A asserts that the claim applies,
party B asserts that it does not, and the claim itself.
The two assertions are constructed.
The model covers every consistent framework over those statements, up to equivalence.

| Record                                  | Compatible, all 65,535 consistent frameworks | Compatible, the 6,561 neutral frameworks |
| --------------------------------------- | -------------------------------------------- | ---------------------------------------- |
| Entry and both attributed assertions    | 49,152                                       | 6,561                                    |
| The same, with the claim stated as true | 32,768                                       | 4,374                                    |

Declared frameworks give these results:

| Framework                     | Neutral framework | With the attributed record | With the verdict stated |
| ----------------------------- | ----------------- | -------------------------- | ----------------------- |
| Relies on A                   | Yes               | Applies                    | Applies                 |
| Relies on B                   | Yes               | Does not apply             | Conflict                |
| Judges that the claim applies | Yes               | Applies                    | Applies                 |
| Judges that it does not       | Yes               | Does not apply             | Conflict                |
| Endorses every cited party    | No                | Conflict                   | Conflict                |
| Denies that B asserted it     | No                | Conflict                   | Conflict                |

The same record supports opposite judgments, and the record does not change.
The last two frameworks show where that stops.
They are consistent, so consistency alone does not exclude them.
This agrees with `compatible_bare_iff_valid` in Common Ground.

### Recording, Endorsing, and Establishing

| Activity     | Meaning                                                        | Where it belongs                                                             |
| ------------ | -------------------------------------------------------------- | ---------------------------------------------------------------------------- |
| Recording    | Stating, with its source, that a party made an assertion.      | The shared record                                                            |
| Endorsing    | Accepting the asserted proposition under an interpretive rule. | A framework                                                                  |
| Establishing | Justifying a conclusion using evidence under stated criteria.  | Open; the theory has only an abstract condition that a framework be grounded |

Endorsement is not inherently incompatible with neutrality.
The model shows where the conflict arises:

| Endorsement rule                             | Only A asserts | Only B asserts | Both assert |
| -------------------------------------------- | -------------- | -------------- | ----------- |
| Endorse A only                               | Applies        | Open           | Applies     |
| Endorse everyone                             | Applies        | Does not apply | Conflict    |
| Endorse everyone, and A prevails in conflict | Applies        | Does not apply | Applies     |

The first and third rules are neutral frameworks. The second is not.
It moves from attribution to truth for every party,
and it has no rule for opposed assertions.
The record itself makes no such move and stays consistent.

This framework is not declared inadmissible because it prevents the result.
If it is admissible, the record of both assertions is not neutral
for a class that contains it.
A report would state the class for which neutrality holds,
name this framework as incompatible, and give the reason.

### Effect of the Foundational Restriction

The restriction ranges over everything that the record entails.
In the model the attributed record entails 16,384 propositions, up to equivalence.
Only 128 of them can be expressed in the record statements alone.
An example of the others is "the entry is recorded, or the claim applies."

A program that accepts only propositions written in record statements
would therefore reject every such record.
The check must accept whatever follows from permitted statements.
Neutral Substrate's discriminating model makes the same choice with `closureFixing`,
and its doubt UM-003 asks when that choice is justified.

### Results That Would Count Against the Obligations

- A real assertion cannot be recorded with its source without also asserting its content.
- A framework that a domain reviewer accepts as reasonable is not neutral
  on the record statements.
- Two documented judgments, stated precisely, turn out to be about different claims
  in every candidate pair.
- The record must change before one of the parties can use it.

## Case 2. Different Criteria for the Same Component

The parties now disagree about whether two entries are the same component.

### What the Preserved Evidence Shows

[Freeze 04](https://github.com/structural-explainability/se-pilot-identity-preservation-supply-chain-software/blob/main/comparison/REPORT_FREEZE_04.md)
applied two hash policies to the same 8,386 source occurrences.
The result changed for 2,252 of them when SHA-1 was no longer admitted.
In 1,125 cases, a supported correspondence became `no_source_anchor`.

That is a difference in what each policy supports.
It is not a framework-variant proposition.
`FrameworkVariantProposition` needs one framework that entails a claim
and another that entails its negation.
The restricted policy never says that two entries are different.

The charter adds a second limit.
Policies declared by an analyst are not independent systems that disagree.

### What Changes from Case 1

- **The record must refer to entries, not to components.**
  "The component" is what the parties dispute.
  An entry is fixed by a document hash and a location.
- **Identity stays with the parties.**
  Each party's criterion belongs to its framework.
  The record holds the hashes and identifiers that the criteria use.
- **Common Ground does not cover records that assert identity.**
  Its decisions exclude them.
  A record of entries alone may fall within its scope.
  That needs an explicit decision before the general proof is applied.
- **Existing programs already compute part of the answer.**
  IdentityOps reports whether a pair is required, forbidden, or undetermined
  under recorded commitments, and the Interpretive Kernel reports
  which entries a criterion forces together.
  Neither should be rebuilt.

## Proposed Order of Work

Each step can stop the next one.

1. **State the identity question for Case 1.**
   Name the intended referent, the criterion, and its assumptions.
   Label every result that depends on them as conditional.
2. **Find the pair of assertions for Case 1.**
   Both must address the same precisely stated claim.
   Write the results that would count against the obligations first.
3. **Discuss separately whether the Lean statements below belong in the theories.**
   This page does not decide it.
4. **State a finite check in Lean** for `NeutralOn` and for compatibility,
   over a finite list of statements, with a theorem that its answer is correct.
   Persistence's `Commitment/Finite.lean` is the pattern.
5. **Write an independent program** that reads the record and the frameworks,
   and compare its results with the Lean check.
6. **Run Case 1** on the preserved SBOM, with adversarial records and frameworks.
   Include a stated verdict, a missing source, a link that names another SBOM,
   and a framework that is not neutral.
7. **Ask for domain review** of the claims, attributions, and framework class.
8. **Return to Case 2** when an independent source asserts that two entries differ.

## Prerequisites

| Prerequisite                                              | Kind of support it serves | State                                                        |
| --------------------------------------------------------- | ------------------------- | ------------------------------------------------------------ |
| Two documented, opposed judgments of one claim            | Scientific justification  | Not found in the preserved evidence                          |
| Evidence that both references concern the same component  | Scientific justification  | Undetermined; may be investigated under a declared criterion |
| A justified description of the admissible framework class | Scientific justification  | Open; Common Ground UM-002                                   |
| A stated reason for the permitted kinds of statement      | Scientific justification  | Open; Neutral Substrate UM-003                               |
| General statements in the owning theories                 | Verified computation      | Proofs compile; not yet proposed for release                 |
| A finite check with a correctness theorem                 | Verified computation      | Does not exist                                               |
| An independent implementation and comparison              | Tested conformance        | Does not exist                                               |
| Independently asserted difference for Case 2              | Scientific justification  | Not found                                                    |
| A location for the experiment                             | None                      | Deferred until requirements are demonstrated                 |

The vulnerability matching repository holds public validation fixtures
and a prospective corpus.
Its protocol excludes both from uses like this one.
Neither is proposed here, and the prospective corpus was not opened.

## Questions for Review

- How should the admissible framework class be described,
  so that compatibility with all of it can be established?
- What evidence, beyond matching reference texts, would support correspondence
  between the component occurrences and their use in the product?
  A PURL-based correspondence may be investigated under a declared criterion.
  This does not decide that the correspondence holds.

## Evidence for the Findings

### General Statements

All five proofs compile with Common Ground v0.2.1, Neutral Substrate v0.13.0,
and Lean 4.35.0.
They use at most Lean's three standard axioms, and two of them use none.
They are recorded here as evidence and are not part of either theory.

```lean
import SE.CommonGround
import SE.NeutralSubstrate

open SE.Framework SE.Logic SE.Logic.Language SE.Logic.Theory SE.Referent SE.Substrate
open SE.NeutralSubstrate SE.NeutralSubstrate.FrameworkRelative
open SE.NeutralSubstrate.Neutrality SE.NeutralSubstrate.Assumptions
open SE.NeutralSubstrate.Classification
open SE.CommonGround.Logic SE.CommonGround.Scope SE.CommonGround.Result

set_option autoImplicit false

universe u v w x y z

/-- A satisfiable record over `V` is neutral for frameworks neutral on `V`. -/
theorem neutral_of_neutralOn
    {Atom : Type u} {R : ReferentCarriers.{v}}
    {S : SubstrateSystem.{u, v, w} (language Atom) R} {s : S.Carrier}
    {M : FrameworkSystem.{u, x} (language Atom).carrier}
    {V : Vocabulary Atom}
    (hV : TheoryIn V (S.commitments s))
    (hsat : ∃ v : Valuation Atom, Satisfies v (S.commitments s))
    (hM : ∀ F, F ∈ FrameworkClass (semanticConsequenceSystem Atom) M →
      NeutralOn V (M.commitments F)) :
    Neutral (semanticConsequenceSystem Atom) S s M := by
  have h : ExtensionStability (semanticConsequenceSystem Atom) S s M := by
    apply extensionStability_iff.mpr
    intro F hF
    rw [substrateFrameworkCommitments_eq]
    obtain ⟨w, hw⟩ := neutralOn_iff_compatible.mp (hM F hF) _ hV hsat
    exact consistent_iff_satisfiable.mpr
      ⟨w, satisfies_combine_iff.mpr (satisfies_union_iff.mp hw)⟩
  exact neutral_iff.mpr ⟨interpretiveNonCommitment_of_extensionStability h, h⟩

/-- A neutral record satisfies Referential Common Ground. -/
theorem commonGround_of_neutral
    {L : PropositionalLanguage.{u}} {R : ReferentCarriers.{v}}
    {C : ConsequenceSystem L} {S : SubstrateSystem.{u, v, w} L R}
    {F : ReferentialFixing L R} {A : SE.NeutralSubstrate.Attribution.AttributionSystem.{u, x} L}
    {B : SE.NeutralSubstrate.Attribution.AttributionalBasisFixing C A} {s : S.Carrier}
    {M : FrameworkSystem.{u, y} L.carrier}
    (h : Neutral C S s M) :
    ReferentialCommonGround C S F A B s M := by
  apply SE.NeutralSubstrate.Attribution.referentialCommonGround_of_frameworkCompatibleCommitmentSet
  apply frameworkCompatibleCommitmentSet_iff.mpr
  intro f hf
  apply consistent_of_not_entailsBottom
  intro hbot
  refine not_entailsBottom_of_consistent
    (extensionStability_iff.mp (extensionStability_of_neutral h) f hf) ?_
  apply C.cut (U := combine (ReferentialCommitments C S F s) (M.commitments f)) ?_ hbot
  intro q hq
  rcases mem_combine_iff.mp hq with hq | hq
  · exact entails_substrateFrameworkCommitments_of_substrateCommitment
      (substrateCommitment_of_mem_referentialCommitments hq)
  · rw [substrateFrameworkCommitments_eq]
    exact C.entailsOfMem (mem_combine_iff.mpr (Or.inr hq))

/-- Contestability follows when some admissible framework refutes each contested claim. -/
theorem contestability_of_refuted
    {L : PropositionalLanguage.{u}} {R : ReferentCarriers.{v}}
    {C : ConsequenceSystem L} {K : CausalNormativeClassification.{u, x} L} {c : K.Context}
    {G : InterpretiveStatusFixing.{u, x} L K.Context}
    {S : SubstrateSystem.{u, v, w} L R} {F : ReferentialFixing L R} {s : S.Carrier}
    {M : FrameworkSystem.{u, y} L.carrier} {D : DesignTimeGuaranteeSystem.{z}}
    (h : ∀ p, p ∈ ContestedCausalOrNormativeClass C K c G S F s →
      ∃ f, f ∈ FrameworkClass C M ∧
        C.entails (SubstrateFrameworkCommitments S s M f) (L.neg p)) :
    Contestability C K c G S F s M D := by
  apply contestability_iff.mpr
  intro p hp hg
  obtain ⟨f, hf, hneg⟩ := h p hp
  exact not_entails_neg_of_frameworkInvariantProposition
    (holds_of_guaranteedAtDesignTime hg) hf hneg

/-- Under the foundational restriction, neutrality is Referential Common Ground. -/
theorem neutral_iff_commonGround_of_restricted
    {L : PropositionalLanguage.{u}} {R : ReferentCarriers.{v}}
    {C : ConsequenceSystem L} {S : SubstrateSystem.{u, v, w} L R}
    {F : ReferentialFixing L R} {A : SE.NeutralSubstrate.Attribution.AttributionSystem.{u, x} L}
    {B : SE.NeutralSubstrate.Attribution.AttributionalBasisFixing C A} {s : S.Carrier}
    {M : FrameworkSystem.{u, y} L.carrier}
    (hr : FoundationalLayerRestrictedToPermittedClasses C S F A B s) :
    Neutral C S s M ↔ ReferentialCommonGround C S F A B s M :=
  ⟨commonGround_of_neutral, neutral_of_restricted_of_commonGround hr⟩

/-- Neutrality is extension stability. -/
theorem neutral_iff_extensionStability
    {L : PropositionalLanguage.{u}} {R : ReferentCarriers.{v}}
    {C : ConsequenceSystem L} {S : SubstrateSystem.{u, v, w} L R} {s : S.Carrier}
    {M : FrameworkSystem.{u, y} L.carrier} :
    Neutral C S s M ↔ ExtensionStability C S s M :=
  ⟨extensionStability_of_neutral, fun h =>
    neutral_iff.mpr ⟨interpretiveNonCommitment_of_extensionStability h, h⟩⟩

#print axioms neutral_of_neutralOn
#print axioms commonGround_of_neutral
#print axioms contestability_of_refuted
#print axioms neutral_iff_commonGround_of_restricted
#print axioms neutral_iff_extensionStability
```

Only the first is limited to classical propositional logic.
The others hold for any consequence system that Neutral Substrate allows.

The first concludes `Neutral`, not `NeutralByDesign`.
It does not carry over to first-order logic with equality.
That matters for Case 2, where criteria may use equality.

### Model Program

This program needs only the Python standard library.

```python
"""Check every framework over four statements."""

from itertools import product

# recorded component, A asserts, B asserts the opposite, claim applies
WORLDS = list(product((False, True), repeat=4))


def models(rule):
    """Return the worlds that satisfy a rule, as a bit mask."""
    return sum(1 << i for i, world in enumerate(WORLDS) if rule(*world))


RECORD_STATES = [
    models(lambda c, a, b, q, state=state: (c, a, b) == state)
    for state in product((False, True), repeat=3)
]
ATTRIBUTED = models(lambda c, a, b, q: c and a and b)
VERDICT = models(lambda c, a, b, q: c and a and b and q)
CONSISTENT = range(1, 1 << 16)
NEUTRAL = [f for f in CONSISTENT if all(f & state for state in RECORD_STATES)]

print("frameworks", len(CONSISTENT), "neutral", len(NEUTRAL))
for name, record in (("attributed", ATTRIBUTED), ("verdict", VERDICT)):
    print(name, sum(1 for f in CONSISTENT if f & record), sum(1 for f in NEUTRAL if f & record))

ENTAILED = [p for p in range(1 << 16) if p & ATTRIBUTED == ATTRIBUTED]
IN_VOCABULARY = [p for p in ENTAILED if all(p & s in (0, s) for s in RECORD_STATES)]
print("entailed", len(ENTAILED), "in record vocabulary", len(IN_VOCABULARY))

VERDICT_REFERENTIAL = sum(state for state in RECORD_STATES if state & VERDICT)
print("verdict, referential part", sum(1 for f in NEUTRAL if f & VERDICT_REFERENTIAL))

RULES = {
    "endorse A only": lambda c, a, b, q: not a or q,
    "endorse everyone": lambda c, a, b, q: (not a or q) and (not b or not q),
    "endorse everyone, A prevails": lambda c, a, b, q: (not a or q) and (not b or a or not q),
}
RECORDS = {"only A": (True, True, False), "only B": (True, False, True), "both": (True, True, True)}
JUDGMENTS = {(): "conflict", (False,): "does not apply", (True,): "applies", (False, True): "open"}
for name, rule in RULES.items():
    row = []
    for label, state in RECORDS.items():
        claims = tuple(sorted({w[3] for w in WORLDS if w[:3] == state and rule(*w)}))
        row.append(f"{label}: {JUDGMENTS[claims]}")
    print(name, "|", ", ".join(row))
```

It prints:

```text
frameworks 65535 neutral 6561
attributed 49152 6561
verdict 32768 4374
entailed 16384 in record vocabulary 128
verdict, referential part 6561
endorse A only | only A: applies, only B: open, both: applies
endorse everyone | only A: applies, only B: does not apply, both: conflict
endorse everyone, A prevails | only A: applies, only B: does not apply, both: applies
```

It has no independent implementation and no correctness theorem.
Its counts are a bounded demonstration.
