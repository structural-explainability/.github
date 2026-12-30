# Exploratory literature review: Identity, persistence, disagreement, and enduring evidence

**Review date:** 2026-12-30  
**Scope:** Scientific, engineering, industrial, and institutional domains.

## Research question

Where do practitioners and researchers explicitly report difficulties in establishing identity or correspondence, determining what persists through change, reconciling judgments made under different assumptions, or determining whether evidence continues to warrant a conclusion after circumstances change?

This review does not presume that these difficulties share a cause, that existing methods are inadequate, or that a new framework is needed.

## Method and limitations

This is a purposive exploratory review, not a systematic literature review or a comprehensive search of subscription databases. Search terms included taxonomic concepts and provenance, species delimitation, variant interpretation discordance and reclassification, clinical model temporal shift, safety evidence change impact analysis, safety case maintenance, IFC GUID persistence, census linkage, occupational classification comparability, geographic crosswalks, biologic manufacturing comparability, dynamic data citation, scope 2 accounting, metrological equivalence, and many-analyst research.

The review prioritized original empirical papers, direct practitioner reports, regulatory and standards documents, and expert consensus assessments. Studies were retained when they addressed a concrete difficulty, provided evidence of consequences or explicit limitations, or provided a useful counterexample. Both successful and unsuccessful attempts to establish a gap were retained. Some sources were available only through abstracts or excerpts. Older studies establish a difficulty at the time studied, not necessarily its prevalence today. Search results and citations can be followed by using the direct links below.

Assessments distinguish:

- An empirical gap: evidence is insufficient to settle the substantive question.
- A methodological gap: a method is unavailable or demonstrably inadequate in a stated setting.
- A practical or institutional gap: a method exists but cannot reliably be executed at the required scale, cost, or organizational boundary.
- A bounded success or negative finding: an established method adequately addresses the particular documented problem, or the case does not demonstrate an unmet need.

These are review judgments, not a proposed framework. A standard that prescribes an approach is weaker evidence of operational adequacy than a documented successful application. A historical failure is not proof that the difficulty remains unresolved.

## Positive or qualified leads

### 1. Safety evidence change impact analysis — safety-critical engineering

**Question:** When requirements, designs, assumptions, verification artifacts, or operational environments change, which existing fragments of the safety evidence remain adequate?

De la Vara, Borg, Wnuk, and Moonen reported 97 valid survey responses from 16 application domains, 28 countries, and practitioners using 47 safety standards. The authors found low automation, inadequate tool support, substantial tracing burdens, and the co-evolution of multiple artifact types. Safety case evolution was identified as an area that could be better managed. The survey did not establish that each reported challenge leads to a specific unsafe outcome; it is self-reported evidence of actual professional practice.

The related 2021 systematic review by Carlan et al. reported expensive, error-prone manual maintenance despite proposed semi-automated methods. It scoped work published through 2020, so it cannot establish the absence of later advances.

**Existing methods:** Safety cases, requirements traceability, configuration and change management, impact analysis, regression verification, reassessment, and explicit argumentation about assumptions and defeaters. Viger et al. (2026) provide a useful counterweight: experts at CERN confirmed the defeaters identified in an independently constructed assurance case for the Large Hadron Collider machine protection system, while adding a small number of others. This was a case-construction evaluation, not a longitudinal maintenance experiment.

**Assessment:** Strong evidence of a practical and historically reported methodological challenge. Existing engineering approaches are directly relevant and some are demonstrably useful. The reviewed material does not prove the lack of adequate methods in all applications or establish that the underlying issue is primarily object identity. A rigorous modern assessment of change-impact practice would be needed to quantify the remaining gap.

**Sources:** [De la Vara et al., 2014, practitioner survey technical report](https://cms.simula.no/sites/default/files/publications/files/iasurvey_techrep.pdf); [peer-reviewed industrial survey, 2016](https://ieeexplore.ieee.org/abstract/document/7450627); [Carlan et al., 2021, Safety Case Maintenance: A Systematic Literature Review](https://doi.org/10.1007/978-3-030-83903-1_8); [Viger et al., 2026, Assessing the Usefulness of Assurance Cases: Experience With the Large Hadron Collider](https://doi.org/10.1002/sys.70010).

The NTSB's 2019 safety recommendation report following the 737 MAX accidents provides separate evidence of the practical stakes of inadequately supported assumptions in design safety assessments. It identified a gap between assumptions about pilot response and observed experience and called for more comprehensive consideration of alerts. It does not independently demonstrate an unsolved change-identification problem, and ought not to be treated as such. [NTSB, ASR-19-01](https://www.ntsb.gov/investigations/AccidentReports/Reports/ASR1901.pdf).

### 2. Discordant variant interpretations — clinical genetics

**Question:** How can independent laboratories reach conflicting clinical interpretations of the same variant?

Harrison et al. (2017) examined submissions to ClinVar from four named clinical laboratories. Among 6,169 variants interpreted by two or more of those laboratories, 88.3% were initially concordant. Researchers reassessed 242 of 724 initially discordant variants. Of the reassessed variants, 211 (87.2%) became concordant after applying updated criteria and/or sharing internal evidence; 31 (12.8%) remained discordant because laboratories applied the ACMG/AMP criteria differently. Overall concordance increased from 88.3% to 91.7%.

The denominators are important; 87.2% is a resolution rate among a selected subset of discordances, not all variants or all contemporary ClinVar conflicts. Concordance is also not proof of biological truth. The actual classification differences can matter to clinical decisions; not all the remaining disagreements necessarily have equivalent clinical significance.

**Existing methods:** ClinVar submission and aggregation by variant and variant-disease pair; ACMG/AMP classification criteria; ClinGen disease-specific expert panels; evidence sharing; standardized discrepancy resolution and periodic reassessment. ClinGen explicitly expects expert panels to revisit conflicting assertions.

**Assessment:** Strong naturally occurring disagreement under closely related standards with a directly measured, partial resolution. There is evidence both for residual interpretive difficulty and for the effectiveness of incumbent methods. Identity of the represented variant must be distinguished from the disease-specific interpretation and the action warranted.

**Sources:** [Harrison et al., 2017, Genetics in Medicine](https://doi.org/10.1038/gim.2017.14); [ClinGen study abstract](https://www.clinicalgenome.org/docs/clinical-laboratories-collaborate-to-resolve-differences-in-variant-interpretations-submitted-to-clinvar/); [ClinGen Variant Curation Expert Panel protocol, section 3.3](https://www.clinicalgenome.org/site/assets/files/3635/clingen_variant_curation_expert_panel_protocol_v10_final.pdf).

### 3. Variant reclassification and patient recontact — clinical practice

**Question:** What happens to conclusions and decisions based on a previously reported variant interpretation when clinical knowledge changes?

Slavin et al. (2019) presented cases describing consequences of reclassification for clinical care and cancer risk counseling. Makhnoon et al. (2023) surveyed 634 US oncologists and genetic counselors about how they notify patients. Forty percent of genetic counselors and 12.5% of oncologists reported recontacting patients often. The authors identified a lack of definitive guidance about communication and variation in current practice. A separate cohort study published in 2024 observed 94,453 reclassified variants among more than two million variants over eight years. Most moved into clinically unambiguous categories.

**Existing methods:** Laboratory reinterpretation, amended reports, ClinVar updates, expert-panel protocols, clinical follow-up, and professional guidance. The ACMG 2021 technical standard recommends approaches for reanalysis and timely communication of significant classification changes.

**Assessment:** A real operational and institutional gap is documented. It concerns the propagation and use of a superseding judgment, not uncertainty about whether the DNA variant itself persisted. Resources, responsibilities, communication, and updated clinical evidence matter. The survey does not establish the rate of actual adverse patient outcomes and is not proof that later guidance failed.

**Sources:** [Slavin et al., 2019](https://pmc.ncbi.nlm.nih.gov/articles/PMC6355179/); [Makhnoon et al., 2023](https://doi.org/10.1200/PO.23.00079); [Clinical Variant Reclassification in Hereditary Disease Genetic Testing, 2024](https://jamanetwork.com/journals/jamanetworkopen/fullarticle/2825808); [ACMG 2021 technical standard](https://doi.org/10.1038/s41436-021-01139-4).

### 4. Temporal distribution shift — clinical machine learning

**Question:** Does past performance evidence still warrant the same conclusion about an unchanged predictive model?

Guo et al. (2022) used actual historical ICU data grouped into time periods from 2008 to 2019. For sepsis prediction, the largest reported decline in AUROC was 0.090. The authors found that the tested domain-generalization and unsupervised-adaptation algorithms did not reliably outperform the later-period ordinary training baseline. An illustrative threshold scenario estimated one extra false negative among 11 patients with sepsis when applying the earlier model in the later period. This is a retrospective evaluation, not a prospective measurement of harmed patients.

The FDA's real-world performance request for public comment acknowledges that static evaluations do not predict device behavior under changing clinical practice, demographics, data inputs, or health infrastructure. This is a consultation, not a binding guidance document.

**Existing methods:** External and temporal validation, performance monitoring, calibration, updating and revalidation, domain adaptation, and regulatory predetermined change control plans for planned model modifications. Some of these methods require new labels or empirical performance measurements.

**Assessment:** Explicit, active domain-specific research need with quantified degradation and negative results for particular alternatives. It is a problem of changing data-generating conditions and external validity, not necessarily identity. Existing methods can detect and manage some shifts; the gap is not the absence of methods for expressing assumptions.

**Sources:** [Guo et al., 2022](https://doi.org/10.1038/s41598-022-06484-1); [FDA real-world performance request for public comment](https://www.fda.gov/medical-devices/digital-health-center-excellence/request-public-comment-measuring-and-evaluating-artificial-intelligence-enabled-medical-device); [FDA, Health Canada, MHRA PCCP guiding principles](https://www.fda.gov/medical-devices/software-medical-device-samd/predetermined-change-control-plans-machine-learning-enabled-medical-devices-guiding-principles).

### 5. Red wolf historical continuity — conservation biology

**Question:** What establishes that an extant, admixed population belongs to a historically distinct evolutionary lineage?

VonHoldt et al. (2016) interpreted genome sequence evidence as supporting an admixed origin of red and eastern wolves. Hohenlohe et al. (2017) agreed that admixture occurred but argued that the evidence could also support older distinct lineages and challenged the inference from genetic admixture to the absence of a distinct lineage. The discussion explicitly identifies choices about reference populations and evolutionary-model assumptions.

The 2019 National Academies consensus report concluded that available evidence supported treating the red wolf as a distinct species while historical genetic continuity could not be firmly established without additional genomic evidence from ancient specimens. The 2020 research strategy addressed further evidence gathering. The US Fish and Wildlife Service's 2024 five-year review retained the conclusion that the red wolf continued to warrant endangered status. The conservation decision was therefore possible despite unresolved aspects of its evolutionary history.

**Existing methods:** Taxonomic criteria, population genetics, morphology, paleontology, demographic-model comparison, expert consensus, and statutory review. The distinction between ancestry, taxonomic status, and legal status is essential.

**Assessment:** Strong documented independent scientific disagreement and a historically open empirical question with concrete conservation relevance. The missing evidence cannot be supplied merely by representing competing models more explicitly. The reviewed findings do not establish that the historical continuity question remains unaltered by all subsequent studies, or that existing scientific and regulatory methods are inadequate.

**Sources:** [vonHoldt et al., 2016](https://doi.org/10.1126/sciadv.1501714); [Hohenlohe et al., 2017](https://doi.org/10.1126/sciadv.1602250); [NASEM, 2019 report highlights](https://nap.nationalacademies.org/resource/25351/Wolf%20Genetics%204-Pager.pdf); [NASEM, 2020 research strategy highlights](https://nap.nationalacademies.org/resource/25891/Red%20Wolf%20-%204%20Pager.pdf); [USFWS 2024 five-year review](https://ecosphere-documents-production-public.s3.amazonaws.com/sams/public_docs/species_nonpublish/12816.pdf).

### 6. Scope 2 emissions accounting — corporate and institutional reporting

**Question:** Do differing figures describe competing measurements of the same quantity or measurements under distinct accounting purposes? Does reported progress imply actual emissions reductions?

The GHG Protocol's 2015 guidance explicitly distinguishes location-based and market-based methods and requires both figures in applicable settings. Market-based figures reflect allocation under procurement instruments; location-based figures reflect average emissions associated with the grid. Two differently labeled results are not inherently inconsistent.

Bjørn et al. (2022) analyzed corporate disclosures for 2015–2019. Recalculating market-based trajectories without the contribution of renewable energy certificates reduced the median reported reduction in their company sample from 30.2% to 8.5%. The share aligned with a 1.5°C trajectory changed from 68% to 36%. These are results of the authors' accounting recalculation and assumptions about certificate additionality; they are not direct measurements of every company's causal climate impact.

The GHG Protocol's stakeholder survey documents disagreements over physical emissions, allocation, incentives, and causality. Its October 2026 update reports continued debate about prospective revisions.

**Existing methods:** Dual reporting, quality criteria for contractual instruments, target-setting guidance, separate project/intervention or consequential accounting, consultation, and periodic standards revisions.

**Assessment:** The representation of alternative accounting judgments is substantially addressed. The relationship of specified accounting claims to real-world climate outcomes and the choice of valid target criteria are disputed. This is a genuine standards and causal-evidence issue, not a demonstrated absence of a generic correspondence method.

**Sources:** [GHG Protocol 2015 Scope 2 guidance](https://ghgprotocol.org/scope-2-guidance); [Bjørn et al., 2022](https://doi.org/10.1038/s41558-022-01379-5); [2023 survey summary](https://ghgprotocol.org/sites/default/files/2023-11/Scope%202%20Survey%20Summary_Final_0.pdf); [October 2026 market-based method update](https://ghgprotocol.org/blog/scope-2-market-based-method-update-2025-2026-public-consultation-current-status).

## Negative findings and bounded successes

### 7. Changing taxonomies — biodiversity informatics

Franz et al. (2016) aligned two published primate classifications containing 317 and 483 concepts, respectively. Nearly one in three taxonomic names was unreliable as a marker of equivalent meaning across treatments. By individually labeling concepts with their source, eliciting 402 RCC-5 relationships, and applying answer set programming, the researchers obtained a consistent alignment with 153,111 maximally informative relations. The study concerns actual published classifications, but the alignment does not establish which taxonomy is scientifically correct. It depends on expert-provided articulations and assumptions.

**Assessment:** An especially important negative finding. A precisely related formal problem already has a demonstrated method, including distinct concepts, overlap, inclusion, and incongruence. No new general method is established as needed. [Franz et al., 2016](https://pmc.ncbi.nlm.nih.gov/articles/PMC4911943/).

### 8. IFC object correspondence — construction and infrastructure

The Gold Coast Light Rail Stage 3 digital engineering manager reported that authoring software regenerated IFC GlobalIds for objects that the project considered unchanged, disrupting links and losing issue-tracking history. The project used spatial location and additional indicators to construct signatures, monitored them between revisions, and restored identifiers from a register. The team reports successful weekly execution throughout detailed design and delivery. The IFC standard already stipulates persistent object identifiers.

**Assessment:** Real failure with a concrete operational consequence and a reported local resolution. It is not evidence of an unresolved problem on this project. The award submission is first-hand but self-reported; model files were not publicly released, and independent validation of ambiguous duplicates or replacements was not available. Exact geometry matching alone does not establish physical identity under every change. [Project case report in buildingSMART awards gallery](https://awards.buildingsmart.org/gallery/NpJQxbDr/EgYgNnMK?search=008f0660e1c72b45-8); [IFC object attributes specification](https://standards.buildingsmart.org/IFC/RELEASE/IFC4/ADD2_TC1/HTML/schema/templates/object-attributes.htm); [Oraskari and Törmä, 2015, RDF signatures for IFC model differences](https://doi.org/10.1016/j.autcon.2015.05.008).

### 9. Person and household corresponding records — official statistics

England and Wales' 2021 Census required identifying people and households represented differently in the independent Census Coverage Survey. ONS used deterministic, probabilistic, associative, machine learning, and clerical methods. Estimated person-level precision and recall were both 99.96%, exceeding its performance targets. Household precision was estimated as 100%, recall as 99.78%. ONS explicitly states that clerical matching was necessary to attain the targets. Fifty clerical matchers supported the work.

**Assessment:** Demonstrated practical adequacy for a major identity-resolution task. It does not imply universal matching success, perfect certainty for every pair, or that a similar deployment will meet those thresholds without manual resources. [ONS, 2022, Linkage methods for Census 2021 in England and Wales](https://www.ons.gov.uk/peoplepopulationandcommunity/populationandmigration/populationestimates/methodologies/linkagemethodsforcensus2021inenglandandwales/pdf).

### 10. Occupational and geographic classification correspondence — official statistics

BLS documents occupational reclassifications where labels remain unchanged but category membership changes. Some changes cause breaks in historical time series; crosswalks are provided, and some evaluations retain only one-to-one matches. The US Census Bureau publishes geographic relationship files for overlapping 2010 and 2020 census tracts. The 2020 relationship files do not include population or housing counts.

**Assessment:** Existing tools document correspondence and its limits. A crosswalk cannot recover historical observations at granularity that was never recorded. A geographic overlap cannot alone establish how people were distributed. The reviewed sources demonstrate limits to recovery and warn against invalid comparison, not an inability to represent correspondence. [BLS historical comparability](https://www.bls.gov/cps/cpsoccind.htm); [BLS methods of projections evaluation](https://www.bls.gov/emp/evaluations/methods.htm); [Census relationship files](https://www.census.gov/geographies/reference-files/time-series/geo/relationship-files.2020.html).

### 11. Comparability of biologic products — regulated manufacturing

ICH Q5E specifies an evaluation of pre- and post-manufacturing-change product. Exact equality is not required: similarities and knowledge about quality attributes must provide adequate evidence that differences will not affect safety or efficacy adversely. Analytical and biological testing may suffice in appropriate circumstances; additional nonclinical or clinical studies may be required where knowledge or analytical power is inadequate.

**Assessment:** Established, explicitly purpose-relative treatment of change and evidence. The standard alone does not prove adequacy for every product, but the review found no evidence here supporting the absence of a procedure. Comparability is not strict product identity. [ICH Q5E, 2005, sections 1.4 and 2.1](https://www.ema.europa.eu/en/documents/scientific-guideline/ich-q-5-e-comparability-biotechnologicalbiological-products-step-5_en.pdf).

### 12. Evolving research datasets — scientific data management

RDA's 2015 endorsed recommendation identifies a precise historical dataset or query result using versioned, timestamped data and persistent identifiers assigned to reproducible queries. This distinguishes the evolving resource from its cited historical state.

**Assessment:** Established method conditional on preservation of versions and query semantics. It does not prove that the research conclusion remains valid after later data corrections, nor can it recover an unpreserved snapshot. No new identification method is demonstrated as required. [Rauber et al., RDA recommendation, 2015](https://doi.org/10.15497/RDA00016).

### 13. Measurement equivalence — metrology

The CIPM Mutual Recognition Arrangement uses peer-reviewed comparisons of national measurement standards against agreed reference values, quantified by deviations and uncertainties. Published degrees of equivalence allow comparing standards without asserting identical values. An example is the 2022 BIPM comparison update for Cs-134. The international metrology vocabulary explicitly notes that traceability by itself does not guarantee sufficiently small uncertainty for the intended purpose or absence of mistakes.

**Assessment:** Established methods for a tightly specified correspondence and evidence problem. Quantitative disagreement is recognized and measured rather than hidden. No broader unmet need was established. [CIPM MRA comparisons](https://www.bipm.org/documents/20126/70306189/COMPARISONS.pdf/cb0eb319-733a-47d6-91fc-64c4ad6fcaa6); [VIM, 2012](https://www.bipm.org/documents/20126/2071204/JCGM_200_2012.pdf/f0e1ad45-d337-bbeb-53a6-15fe649d0ff1); [BIPM comparison update, 2022](https://www.bipm.org/documents/20126/48150609/BIPM.RI%28II%29-K1.Cs-134-Update-2022.pdf/fa9512ed-f04d-b0a2-4a87-58209fae08e8).

### 14. Multiple analysts, one dataset — statistical research

Silberzahn et al. (2018) recruited 29 teams for the same research question using the same dataset. Twenty teams found a statistically significant positive association; nine did not find a significant association. Twenty-one distinct covariate combinations were used. These results are real analytical variation, but the study intentionally elicited it; it is not a naturally occurring institutional dispute, and non-significance does not establish the opposite effect.

**Existing methods:** Sensitivity analysis, alternative specifications, preregistered analyses, multiverse analysis, and reporting analytic uncertainty. Causal transportability research also offers formal conditions for transferring causal effects across populations under specified causal assumptions.

**Assessment:** Demonstrated methodological uncertainty, not proof of a gap in methods for making it visible or accounting for it. Different defensible model choices may remain empirically underdetermined. [Silberzahn et al., 2018](https://doi.org/10.1177/2515245917747646); [Pearl and Bareinboim, 2014, External Validity: From Do-Calculus to Transportability Across Populations](https://doi.org/10.1214/14-STS486).

## Screening summary

| Lead | Main difficulty | Evidence of unmet need | Disposition |
|---|---|---|---|
| Safety evidence maintenance | Warrant after changes | Industrial survey and literature review; current prevalence unquantified | Strong practical lead |
| Clinical variant interpretation | Differing judgments | Selected discordances persisted after reassessment | Partially resolved |
| Variant reclassification | Prior judgment after new knowledge | Practical recontact variability | Operational lead |
| Clinical predictive model shift | Evidence under changed conditions | Retrospective degradation and failed methods; FDA consultation | Active domain-specific problem |
| Red wolf | Historical identity and competing explanations | Open empirical question in expert reports; decision made despite it | Qualified empirical lead |
| Scope 2 accounting | Meaning and causal relevance of judgments | Active standards deliberation; recalculations change assessments | Qualified standards lead |
| Primate classifications | Correspondence under change | Formal alignment succeeded | Negative finding regarding general method |
| IFC model objects | Persistent correspondence | Practitioner reports successful local workaround | Resolved locally |
| Census record linkage | Real-world correspondence | Performance targets exceeded | Demonstrated adequacy in context |
| Occupational / tract classifications | Persistent comparability | Some data not recoverable | Known boundary, not demonstrated methodological gap |
| Biologics comparability | Warrant after manufacturing change | Established regulatory procedure; no comparative failure established here | Negative or inconclusive |
| Dynamic data citation | Historical reference | Existing standards and mechanisms | Negative finding |
| Measurement equivalence | Comparability and uncertainty | Mature procedures and explicit limitations | Negative finding |
| Many analysts | Analytical assumptions | Variation documented, but existing uncertainty methods | Negative regarding generic gap |

## Cross-domain interpretation and conclusion

The most defensible conclusion is that identity, persistence, disagreement, and continuing evidential warrant are real problems in practice. Their recurrence does not demonstrate a common unresolved problem.

Some failures are fundamentally evidential: historical specimens may not be available, a population may have changed, or the causal consequence of an accounting instrument may not have been measured. Other failures arise from inconsistently applied judgment criteria, data lost during transformations, resource limitations, or failure to maintain existing traceability and monitoring procedures. The reviewed domains already have distinct methods directed at those issues.

The strongest near-term evidence of unmet practical needs is in maintaining safety evidence, clinical variant reinterpretation and follow-up, and clinical model performance under changing conditions. The most directly documented disagreements concerning an identified entity are clinical variant interpretations and red wolf evolutionary history. The strongest disconfirming evidence for a generic identity/correspondence gap is the formal taxonomic alignment, census matching, and actual infrastructure project remediation.

No finding in this exploratory review establishes that a new cross-domain theory, framework, implementation, or solution is necessary. This conclusion neither proves that no such need exists nor minimizes domain-specific unresolved problems. It reflects the strength and limitations of the evidence reviewed. No repositories were modified and no new experiments were performed.
