# Refinery

[Official Website](https://refinery.tools/) |
[Guide](https://refinery.tools/learn/)

Refinery is a **partial modeling tool**
for describing incomplete structures
and generating their consistent completions.

This guide is a sketch.
Sections will be completed as Refinery investigations begin.

## Purpose

Refinery represents what is known, what is excluded,
and what remains unknown about a structure,
then investigates which completions satisfy the declared constraints.

It supports investigation of incomplete observations,
missing relationships, and unresolved correspondence.

## Fundamental Concepts

- **Partial model:** a structure in which some facts are true,
  some are false, and some are unknown.
- **Four-valued logic:** each fact is true, false, unknown, or in error.
- **Refinement:** resolving unknown facts while respecting constraints.
- **Completion:** a fully determined structure consistent with the partial model.

## Working with Refinery

To be written: declaring classes and references,
stating partial facts, adding constraints, and generating completions.

## Investigating Partial Structures

To be written: which unknown facts every completion settles the same way,
which remain open, and which partial models admit no completion.

## Scope and Limitations

Refinery explores finite completions within declared bounds.
It does not prove general theorems.

## Relationship to Formal Theory

An undetermined identity judgment in SE theory
resembles an unknown fact in a partial model:
both describe what the current commitments leave open.
The correspondence between the two representations
requires explicit justification before results are transferred.

Lean remains authoritative.

## Reproducibility

To be written, following the checklist in the
[Z3 guide](z3.md#reproducibility).

## References

- [Refinery documentation](https://refinery.tools/learn/)
