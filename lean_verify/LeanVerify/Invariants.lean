import LeanVerify.Transitions
namespace LeanVerify
def thomas_newcomen_aiCurvePrice (supply : Nat) : Nat :=
  thomas_newcomen_aiInitialPrice + thomas_newcomen_aiSlope * supply
end LeanVerify
