import LeanVerify.Correctness
namespace LeanVerify
def meghnad_saha_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (meghnad_saha_aiDisburse meghnad_saha_aiInitReserve 7 200).isSome = true := by decide
example : meghnad_saha_aiDisburse meghnad_saha_aiInitReserve 9 200 = none := by decide
example : meghnad_saha_aiDisburse meghnad_saha_aiInitReserve 7 600 = none := by decide
end LeanVerify
