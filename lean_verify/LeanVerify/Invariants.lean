import LeanVerify.Transitions
namespace LeanVerify
def lynn_margulis_aiCurvePrice (supply : Nat) : Nat :=
  lynn_margulis_aiInitialPrice + lynn_margulis_aiSlope * supply
end LeanVerify
