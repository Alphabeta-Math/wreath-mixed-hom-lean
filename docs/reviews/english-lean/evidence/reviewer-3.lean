import StandaloneWreathMixedHom
open WreathTreeMixed
#check Nat.choose_two_right
#check WreathConjugacy.wreath_class_card
#check WreathHomBridge.algebraBalancedUniversal
#check WreathMixedHom.dimension
#check WreathMixedHomAverageBasis
#print axioms WreathMixedHomAverageBasis
#print axioms WreathMixedHom.dimension_rational
example : c 0 = 1 := by simp [c, ConjLabels]
example (k : Type*) [Field k] :
    Module.finrank k (WreathMixedHom.Hom k 0 0 0 0 (by omega) (by omega) (by omega) (by omega)) = 1 := by
  rw [WreathMixedHom.dimension]
  simp [c, ConjLabels, P, Pgap]
example (k : Type*) [Field k] (m n : ℕ) :
    Module.finrank k (WreathMixedHom.Hom k m n 0 0 (by omega) (by omega) (by omega) (by omega)) = N m * N n := by
  rw [WreathMixedHom.dimension]
  simp [c, ConjLabels]
example (k : Type*) [Field k] (n : ℕ) :
    Module.finrank k (WreathMixedHom.Hom k n n n n (by omega) (by omega) (by omega) (by omega)) = c n := by
  rw [WreathMixedHom.dimension]
  have hpos := N_pos n
  simp only [P, Nat.sub_self, Pgap, min_self]
  rw [Nat.div_self (by positivity : 0 < N n * N n)]
  have hc := c_pos n
  omega
example (p q : ℕ) : IsEmpty (DisjointLabels p q 0) := by
  exact inferInstanceAs (IsEmpty Empty)

example (n : ℕ) : c (n+1) = c n * (c n+3) / 2 := by
  letI : Fintype (A n) := Fintype.ofFinite _
  have h := WreathConjugacy.wreath_class_card (H := A n)
  change Nat.card (ConjClasses (A (n+1))) = _ at h
  rw [← WreathMixedHom.c_eq_conjClasses (n+1), ← WreathMixedHom.c_eq_conjClasses n] at h
  rw [h, Nat.choose_two_right, Nat.add_sub_cancel]
  have hr : c n * (c n+3) = (c n+1)*c n+c n*2 := by ring
  rw [hr, Nat.add_mul_div_right _ _ (by decide)]
