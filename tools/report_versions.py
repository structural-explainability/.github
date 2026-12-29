"""report_versions.py - Report which repositories are behind.

WHAT: Reads each repository in stack-versions.json from GitHub and writes one
      Markdown report: old versions, shared files that pup-up would change,
      and what pup-check finds, in the order to update them.
WHY: Show once a month what needs an update, without using anyone's computer.
HOW: uv run --no-project python tools/report_versions.py report.md
     .github/workflows/monthly-report.yml runs it and opens an issue.

REQ: This script MUST NOT change any repository. It reads temporary copies.
REQ: It needs git and uv. It uses only the Python standard library.
OBS: Exit code 0 means that everything is current. Exit code 3 means that
     something needs attention. Any other code is an error.
OBS: To add a repository, clone it locally and run list-versions.ps1.
"""

import json
import re
import subprocess
import sys
import tempfile
import tomllib
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

TEMPLATES = "https://github.com/pup-pack/templates"
LEAN = "https://github.com/leanprover/lean4"
GUIDE = "https://github.com/structural-explainability/.github/blob/main/tools/README.md#monthly-update"
NEEDS_ATTENTION = 3


def run(*command: str) -> subprocess.CompletedProcess[str]:
    """Run a command and return its result, without raising on failure."""
    return subprocess.run(
        command, check=False, capture_output=True, text=True, encoding="utf-8"
    )


def newest_tag(url: str) -> str:
    """Return the newest vX.Y.Z tag of a GitHub repository."""
    # WHY: git ls-remote has no hourly limit.
    result = run("git", "ls-remote", "--tags", "--refs", url)
    if result.returncode != 0:
        raise RuntimeError(f"GitHub did not answer for {url}: {result.stderr.strip()}")
    tags = re.findall(r"refs/tags/(v\d+\.\d+\.\d+)$", result.stdout, re.MULTILINE)
    if not tags:
        raise RuntimeError(f"{url} has no release tags.")
    return max(tags, key=lambda tag: [int(part) for part in tag[1:].split(".")])


def clone(url: str, folder: Path, ref: str = "main") -> None:
    """Get the newest files of a repository, without its history."""
    result = run(
        "git", "clone", "--quiet", "--depth", "1", "--branch", ref, url, str(folder)
    )
    if result.returncode != 0:
        raise RuntimeError(f"{url} was not downloaded: {result.stderr.strip()}")


def lean_version(folder: Path) -> str:
    """Return the Lean version that a repository uses."""
    return (folder / "lean-toolchain").read_text(encoding="utf-8").strip().split(":")[1]


def look(
    repo: dict, folder: Path, templates: Path, lean: str, tags: dict[str, str]
) -> dict:
    """Find what is behind in one repository."""
    clone(repo["url"], folder)
    lakefile = tomllib.loads((folder / "lakefile.toml").read_text(encoding="utf-8"))
    uses = {item["name"]: item.get("rev", "") for item in lakefile.get("require", [])}

    behind = []
    if lean_version(folder) != lean:
        behind.append(f"Lean {lean_version(folder)}")
    behind += [
        f"{name} {rev}"
        for name, rev in uses.items()
        if name in tags and rev != tags[name]
    ]

    # WHY: Without --write, pup-up lists what it would change and changes nothing.
    # OBS: --templates-path avoids GitHub's limit of 60 requests an hour.
    shared = run(
        "uvx",
        "pup-up@latest",
        "--root",
        str(folder),
        "--templates-path",
        str(templates),
    )
    if shared.returncode != 0:
        files = "not checked"
    else:
        # OBS: A maintainer decides whether to publish to PyPI, so do not count
        #      those two workflows when a repository does not have them.
        found = re.findall(r"^WOULD (?:CHANGE|ADD) .*$", shared.stdout, re.MULTILINE)
        files = str(
            sum(
                not re.search(r"ADD .*(release-pypi|pre-release)", line)
                for line in found
            )
        )

    check = run("uvx", "pup-check@latest", "--root", str(folder))
    findings = re.findall(r"^FAIL\s+(.*)$", check.stdout, re.MULTILINE)
    if check.returncode != 0 and not findings:
        findings = ["pup-check did not finish"]

    return {
        "name": repo["name"],
        "uses": uses,
        "behind": behind,
        "files": files,
        "findings": findings,
    }


def main() -> int:
    """Write the report and return the exit code."""
    if len(sys.argv) != 2:
        print(__doc__)
        return 2

    stack = json.loads(
        (Path(__file__).parent / "stack-versions.json").read_text(encoding="utf-8")
    )
    repos = stack["repositories"]
    tags = {repo["name"]: newest_tag(repo["url"]) for repo in repos}

    with tempfile.TemporaryDirectory(ignore_cleanup_errors=True) as temporary:
        root = Path(temporary)
        clone(TEMPLATES, root / "templates")
        # WHY: mathlib-mini is updated first, so its release sets the Lean version.
        base = next(repo for repo in repos if repo["name"] == "mathlib-mini")
        clone(base["url"], root / "base", tags["mathlib-mini"])
        lean = lean_version(root / "base")

        # OBS: Four at a time is quick, and it is easy on GitHub.
        with ThreadPoolExecutor(max_workers=4) as pool:
            found = list(
                pool.map(
                    lambda repo: look(
                        repo,
                        root / "repos" / repo["name"],
                        root / "templates",
                        lean,
                        tags,
                    ),
                    repos,
                )
            )

    # WHY: A repository goes one group after the last thing that it depends on.
    group = dict.fromkeys(tags, 1)
    for _ in found:
        for item in found:
            before = [group[name] for name in item["uses"] if name in group]
            group[item["name"]] = 1 + max(before, default=0)
    used = {name for item in found for name in item["uses"]}

    attention = [
        item
        for item in found
        if item["behind"] or item["files"] != "0" or item["findings"]
    ]
    newest_lean = newest_tag(LEAN)
    lines = [
        "# Monthly Stack Report",
        "",
        f"{len(attention)} of {len(found)} repositories need attention.",
        "",
        f"- Lean in use: {lean} (from mathlib-mini {tags['mathlib-mini']})",
        f"- Newest Lean release: {newest_lean}",
        "",
        "| Group | Repository | Version | Behind on | Shared files to update | pup-check | Release |",
        "| ---: | --- | --- | --- | ---: | --- | --- |",
    ]
    for item in sorted(found, key=lambda item: (group[item["name"]], item["name"])):
        name = item["name"]
        lines.append(
            f"| {group[name]} | {name} | {tags[name]} "
            f"| {', '.join(item['behind']) or 'nothing'} | {item['files']} "
            f"| {'; '.join(item['findings']) or 'passed'} "
            f"| {'yes, others use it' if name in used else 'when needed'} |"
        )
    lines += [
        "",
        "Update group 1 first, then group 2, and so on.",
        f"The steps are in [Monthly Update]({GUIDE}).",
        "",
    ]
    # REQ: Write UTF-8 with LF line endings on every system.
    Path(sys.argv[1]).write_text("\n".join(lines), encoding="utf-8", newline="\n")
    print("\n".join(lines))
    return NEEDS_ATTENTION if attention or newest_lean != lean else 0


if __name__ == "__main__":
    sys.exit(main())
