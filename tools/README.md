# Maintenance Tools

Scripts that keep the Structural Explainability repositories current.
Each script explains itself in its first lines.

## What Is Here

| File | Purpose |
| --- | --- |
| `list-versions.ps1` | List the newest releases and the order to update in |
| `update-stack.ps1` | Update repositories to the newest versions and shared files |
| `check-stack.ps1` | Run the checks of one or more repositories |
| `release.ps1` | Check, tag, and verify a release |
| `migrate_lint.py` | Update an old lint driver; `update-stack.ps1` runs it |
| `stack-versions.json` | The generated list. Do not edit it |
| `templates/` | Files that `update-stack.ps1` copies into repositories |

## What You Need

- PowerShell 7.3 or later, Git, GitHub CLI (`gh`), uv, Node.js, and elan.
- The repositories in one folder, with this one:

```text
Repos/
  mathlib-mini/
  se/
    .github/        this repository
    se-theory/      the theory repositories
    se-identity-ops/
```

Run the commands below from this `tools` folder.
Name each repository by its folder under `se`.

## Monthly Update

Update everything together, once a month.
Do not wait if a security fix or a broken build needs an update sooner.

1. To move to a new Lean version, update and release `mathlib-mini` first.
   The other repositories follow it.
2. List the versions and the order.

   ```shell
   ./list-versions.ps1
   ```

3. Update and check the repositories in one group, starting with the first
   group that is behind.

   ```shell
   ./update-stack.ps1 se-theory/se-theory-coreference
   ./check-stack.ps1 se-theory/se-theory-coreference
   ```

4. Add what changed to each `CHANGELOG.md`, under Unreleased.
5. Release each repository that says `yes` under Release.
   Commit and push the others.
6. Go back to step 2 for the next group.

## When to Release

- Release a theory when it has new content.
- Release a theory when another repository needs the update.
- Otherwise, commit and push. The change goes out with the next release.

## Releasing a Theory

1. Update the release metadata.
   - `CITATION.cff`: the version and `date-released`
   - `lakefile.toml`: the version
   - `pyproject.toml`: the version, or `fallback-version` if the file uses one
   - `CHANGELOG.md`: add a section, move the Unreleased entries, update the links
2. Run every release check. This takes a few minutes.

   ```shell
   ./release.ps1 se-theory/se-theory-coreference Prepare
   ```

3. Review the changes, then commit and push them from the theory's folder.

   ```shell
   git add -A
   git commit -m "Prep X.Y.Z"
   git push -u origin main
   ```

4. Tag. The script waits for GitHub, tags, and verifies the release.

   ```shell
   ./release.ps1 se-theory/se-theory-coreference Tag
   ```

5. Look at Docs Deploy when it finishes. Fix any problem in a later commit.
   Releases do not wait for it, because it does not check the theory.

A tag that ends in `.0` publishes a GitHub Release, which Zenodo archives.
Other tags stay tags.

### Once for Each New Repository

1. Sign in to Zenodo.
2. Open your profile menu in the upper-right.
3. Select GitHub.
4. Click Sync now.
5. Find the repository under `structural-explainability/`.
6. Turn on its switch.
7. Refresh the page and confirm that it appears as enabled.

## Shared Docs Workflow

[`deploy-lean-docs.yml`](../.github/workflows/deploy-lean-docs.yml) builds the site
of every Lean repository. Each repository has a short file that calls it.

- Each caller names one exact commit. A change to the shared workflow reaches a
  repository only when `update-stack.ps1` runs there.
- To change the shared workflow, push the change, update one repository, and look at
  its site. Then update the others.
- It uses no caches, on purpose. The reasons are in the file.

## Not Covered

- `se-identity-ops` has a frozen research environment. Update it by hand.
- `mathlib-mini` belongs to another organization and has its own release steps.
- Repositories that are not theories keep the release steps in their own
  `CHANGELOG.md`.
