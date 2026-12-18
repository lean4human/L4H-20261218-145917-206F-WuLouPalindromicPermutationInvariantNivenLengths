-- trureturing-ref: f756fd7a6fd9869b09ad875b9114a42b6a8d663d
import Target
import D5.S1.Digit.Admissibility.WuLouPalindromicPINNLengths

theorem wishpool_solution : wishpool_target_prop := by
  intro k
  have upstream :=
    (D5.S1.Digit.Admissibility.WuLouPalindromicPINNLengths.palindromic_pinn_lengths k).1
  constructor
  · rintro ⟨digits, ⟨hNonempty, hLeading, hDigit, hDivides⟩, hLength, hPalindrome⟩
    exact upstream.mp
      ⟨⟨digits, hNonempty, hLeading, hDigit, hDivides⟩, hLength, hPalindrome⟩
  · intro h
    obtain ⟨d, hLength, hPalindrome⟩ := upstream.mpr h
    exact ⟨d.digits, ⟨d.nonempty, d.leading_ne_zero, d.digit_lt_ten,
      d.permutation_divisibility⟩, hLength, hPalindrome⟩
