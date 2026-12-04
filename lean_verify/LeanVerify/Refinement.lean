import LeanVerify.Correctness
namespace LeanVerify
def coronetInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (coronetMint coronetInit 2 (2 * coronetUnitCostWei)).isSome = true := by decide
example : coronetMint { coronetInit with locked := 2 } 1 coronetUnitCostWei = none := by decide
example : coronetAcceptOwner coronetInit 0 = none := by decide
end LeanVerify
