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
