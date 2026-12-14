# 03 Theories in standard formalization

*Metalanguage remark on this file.* Scope: this file defines the languages, structures, calculus and theories of standard formalization and names particular theories and structures (S blocks); its T blocks state that sentences are theorems of a named logic or are satisfied in a named structure. That the named pairs are theories, and all other statements about theories, are in files 04 to 06.

## Languages and structures

**D3.1 (Signatures and formulas).** A signature σ is a decidable set of symbols, each a predicate symbol, an operation symbol or an individual constant, with a computable function assigning a rank n ≥ 1 to each predicate and operation symbol. Σ(σ) is the alphabet consisting of σ, the pairwise distinct variables v₀, v₁, …, the logical constants ¬, ∧, ∨, →, ↔, ∀, ∃, =, the two parentheses and the comma, the latter symbols being distinct from the members of σ. Tm(σ) is the least set of strings over Σ(σ) that contains the variables and the individual constants and contains f(t₁, …, tₙ) whenever f is an operation symbol of rank n and t₁, …, tₙ ∈ Tm(σ). The sets Fm(σ; V), for sets V of variables, form the least family such that: R(t₁, …, tₙ) ∈ Fm(σ; V) and (t₁ = t₂) ∈ Fm(σ; V) for every predicate symbol R of rank n and all terms t₁, …, tₙ whose variables lie in V (atomic formulas); ¬φ, (φ ∧ ψ), (φ ∨ ψ), (φ → ψ), (φ ↔ ψ) ∈ Fm(σ; V) for φ, ψ ∈ Fm(σ; V); ∀vᵢφ, ∃vᵢφ ∈ Fm(σ; V) for φ ∈ Fm(σ; V ∪ {vᵢ}). Fm(σ) := Fm(σ; V) for V the set of all variables; Fm(σ; n) := Fm(σ; {v₀, …, vₙ₋₁}); Sent(σ) := Fm(σ; 0); Sent⁻(σ) := {φ ∈ Sent(σ) : the symbol = does not occur in φ}.

**D3.2 (Structures).** A σ-structure A consists of a nonempty domain and an interpretation of each symbol of σ by a relation, an operation or an element of the matching rank. An assignment s maps the variables to elements of the domain; s(v/a) agrees with s except that it assigns a to the variable v. For φ ∈ Fm(σ), A ⊨ φ[s] is defined by the Tarskian clauses, = denoting identity; for φ ∈ Sent(σ), A ⊨ φ iff A ⊨ φ[s] for every assignment s. Th(A) := {φ ∈ Sent(σ) : A ⊨ φ}. A is a model of X ⊆ Sent(σ) iff X ⊆ Th(A). *Metalanguage remark on D3.2.* Source: [CK90].

**D3.3 (Special sentences).** λₙ := ∀vₙ(vₙ = vₙ) for n ∈ ℕ; ⊤ := λ₀; ⊥ := ¬λ₀. For a string φ and k ∈ ℕ, ¬ᵏφ is φ preceded by k occurrences of ¬. ι₀ := ⊤ and ιₙ₊₁ := (ιₙ ∧ ⊤); νₙ is ⊤ preceded by n occurrences of ∀v₀. For m ≥ 1, εₘ := ∀v₀ … ∀vₘδ, with δ the disjunction, in a fixed order and bracketing, of the formulas (vᵢ = vⱼ) with i < j ≤ m.

**D3.4 (Bounded fragments).** For k ∈ ℕ let V(k) := {vᵢ : i < k}; V(∞) is the set of all variables. For k ∈ ℕ ∪ {∞}: Tm(σ; k, 0) := V(k) ∪ {individual constants of σ}; Tm(σ; k, t + 1) := Tm(σ; k, t) ∪ {f(s₁, …, sₙ) : f an operation symbol of rank n, s₁, …, sₙ ∈ Tm(σ; k, t)}; Tm(σ; k, ∞) := the union of Tm(σ; k, t) over t ∈ ℕ. For k, t ∈ ℕ ∪ {∞}: Fm(σ; k, 0, t) is the set of atomic formulas R(s₁, …, sₙ) and (s₁ = s₂) with all sᵢ ∈ Tm(σ; k, t); Fm(σ; k, d + 1, t) := Fm(σ; k, d, t) ∪ {¬φ, (φ ∘ ψ), ∀vᵢφ, ∃vᵢφ : φ, ψ ∈ Fm(σ; k, d, t), ∘ ∈ {∧, ∨, →, ↔}, vᵢ ∈ V(k)}; Fm(σ; k, ∞, t) := the union of Fm(σ; k, d, t) over d ∈ ℕ. Sent(σ; k, d, t) := Fm(σ; k, d, t) ∩ Sent(σ).

**D3.5 (Quantifier rank).** qr(φ) := 0 for atomic φ; qr(¬φ) := qr(φ); qr((φ ∘ ψ)) := max(qr(φ), qr(ψ)) for ∘ ∈ {∧, ∨, →, ↔}; qr(∀vᵢφ) := qr(∃vᵢφ) := qr(φ) + 1. Fmᵣ(σ; n) := {φ ∈ Fm(σ; n) : qr(φ) ≤ r}; Sentᵣ(σ) := Fmᵣ(σ; 0); At(σ; n) is the set of atomic members of Fm(σ; n). A Boolean combination of g₁, …, gₚ is a member of the least set containing g₁, …, gₚ and closed under ¬ and the binary connectives ∧, ∨, →, ↔.

## Calculus and theories

**D3.6 (The calculus H).** For each σ, H is a fixed Hilbert calculus whose axioms are the instances in Fm(σ) of finitely many decidable axiom schemes, each instance satisfied in every σ-structure under every assignment, and whose rules are modus ponens (from φ and (φ → ψ) infer ψ) and generalization (from φ infer ∀vᵢφ). A derivation from X ⊆ Sent(σ) is a finite sequence of formulas each of which is an axiom, a member of X, or obtained from earlier members by a rule. For φ ∈ Sent(σ), X ⊢ φ iff φ is the last member of a derivation from X. H is required to be complete: X ⊢ φ iff every model of X satisfies φ. Cn(X) := {φ ∈ Sent(σ) : X ⊢ φ}; Λ(σ) := Cn(∅).

**D3.7 (Theories).** A theory in standard formalization, or classical theory, is a pair T = (σ, Θ) with Θ ⊆ Sent(σ) and Cn(Θ) = Θ; φ ∈ T abbreviates φ ∈ Θ; a model of T is a model of Θ. Where σ is fixed, (σ, Θ) is also denoted by Θ.

**D3.8 (Properties of theories).** Let T = (σ, Θ). T is inconsistent iff Θ = Sent(σ), consistent otherwise. T is complete iff φ ∈ T or ¬φ ∈ T for every φ ∈ Sent(σ). An extension of T over σ is a theory (σ, Θ′) with Θ ⊆ Θ′. T is axiomatizable (finitely axiomatizable) iff Θ = Cn(X) for a decidable (finite) X ⊆ Sent(σ). T is decidable iff Θ is a decidable language over Σ(σ); T is finite iff Θ is finite. T is essentially undecidable iff T is consistent and every consistent extension of T over σ is undecidable.

*Metalanguage remark on D3.1, D3.6, D3.7 and D3.8.* Source of the notions: [TMR53], where "the set of constants is either finite or denumerable. The constants are divided into logical and non-logical ones." Conventions of these notes: σ is decidable with computable ranks; derivability is that of the calculus H; extensions are over the same σ.

**D3.9 (Lindenbaum algebras).** Let T = (σ, Θ) be a theory in standard formalization and n ∈ ℕ. For φ, ψ ∈ Fm(σ; n): φ ≡ ψ (mod T) iff ∀v₀ … ∀vₙ₋₁(φ ↔ ψ) ∈ T (for n = 0: (φ ↔ ψ) ∈ T). B(n, T) := Fm(σ; n)/≡ with [φ] ∧ [ψ] := [(φ ∧ ψ)], [φ] ∨ [ψ] := [(φ ∨ ψ)], −[φ] := [¬φ], 0 := [⊥], 1 := [⊤]; B(0, T) is the sentence algebra. For φ, ψ ∈ Fm(σ): φ ≡ ψ (mod T) iff φ ≡ ψ (mod T) in Fm(σ; n) for some n with φ, ψ ∈ Fm(σ; n); B(ω, T) := Fm(σ)/≡ with the same operations. φ ≡ ψ without a modulus abbreviates φ ≡ ψ (mod (σ, Λ(σ))).

## Named theories

**S3.10 (Logic and inconsistent theory over σ; the systems 𝔏₁ and 𝔏₂).** For every signature σ: the logic over σ is (σ, Λ(σ)); Inc(σ) := (σ, Sent(σ)). 𝔏₁ := 𝔏₁(⊥) and 𝔏₂ := 𝔏₂(⊤, ⊥) (S2.8, D3.3).

**S3.11 (Robinson's arithmetic Q).** σₐ := {0, suc, +, ·} with 0 an individual constant, suc a unary and +, · binary operation symbols. AQ is the set of the seven sentences displayed after this block; Q := (σₐ, Cn(AQ)). *Metalanguage remark on S3.11.* Source for Q: [TMR53].

```text
∀v₀¬(suc(v₀) = 0)
∀v₀∀v₁((suc(v₀) = suc(v₁)) → (v₀ = v₁))
∀v₀((v₀ = 0) ∨ ∃v₁(v₀ = suc(v₁)))
∀v₀(+(v₀, 0) = v₀)
∀v₀∀v₁(+(v₀, suc(v₁)) = suc(+(v₀, v₁)))
∀v₀(·(v₀, 0) = 0)
∀v₀∀v₁(·(v₀, suc(v₁)) = +(·(v₀, v₁), v₀))
```

**S3.12 (Peano arithmetic PA).** For φ ∈ Fm(σₐ) and a term t, φ(t) results from φ by replacing by t every occurrence of v₀ that lies in no subformula of φ of the form ∀v₀ψ or ∃v₀ψ. Ind is the set of the sentences ∀v₀ … ∀vₙ₋₁((φ(0) ∧ ∀v₀(φ → φ(suc(v₀)))) → ∀v₀φ) with n ≥ 1 and φ ∈ Fm(σₐ; n); PA := (σₐ, Cn(AQ ∪ Ind)).

**S3.13 (Theories of four structures).** 𝔑 := (ℕ, 0, successor, +, ·) is a σₐ-structure. For σ = {≺}, ≺ a binary predicate symbol, (ℚ, ≺) and (ℕ, ≺) interpret ≺ by the natural strict order. For σ = {Sc}, Sc a binary predicate symbol, (ℤ, Sc) interprets Sc by {(x, y) : y = x + 1}. Their theories are (σₐ, Th(𝔑)), ({≺}, Th(ℚ, ≺)), ({≺}, Th(ℕ, ≺)) and ({Sc}, Th(ℤ, Sc)).

## Theorems

**T3.14 (Valid sentences).** For every signature σ and every n ∈ ℕ, each of the following sentences is a theorem of the logic (σ, Λ(σ)), that is, a member of Λ(σ): (V) λₙ; (N) ¬²ⁿ⊤; (B) ιₙ; (Q) νₙ. The members of each family are pairwise distinct; those of (N), (B), (Q) contain no variable other than v₀; none contains a symbol of σ.

*Proof.* λₙ and λₘ differ in the variable for n ≠ m; in (N), (B), (Q) the lengths strictly increase with n. The sentences belong to Sent(σ) by D3.1. Every σ-structure satisfies λₙ, = denoting identity (D3.2); ¬¬, conjunction with ⊤, and quantification of a sentence over a nonempty domain preserve satisfaction in every structure. So each sentence is satisfied in every σ-structure and belongs to Λ(σ) = Cn(∅) by the completeness of H (D3.6). ∎ *Metalanguage remark on T3.14.* T3.14 formalizes "the infinite language of classical first order predicate logic with equality" in source statement III (README.md): Λ(σ) contains the infinitely many theorems (V).

**T3.15 (Arithmetic in 𝔑).** Every member of AQ ∪ Ind is satisfied in 𝔑; that is, 𝔑 is a model of AQ ∪ Ind. *Proof.* The members of AQ hold in 𝔑 by the definitions of successor, + and ·. By induction on φ, for t ∈ {0, suc(v₀)} and every assignment s: 𝔑 ⊨ φ(t)[s] iff 𝔑 ⊨ φ[s(v₀/a)], a being the value of t under s. So under s the antecedent of a member of Ind states that D := {a ∈ ℕ : 𝔑 ⊨ φ[s(v₀/a)]} contains 0 and contains a + 1 for every a ∈ D; then D = ℕ. ∎
