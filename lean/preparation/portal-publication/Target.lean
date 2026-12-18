import Mathlib.Algebra.Ring.Parity
import Mathlib.Data.List.Palindrome
import Mathlib.Data.Nat.Digits.Lemmas

/-- A decimal PINN represented by its digits in order from units to most significant. -/
def IsWuLouDecimalPINN (digits : List Nat) : Prop :=
  ∃ nonempty : digits ≠ [],
    digits.getLast nonempty ≠ 0 ∧
    (∀ digit ∈ digits, digit < 10) ∧
    (∀ permuted : List Nat, permuted.Perm digits → digits.sum ∣ Nat.ofDigits 10 permuted)

/-- The possible lengths of palindromic decimal PINNs are precisely the odd lengths. -/
def wishpool_target_prop : Prop :=
  ∀ k : Nat,
    (∃ digits : List Nat,
      IsWuLouDecimalPINN digits ∧ digits.length = k ∧ digits.Palindrome) ↔ Odd k
