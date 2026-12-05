import LeanVerify.Correctness
namespace LeanVerify
def veilInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (veilMint veilInit 2 (2 * veilUnitCostWei)).isSome = true := by decide
example : veilMint { veilInit with locked := 2 } 1 veilUnitCostWei = none := by decide
example : veilAcceptOwner veilInit 0 = none := by decide
end LeanVerify
