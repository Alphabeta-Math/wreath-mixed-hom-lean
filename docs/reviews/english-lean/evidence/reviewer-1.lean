import StandaloneWreathMixedHom
open WreathTreeMixed WreathMixedHom
example (n : ℕ) : c (n+1) = c n * (c n+3) / 2 := by
  simp only [c_eq_conjClasses]
  letI : Fintype (A n) := Fintype.ofFinite _
  change Nat.card (ConjClasses (WreathCubic.W (A n))) = _
  rw [WreathConjugacy.wreath_class_card, Nat.choose_two_right, Nat.add_sub_cancel]
  have h (x : ℕ) : x*(x+3)=(x+1)*x+2*x := by ring
  rw [h, Nat.add_mul_div_left _ _ (by decide)]
example (k : Type*) [Field k] :
    Module.finrank k (Hom k 0 0 0 0 (by decide) (by decide) (by decide) (by decide)) = 1 := by
  simpa [N,c,ConjLabels,P,Pgap] using dimension k 0 0 0 0 (by decide) (by decide) (by decide) (by decide)
#check WreathHomBridge.spanHomInvariants
#check WreathHomBridge.actualFullAverageBasis_pure
#check WreathMixedHom.dimension_rational
#print axioms WreathMixedHomAverageBasis
