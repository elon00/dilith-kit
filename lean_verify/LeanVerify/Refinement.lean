import LeanVerify.Correctness
namespace LeanVerify
def dilith_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dilith_kitMint dilith_kitInit 2 (2 * dilith_kitUnitCostWei)).isSome = true := by decide
example : dilith_kitMint { dilith_kitInit with locked := 2 } 1 dilith_kitUnitCostWei = none := by decide
example : dilith_kitAcceptOwner dilith_kitInit 0 = none := by decide
end LeanVerify
