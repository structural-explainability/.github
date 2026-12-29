<#
============================================================
release.ps1 (.github/tools)
============================================================
Updated: 2026-12-29

WHO:   Maintainers of the Structural Explainability theory repositories.
WHAT:  Runs the release steps that are the same in every theory.
WHY:   One script replaces the steps that were copied into each CHANGELOG.md.
WHERE: Run it from any folder. The repository folder is relative to the folder
       that holds .github (for example, C:\Repos\se).

HOW TO RELEASE (CONTRIBUTING.md in this repository has the full steps):

  1. Set the version and date in the repository's files.
  2. Run the checks:
       ./release.ps1 se-theory/se-theory-coreference Prepare
  3. Review the changes. Then commit and push them yourself.
  4. Tag:
       ./release.ps1 se-theory/se-theory-coreference Tag

OBS: Prepare never commits, pushes, or tags. Like sit.ps1, which it runs, it
     changes files and stages them.
OBS: Tag never commits. It pushes one tag, which publishes the release.
OBS: Prepare one repository at a time. sit.ps1 updates the Python that all of
     them share.
OBS: Tag does not wait for Docs Deploy. That workflow publishes pages and does
     not check the theory. Look at it later, and fix any problem in a new commit.

IF A STEP FAILS: Prepare stops and names the log. Fix the problem and run it again.
============================================================
#>
param(
    # The repository folder, relative to the folder that holds .github.
    [Parameter(Mandatory)][string]$Repo,

    [Parameter(Mandatory)][ValidateSet('Prepare', 'Tag')][string]$Step,

    # How long Tag waits for GitHub.
    [int]$WaitMinutes = 15
)

$ErrorActionPreference = 'Stop'
$root = Split-Path (Split-Path $PSScriptRoot)
$name = Split-Path $Repo -Leaf

# ============================================================
# === PREPARE ===
#
# Each line has a name and a command. They run in this order.
# To add a step for every theory, add a line.
# ============================================================

$steps = @(
    , @('clean', 'uvx pup-clean@latest --delete')
    , @('markdown', 'npx --yes markdownlint-cli2 --fix')
    , @('actions', 'uvx gha-tools@latest autoupdate --pin=all -s specific --write .github/workflows')
    , @('workflows', 'uvx zizmor@latest .github/')
    , @('rel', 'pwsh -NoProfile -File ./rel.ps1')
    , @('sit', 'pwsh -NoProfile -File ./sit.ps1')
    , @('citation', 'uvx cffconvert --validate')
    , @('pyproject', 'uvx --with packaging validate-pyproject pyproject.toml')
    , @('manifest', 'uvx se-manifest-schema validate-manifest --strict')
)

function Invoke-Prepare {
    $logs = Join-Path ([IO.Path]::GetTempPath()) "se-release/$name"
    New-Item -ItemType Directory -Force $logs | Out-Null

    foreach ($item in $steps) {
        $label, $command = $item
        $log = Join-Path $logs "$label.log"
        Write-Host ('{0,-10} ' -f $label) -NoNewline
        Invoke-Expression "& { $command } *> '$log'"
        $failed = $LASTEXITCODE -ne 0
        # OBS: gha-tools reports success even when GitHub refuses its requests.
        if ($label -eq 'actions' -and (Select-String 'Could not get new version' $log -Quiet)) {
            Write-Host 'FAILED. GitHub allows 60 requests an hour. Wait, then run this again.' -ForegroundColor Red
            exit 1
        }
        if ($failed) { Write-Host "FAILED. Read $log" -ForegroundColor Red; exit 1 }
        Write-Host 'passed' -ForegroundColor Green
    }
    Write-Host "`nReady. Review with git diff --cached, commit, push, and then run Tag."
}

# ============================================================
# === TAG ===
# ============================================================

function Invoke-Tag {
    # REQ: The tag MUST name a commit that is on GitHub, with nothing left out.
    git fetch --quiet --tags
    $commit = git rev-parse HEAD
    if (git status --porcelain) { throw 'There are uncommitted changes.' }
    if ($commit -ne (git rev-parse origin/main)) { throw 'main is not level with GitHub.' }

    # REQ: CITATION.cff and CHANGELOG.md MUST agree on the version.
    if ((Get-Content CITATION.cff -Raw) -notmatch '(?m)^version: "?(\d+\.\d+\.\d+)') { throw 'CITATION.cff has no version.' }
    $version = $Matches[1]
    if (-not (Select-String "## [$version]" CHANGELOG.md -SimpleMatch -Quiet)) { throw "CHANGELOG.md has no section for $version." }
    if (git tag --list "v$version") { throw "v$version is already tagged." }

    # REQ: Every workflow except Docs Deploy MUST succeed before the tag.
    Write-Host "Waiting for GitHub to check $name $version."
    $deadline = (Get-Date).AddMinutes($WaitMinutes)
    while ($true) {
        $runs = @(gh run list --commit $commit --json name,status,conclusion | ConvertFrom-Json |
                Where-Object name -notlike 'Docs Deploy*')
        $bad = @($runs | Where-Object { $_.status -eq 'completed' -and $_.conclusion -ne 'success' })
        if ($bad) { throw "Not tagged. Failed on GitHub: $($bad.name -join ', ')" }

        # WHY: Require the CI workflows by name, because GitHub lists runs a few
        #      seconds after a push. Without this, an early look could find none.
        $ci = @(Select-String '^name: (CI .*?)\s*(#.*)?$' .github/workflows/*.yml | ForEach-Object { $_.Matches[0].Groups[1].Value.Trim('"') })
        $missing = @($ci | Where-Object { $_ -notin $runs.name })
        if (-not $missing -and -not ($runs | Where-Object status -ne 'completed')) { break }
        if ((Get-Date) -gt $deadline) { throw "Not tagged. GitHub did not finish in $WaitMinutes minutes." }
        Start-Sleep 10
    }
    $runs | ForEach-Object { Write-Host "  passed  $($_.name)" }

    git tag "v$version" -m $version
    git push --quiet origin "v$version"
    if ($LASTEXITCODE -ne 0) { throw 'The tag was not pushed.' }
    uvx --from se-manifest-schema se-manifest check-version --require-tag
    if ($LASTEXITCODE -ne 0) { throw 'The tag does not match the versions in the files.' }

    # OBS: release-on-tag.yml publishes a release for vX.Y.0 only. Other tags stay tags.
    if ($version -notlike '*.0') { Write-Host "Tagged v$version." -ForegroundColor Green; return }
    foreach ($try in 1..18) {
        $url = gh release view "v$version" --json url --jq .url 2>$null
        if ($url) { Write-Host "Released: $url" -ForegroundColor Green; return }
        Start-Sleep 10
    }
    throw "v$version is tagged, but its release is not on GitHub yet. Look at the release-on-tag workflow."
}

Push-Location (Join-Path $root $Repo)
try { if ($Step -eq 'Prepare') { Invoke-Prepare } else { Invoke-Tag } }
finally { Pop-Location }
