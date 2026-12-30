# SBOM Neutrality Case: A Constructed Demonstration

> What do we expect the neutrality check to say about the preserved SBOM evidence,
> and what would surprise us?

**Status: registered, not run.** The expected answers were worked out by hand
on 2026-12-30. No line of [inputs.txt](inputs.txt) has been diagnosed.

The check is the one in [Neutrality Check](../neutrality-check/README.md).
It was committed in `9b00e63`, before this page was written.

**Changes since the registration, made before any run.** The expected answers and
`inputs.txt` are unchanged since `f22486c`.

- A review of the check changed how it reads and prints, in `c25c6eb`.
  The diagnosis and its proofs did not change. Answers now also name the atoms outside
  the vocabulary, which here can only be `same` and `q`. Any other name is a mistake.
- Both source documents were opened and verified.
- The maintainer's decisions were added, with the kinds of support and the working hypothesis.

## What This Case Can Show

It is a demonstration of the method. It is not Case 1 of the
[Neutral Substrate Investigation](../../docs/en/research/investigation-neutral-substrate.md)
as planned, because that case needs two documented, opposed judgments of one claim,
and only one has been found. The second judgment here is constructed.

The maintainer decided on 2026-12-30:

- A constructed second party is acceptable, identified as a constructed demonstration.
- This demonstration is not the original Case 1, and no result from it answers Case 1.
- Case 1 stays open until there are two independently documented, opposed judgments.

**These expectations are not blind.** The author had read the investigation's small model,
which already gives results for similar frameworks. Correct expectations would therefore
be weak evidence. The answers are proved to follow from the inputs, so the real question
is whether the inputs say what the evidence and the parties say.

### Three Kinds of Support

None of these replaces another.

| Kind                      | What it can establish                                                                                   | State               |
| ------------------------- | ------------------------------------------------------------------------------------------------------- | ------------------- |
| Formal proof              | The diagnosis follows from the definition of neutrality. Reading and printing are tested, not proved.   | Done                |
| Constructed demonstration | The check can show how commitments depend on an open identity question.                                 | This page; not run  |
| Real-world case           | Such dependence occurs, and matters, in problems that nobody constructed.                               | None yet            |

### Working Hypothesis

**This is a hypothesis, not a finding.**

> When two parties seem to disagree, and it is not settled that they mean the same thing,
> whether they conflict may itself be undetermined.

If so, settling identity changes more than what is known about a component.
It changes which commitments can hold together. The useful question for an engineer
is then "What would settle this?", because it says which evidence to look for next.

The frameworks below were written so that identity decides the conflict.
An expected result would show that the check can detect that pattern.
It would not show that the pattern occurs in practice. That needs naturally occurring
cases, and a comparison with existing methods.

## Statements

The first four are the vocabulary: what the shared record can say.
The facts were checked in both documents, as described below.

| Atom   | Statement                                                                                                                            | Source                                       |
| ------ | ------------------------------------------------------------------------------------------------------------------------------------ | -------------------------------------------- |
| `r`    | The SBOM with SHA-256 `9dcf635d...` holds the entry `/components/0`, for `jackson-databind` 2.10.0.                                  | Preserved SBOM                               |
| `s`    | The public statement with SHA-256 `45594a10...` says that CVE-2020-25649 is `not_affected` for the entry that it links to.             | Public statement                             |
| `t`    | That link names an SBOM serial number that is not the serial number of the preserved SBOM.                                           | Both documents                               |
| `b`    | A second party says that the CVE applies to the component as used in the product.                                                    | **Constructed.** No such source was found.   |
| `same` | The linked entry and `/components/0` are the same component.                                                                         | Undetermined. Not a record statement.        |
| `q`    | CVE-2020-25649 applies to the component as used in the product.                                                                      | The claim itself. Not a record statement.    |

## Source Documents

Verified on 2026-12-30, before any run:

| Fact                                                                                        | Result                                            |
| ------------------------------------------------------------------------------------------- | ------------------------------------------------- |
| SHA-256 of the preserved SBOM and of the public statement, at the recorded upstream commit  | Both match                                        |
| `/components/0` is `jackson-databind` 2.10.0, with eight hashes                             | Confirmed                                         |
| The SBOM has no vulnerability entry                                                         | Confirmed                                         |
| The statement covers CVE-2020-25649 with the state `not_affected`                           | Confirmed. Its justification is `code_not_reachable`. |
| The statement links to serial number `3e671687-...`, and the SBOM is `5f0f0da9-...`         | Confirmed. They differ.                           |

**One new finding:** the statement does not say who made it. It has no metadata,
and so no author or supplier. The record can say what the document states.
It cannot name the party that asserts it, which a permitted attribution requires.
This does not change the demonstration, and it is one more thing that Case 1 needs.

## Expected: Is Each Framework Neutral?

Every framework is constructed. The lines are in the order of `inputs.txt`.

| Line | Framework                                                                        | Expected answer      |
| ---- | -------------------------------------------------------------------------------- | -------------------- |
| 1    | Says nothing                                                                     | `neutral`            |
| 2    | Relies on the statement, if the entries are the same component                   | `neutral`            |
| 3    | Relies on the second party                                                       | `neutral`            |
| 4    | Takes a link to another SBOM to mean another component                           | `neutral`            |
| 5    | Relies on both, and ignores the identity question                                | `notNeutral s=1 b=1` |
| 6    | Relies on both, and on the statement only if the entries are the same component  | `neutral`            |
| 7    | The same as line 6, and says that the entries are the same component             | `notNeutral s=1 b=1` |
| 8    | Relies on the statement, says the entries are the same, and says the CVE applies | `notNeutral s=1`     |
| 9    | Denies that the statement says `not_affected`                                    | `notNeutral s=1`     |
| 10   | Says that the CVE applies, and that it does not                                  | `inconsistent`       |

Lines 5 to 7 matter most. Relying on two opposed parties is neutral while the
identity question is open, and it stops being neutral once identity is settled.
If that holds, an open identity question can hide a conflict between parties.

## Expected: Does the Record Fit Each Framework?

The record is `r`, `s`, `t`, and `b` together. The vocabulary is empty,
so `neutral` means that they fit together and `inconsistent` means that they conflict.

| Line | Record and framework                                           | Expected answer |
| ---- | -------------------------------------------------------------- | --------------- |
| 11   | Record, with line 5                                            | `inconsistent`  |
| 12   | Record, with line 6                                            | `neutral`       |
| 13   | Record, with line 7                                            | `inconsistent`  |
| 14   | Record that also states the verdict `q`, with line 2           | `neutral`       |
| 15   | The same, with line 2 and the entries as the same component    | `inconsistent`  |

## Unexpected or Unfavorable Results

| Result                                                                                     | What it would mean                                                                                   |
| ------------------------------------------------------------------------------------------ | ---------------------------------------------------------------------------------------------------- |
| Any answer differs from the tables                                                         | The author misread a framework, or wrote it down wrongly. Record both answers. Do not change the table. |
| The Lean check and `compare.py` disagree                                                   | One has a fault. Stop, and report it before anything else.                                           |
| A document's hash, entry, or serial number is not as stated                                | The statements are wrong. Stop, because the answers would be about other evidence.                   |
| `s` cannot be written without also asserting `q`                                           | Unfavorable. Recording and endorsing would not be separate, which the method depends on.             |
| A domain reviewer finds that a reasonable position is `notNeutral`                         | Unfavorable. The class of neutral frameworks would be too narrow for this use.                       |
| A domain reviewer finds that `q` hides two different claims                                | Unfavorable. The parties would not be disagreeing about one thing.                                   |
| The answers are all as expected, and a reviewer learns nothing that reading would not show | Unfavorable for usefulness, although every answer is right.                                          |

The last one is the most likely unfavorable result, because the case is so small.

## Before It Is Run

1. The maintainer reviews the statements, the frameworks, and these expectations.
2. The maintainer authorizes the run.

The documents are verified, and the constructed second party is accepted.
After it is run, this page stays as it is. Results go on a separate page.
