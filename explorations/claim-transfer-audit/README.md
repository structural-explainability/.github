# Claim Transfer Audit

> When a published vulnerability status cites a source, how often does it misstate that source?

**Status:** draft. The population is listed. No assertion has been sampled or coded.

This is an observational audit. It uses no part of Structural Explainability,
it tests no theory, and no theory changes because of it.
Its answer is worth having whether or not Structural Explainability turns out to be useful.

## Origin

The [natural-case screening](../natural-cases/README.md) looked for opposed judgments.
Reading its sources, and others like them, raised a different question:
what happens to a claim when it moves from one record to another?

Three examples were found, all in the history of CVE-2009-0127 in M2Crypto:

| Source                                                                                                                                                       | Later record                                                                                                                                                     | Change                                               |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------ | ---------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------- |
| [Debian report](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=511515): the code "seem[s] to" mishandle errors, and how it is used is not known           | [Red Hat report](https://bugzilla.redhat.com/show_bug.cgi?id=479676): the package "incorrectly checked the result"                                                | More certain, and the caveat about use is gone       |
| Red Hat reply: "AFAICS these functions are not used anywhere in m2crypto"                                                                                    | [CVE record](https://nvd.nist.gov/vuln/detail/CVE-2009-0127): quotes the reply without "AFAICS"                                                                    | More certain                                         |
| Red Hat reply: "There is no vulnerability in M2Crypto"                                                                                                       | [OpenEmbedded patch](https://patchwork.yoctoproject.org/project/oe/patch/20260205065955.1267785-5-skandigraun@gmail.com/): the dispute is credited to upstream     | A different party                                    |

They show that such changes occur. They do not show how often.

## Preservation and Correctness

These are separate, and this audit measures only the first.

- **A wrong claim can be copied faithfully.** Apache Solr's reason for CVE-2020-27223
  appears to describe a different vulnerability. It was already that way when the entry
  first appeared on 2021-06-01, and later formats kept it. Nothing was lost in transfer.
- **A right claim can be copied badly.** The later record then says something
  that its source does not.

## Populations

| Population | Contents                                                             |
| ---------- | -------------------------------------------------------------------- |
| Candidate  | Every assertion that meets the mechanical search rule                |
| Eligible   | Distinct candidate assertions that cite a source that can be opened  |
| Sample     | 50 eligible assertions, chosen at random                             |

The records come from two OpenEmbedded repositories. Their commits set the status
of a CVE for a software package, often with a link to the reason.

| Repository                                                                    | Last commit included                       |
| ----------------------------------------------------------------------------- | ------------------------------------------ |
| [openembedded-core](https://github.com/openembedded/openembedded-core)         | `d84f700f340b10da635f06bc29265bccdbb0dec0` |
| [meta-openembedded](https://github.com/openembedded/meta-openembedded)         | `c05db65eb8cfee3f9464185fc68126bcb591ba21` |

### Unit

One unit is **one CVE status assertion for one package, with the set of sources that it cites.**

- **Several links can support one assertion.** They are read together, as one source set.
- **Each CVE counts.** When one explanation is applied to several CVEs, each is its own unit,
  because each is a published statement.
- **The same assertion counts once.** If a later commit repeats the same repository, package, CVE,
  status, and reason, only the first is kept.

### Candidate Rule

A status assertion that was added or changed by a commit on the `master` branch,
dated from 2026-01-01 (UTC) up to the commit above. Merge commits are left out.

- Statuses are read from `CVE_STATUS` and from `CVE_STATUS_GROUPS`, by comparing each changed file
  before and after the commit. A status that only moved with its file is not a change.
- Two kernel files, `cve-exclusion_6.12.inc` and `cve-exclusion_6.18.inc`, are left out.
  Their first lines say that they are generated and not edited by hand.

### Eligibility Rule

An assertion is eligible when all of these hold. None of them asks whether it is accurate.

1. The commit message or the status text has a link to a source.
2. The source is not NVD, a CVE record, or a site or repository of OpenEmbedded or the Yocto Project.
3. At least one of its sources can be opened, or has an archived copy.
4. It does not concern CVE-2009-0127, because the answer is already known.

All links in a commit message belong to every assertion in that commit.

## Enumeration

Done on 2026-12-30. The search counted assertions, links, and authors.
Sources were tested only for whether they open. No assertion was compared with its source.

| Step                                               | Assertions |
| -------------------------------------------------- | ---------- |
| Added or changed statuses                          | 3,673      |
| Left out: generated kernel files                   | 3,280      |
| Left out: CVE-2009-0127                            | 1          |
| Left out: no link that meets the rule              | 175        |
| Left out: no source opened                         | 2          |
| **Eligible**                                       | **215**    |

No assertion was a repeat of an earlier one.

| Repository         | Eligible | Largest author groups |
| ------------------ | -------- | --------------------- |
| openembedded-core  | 107      | 90, 9, 2, and 2       |
| meta-openembedded  | 108      | 66, 18, 9, and 8      |
| **Both**           | **215**  | **99, 66, 18, and 9** |

- **Files:** [eligible.csv](eligible.csv) is the full list, and [unopened.csv](unopened.csv)
  has the two whose sources did not open. Author groups are letters.
- **Shared explanations:** the 215 assertions come from 133 commits and 91 packages,
  and they give 152 distinct explanations. The largest group shares one explanation among nine.
- **Sources:** of 269 distinct sources, 248 opened and 10 more are listed as archived.
  The other 11 did not open to a script, and a browser may still open them.
  Six eligible assertions cite one of those and also a source that is available.
- **Where the links are:** only two assertions have the link in the status text.
  The others have it in the commit message, which a reader of the status alone does not see.
- **Second method:** reading added lines from patches found 361 of the 391 assertions
  outside the generated files. The other 30 use the group syntax, which that method does not read.
  It found none that the first method missed.

## Coding

The assertion is the status, its reason, and the commit message.
Each of five dimensions is compared with the source:

| Dimension | Question                                                                   |
| --------- | -------------------------------------------------------------------------- |
| Party     | Who made the claim?                                                        |
| Scope     | Which product, versions, platform, and configuration?                      |
| Reason    | Why does the status hold?                                                  |
| Certainty | How sure is the source, and is the claim disputed?                         |
| Meaning   | Does the status label, as OpenEmbedded defines it, fit what the source says? |

OpenEmbedded defines its labels in
[cve-check-map.conf](https://github.com/openembedded/openembedded-core/blob/d84f700f340b10da635f06bc29265bccdbb0dec0/meta/conf/cve-check-map.conf).
For example, `disputed` is for a report that upstream does not accept.

Each dimension gets one code:

| Code         | Use                                                                          |
| ------------ | ---------------------------------------------------------------------------- |
| Preserved    | The assertion agrees with the source                                         |
| Changed      | The assertion says something different from the source                        |
| Missing      | The source says it, and the assertion leaves it out                          |
| Added        | The assertion says it, and does not credit it to the source                  |
| Undetermined | The evidence does not settle it                                              |

- **Missing and added are reported separately.** Neither is a discrepancy by itself.
  If leaving something out makes the assertion say more than its source does,
  the code is changed.
- **An omission is not assumed to be harmless.** When the evidence does not show whether it matters,
  the code is undetermined. For example, the source limits its claim to one configuration,
  the assertion does not mention that, and it is unclear whether the claim became wider.
- **A claim credited to the source that the source does not make is changed.**
- **Sources can change too.** The version nearest the commit date is used when one exists.
  If a later edit could explain a difference, the code is undetermined.

### Direction

For every change, the direction is recorded.

| Source                          | Assertion         | Direction                             |
| ------------------------------- | ----------------- | ------------------------------------- |
| Possibly affected               | Affected          | More certain                          |
| Affected                        | Possibly affected | Less certain                          |
| Not known to be affected        | Not affected      | More certain, and perhaps new meaning |
| Not affected in configuration X | Not affected      | Wider scope                           |

### Material Discrepancies

A change is material when it could reasonably affect a vulnerability-management decision:
whether to patch, ignore, or investigate, or whose judgment is being relied on.

A **documented consequence** is stronger: evidence that a decision was in fact affected.
It is recorded when found, and never inferred.

### Detection

For every material discrepancy, the audit records what could have caught it.

| Detection        | Examples                                                   |
| ---------------- | ---------------------------------------------------------- |
| Mechanical       | A quotation that does not match its source                 |
| Sometimes        | A changed party or scope                                   |
| Domain knowledge | A reason that belongs elsewhere, or a changed meaning      |

### Evidence

Each code names the passage in the assertion and the passage in the source,
with links and the date read, so that anyone can check it.
A hash of each source as read is kept.

## Sampling

The sample can be reproduced from the seed and [eligible.csv](eligible.csv) alone.

1. **Seed:** the full SHA of the registration commit, as 40 lowercase hexadecimal characters.
   It is the first public commit that holds both this page, marked registered, and the final list.
   The list is therefore fixed before the seed exists.
2. **Published seed:** a commit cannot contain its own SHA, so the next commit records it on this page.
   That written value is the seed, even if the history is later rewritten.
3. **Identifier:** `repository|commit|package|cve`, as the four values appear in the list,
   with the full commit SHA.
4. **Key:** the SHA-256 of `seed|identifier`, as UTF-8 text with no line ending,
   written in lowercase hexadecimal.
5. **Order:** keys in ascending order as text. If two keys are equal, the identifiers decide,
   in ascending order of their bytes.
6. **Sample:** the first 50.

This invented example checks an implementation. The seed is 40 zeros:

```text
0000000000000000000000000000000000000000|openembedded-core|1111111111111111111111111111111111111111|example|CVE-2026-0001
be2e70769c4db8d22ba0e5935d74bf1f45050d96d97eb28c743d9c611d93186b
```

## Decision Rule

A record here is one sampled assertion.
The count is of **records with at least one material discrepancy**, not of discrepancies.
One troubled record therefore counts once.

| Records of 50 | Observed    | Decision                                                      |
| ------------- | ----------- | ------------------------------------------------------------- |
| 0 to 2        | 0 to 4%     | Stop. The problem is not common enough here to pursue.        |
| 3 to 7        | 6 to 14%    | Inconclusive. Report it, and build nothing on it.             |
| 8 or more     | 16% or more | Compare methods, if the condition below holds                 |

- **Condition for continuing:** a credible way to detect at least half of
  the records with a material discrepancy.
- **Undetermined records:** a record is undetermined when no material discrepancy was found
  and at least one dimension could not be settled. More than 10 of 50 (20%) make
  the audit inconclusive, whatever the count.
- **Two proportions are reported:** among all sampled records, and among determinate records.
  An undetermined record never counts as preserved.
- **Shared explanations are reported:** the number of distinct explanations in the sample,
  and among the records with a material discrepancy.

These cutoffs decide whether more work is worthwhile. They are not tests of significance.
The table shows how much 50 records can say:

| Records found | 95% interval  |
| ------------- | ------------- |
| 0 of 50       | 0 to 7%       |
| 3 of 50       | 1 to 17%      |
| 5 of 50       | 3 to 22%      |
| 10 of 50      | 10 to 34%     |

If no discrepancy is found, the one-sided 95% upper bound is 5.8%.
The intervals treat records as independent. Records that share an author or an explanation
may not be, so the real uncertainty is probably wider.

## Stages

| Stage                  | Question                                                | Structural Explainability      |
| ---------------------- | ------------------------------------------------------- | ------------------------------ |
| 1. Enumeration         | Is there a suitable population?                         | None                           |
| 2. Audit               | Are there material discrepancies?                       | None                           |
| 3. Replication         | Do they appear in another population?                   | None                           |
| 4. Method comparison   | Which methods reduce them?                              | One candidate among several    |
| 5. Theory              | Is anything more needed?                                | Only if the results require it |

- **Stage 1** is done. It produced the list, the sources that did not open, and the author groups.
  It did not judge any assertion.
- **Stage 2** begins after this page is committed as registered, together with the list.
- **Stage 3** would use another population, such as
  [Debian's security tracker](https://security-tracker.debian.org/tracker/).
  It is never pooled with this one.
- **Stage 4** would have its own plan. It would compare ordinary review, a plain checklist,
  an established provenance or VEX tool, and Structural Explainability's constraints.
  If the checklist or the established tool does as well, then Structural Explainability
  has shown no added practical value for this problem.

## Possible Outcomes

Each of these is worth knowing:

- The problem is uncommon.
- It is common, and existing standards handle it when they are used.
- A simple checklist prevents much of it.
- Formal constraints add a measurable benefit.

## Limits

- **The results describe these two repositories in 2026.** They do not describe
  vulnerability records in general.
- **The population was chosen after one example was found in it.** That example is excluded.
- **The dimensions came from examples found during the screening.**
  Changes of another kind are described in words, and reported.
- **Agreement with a source does not make a claim true.**
