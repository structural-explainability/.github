# Neutrality Check

> Given a framework, is it neutral on a vocabulary? If not, what does it rule out?

[Check.lean](Check.lean) answers for any finite vocabulary and any finite list of statements,
with proofs that its answers are right.

This is an exploration by Claude, made on 2026-12-30 with the maintainer's approval.
It is not part of a theory. It was committed before any work on the preserved SBOM,
and nothing in it was written for that case.

A review on the same day found that a misspelled atom could get the answer `neutral`
without any warning. The program now names every atom outside the vocabulary.
The diagnosis and its proofs did not change.

## Three Answers

| Answer                | Meaning                                                                         |
| --------------------- | ------------------------------------------------------------------------------- |
| `inconsistent`        | The statements contradict each other. No valuation satisfies them.              |
| `neutral`             | The framework permits every combination of truth values for the vocabulary.     |
| `notNeutral` evidence | The framework is consistent, and it rules out the combination in the evidence. |

An inconsistent framework is not neutral either, because it permits nothing.
It gets its own answer because the problem, and the remedy, are different.

## Examples

Each line holds the vocabulary and then the statements. Statements put the operation
first: `~` for not, `&` for and, and `!` for the contradiction.

| Input                       | In words                          | Answer               |
| --------------------------- | --------------------------------- | -------------------- |
| `a b`                       | The framework says nothing.       | `neutral`            |
| `a b; a`                    | It says a.                        | `notNeutral a=0`     |
| `a b; ~ & a b`              | Not both a and b.                 | `notNeutral a=1 b=1` |
| `a b; ~ & c ~ a` | If c, then a. | `neutral; outside the vocabulary: c` |
| `a b; ~ & a B` | A misspelled b. | `neutral; outside the vocabulary: B` |
| `a b; a; ~ a`               | It says a, and it says not a.     | `inconsistent`       |

The answer names every atom that is used outside the vocabulary. Such atoms are allowed,
but a misspelled one could make a framework look neutral, so look at that list.

In the third example, a alone is open and b alone is open.
Looking at one statement at a time would miss the problem.

## What Is Proved

| Theorem                              | What it says                                                                                                                                                                       |
| ------------------------------------ | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `diagnose_eq_inconsistent_iff`       | The answer is `inconsistent` exactly when no valuation satisfies the framework.                                                                                                    |
| `diagnose_eq_neutral_iff`            | The answer is `neutral` exactly when Common Ground's `NeutralOn` holds.                                                                                                            |
| `exists_diagnose_eq_notNeutral_iff`  | The answer is `notNeutral` exactly when the framework is consistent and not neutral.                                                                                               |
| `of_diagnose_eq_notNeutral`          | The evidence uses only the vocabulary, some valuation matches it, and the framework rules it out. Leaving out any one part makes it allowed, so nothing in the evidence is spare. |

The proofs use only Lean's three standard axioms.

## What Is Tested

No proof covers reading the input or printing the answer.
[compare.py](compare.py) tests those with an independent program that uses another method.

On 3,000 random frameworks (1,115 inconsistent, 891 neutral, and 994 not neutral),
there were no disagreements. The comparison also tries four wrong checks,
to show that it can fail:

| Wrong check                                       | Disagreements |
| ------------------------------------------------- | ------------- |
| Looks at one atom at a time                       | 15            |
| Reports an inconsistent framework as not neutral  | 1,115         |
| Gives evidence with parts that are not needed     | 683           |
| Hides the atoms outside the vocabulary | 1,480 |

## Limits

- **It is small on purpose.** It tries every combination, so the work doubles with each atom.
  It is a reference for testing faster programs. It does not replace a SAT solver.
- **The method is not new.** Trying every combination is the textbook method.
- **It covers classical propositional logic,** as Common Ground does.
- **It cannot say whether the statements are the right ones.** People choose the vocabulary
  and write down what a framework says. If those are wrong, the answer is right about
  the wrong question.
- **It checks the frameworks that it is given.** It says nothing about others.

To ask whether a shared record is compatible with a framework, check both lists of
statements together with an empty vocabulary. The answer is `inconsistent`
when they conflict, and `neutral` when they do not.

## Running It

From this folder. The first build downloads Common Ground v0.4.0.

```shell
lake exe check examples.txt

python compare.py make cases.txt
lake exe check cases.txt > answers.txt
python compare.py check cases.txt answers.txt
```
