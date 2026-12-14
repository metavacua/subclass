# Finite theories in non-classical finite first-order logics

Research notes in ten files. Files `01` to `08` are literate Agda modules;
file `09` holds unproved propositions, open problems and sources.

## Systems and blocks

- A1 to A8. Logic and language: Agda 2.6.3 with `--safe`. The theory of Ak is
  the module of file `0k` with its imports. No postulate is used, and no
  library other than `Agda.Builtin`. Checking file `08` with `agda`, in a
  UTF-8 locale, checks all eight modules.
- Object systems: consequence systems `CS S` (D2.1), finite logics `RL R`
  (M3.2), classical first-order logic `FOL σ` (D4.4), finite first-order
  logics `FFOL σ` (D5.1), paraconsistent `LPf σ` (D7.3).
- Blocks. **D**: definition. **R**: metalanguage remark. **M**: theorem of a
  system Ak; the block names its proof term. **T**: theorem of an object
  system; the block names logic, language, theory and proof (D2.2). **U**:
  unproved proposition. **I**: imported theorem. **O**: open problem. Text
  outside code blocks paraphrases the code and proves nothing.

## Statements

- Every finite language over an alphabet with decidable equality is decidable,
  in particular over every alphabet `Fin n`: M1.3.
- Every inconsistent theory of every consequence system is decidable: M2.4.
- For every signature `σ`, the language `Sent σ` is not finite (M4.6) and no
  theory in standard formalization is finite (M4.7).
- The language of every finite first-order logic is finite (M5.2). Every
  finite set `X` of sentences of `Sent σ` is the set of sentences of a finite
  first-order logic `idL l`, and `X` is not a theory in standard formalization
  (M5.6). Two finite first-order logics can have the same sentences and
  different theorems (M5.5).
- Every inconsistent theory has a conservative reduction to a finite theory
  (M6.2); in standard formalization such a theory is not finite (M6.3). A set
  of sentences has a reduction to a finite theory iff it is decidable (M6.4).
- Every inconsistent set of sentences of a non-empty language is contradictory
  (M2.4). Contradictory theories in standard formalization are inconsistent
  (M4.8). The theory `ThJ` of `LPf σ₀` is contradictory and not inconsistent
  (M7.7) and has a reduction to a finite theory (M8.4). For every set `A` of
  numbers, each reduction of the contradictory theory `TA A` of `LPf σ₀` to a
  finite theory decides the complement of `A` (M7.9, U9.5).
- Every finite theory is finitely axiomatizable (M2.8). The closure of a set
  of axioms in standard formalization is not finite (M4.7).
- Finite Curry-Howard correspondence: D8.1, M3.4, M3.5, M8.2, M8.3.
