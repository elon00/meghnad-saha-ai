import LeanVerify.Invariants
namespace LeanVerify
theorem meghnad_saha_ai_curve_price_nonzero (supply : Nat) :
    meghnad_saha_aiCurvePrice supply > 0 := by
  unfold meghnad_saha_aiCurvePrice meghnad_saha_aiInitialPrice
  omega

theorem meghnad_saha_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : meghnad_saha_aiDisburse st caller amt = none := by
  simp [meghnad_saha_aiDisburse, hAuth]

theorem meghnad_saha_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : meghnad_saha_aiDisburse st caller amt = none := by
  unfold meghnad_saha_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
