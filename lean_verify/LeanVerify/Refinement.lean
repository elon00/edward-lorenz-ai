import LeanVerify.Correctness
namespace LeanVerify
def edward_lorenz_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (edward_lorenz_aiDisburse edward_lorenz_aiInitReserve 7 200).isSome = true := by decide
example : edward_lorenz_aiDisburse edward_lorenz_aiInitReserve 9 200 = none := by decide
example : edward_lorenz_aiDisburse edward_lorenz_aiInitReserve 7 600 = none := by decide
end LeanVerify
