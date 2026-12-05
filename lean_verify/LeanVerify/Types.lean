-- Grounded in delphi-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def delphi_lensUnitCostWei : Nat := 100000
def delphi_lensMaxCap : Nat := 10000
def delphi_lensDecimals : Nat := 18
inductive DelphiLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
