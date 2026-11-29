import StandaloneWreathMixedHom
open WreathTreeMixed

example (n : ℕ) : c (n+1) = c n * (c n+3) / 2 := by
  letI : Fintype (A n) := Fintype.ofFinite _
  have h : c (n+1) = Nat.choose (c n+1) 2 + c n := by
    rw [WreathMixedHom.c_eq_conjClasses]
    change Nat.card (ConjClasses (WreathCubic.W (A n))) = _
    rw [WreathConjugacy.wreath_class_card, ← WreathMixedHom.c_eq_conjClasses]
  rw [h, Nat.choose_two_right, Nat.add_sub_cancel]
  rw [← Nat.add_mul_div_left _ _ (by decide : 0 < 2)]
  congr 1
  ring

example (k : Type*) [Field k] (m n p q : ℕ)
    (hpm : p≤m) (hpn : p≤n) (hqm : q≤m) (hqn : q≤n) :
    Module.finrank k (WreathMixedHom.Hom k m n p q hpm hpn hqm hqn) =
      P (max p q) n * (P (min p q) m * (c (min p q)+2^(m-min p q)-1)) +
      ((N n - P (max p q) n * N (max p q))/(N p*N q))*N m := by
  rw [Module.finrank_eq_nat_card_basis (WreathMixedHom.basis k m n p q hpm hpn hqm hqn),
      mixedLabels_card, overlapLabels_card, partialConjLabels_card,
      disjointLabels_card_div, overlapLabels_card, Nat.add_sub_of_le (max_le hpn hqn)]
  rfl

example : N 0 = 1 := N_zero
example : c 0 = 1 := by simp [c, ConjLabels]
example (m n : ℕ) : Module.finrank ℚ
    (WreathMixedHom.Hom ℚ m n 0 0 (by omega) (by omega) (by omega) (by omega)) = N m*N n := by
  rw [WreathMixedHom.dimension]
  simp [N_zero, c, ConjLabels]
