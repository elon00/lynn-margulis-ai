import LeanVerify.Correctness
namespace LeanVerify
def lynn_margulis_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (lynn_margulis_aiDisburse lynn_margulis_aiInitReserve 7 200).isSome = true := by decide
example : lynn_margulis_aiDisburse lynn_margulis_aiInitReserve 9 200 = none := by decide
example : lynn_margulis_aiDisburse lynn_margulis_aiInitReserve 7 600 = none := by decide
end LeanVerify
