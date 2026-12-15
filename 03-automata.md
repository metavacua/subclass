# 3 The automaton of a logic

> Metalanguage remark. Each item informally states the declaration it names
> in section 3 of [`FiniteTheories.lean`](FiniteTheories.lean#L264).

`C` is a logic on a type `S` of sentences and `A` a set of sets of
sentences; a word over `S` is read as a list of hypotheses, and `set w` is
the set of its letters. A state is reachable when some word leads to it
from the start state. Other terms are as in notes 1 and 2.

## Definitions

- `ClosureOperator.toDFA C A`: the automaton whose states are the sets of
  sentences, with start state `C ∅`, transition `T, φ ↦ C (T ∪ {φ})` and
  accepting states `A`.
- `ClosureOperator.sequents C φ`: the language of the words `w` with
  `φ ∈ C (set w)`, the sequents `w ⊢ φ` valid in `C`.
- `ClosureOperator.axiomatizations C T`: the language of the words `w`
  with `C (set w) = T`.

## Metatheorems

For every type `S`, logic `C` on `S`, set `A`, sentence `φ` and set `T`:

- `ClosureOperator.eval_toDFA`: reading a word `w` from the start state of
  `C.toDFA A` reaches the state `C (set w)`.
- `ClosureOperator.accepts_toDFA`: `C.toDFA {T | φ ∈ T}` accepts exactly
  the language `C.sequents φ`.
- `ClosureOperator.exists_eval_eq_iff`: `T` is reachable in `C.toDFA A` if
  and only if `T` is finitely axiomatizable in `C`.
- `ClosureOperator.exists_eval_eq_iff_isClosed`: if `S` is finite, `T` is
  reachable in `C.toDFA A` if and only if `T` is a theory of `C`.
- `ClosureOperator.isRegular_sequents`: if `S` is finite, `C.sequents φ`
  is regular.
- `ClosureOperator.isStarFree_sequents`: if `S` is finite, `C.sequents φ`
  is star-free.
- `ClosureOperator.isStarFree_axiomatizations`: if `S` is finite,
  `C.axiomatizations T` is star-free.
- `ClosureOperator.computablePred_sequents`: if `S` is finite and
  primcodable, membership in `C.sequents φ` is computable.
