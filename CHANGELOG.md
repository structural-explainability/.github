# Changelog

<!-- markdownlint-disable MD024 -->

All notable changes to this project will be documented in this file.

The format is based on **[Keep a Changelog](https://keepachangelog.com/en/1.1.0/)**
and this project adheres to **[Semantic Versioning](https://semver.org/spec/v2.0.0.html)**.

---

## [Unreleased]

### Added

- Operational capability map connecting theory declarations with the programs
  that carry them out, and the kind of support that each one has.
- Research Index entry for the capability map.
- Neutral Substrate investigation: which conditions a program can check,
  first findings from preserved SBOM evidence, and prerequisites.
- Research Index entry for the investigation.
- `deploy-lean-docs.yml`: one shared workflow that builds the documentation site
  of each Lean repository. It uses no caches.
- `tools/`: maintenance scripts and a generated list of versions.
- `CONTRIBUTING.md`: one release procedure for every theory.
- Four cards at the top of the capability map. `tools/capability_cards.py` counts them
  from the map, and CI checks that they match.
- `monthly-report.yml`: an issue on day 4 of each month that lists which
  repositories are behind.
- `explorations/census-theory-map/`: how much of the theory map can be rediscovered
  from commits and clones alone.
- `explorations/neutral-and-undetermined/`: for finite vocabularies, neutrality in Common
  Ground matches undetermined claims in Structural Assurability.
- The capability map lists that result, from Structural Explainability v0.7.0.
- The capability map shows how three neutrality results connect, with a diagram and the
  conditions for reading them.
- The exploration records a proposed theorem, what changed when it was proved, and
  observations about method.
- `explorations/infinite-vocabularies/`: the neutrality results hold for any vocabulary,
  finite or infinite, and how they relate to conservative extensions.
- `explorations/neutrality-check/`: a small check, proved correct, that says whether a
  framework is inconsistent, neutral, or not neutral, with evidence.
- `explorations/sbom-neutrality-case/`: expected results for the preserved SBOM evidence,
  registered before the run, and the results of a constructed demonstration.
- `explorations/natural-cases/`: a screening of naturally occurring disagreements
  against the requirements of Case 1. None meets them yet.
- `explorations/cross-domain-screening/`: two literature reviews and their outcome. A practical
  advantage for Structural Explainability has not been demonstrated.

---

## [0.4.0] - 2026-12-24

### Added

- Organization-wide research charter supporting multiple research directions.
- Dedicated Neutral Substrate research charter.
- Shared foundations for evidence, correspondence, independence,
  and preservation.
- Cross-domain research architecture and experimental plan.
- Support for identifier-based and non-identifier-based correspondence.
- Explicit relationships among Identity Ops, Math Ops,
  and domain-specific Identity Preservation investigations.
- Shared reference section for formal reasoning and mathematics.
- Reading Lean guide introducing types, propositions, predicates,
  definitions, and parameters through familiar examples.
- Mathematical Symbols guide with plain-English readings,
  visual memory aids, truth tables, and Lean input shortcuts.
- Links from shared reference pages to interactive SE Explore
  investigations, beginning with Puzzles.

### Changed

- Broadened the organization profile to reflect the research program.
- Updated research evaluation and doubt-recording guidance.
- Updated repository responsibilities and manifest declarations.
- Simplified the organization repository README.
- Synchronized shared repository infrastructure with PUP standards.
- Expanded organization-wide documentation navigation to include
  shared educational references.

---

## [0.3.0] - 2026-10-31

### Changed

- Annotation standard: clarified that `ATTEST` is a comment and not a
  responsibility record. The scanning patterns now match the extended
  annotations and the `-SECTION` suffix.
- Citation metadata now points to this repository.

### Retired & Archived

- Retired repositories archived (read-only, historical reference only):
  - specifications: spec-se, spec-se-appendix, spec-gb, spec-ib, spec-ae,
    spec-ep, spec-cee
  - Lean formalizations: StructuralExplainability, NeutralSubstrate,
    InterpretationBoundary, IdentityRegimes, GovernanceBoundary,
    ExchangeProtocol, EvolutionProtocol, CEE, AccountableEntities
  - administration: se-constitution, se-kernel, se-contract-kit,
    se-formal-contract

---

## [0.2.0] - 2026-06-04

Released before this changelog existed. See the
[release](https://github.com/structural-explainability/.github/releases/tag/v0.2.0).

---

## [0.1.0] - 2026-06-04

Released before this changelog existed. See the
[release](https://github.com/structural-explainability/.github/releases/tag/v0.1.0).

---

## Notes on versioning and releases

We use SemVer for repository releases:

- **MAJOR** - Breaking changes.
- **MINOR** - Backward-compatible additions.
- **PATCH** - Corrections, documentation, and tooling updates.

Versions are driven by git tags.
Tag `vX.Y.Z` to release.

## Release Procedure (Required)

Follow these steps exactly when creating a new release.

### Task 1. Update release metadata (manual edits)

1.1. CITATION.cff: update version and date-released
1.2. CHANGELOG.md: add section, move unreleased entries, update links
1.3. pyproject.toml: update version

### Task 2. Set up and Validate

Required. Update GitHub Actions and
pin all action references to specific vx.y.z SHAs.
Then audit the resulting GitHub configuration
for security findings.
Informational/ignored and some suppressed are fine.

```shell
uvx gha-tools@latest autoupdate --pin=all -s specific --write .github/workflows
uvx zizmor@latest .github/
```

Get situated for release.
On macOS and Linux, the setup command is `bash sit.sh`.

```shell
./sit.ps1
uvx cffconvert --validate
uvx --with packaging validate-pyproject pyproject.toml
uvx se-manifest-schema validate-manifest --strict
```

Review all generated and modified files before committing.

### Task 3. Commit and Push

```shell
git add -A
git commit -m "Prep X.Y.Z"
git push -u origin main
```

Verify that all GitHub Actions complete successfully.

### Task 4. Tag and Push the Release

After the required GitHub Actions succeed:

```shell
git tag vX.Y.Z -m "X.Y.Z"
git push origin vX.Y.Z
```

## Only As Needed (delete a tag)

```shell
git tag -d vX.Y.Z
git push origin :refs/tags/vX.Y.Z
```

## Links

[Unreleased]: https://github.com/structural-explainability/.github/compare/v0.4.0...HEAD
[0.4.0]: https://github.com/structural-explainability/.github/releases/tag/v0.4.0
[0.3.0]: https://github.com/structural-explainability/.github/releases/tag/v0.3.0
[0.2.0]: https://github.com/structural-explainability/.github/releases/tag/v0.2.0
[0.1.0]: https://github.com/structural-explainability/.github/releases/tag/v0.1.0

<!-- markdownlint-enable MD024 -->
