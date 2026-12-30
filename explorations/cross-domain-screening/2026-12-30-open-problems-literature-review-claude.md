# Open Problems: Exploratory Literature Review

Date: 2026-12-30. Carried out by Claude at the user's request.

## Question

Where do practitioners and researchers explicitly report unresolved difficulties in:

1. establishing identity or correspondence,
2. determining what persists through change,
3. reconciling judgments made under different assumptions,
4. establishing whether evidence still warrants a conclusion after circumstances change?

No framework, implementation, or solution is proposed here.

## Summary

- **The clearest unmet need is in question 4, in safety assurance.**
  Deciding which safety evidence survives a change is reported as manual,
  costly, and poorly supported by tools. Overlooked impact is linked to accidents.
- **Question 1 has one well-documented unsolved technical problem.** CISA describes
  software identifiers that anyone can derive and that also support grouping
  as an unsolved engineering challenge. Most other identity difficulties found are
  failures of adoption, coordination, or data quality.
- **Question 2 is mostly answered relative to a purpose.** Where the purpose is fixed,
  adequate methods often exist. The hard cases are products whose
  important attributes are not fully known.
- **Question 3 often resolves once evidence and criteria are shared.** The remainder
  is hard: dependence between models, and measurements that disagree without explanation.
- **No source found asks for one cross-domain treatment of the four questions.**
  Each field states its problem in its own terms. This was only lightly searched.

## How to Read the Evidence

| Mark | Meaning |
| --- | --- |
| **[R]** | Relevant passages of the source were read |
| **[P]** | Source partly read, or read through an extraction tool's summary |
| **[S]** | Search excerpt only; check the source before citing |

| Status | Meaning |
| --- | --- |
| **Open** | Experts report no adequate method |
| **Limit** | The available information cannot settle the question; the gap is managed by assumption |
| **Adoption** | Workable methods exist but are not used, funded, or agreed on |
| **Adequate** | Existing methods serve the stated purpose |

Status assignments are the reviewer's reading unless a source is credited with them.

## Findings at a Glance

| Domain | Question | Status | Strength of support |
| --- | --- | --- | --- |
| Safety evidence after a change | 4, 2 | Open in older sources; current extent unmeasured | Strong |
| Cumulative change in certified aircraft | 4, 2 | Open in 2019; current status unchecked | Strong |
| Software identifiers with grouping | 1 | Open | Strong |
| Climate model dependence | 3 | Open | Strong |
| Newtonian constant G | 3 | Open (cause unknown) | Strong |
| Non-inferiority trials | 4 | Limit | Strong |
| AI performance after deployment | 4 | Limit, with active research | Moderate |
| Flood frequency under changing climate | 4 | Open | Moderate |
| Cell and gene therapy comparability | 2, 4 | Open | Moderate |
| Complex generic drugs | 1, 2 | Open, may be dated | Moderate |
| Security certification after a patch | 4 | Mixed: Adoption and cost | Moderate |
| Post-quantum inventory | 1, 2 | Mixed: tool gaps shown; purpose not studied | Moderate |
| Patient record matching | 1 | Adoption and data quality | Strong |
| Identity links in the Web of Data | 1 | Mixed: Adoption and Open | Strong |
| Taxonomic names and concepts | 1, 2 | Adoption | Moderate |
| Genetic variant classification | 3, 4 | Mostly Adequate when evidence is shared | Strong |
| Retracted trials in later evidence | 4 | Adoption | Strong |
| SBOM tool disagreement | 1, 3 | Mostly missing definitions | Strong |
| Method tracking in source code | 1, 2 | Adequate | Strong |
| Census tract comparison | 2 | Adequate with source microdata | Moderate |
| ICD-9 to ICD-10 trends | 2, 3 | Adequate for some codes, not others | Strong |
| Cell line identity | 1 | Adoption | Moderate |

## Promising Leads

### 1. Safety evidence after a change

**Reported difficulty.** De la Vara and colleagues surveyed practitioners
on how a change affects safety evidence. They received 97 valid responses covering
16 application domains, 28 countries, and 47 safety standards.

- The analysis was most often performed fully manually.
- Insufficient tool support was the most frequent challenge: 50% of the 90 who answered
  met it on most or every project.
- Respondents reported almost 100 tools, but no commercial impact analysis tool
  covered all evidence types.
  [[R] survey, IEEE TSE 2016](https://web-backend.simula.no/sites/default/files/publications/files/iasurvey_tse_preprint.pdf)

**Consequences.** The authors say accidents or near-accidents from inadequate
impact analysis occur in practically every application domain, and cite Ariane 5. **[R]**

**Existing methods.** Standards require impact analysis. Research offers modular safety
cases, assumption and guarantee contracts, and maintenance techniques. A systematic review
of 2000 to 2020 work found the approaches pessimistic (they flag more as affected than is),
with limited quantitative assessment and few change scenarios covered.
[[S] SAFECOMP 2021](https://www.es.mdu.se/publications/6208-Safety_Case_Maintenance__A_Systematic_Literature_Review)

**Is it still open?** Possibly. In 2018, Cheng and colleagues interviewed nine experts, who rated
change management among the most significant challenges, as a 2024 paper reports.
[[P] arXiv 2411.03657](https://arxiv.org/html/2411.03657)
No recent measure of the extent of the problem was found.
In a related area, an October 2026 preprint replayed 714 public data pipelines. Reuse based on
declared dependencies used a changed, undeclared input in 3.3% of commits, affecting
31% of pipelines. Adding static import analysis cut stale reuse to 0.4%.
[[P] arXiv 2610.27672](https://arxiv.org/html/2610.27672v1)

**Limits of this lead.** The survey is ten years old and its respondents may not be
representative. The 2026 result suggests that part of the problem yields to ordinary
dependency tracking.

### 2. Cumulative change and inherited assumptions

**Reported difficulty.** The Joint Authorities Technical Review of the Boeing 737 MAX found
the FAA's Changed Product Rule process was followed and worked for discrete changes. It did not
adequately address cumulative effects, system integration, or human factors. As MCAS evolved,
design assumptions were not adequately reviewed, updated, or validated, and
safety assessments were not consistently updated.
[[R] JATR report, 2019](https://www.faa.gov/sites/faa.gov/files/2021-08/Final_JATR_Submittal_to_FAA_Oct_2019.pdf)

**Consequences.** The review followed two fatal accidents.

**A parallel in space systems.** An industry report on heritage hardware says
that poor assumptions are sometimes made about suitability, decision makers often lack
appropriate methods, and unrevisited reuse decisions can leave deficiencies undiscovered
until orbit.
[[R] Aerospace TOR-2010(8591)-19](https://aerospace.org/sites/default/files/maiw/TOR-2010(8591)-19.pdf)

**Existing methods.** Re-qualification, change-impact procedures, and, for heritage hardware,
the scoring criteria in that report.

**Limits of this lead.** The aircraft failure also involved oversight, communication, and
human factors; it is not purely a reasoning gap. FAA rulemaking on the rule continued into 2026
and its outcome was not checked.

### 3. Software identity: precise and groupable at once

**Reported difficulty.** CISA states that no existing software identifier adequately
provides both timely availability and support for precision with grouping. It calls inherent
identifiers that support grouping an unsolved engineering challenge. A scanner finds one
variant, while a vulnerability record may cover a range of them.
[[R] CISA, October 2023](https://www.cisa.gov/sites/default/files/2023-10/Software-Identification-Ecosystem-Option-Analysis-508c.pdf)

**Consequences.** Missed or false vulnerability matches. In April 2026 NIST
reportedly stopped enriching every CVE, which reduces the matching data available.
[[S] CSA research note](https://labs.cloudsecurityalliance.org/research/csa-research-note-nist-nvd-enrichment-overhaul-20260429-csa/)

**Existing methods.** CPE, purl, and OmniBOR each serve part of the need. The SBOM Forum
argued in 2022 that existing identifiers could largely address the naming problem, and that the
steps were not technically difficult.
[[R] SBOM Forum proposal](https://owasp.org/assets/files/posts/A%20Proposal%20to%20Operationalize%20Component%20Identification%20for%20Vulnerability%20Management.pdf)

**Reading.** Experts disagree on how much is unsolved. Naming managed packages is largely an
adoption problem. Grouping derived identifiers, and naming software outside package
managers, is less settled.

### 4. Products whose important attributes are not fully known

**Cell and gene therapy.** After a manufacturing change, a developer must show the product is
comparable. A trade society calls this a recurring hurdle and notes that inadequate
data can lead to a clinical hold.
[[S] ASGCT](https://asgct.org/advocacy/policy-statement-landing/2023/manufacturing-changes-and-comparability-for-human)
FDA's page still shows the 2023 comparability guidance as a draft.
[[R] FDA](https://www.fda.gov/regulatory-information/search-fda-guidance-documents/manufacturing-changes-and-comparability-human-cellular-and-gene-therapy-products)
Later 2026 guidance reportedly adds flexibility for low-risk changes. **[S]**

**Complex generic drugs.** Regulators have long-established rules for small molecules, but
sameness is hard to show for iron-carbohydrate drugs, liposomes, and glatiramoids. FDA lists
sameness methods as a research priority.
[[S] FDA](https://www.fda.gov/science-research/focus-areas-regulatory-science-report/focus-area-increasing-access-complex-generic-drug-products)

**Limits of this lead.** The FDA draft itself could not be opened. The strongest statements
come from industry groups with an interest in lighter requirements.

### 5. Dependence between models

**Reported difficulty.** Agreement among climate models counts as support only to the extent
that the models are independent. A 2019 review by specialists says there is no universally
accepted way to define whether ensemble members are independent.
[[P] Abramowitz et al. 2019](https://esd.copernicus.org/articles/10/91/2019/)

**Existing methods.** Weighting by shared ancestry or by similarity of output. A later paper
reports a community view that no single approach fits every use.
[[S] Nature Communications 2021](https://link.springer.com/10.1038/s41467-020-20635-w)

**Reading.** The review suggests a universal definition is unlikely, so the
open question may be how to choose one for each application.

## Limits That Are Managed, Not Solved

**Non-inferiority trials.** With no placebo arm, the effect of the comparison drug is not
measured and must be assumed from past trials. FDA says that when disease definitions
or treatment have changed substantially, the constancy assumption may not be supported and the
design may not be justified.
[[R] FDA guidance](https://www.fda.gov/media/78504/download)
This is an exceptionally clear statement of question 4 by a regulator. The field knows the limit
and manages it with conservative margins and judgment.

**AI performance without outcome labels.** Published results are reported to show that degradation
cannot be detected with certainty from unlabeled data alone.
[[S] arXiv 2501.10774](https://arxiv.org/pdf/2501.10774)
Methods with guarantees exist under added assumptions.
[[S] arXiv 2506.05047](https://arxiv.org/html/2506.05047v4)
In 2025 FDA asked the public for practical ways to measure real-world performance of AI devices.
[[R] FDA request](https://www.fda.gov/medical-devices/digital-health-center-excellence/request-public-comment-measuring-and-evaluating-artificial-intelligence-enabled-medical-device)

**Flood frequency.** The US guideline, Bulletin 17C, assumes past floods represent future ones
in basins without major alteration. USGS says it gives no guidance on incorporating
nonstationarity, that ignoring it can yield poor design estimates, and that
nonstationary methods add uncertainty that is hard to quantify.
[[S] USGS](https://pubs.usgs.gov/publication/sir20255034/full)

**The constant G.** The 16 values behind the 2022 recommendation needed an expansion factor of 3.9
to bring their inconsistencies to an acceptable level. The factor makes the values usable
together without explaining why they disagree.
[[R] CODATA 2022](https://arxiv.org/pdf/2409.03787)

## Negative Findings

These looked like open problems and turned out to be largely something else.

**Tracking code through refactoring: adequate.** On one benchmark, two recent tools reached
F1 scores of about 98% and 99% at the commit level. The notable discovery was errors in earlier
reference data. The evaluation covers Java methods and was run by one tool's authors.
[[R] HistoryFinder, 2025](https://arxiv.org/pdf/2507.14716)

**Variant classification: mostly resolved by sharing.** Four laboratories agreed at the outset on
88.3% of 6,169 shared variants. Of 242 disagreements reassessed, 87.2% were resolved through
current criteria or shared internal data. The other 31 persisted because
laboratories applied the same guidelines differently.
[[R] Harrison et al. 2017](https://pmc.ncbi.nlm.nih.gov/articles/PMC5600649)
A separate gap remains: who must reinterpret results and recontact patients is unsettled,
largely for reasons of cost and responsibility.
[[S] Frontiers in Genetics 2025](https://www.frontiersin.org/journals/genetics/articles/10.3389/fgene.2025.1685854/pdf)

**Retracted trials: known remedy, not applied.** Removing retracted trials changed statistical
significance in 16.0% of 3,902 meta-analyses and direction in 8.4%. Distorted reviews reached
157 guideline documents. The recalculation is routine; notification and correction are what fail.
[[R] BMJ 2025](https://eprints.whiterose.ac.uk/id/eprint/226007/1/bmj-2024-082068.full.pdf)

**SBOM disagreement: mostly missing definitions.** Two tools covered 43.78% and 32.71% of JavaScript
dependencies, while a third exceeded 98%. The authors trace most divergence to identifiable
design choices and representation differences, because standards do not define what to include.
[[R] Prado et al. 2026](https://arxiv.org/pdf/2609.19920)

**Patient matching: no single fix, but not a conceptual mystery.** GAO reports wrong,
incomplete, and inconsistently formatted data. Stakeholders said no single
effort would solve it. The harm is real: missed links and wrong-patient errors.
[[R] GAO-19-197](https://www.gao.gov/products/gao-19-197)

**Census tracts: adequate with the right data.** A Census Bureau working paper finds estimates built
from original microdata considerably more accurate than interpolated ones.
[[S] CES-WP-22-16](https://www.census.gov/library/working-papers/2022/adrm/CES-WP-22-16.html)

**Diagnosis codes: uneven.** Crossing from ICD-9 to ICD-10 left heart attack rates
relatively stable but shifted others, with excess changes of −7.4% to +8.5% for one condition set.
For asthma, removing three codes eliminated the jump. Lack of one-to-one
meaning remains for some conditions.
[[R] Mainor et al. 2019](https://pmc.ncbi.nlm.nih.gov/articles/PMC6535377)

**Cell lines: adoption.** Profiling methods exist, yet a study of 482 tumor lines found 20.5% wrongly
identified. Profiling alone misses some cross-species contamination, and profiles can drift.
[[S] Scientific Reports 2017](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC5575032/)

**Glyphosate: partly different questions.** IARC assesses hazard; regulators assess risk. EFSA and BfR
authors also cite different data sets and evaluation methods. They took part in the EU
evaluation, so this is one side's account.
[[P] Tarazona et al. 2017](https://pmc.ncbi.nlm.nih.gov/articles/PMC5515989)

**ESG ratings: mostly undefined targets.** Measurement differences are credited with 56% of the
divergence, scope with 38%, and weights with 6%.
[[P] Berg et al. 2022](https://academic.oup.com/rof/article/26/6/1315/6590670)

## Mixed Cases

**Identity links in the Web of Data.** Estimates of wrong `owl:sameAs` links range from 2.8% to 20%.
Alternatives exist but lack uptake and formal semantics, and the survey says contextual
identity needs further investigation. The survey is from 2019, and little practical harm was
documented in what was read.
[[R] Raad et al. 2019](https://arxiv.org/pdf/1907.10528)

**Taxonomic concepts.** Specialists argue that names alone are not sufficient to integrate biodiversity
data. Concept alignment methods exist but are generally not implemented. Evidence of
conservation harm was not found.
[[S] iDigBio discussion](https://www.idigbio.org/wiki/index.php/Taxon_concept_discussion)

**Security certification after a patch.** Common Criteria has a maintenance process, but it
does not consider an evolving attack landscape, and there is no fixed method for deciding
whether a change is major or minor.
[[R] CCDB-011, 2021](https://commoncriteriaportal.org/files/operatingprocedures/CCDB-011-v2.2-2021-Sep-30-Final-Assurance_Continuity.pdf)
Evaluators report that re-certification is mostly avoided because of cost and time.
[[S] jtsec](https://jtsec.es/papers/Technical/Report_Patch_Management.pdf)

## Relevance to This Repository's Topic

**Need for inventory: documented.** NIST's draft says system owners are often unaware of which
components contain cryptography or how it is used.
[[R] SP 1800-38B draft, 2023](https://www.nccoe.nist.gov/sites/default/files/2023-12/pqc-migration-nist-sp-1800-38b-preliminary-draft.pdf)

**Tool gaps: shown in a small test.** In a December 2026 testbed, 13 of 16 services supported
post-quantum key exchange, but the merged inventory listed no post-quantum algorithms among 66
entries.
[[P] Catak and Kuzlu 2026](https://arxiv.org/html/2612.35590)

**Correspondence of a cryptographic use across migration: no direct evidence of demand found.**
The testbed paper was not found to address purpose, or matching assets before and after migration. No
practitioner source was found that names this as an unmet need. This could mean a real gap,
a need not felt yet, or a search that was too narrow. This review cannot tell which.

## Patterns Across Domains

These are the reviewer's observations, not findings of any one source.

1. **Many disputes shrink once the purpose is stated.** SBOM, ESG, and
   hazard-versus-risk disagreements partly reflect different questions.
2. **Shared evidence resolves much, but not all.** The variant study is the cleanest example.
   What remains comes from applying the same rules differently.
3. **Unrecorded dependence is a recurring obstacle.** It appears in safety evidence, aircraft
   assumptions, data pipelines, and climate models.
4. **Some limits are informational.** Non-inferiority trials and unlabeled monitoring lack the
   observation that would settle the matter.
5. **Organizational causes are common.** Cost, incentives, and responsibility explain
   much of the persistence of problems that already have methods.

Shared vocabulary across these fields does not show that they share one problem.

## Correction

2026-12-30: The first version credited the finding on change management to the 2024 paper
itself. It belongs to the 2018 interviews that the paper describes. The evidence that the
need is current is weaker than first stated, and the safety entry in the summary table now says so.

## Limits of This Review

- It is exploratory, not systematic: nearly 60 searches, mostly in English and weighted toward
  US sources, with no formal screening protocol.
- Items marked **[S]** rest on search excerpts.
- Searching for unresolved problems favors finding them. Successful practice is
  published less often as such.
- Authors who offer a remedy have reason to stress the difficulty.
- Searched but not assessed for lack of adequate evidence: CAD topological naming, digital
  preservation, forensic comparison, space object tracking, climate record homogenization,
  measurement invariance, nuclear plant aging, the Hubble tension, and many-analyst studies.
- Law, archaeology, linguistics, and finance beyond ESG were not searched.
- This project's own theory and earlier explorations were not used to choose or interpret sources.
  Overlap with them was not checked.
