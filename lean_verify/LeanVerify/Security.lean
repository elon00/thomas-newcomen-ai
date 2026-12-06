import LeanVerify.Invariants
namespace LeanVerify
theorem thomas_newcomen_ai_curve_price_nonzero (supply : Nat) :
    thomas_newcomen_aiCurvePrice supply > 0 := by
  unfold thomas_newcomen_aiCurvePrice thomas_newcomen_aiInitialPrice
  omega

theorem thomas_newcomen_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : thomas_newcomen_aiDisburse st caller amt = none := by
  simp [thomas_newcomen_aiDisburse, hAuth]

theorem thomas_newcomen_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : thomas_newcomen_aiDisburse st caller amt = none := by
  unfold thomas_newcomen_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
