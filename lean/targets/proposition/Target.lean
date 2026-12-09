import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.GroupTheory.FiniteAbelian.Basic

universe u

/-- The quotient digraph presentation of Proposition 2.3, with ordered edges including loops. -/
structure DJSQuestion24QuotientDigraphFunctor
    (rel : ∀ (R : Type u) [Ring R] [Finite R], Setoid R) where
  graph (R : Type u) [Ring R] [Finite R] : Digraph (Quotient (rel R))
  adj_mk {R : Type u} [Ring R] [Finite R] (a b : R) :
    (graph R).Adj (Quotient.mk (rel R) a) (Quotient.mk (rel R) b) ↔ a * b = 0
  map {R S : Type u} [Ring R] [Ring S] [Finite R] [Finite S] :
    (R →+* S) → Quotient (rel R) → Quotient (rel S)
  map_mk {R S : Type u} [Ring R] [Ring S] [Finite R] [Finite S] (f : R →+* S) (a : R) :
    map f (Quotient.mk (rel R) a) = Quotient.mk (rel S) (f a)
  map_adj {R S : Type u} [Ring R] [Ring S] [Finite R] [Finite S]
      (f : R →+* S) {a b : Quotient (rel R)} :
    (graph R).Adj a b → (graph S).Adj (map f a) (map f b)
  map_id {R : Type u} [Ring R] [Finite R] (a : Quotient (rel R)) :
    map (RingHom.id R) a = a
  map_comp {R S T : Type u} [Ring R] [Ring S] [Ring T] [Finite R] [Finite S] [Finite T]
      (f : R →+* S) (g : S →+* T) (a : Quotient (rel R)) :
    map (g.comp f) a = map g (map f a)

/-- The assertion in Đurić–Jevđenić–Stopar, Question 2.4. -/
def wishpool_target_prop : Prop :=
  ∀ (rel : ∀ (R : Type u) [Ring R] [Finite R], Setoid R),
    DJSQuestion24QuotientDigraphFunctor rel →
    ∀ (A : Type u) [Ring A] [Finite A] (a b : A),
      Quotient.mk (rel A) a = Quotient.mk (rel A) b →
        ∃ U V : Aˣ, a = b * (U : A) ∧ a = (V : A) * b
