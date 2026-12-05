import LeanVerify.Invariants
namespace LeanVerify
theorem lynn_margulis_ai_curve_price_nonzero (supply : Nat) :
    lynn_margulis_aiCurvePrice supply > 0 := by
  unfold lynn_margulis_aiCurvePrice lynn_margulis_aiInitialPrice
  omega

theorem lynn_margulis_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : lynn_margulis_aiDisburse st caller amt = none := by
  simp [lynn_margulis_aiDisburse, hAuth]

theorem lynn_margulis_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : lynn_margulis_aiDisburse st caller amt = none := by
  unfold lynn_margulis_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
