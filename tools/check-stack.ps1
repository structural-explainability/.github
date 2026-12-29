<#
============================================================
check-stack.ps1 (.github/tools)
============================================================
Updated: 2026-12-29

WHO:   Maintainers of the Structural Explainability repositories.
WHAT:  Runs the checks of one or more repositories and prints one table.
WHY:   See every problem at once, before committing.
WHERE: Run it from any folder. Repository folders are relative to the folder that
       holds .github (for example, C:\Repos\se).

OBS: This script never stages, commits, pushes, or tags.
OBS: Two checks can change files. "update" writes lake-manifest.json,
     and "hooks" can fix formatting, so it runs again after a fix.
OBS: A check runs only if the repository has the file it needs.
OBS: "workflows" fails on any finding. Informational findings are fine.
OBS: This is for a quick answer. It does not replace the release procedure
     in CONTRIBUTING.md, and it does not run the Z3 models.

EXAMPLES:

  Check one repository:
    ./check-stack.ps1 se-identity-ops

  Check two repositories:
    ./check-stack.ps1 se-identity-ops, se-theory/se-theory-coreference

  Run the Alloy and Refinery models too:
    ./check-stack.ps1 se-identity-ops -ModelKit C:\path\to\se-formal-model-kit-java.jar

IF A CHECK FAILS: Open its log. The table is followed by the log folder,
                  which has one folder for each repository.
============================================================
#>
param(
    # One or more folders, relative to the folder that holds .github.
    [Parameter(Mandatory)][string[]]$Repo,

    # Optional path to se-formal-model-kit-java.jar.
    [string]$ModelKit = '',

    # How many repositories to check at the same time.
    [int]$AtOnce = 3
)

$repoRoot = Split-Path (Split-Path $PSScriptRoot)
$logRoot = Join-Path ([System.IO.Path]::GetTempPath()) 'se-check-stack'

# ============================================================
# === THE CHECKS ===
#
# Each line has a name, the file it needs, the folder to run in, and the command.
# To add a check, add a line.
# ============================================================

$axioms = 'propext,Classical.choice,Quot.sound'
# OBS: rel.ps1 builds this tool. It must match the Lean version in use.
$auditTool = Join-Path $repoRoot 'se-theory/se-theory-persistence/.lake/axiom-audit/.lake/build/bin/axiom-audit.exe'
$auditLean = (Get-Content (Join-Path $repoRoot 'se-theory/se-theory-persistence/lean-toolchain') -Raw).Trim()
$kit = 'uvx se-theory-reference-kit@latest'

$checks = @(
    , @('update', 'lakefile.toml', '.', 'lake update')
    , @('build', 'lakefile.toml', '.', 'lake build --wfail')
    , @('test', 'lakefile.toml', '.', 'lake test')
    , @('leanchecker', 'lakefile.toml', '.', 'lake env leanchecker @modules')
    , @('axioms', 'lakefile.toml', '.', "lake env '$auditTool' --allow '$axioms'")
    , @('lint', 'lint/lakefile.toml', 'lint', 'lake update && lake lint')
    , @('models', 'src/*/models', '.', "java -jar '$ModelKit' check --out '$logRoot/models'")
    , @('reference', 'reference/theory-reference.toml', '.', "$kit export --check && $kit catalog --check && $kit validate --strict")
    , @('hooks', 'prek.toml', '.', 'uvx prek run --files @files || uvx prek run --files @files')
    , @('pup-check', 'pyproject.toml', '.', 'uvx pup-check@latest')
    , @('python', 'tests', '.', 'uv run python -m pytest')
    , @('site', 'zensical.toml', '.', 'uv run python -m zensical build')
    , @('markdown', '.markdownlint-cli2.yaml', '.', 'npx --yes markdownlint-cli2')
    , @('citation', 'CITATION.cff', '.', 'uvx cffconvert --validate')
    , @('manifest', 'SE_MANIFEST.toml', '.', 'uvx se-manifest-schema validate-manifest --strict')
    , @('workflows', '.github', '.', 'uvx zizmor@latest .github/')
)

# ============================================================
# === RUN THEM ===
# ============================================================

$results = $Repo | ForEach-Object -ThrottleLimit $AtOnce -Parallel {
    $root = Join-Path $using:repoRoot $_
    $name = Split-Path $root -Leaf
    $logs = Join-Path $using:logRoot $name
    New-Item -ItemType Directory -Force $logs | Out-Null
    Set-Location $root

    # Files that Git tracks, and new files that it does not ignore.
    $files = git ls-files --cached --others --exclude-standard | Where-Object { Test-Path $_ }
    # The root modules, for example SE and SETest.
    $modules = @((Get-ChildItem *.lean).BaseName)
    # WHY: These two tools cannot resolve a repository that depends on another SE theory.
    $usesTheory = (Test-Path 'lakefile.toml') -and
        ((Get-Content lakefile.toml -Raw) -match '\[\[require\]\]\s+name = "se-theory-')

    foreach ($check in $using:checks) {
        $label, $needs, $folder, $command = $check
        if (-not (Test-Path $needs)) { continue }

        $result = 'passed'
        $warnings = 0
        if ($label -in 'leanchecker', 'axioms' -and $usesTheory) { $result = 'skipped: uses another SE theory' }
        elseif ($label -eq 'axioms' -and -not (Test-Path $using:auditTool)) { $result = 'skipped: no audit tool' }
        elseif ($label -eq 'axioms' -and (Get-Content lean-toolchain -Raw).Trim() -ne $using:auditLean) { $result = 'skipped: audit tool uses another Lean' }
        elseif ($label -eq 'models' -and -not $using:ModelKit) { $result = 'skipped: no -ModelKit' }
        else {
            $log = Join-Path $logs "$label.log"
            Push-Location $folder
            Invoke-Expression "& { $command } *> '$log'"
            if ($LASTEXITCODE -ne 0) { $result = "FAILED, exit $LASTEXITCODE" }
            Pop-Location
            $warnings = @(Select-String '^\W*warning' $log).Count
        }
        [pscustomobject]@{ Repository = $name; Check = $label; Result = $result; Warnings = $warnings }
    }
}

$results | Sort-Object Repository | Format-Table -AutoSize
Write-Host "Logs: $logRoot"

$failed = @($results | Where-Object Result -like 'FAILED*').Count
if ($failed -gt 0) { Write-Host "$failed failed." -ForegroundColor Red; exit 1 }
Write-Host 'All checks passed.' -ForegroundColor Green
