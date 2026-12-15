# Unproved proposition and sources

> Metalanguage remark. Role: states the one proposition on which a name in
> files 01 to 08 rests and which they do not prove, for the objective in
> the [README](README.md#objective), and lists the sources. This file has
> no checked code.

## Unproved proposition: adequacy of `FOL σ`

For every signature `σ`, set `X` of sentences and sentence `φ` of `Sent σ`:
`φ` has a proof from `X` in `FOL σ`
([05](05-standard-formalization.lagda.md)) iff `φ` is true in every
structure for `σ`, with a non-empty domain and `≐` read as identity, in
which every member of `X` is true. On this proposition rests the name
"classical first-order predicate logic with equality" for `FOL σ`. No
proof in files 01 to 08 uses it.

## Metalanguage remark: sources

- [Agda 2.6.3 documentation](https://agda.readthedocs.io/en/v2.6.3/),
  for the checker of the systems A1 to A8.
- A. Tarski, A. Mostowski and R. M. Robinson, *Undecidable Theories*,
  North-Holland, Amsterdam, 1953, for the term "standard formalization";
  quoted in [04](04-first-order-languages.lagda.md).
