import LeanVerify.Invariants
namespace LeanVerify
theorem hans_christian_rsted_ai_curve_price_nonzero (supply : Nat) :
    hans_christian_rsted_aiCurvePrice supply > 0 := by
  unfold hans_christian_rsted_aiCurvePrice hans_christian_rsted_aiInitialPrice
  omega

theorem hans_christian_rsted_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : hans_christian_rsted_aiDisburse st caller amt = none := by
  simp [hans_christian_rsted_aiDisburse, hAuth]

theorem hans_christian_rsted_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : hans_christian_rsted_aiDisburse st caller amt = none := by
  unfold hans_christian_rsted_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
