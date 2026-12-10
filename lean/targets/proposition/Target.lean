import Mathlib

open scoped BigOperators
open Finset PowerSeries

def HannaA352700.weight (m : ℕ) : ℕ :=
  Nat.choose ((m + 1) * (2 * m + 1)) m / (2 * m + 1)

noncomputable def HannaA352700.catalanZ : PowerSeries ℤ :=
  PowerSeries.catalanSeries.map (Nat.castRingHom ℤ)

noncomputable def HannaA352700.catalanInvZ : PowerSeries ℤ :=
  PowerSeries.invOfUnit HannaA352700.catalanZ 1

noncomputable def HannaA352700.coeffA (n : ℕ) : ℤ :=
  ∑ m ∈ range (n + 1),
    (HannaA352700.weight m : ℤ) *
      coeff (n - m) (HannaA352700.catalanInvZ ^ (m * (2 * m + 1) + 1))

noncomputable def HannaA352700.seriesA : PowerSeries ℤ :=
  PowerSeries.mk HannaA352700.coeffA

noncomputable def HannaA352700.seriesMod (p : ℕ) : PowerSeries (ZMod p) :=
  HannaA352700.seriesA.map (Int.castRingHom (ZMod p))

noncomputable def HannaA352700.catalanMod (p : ℕ) : PowerSeries (ZMod p) :=
  HannaA352700.catalanZ.map (Int.castRingHom (ZMod p))

def HannaA352700.raneyTerm (n : ℕ) : ℕ :=
  if n < 2 then 0 else (3 * Nat.choose (2 * n - 1) (n - 2)) / (2 * n - 1)

def wishpool_target_prop : Prop :=
  (HannaA352700.seriesMod 3 ^ 3 = (HannaA352700.seriesMod 3).subst (X ^ 3)) ∧
  (HannaA352700.seriesMod 3 = HannaA352700.catalanMod 3 + X ^ 2 * HannaA352700.catalanMod 3 ^ 3 ∧
    HannaA352700.catalanMod 3 + X ^ 2 * HannaA352700.catalanMod 3 ^ 3 =
      (2 - X) * HannaA352700.catalanMod 3 - 1) ∧
  (HannaA352700.seriesMod 2 = HannaA352700.catalanMod 2) ∧
  (∀ n : ℕ, Int.ModEq 3 (HannaA352700.coeffA n)
    (((Nat.choose (2 * n + 1) n / (2 * n + 1) : ℕ) : ℤ) + (HannaA352700.raneyTerm n : ℤ))) ∧
  (∀ n : ℕ, 1 ≤ n → Int.ModEq 3 (HannaA352700.coeffA n)
    (2 * (catalan n : ℤ) - (catalan (n - 1) : ℤ))) ∧
  (∀ n : ℕ, Int.ModEq 2 (HannaA352700.coeffA n) (catalan n : ℤ))
