# Theory Map from the Census

> Can the theory map be rediscovered from the census alone, using only which
> repositories get commits and clones on the same days?

**Partly. Ten of the 15 real arrows were in the top 15 guesses, where chance gives
fewer than two.** Most of that comes from clones alone. Knowing which theory
committed adds a smaller amount. A small test on other repositories failed.

This is an exploration by Claude, made on 2026-12-29 at the maintainer's invitation.
It is not a finding of Structural Explainability.

## Idea

When a theory is built, its workflow downloads every theory it depends on.
Commits to a theory should therefore be followed by clones of what it depends on.

## Data

- Twelve theories, with 15 direct arrows out of 132 possible.
- Commits and clones for each day from 2026-12-15 to 2026-12-28, from `repo-census`.
- The real arrows come from each `lakefile.toml`.

Clone counts are visible only to maintainers, so they are not included here.

## Method

Five methods were fixed, and their guesses saved, before the script read any `lakefile.toml`.
Claude had already worked on these theories and knew much of the map,
so the choice of methods was not blind.

| Method | What it uses | Arrows found in the top 15 | AUC |
| --- | --- | ---: | ---: |
| `same_day+` | Clones of one theory match commits of the other, and the first has more clones | 10 | 0.94 |
| `same_day` | Clones of one theory match commits of the other | 9 | 0.91 |
| `volume` | Total clones only, no days | 9 | 0.92 |
| `explained` | Clones explained by a mix of every theory's commits | 9 | 0.79 |
| `age` | Date of the first commit in the census | 4 | 0.80 |

AUC is the chance that a real arrow scores higher than a pair with no arrow. A guess at random gives 0.5.
Both `same_day` and `volume` point all 15 real arrows the right way.

## Guessed Map

Solid arrows are right. Dotted arrows are wrong.

```mermaid
flowchart TD
    neutral_substrate --> identity_regimes
    neutral_substrate --> common_ground
    neutral_substrate --> coreference
    persistence --> identity_regimes
    persistence --> coreference
    persistence --> operational_identity
    persistence --> transformation_persistence
    persistence --> individuation
    transformation --> transformation_persistence
    identity_regimes --> structural_explainability
    common_ground -.-> structural_explainability
    neutral_substrate -.-> transformation_persistence
    neutral_substrate -.-> operational_identity
    persistence -.-> common_ground
    persistence -.-> neutral_substrate
```

It missed five arrows. Four of them lead to Structural Explainability: from
Neutral Substrate, Persistence, Structural Assurability, and Operational Identity.
The fifth goes from Neutral Substrate to Individuation.

## Doubts

These checks were chosen after seeing the first score, to try to explain it away.

- **Do the commits matter, or only the clones?** Both. With the commits of each theory
  given to a random other theory, the method still finds 6.6 arrows on average.
  The real commits do better (p = 0.01).
- **Does it matter which theory committed?** Less than expected. Using everybody's commits
  together also finds 10 arrows, although it ranks them less well
  (average precision 0.53 instead of 0.68).
- **Does it rest on one day?** No. Leaving out any one day still finds 8 to 10 arrows.
- **Does it work elsewhere?** Not shown. Only two other repositories had enough data, with
  five arrows. The method found one, which is what chance gives.

## Limits

- Fourteen days, and most theories had commits on the same seven.
- The theories were released in dependency order, so the order of the work may
  itself carry the map.
- Clones do not say who made them. That workflows cause them is an assumption.

## Next Test

Decide the method now and wait for new data. `same_day+` can be scored without changes
on days after 2026-12-28, as the census keeps collecting.
A repository that gains or loses a dependency would be the best test of all.

## Use

The scripts need a census database from `repo-census` and local copies of the theories.
They select collection run 6. They only read the database.

```shell
uv run --no-project --with numpy --with scipy python guess.py census.sqlite3
uv run --no-project --with numpy --with scipy python score.py census.sqlite3 ../../../se-theory
uv run --no-project --with numpy --with scipy python doubt.py census.sqlite3 ../../..
```

`guess.py` writes `guesses.csv`, which contains traffic data. Do not commit it.
The first guesses have the SHA-256 fingerprint
`d4af1355e8398f702b20a93d9a9ac1938ea60e3a95453acd88ef20e307648343`.
