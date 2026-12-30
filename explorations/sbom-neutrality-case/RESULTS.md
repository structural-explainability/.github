# SBOM Neutrality Case: Results of the Constructed Demonstration

> All 15 diagnoses match the [registered expectations](README.md).
> The second party is constructed, so this shows what the check can detect,
> not what happens in practice. It does not answer Case 1, which stays open.

## The Run

| Item                         | Value                                                                  |
| ---------------------------- | ---------------------------------------------------------------------- |
| Run                          | Once, on 2026-12-30 at 12:55 UTC, after the registration was public    |
| Repository commit at the run | `77b122d`                                                              |
| Inputs                       | [inputs.txt](inputs.txt), unchanged since `f22486c`                    |
| SHA-256 of the inputs        | `c91b1d397763d6838d062c6776d2bd93b4fb5e20b03b859615aafb84046fc827`     |
| Answers                      | [answers.txt](answers.txt), as printed                                 |
| Independent program          | `compare.py`: 15 cases, no disagreements                               |

Before the run, `compare.py` was changed to accept any atom names, because it
knew only `a` to `e`. It was tested on the 3,000 random frameworks first.

| Diagnosis      | Lines               | Matches the expectation |
| -------------- | ------------------- | ----------------------- |
| `neutral`      | 1, 2, 3, 4, 6, 12, 14 | Yes                   |
| `notNeutral`   | 5, 7, 8, 9          | Yes, with the evidence  |
| `inconsistent` | 10, 11, 13, 15      | Yes                     |

## What Was Wrong in the Registration

The registration says that the atoms outside the vocabulary "can only be `same` and `q`".
That is wrong for lines 11 to 15. Their vocabulary is empty, so the answers
also name `r`, `s`, `t`, and `b`. The diagnoses are not affected.

## What the Demonstration Shows

Relying on two opposed parties was neutral while the identity question was open (line 6).
It stopped being neutral when the entries were said to be the same component (line 7).
The evidence named the pair of statements that could no longer be recorded together.

This is the pattern in the working hypothesis. The frameworks were written to have it,
so finding it is not support for the hypothesis.

## An Observation That Was Not Registered

This came from reading the answers afterward. It needed no further run.

- Line 12: the record fits a framework that relies on both parties.
- Line 13: it stops fitting when "the entries are the same component" is added.

Together, these mean that the record and the framework in line 12 already
**imply that the entries are different components.** No evidence says so.
The conclusion comes only from trusting two parties who disagree.

So the identity question looks open, and the framework has quietly answered it.
A person could mistake this for evidence that the components differ.
It is a caution for the working hypothesis: "undetermined" depends on which commitments
have been accepted, and not only on the evidence.

The framework in line 6 is neutral on what the record can say. That is still right.
Neutrality on that vocabulary does not promise that identity stays open.

## Unfavorable Results

| Registered result                                                       | What happened                                                                                          |
| ----------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------ |
| An answer differs from the tables                                       | No diagnosis differed. One sentence about outside atoms was wrong.                                     |
| The two programs disagree                                               | No.                                                                                                    |
| A document is not as stated                                             | No. The statement has no named author, as recorded before the run.                                     |
| `s` cannot be written without asserting `q`                             | It could be written here. A reviewer has not judged this.                                              |
| A reviewer objects to the frameworks, or to `q`                         | Not tested. No domain reviewer has looked.                                                             |
| Every answer is right, and a reviewer learns nothing from it            | Not tested. The observation above was new to the author, who is not an independent reviewer.           |

## What Would Settle More

- A naturally occurring case, with two documented and opposed judgments
  whose authors are known.
- A domain reviewer's view of the statements and frameworks.
- A comparison with existing methods on the same case.
