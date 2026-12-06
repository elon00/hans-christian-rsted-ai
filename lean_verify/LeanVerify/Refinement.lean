import LeanVerify.Correctness
namespace LeanVerify
def hans_christian_rsted_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (hans_christian_rsted_aiDisburse hans_christian_rsted_aiInitReserve 7 200).isSome = true := by decide
example : hans_christian_rsted_aiDisburse hans_christian_rsted_aiInitReserve 9 200 = none := by decide
example : hans_christian_rsted_aiDisburse hans_christian_rsted_aiInitReserve 7 600 = none := by decide
end LeanVerify
