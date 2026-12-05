import LeanVerify.Correctness
namespace LeanVerify
def delphi_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (delphi_lensMint delphi_lensInit 2 (2 * delphi_lensUnitCostWei)).isSome = true := by decide
example : delphi_lensMint { delphi_lensInit with locked := 2 } 1 delphi_lensUnitCostWei = none := by decide
example : delphi_lensAcceptOwner delphi_lensInit 0 = none := by decide
end LeanVerify
