# Research Insights

Observations, distinctions, and emerging results arising from
Structural Explainability research.

Insights may originate from formalization, computational experiments,
counterexample discovery, or comparisons across reasoning systems.

Each entry identifies its supporting evidence and verification status.

## RI-001. Separating Existence and Uniqueness in Identifier Sharing

**Status:** Derived; pending machine verification.

**Origin:** Comparative modeling in Alloy and Lean.

### Observation

A shared-identifier relation satisfies different relational
properties under different assumptions.

| Property     | Sufficient assumption                 |
| ------------ | ------------------------------------- |
| Symmetry     | None                                  |
| Reflexivity  | At least one identifier per component |
| Transitivity | At most one identifier per component  |
| Equivalence  | Exactly one identifier per component  |

### Insight

Existence and uniqueness contribute independently
to establishing properties of the shared-identifier relation.

Requiring exactly one identifier per component is stronger
than necessary to establish transitivity.

A component with multiple identifiers can connect otherwise
disjoint identifier sets, producing a failure of transitivity.

### Significance

Identity criteria based on shared identifiers require
careful examination of identifier multiplicity.

Pairwise correspondence evidence may fail to compose
into a transitive relationship.

### Open Questions

- What are the weakest sufficient conditions for transitivity?
- Can transitivity be characterized through identifier-set overlap?
- Under what conditions can multiple identifiers be permitted?
- How frequently do bridging occurrences appear in SBOM artifacts?

### Related Resources

- [Alloy](../docs/en/tools/models/alloy.md)
- [Lean](../docs/en/tools/proofs/lean.md)
- [Persistence Theory](https://github.com/structural-explainability/se-theory-persistence)

## RI-002. Claim Settlement Without Unique Correspondence

**Status:** Formal basis established; cross-domain applicability under investigation.

**Origin:** Structural Assurability theory and interactive SBOM and puzzle investigations.

### Observation

Multiple admissible possibilities may remain consistent
with the available observations.

Those possibilities may nevertheless agree on the truth
of a particular claim.

For example, several converted software component records
may be admissible counterparts of a source record.
If a counterpart is known to exist among those candidates
and every candidate carries the same PURL as the source,
PURL preservation can be established without determining
the individual counterpart.

### Insight

Resolving a claim does not necessarily require identifying
the unique underlying state, correspondence, or history.

The evidence needed depends on the claim being evaluated.

Structural Assurability formalizes this distinction through
observation-relative settlement and claim resolution.

### Significance

Investigations can distinguish between uncertainty that
affects a conclusion and uncertainty that does not.

The same mathematical reasoning may support investigations
of component correspondence, partially observed puzzles,
and engineering decisions under uncertain conditions.

These applications require independently justified world
spaces, admissibility conditions, observation models,
and claims.

### Open Questions

- Which additional observations would resolve an unsettled claim?
- When can settlement be established without enumerating
  every admissible possibility?
- Which computational and visual mechanisms can be reused
  across materially different application domains?

### Related Resources

- [Structural Assurability Theory](https://github.com/structural-explainability/se-theory-structural-assurability)
- [Formal Settlement Definitions and Theorems](https://github.com/structural-explainability/se-theory-structural-assurability/blob/main/SE/StructuralAssurability/Layer30_Core/Settlement.lean)
- [SBOM Explorer: Every Way It Could Have Gone](https://structural-explainability.github.io/se-explore-sbom/en/worlds.html)
- [Jigsaw Puzzle Explorer](https://structural-explainability.github.io/se-explore-jigsaw/en/)
