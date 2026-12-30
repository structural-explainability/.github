# Cross-Domain Screening: Outcome

> Do other fields report problems that need Structural Explainability?

**Not established.** The problems are real, and the fields have their own methods.
The search for a practical justification stops here.

**Status:** completed exploratory screening.

This is an exploration made on 2026-12-30. ChatGPT and Claude each reviewed the literature
on the same question. The maintainer compared the two reviews and accepted
the conclusions below. No experiment was registered or run.

## Conclusions

1. **The motivating problems are real.** Identity, persistence, differing judgments, and
   evidence after change cause documented difficulty in many fields.
2. **Existing disciplines have developed substantial methods for them.** Some problems remain
   open within their fields.
3. **The mathematical results stand on their proofs,** subject to their assumptions and scope.
   This screening did not test them.
4. **A practical advantage for Structural Explainability has not been demonstrated.**
   It was not compared with existing methods on a real case.
5. **A substantial unmet need for a general cross-domain treatment has not been established.**
   This is separate from whether Structural Explainability could provide one.

These are five separate statements. None of them follows from another.

## Strength of the Evidence

- The reviews are exploratory. Neither is systematic.
- They are not fully independent. They answered the same question, and both rely on
  the same 2016 survey for their leading example, safety evidence maintenance.
- Demand for a general treatment was searched for only lightly.
  Not finding it is weak evidence that none exists.

## Safety Evidence Maintenance

Both reviews named this as one of the strongest documented practical needs.
A brief follow-up looked at existing methods:

- A [2014 paper](https://arxiv.org/abs/1404.6846) proposes recording the version of each input
  to a piece of evidence, and flagging evidence that is out of date.
  Its authors note that `make` already uses this idea. They had not yet tested
  the feasibility or value of the checks.
- Later work marks parts of an assurance case for reuse, recheck, or revision.
  A [2025 paper](https://arxiv.org/abs/2511.03026) describes one such approach as complete
  but open to false positives, and offers a formal framework.

No study was found that follows a real assurance case as its system changes.
Only a few searches were made, so one may exist.

The [OpenSSF badge assurance case](https://github.com/ossf/best-practices-badge/blob/main/docs/assurance-case.md)
is public and has a long history. Studying it might be worthwhile independently of
Structural Explainability. It is not planned. Measuring when code and claims change together
would not establish when evidence becomes invalid.

## What Follows

- The mathematics is preserved.
- Findings are published with their limits.
- Problems that arise naturally remain welcome. None is sought to fit the theory.

## Reviews

- [Review by ChatGPT](2026-12-30-open-problems-literature-review-chatgpt.md)
- [Review by Claude](2026-12-30-open-problems-literature-review-claude.md),
  corrected on 2026-12-30 where it credited a finding to the wrong study
