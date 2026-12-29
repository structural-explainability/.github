<#
============================================================
update-stack.ps1 (.github/tools)
============================================================
Updated: 2026-12-29

WHO:   Maintainers of the Structural Explainability repositories.
WHAT:  Brings repositories up to the current stack.
WHY:   One command replaces many small edits in each repository.
WHERE: Run it from any folder. Repository folders are relative to the folder that
       holds .github (for example, C:\Repos\se).

REQ: Each repository MUST have no uncommitted changes and be level with GitHub.
OBS: This script changes files only. It never stages, commits, pushes, or tags.
OBS: pup-up keeps any file with CUSTOM on its file name line.
OBS: Versions come from stack-versions.json. Run list-versions.ps1 first.
OBS: It does not add PyPI publishing to a repository. A maintainer decides that.

STEPS FOR EACH REPOSITORY:
  1. Stop if there is uncommitted work.
  2. Run pup-clean to delete disposable files, and pup-up to update the shared files.
  3. Run gha-tools to update GitHub Actions in every workflow,
     including those that pup-up does not manage.
  4. Delete .pre-commit-config.yaml, which prek.toml replaces.
  5. Lean only: set the Lean and Batteries versions.
  6. Lean only: set the versions of the repositories that this one depends on.
  7. Lean only: update the lint driver.
  8. Lean only: use the shared docs workflow.
  9. Theories only: point the changelog to the shared release procedure.

EXAMPLES:

  Update one repository:
    ./update-stack.ps1 se-theory/se-theory-coreference

  Update two repositories:
    ./update-stack.ps1 se-theory/se-theory-individuation, se-theory/se-theory-coreference

WHAT TO DO NEXT:
  1. ./check-stack.ps1 se-theory/se-theory-coreference
  2. Review the changes with git diff.
  3. Follow CONTRIBUTING.md in this repository to release, or commit and push.

TO UNDO (before committing), in the repository:
    git restore .
  New files stay. List them with git status.
============================================================
#>
param(
    # One or more folders, relative to the folder that holds .github.
    [Parameter(Mandatory)][string[]]$Repo
)

$ErrorActionPreference = 'Stop'
$root = Split-Path (Split-Path $PSScriptRoot)
$stack = Get-Content (Join-Path $PSScriptRoot 'stack-versions.json') -Raw | ConvertFrom-Json

# ============================================================
# === HELPERS ===
# ============================================================

# Replace text in a file. $Find is a regular expression.
function Edit-File([string]$Path, [string]$Find, [string]$Replace) {
    if (-not (Test-Path $Path)) { return }
    $old = Get-Content $Path -Raw
    $new = $old -replace $Find, $Replace
    if ($new -cne $old) {
        # REQ: Write UTF-8 without a byte order mark and keep line endings.
        Set-Content $Path $new -NoNewline -Encoding utf8NoBOM
        Write-Host "  updated $Path"
    }
}

# Delete the old hooks file, unless prek.toml would lose an exclusion.
function Remove-OldHooks {
    $oldFile = '.pre-commit-config.yaml'
    if (-not (Test-Path $oldFile)) { return }
    if (-not (Test-Path 'prek.toml')) { throw 'There is no prek.toml.' }

    # WHY: An excluded folder can hold records that hooks must not change.
    $prek = Get-Content 'prek.toml' -Raw
    foreach ($line in Get-Content $oldFile) {
        $entry = $line.Trim()
        if ($entry.EndsWith('/|') -and -not $prek.Contains($entry)) {
            throw "prek.toml does not exclude $entry Add it, mark prek.toml CUSTOM, and delete $oldFile."
        }
    }
    Remove-Item $oldFile
    Write-Host "  deleted $oldFile"
}

# Set the versions of Lean, Batteries, and the pinned dependencies.
function Update-Lean {
    if (-not (Test-Path 'lakefile.toml')) { return }

    Edit-File 'lean-toolchain' 'v4\.\d+\.\d+' $stack.lean
    Edit-File 'lint/lean-toolchain' 'v4\.\d+\.\d+' $stack.lean
    Edit-File 'lint/lakefile.toml' '(name = "batteries"[^\[]*?rev = ")[^"]+' "`${1}$($stack.batteries)"
    foreach ($item in $stack.repositories) {
        $find = $item.name
        $replace = "`${1}$($item.version)"
        Edit-File 'lakefile.toml' "(name = `"$find`"[^\[]*?rev = `")[^`"]+" $replace
        # OBS: Some repositories also list the version here. rel.ps1 exports it to data/.
        Edit-File 'reference/dependency-registry.toml' "(target_repo = `"$find`"[^\[]*?revision = `")[^`"]+" $replace
    }

    $migrate = Join-Path $PSScriptRoot 'migrate_lint.py'
    uv run --no-project python $migrate .
    if ($LASTEXITCODE -ne 0) { throw 'The lint driver was not updated.' }
}

# Replace the docs workflow with the short one that calls the shared workflow.
function Update-DocsWorkflow {
    $path = '.github/workflows/deploy-zensical-lean.yml'
    if (-not (Test-Path $path)) { return }

    # WHY: Name the newest pushed commit that changed the shared workflow.
    $github = Split-Path $PSScriptRoot
    git -C $github fetch --quiet
    $commit = git -C $github log -1 --format=%H origin/main -- .github/workflows/deploy-lean-docs.yml
    if (-not $commit) { throw 'The shared docs workflow is not on GitHub.' }
    $date = git -C $github log -1 --format=%cs $commit

    $text = Get-Content (Join-Path $PSScriptRoot 'templates/deploy-zensical-lean.yml') -Raw
    $text = $text.Replace("`r`n", "`n").Replace('SHARED_COMMIT', "$commit # $date")
    # REQ: Write UTF-8 without a byte order mark, with LF line endings.
    Set-Content $path $text -NoNewline -Encoding utf8NoBOM
    Write-Host "  updated $path"
}

# Replace the copied release steps in the changelog with a link to the shared ones.
function Update-ReleaseProcedure {
    if (-not (Test-Path 'CHANGELOG.md')) { return }
    $text = Get-Content (Join-Path $PSScriptRoot 'templates/release-procedure.md') -Raw
    # OBS: "$" has a meaning in the replacement text, so write it as "$$".
    $text = $text.Replace("`r`n", "`n").Replace('$', '$$') + "`n"
    Edit-File 'CHANGELOG.md' '(?s)## Release Procedure \(Required\)\r?\n.*?(?=## Only As Needed)' $text
}

# ============================================================
# === UPDATE EACH REPOSITORY ===
# ============================================================

# WHY: Get the templates once, with Git. When pup-up gets them itself, many
#      repositories in a row reach GitHub's limit of 60 requests an hour.
$templates = Join-Path ([System.IO.Path]::GetTempPath()) "se-templates-$PID"
git clone --quiet --depth 1 https://github.com/pup-pack/templates.git $templates
if ($LASTEXITCODE -ne 0) { throw 'The templates were not downloaded.' }

foreach ($name in $Repo) {
    Write-Host "`n=== $name ===" -ForegroundColor Cyan
    Push-Location (Join-Path $root $name)
    try {
        if (git status --porcelain) { throw "$name has uncommitted changes." }
        git fetch --quiet
        if ((git rev-parse HEAD) -ne (git rev-parse '@{u}')) { throw "$name is not level with GitHub." }

        $publishes = Test-Path '.github/workflows/release-pypi.yml'
        uvx pup-clean@latest --delete | Out-Null
        if ($LASTEXITCODE -ne 0) { throw 'pup-clean did not finish.' }
        uvx pup-up@latest --write --templates-path $templates
        if ($LASTEXITCODE -ne 0) { throw 'pup-up did not finish.' }
        # WHY: pup-up adds these to any repository that builds a Python package, and
        #      the first one publishes to PyPI on the next tag.
        if (-not $publishes) {
            Remove-Item '.github/workflows/release-pypi.yml', '.github/workflows/pre-release.yml' -ErrorAction Ignore
        }

        # WHY: Pin each action to the exact commit of its newest release.
        if (Test-Path '.github/workflows') {
            $output = uvx gha-tools@latest autoupdate --pin=all -s specific --write .github/workflows 2>&1 | Out-String
            # OBS: gha-tools reports success even when GitHub refuses its requests.
            if ($LASTEXITCODE -ne 0 -or $output -match 'Could not get new version') {
                Write-Host '  NOTE: Some actions were not checked. Wait an hour, then run gha-tools again.' -ForegroundColor Yellow
            }
        }

        Remove-OldHooks
        Update-Lean
        # OBS: mathlib-mini belongs to another organization and keeps its own files.
        if ((Test-Path 'lakefile.toml') -and (Split-Path $name -Leaf) -like 'se-*') {
            Update-DocsWorkflow
            # OBS: Other repositories have release steps of their own.
            if ((Split-Path $name -Leaf) -like 'se-theory-*') { Update-ReleaseProcedure }
        }
    }
    finally { Pop-Location }
}

Write-Host "`nDone. Nothing was staged or committed. Next, run check-stack.ps1." -ForegroundColor Green
