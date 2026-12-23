# Changelog

<!-- markdownlint-disable MD024 -->

All notable changes to this project will be documented in this file.

The format is based on **[Keep a Changelog](https://keepachangelog.com/en/1.1.0/)**
and this project adheres to **[Semantic Versioning](https://semver.org/spec/v2.0.0.html)**.

---

## [Unreleased]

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

1. Update GitHub Actions and pin all action references to immutable SHAs.
2. Audit the resulting GitHub configuration for security findings.
   1. Some suppressed is still okay
3. Validate repository metadata.
4. Lint Markdown.
5. Synchronize dependencies and build documentation.
6. Stage changes and run automated checks.
7. Repeat if changes were made.
8. Review staged changes.

```shell
uvx gha-tools@latest autoupdate --version-strategy=specific --pin=all --write .github/workflows

uvx zizmor@latest .github/

uvx cffconvert --validate
uvx se-manifest-schema validate-manifest --strict

npx markdownlint-cli2 --fix

uv lock --upgrade
uv sync
uv run zensical build

git add .
uvx prek run --all-files
git add .
uvx prek run --all-files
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

[Unreleased]: https://github.com/structural-explainability/.github/compare/v0.3.0...HEAD
[0.3.0]: https://github.com/structural-explainability/.github/releases/tag/v0.3.0
[0.2.0]: https://github.com/structural-explainability/.github/releases/tag/v0.2.0
[0.1.0]: https://github.com/structural-explainability/.github/releases/tag/v0.1.0

<!-- markdownlint-enable MD024 -->
