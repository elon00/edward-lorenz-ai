import LeanVerify.Invariants
namespace LeanVerify
theorem edward_lorenz_ai_curve_price_nonzero (supply : Nat) :
    edward_lorenz_aiCurvePrice supply > 0 := by
  unfold edward_lorenz_aiCurvePrice edward_lorenz_aiInitialPrice
  omega

theorem edward_lorenz_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : edward_lorenz_aiDisburse st caller amt = none := by
  simp [edward_lorenz_aiDisburse, hAuth]

theorem edward_lorenz_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : edward_lorenz_aiDisburse st caller amt = none := by
  unfold edward_lorenz_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
