import LeanVerify.Transitions
namespace LeanVerify
def hans_christian_rsted_aiCurvePrice (supply : Nat) : Nat :=
  hans_christian_rsted_aiInitialPrice + hans_christian_rsted_aiSlope * supply
end LeanVerify
