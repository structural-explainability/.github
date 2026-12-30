# Naturally Occurring Cases: Screening

> Do two public disagreements meet the requirements of Case 1?

**Not as they were proposed.** Both are real, and both are about identification.
In neither one have the two proposed sources been shown to judge the same claim.
Reading the sources turned up a third pair, which is closer. It is described below.
Case 1 of the [investigation](../../docs/en/research/investigation-neutral-substrate.md) stays open.

**Status:** completed screening.

This is an exploration by Claude, made on 2026-12-30. The maintainer supplied the cases,
which ChatGPT had suggested. The primary sources were read. Nothing was registered or run.

## Requirements

These summarize Case 1. Case 1 also asks about a component "as used in this product",
and it names a different vulnerability. Using another case would be a change to
the investigation, and that is the maintainer's decision.

1. Two judgments, each documented, with a known source.
2. Both judge the same precisely stated claim.
3. They are opposed.
4. The thing judged can be identified.

## Redis and Valkey: CVE-2025-49844

| Date       | Source                                                                                                     | What it says                                                                                            |
| ---------- | ---------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------- |
| 2025-10-03 | [Valkey advisory](https://github.com/valkey-io/valkey/security/advisories/GHSA-9rfg-jx7v-52p6)             | Valkey 8.1.3 and below are affected. 8.1.4 is patched.                                                  |
| 2025-10-03 | [Redis advisory](https://github.com/redis/redis/security/advisories/GHSA-4789-qfc9-5f9q)                   | All Redis versions are affected. It lists patched versions, and none is 8.1.x.                          |
| 2025-10-06 | [NVD record](https://nvd.nist.gov/vuln/detail/CVE-2025-49844)                                              | Lists affected Redis ranges. None holds 8.1.4.                                                          |
| 2025-10-16 | NVD record, reanalysis                                                                                     | Adds Valkey. The 8.1 range ends before 8.1.4.                                                           |
| 2025-12-24 | [Grype issue 3134](https://github.com/anchore/grype/issues/3134)                                           | Grype reported `redis` 8.1.4 as affected. The file was `valkey-server`, reached through `redis-server`. |
| 2026-01-05 | [Syft pull request 4509](https://github.com/anchore/syft/pull/4509)                                        | Adds a Valkey classifier. A contributor says that this should resolve the issue.                               |

**The identification was wrong, and that may not be the whole story:**

- "It is not Redis" does not settle the question. Valkey 8.1.3 has the same vulnerability.
  The answer needs the right project and the right version.
- NVD already listed Valkey, with 8.1.4 outside the affected range, ten weeks before the issue.
- The issue shows Grype using the range `>= 8.1.0, < 8.2.2` for Redis. NVD's analysis
  did not have that range on 2025-10-06. Where it came from was not found.

| Requirement     | Met?                                                                                                    |
| --------------- | ------------------------------------------------------------------------------------------------------- |
| Known sources   | Yes                                                                                                     |
| Same claim      | Only if the file is Valkey 8.1.4. One judged a file, and the other judged a release.                    |
| Opposed         | Only under the same condition                                                                           |
| Identified item | Partly. The issue names no image and gives no file hash. It has a layer digest.                         |

## Protocol Buffers: CVE-2015-5237

| Date       | Source                                                                                                                                                                        | What it says                                                                                              |
| ---------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------- |
| 2021-04-14 | [Go triage list](https://github.com/golang/vuln/blob/3cd20f4809/triaged-cve-list)                                                                                             | `CVE-2015-5237 false-positive`, with no package or reason                                                 |
| 2021-12-13 | [Go worker code](https://github.com/golang/vuln/blob/4d719391e6/internal/worker/gen_false_positives.go)                                                                       | Generates records with the state `FalsePositive` from that list                                           |
| 2021-12-20 | [Grype issue 558](https://github.com/anchore/grype/issues/558)                                                                                                                | Grype matches the CVE to `google.golang.org/protobuf` 1.27.1. The reporter says it is a different project. |
| 2022-03-28 | [Flux 0.28.4 SBOM](https://github.com/fluxcd/flux2/releases/download/v0.28.4/flux_0.28.4_sbom.spdx.json)                                                                      | Made by Syft 0.41.4. A user reported the same match from it.                                              |

**The Go label cannot serve as the opposed judgment.** Two sources define it differently:

- The triage list says that `false-positive` means "CVE is not for importable Go code".
- The program that generates the later records says that its list includes
  "both true false positives and CVEs that are covered by a Go vulndb report."

The label names no package and no version. Under the first definition,
it says where the vulnerable code is, and not that a component is unaffected.
The reporter of the issue also could not tell what it refers to.

**The SBOM is the most useful find.** It is public and can be scanned again.
Its entry for `google.golang.org/protobuf` 1.27.1 holds two identifiers:

- a package URL, which names the Go module
- a CPE, `google:protobuf`, which NVD uses for the project with this vulnerability

So the question "Which project is this?" is open inside a single entry.
NVD's range ends at 3.1.0, and 1.27.1 falls inside it only if both projects share
one sequence of version numbers.

SHA-256 of the SBOM: `292041145654d1bc2c22838f8720570a09743b3f0c86c793cdf24e6e41c01be7`

| Requirement     | Met?                                                                                       |
| --------------- | ------------------------------------------------------------------------------------------ |
| Known sources   | Yes for Grype. The opposite view comes from people who used it, in the issue.              |
| Same claim      | Yes, between Grype and the people in the issue. No, for the Go record.                     |
| Opposed         | Yes, between Grype and the people in the issue. No, for the Go record.                     |
| Identified item | The SBOM entry is identifiable. The hash identifies the SBOM, not the component itself.                                                      |

## A Third Pair, Found While Reading

The Go project judged this vulnerability again in 2022, and this record is clearer.

| Date       | Source                                                                                                | What it says about the Go module `github.com/protocolbuffers/protobuf`       |
| ---------- | ----------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------- |
| 2022-06-17 | [GitHub advisory, 2022 version](https://github.com/github/advisory-database/blob/556150059d31192412ce0e7ea80be309c76e66d4/advisories/github-reviewed/2022/05/GHSA-jwvw-v7c5-m82h/GHSA-jwvw-v7c5-m82h.json)                | Affected by CVE-2015-5237 before 3.4.0                                       |
| 2022-08-10 | [Go issue 768](https://github.com/golang/vulndb/issues/768)                                           | Closed on the day it was opened, as `NOT_A_VULNERABILITY`                    |
| 2022-08-15 | [Go record GO-2022-0768](https://github.com/golang/vulndb/blob/82175fd7a3/data/excluded/GO-2022-0768.yaml) | Excluded as `NOT_A_VULNERABILITY`. The module name was added on 2022-11-16.  |

The Go project [defines the reason](https://github.com/golang/vulndb/blob/8075a18e06/doc/format.md)
as "there is no known vulnerability associated with it."
It had a separate reason, `NOT_GO_CODE`, and did not choose it.

The [current advisory](https://github.com/advisories/GHSA-jwvw-v7c5-m82h) has changed since 2022,
so the table links to the version that was live when the Go project decided.

| Requirement     | Met?                                                                                        |
| --------------- | ------------------------------------------------------------------------------------------- |
| Known sources   | Yes. Both are organizations, and both records are public and dated.                         |
| Same claim      | Apparently. Both name the same vulnerability and the same module.                           |
| Opposed         | Potentially. One asserts affectedness; the other records no known vulnerability. The judgments are not necessarily logical negations.     |
| Identified item | The module, but not a file, a version in use, or a product                                  |

Four limits apply:

- **"No known vulnerability" is not the same as "not vulnerable."**
  The first is about what is known, and the second is about the software.
- **It is about a different module.** It says nothing directly about `google.golang.org/protobuf`,
  which is the one that Grype reported.
- **The Go project recorded no reason beyond the label.** It may have meant something narrower.
- **Identity does not seem to be what divides the two parties.** They name the same module.
  If so, this pair is closer to the kind of disagreement sought in Case 1,
  but does not yet meet its requirements. It would not test the working hypothesis.

## Two Kinds of Disagreement

The screening looked for one kind and found two. Neither should be forced into the other's investigation.

| Disagreement                             | Concerns                                            | Candidates                          |
| ---------------------------------------- | --------------------------------------------------- | ----------------------------------- |
| Which component a judgment is about      | Identity and correspondence                         | Valkey, and the Flux SBOM entry     |
| The judgment about an agreed component   | Neutrality, and whether commitments are compatible  | The third pair                      |

## What This Says About the Working Hypothesis

The [hypothesis](../sbom-neutrality-case/README.md) is that a conflict may be undetermined
until it is settled that two parties mean the same thing. The two proposed cases are naturally occurring candidates
for investigating that hypothesis. Whether either conflict was undetermined
has not been formally established. Two cases, chosen because they looked promising,
cannot show how common it is.

In each case, an engineer had to ask what would settle it.
For Valkey, that is the project and version of one file.
For Protocol Buffers, it is which of two identifiers in one entry to trust.

## What Would Settle More

- **Protocol Buffers:** a documented judgment, by a known party, that this CVE does not
  apply to `google.golang.org/protobuf`. The Protocol Buffers project could give one.
- **Valkey:** the image, to confirm that the file is Valkey 8.1.4,
  and the origin of the range that Grype used.
- **The third pair:** the Go project's reason for its decision.
- **All three:** a domain reviewer, and a comparison with existing methods. The Valkey case was
  addressed by better identification, without any of this work.
  The issue does not document a later scan that confirms the result.
