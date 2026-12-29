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
| `report_versions.py` | Report which repositories are behind |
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

GitHub opens an issue here on day 4 of each month that lists what is behind.
To see the list at any time, run
[Monthly Stack Report](https://github.com/structural-explainability/.github/actions/workflows/monthly-report.yml)
from the Actions tab.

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

## Releasing a Theory

See [Release Procedure](../CONTRIBUTING.md#release-procedure-maintainers)
in `CONTRIBUTING.md`.

## Shared Docs Workflow

[`deploy-lean-docs.yml`](../.github/workflows/deploy-lean-docs.yml) builds the site
of every Lean repository. Each repository has a short file that calls it.

- Each caller names one exact commit. A change to the shared workflow reaches a
  repository only when `update-stack.ps1` runs there.
- To change the shared workflow, push the change, update one repository, and look at
  its site. Then update the others.
- It uses no caches, on purpose. The reasons are in the file.

## Check Many Repositories

`pup-check` can check every repository under a folder:

```shell
uvx pup-check@latest --recursive --root C:\Repos\se
```

## Not Covered

- PyPI publishing. `update-stack.ps1` does not add it to a repository that does not
  have it.
- `mathlib-mini` belongs to another organization and has its own release steps.
- Repositories that are not theories keep the release steps in their own
  `CHANGELOG.md`.
