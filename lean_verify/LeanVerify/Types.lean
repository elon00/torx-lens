-- Grounded in torx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def torx_lensUnitCostWei : Nat := 100000
def torx_lensMaxCap : Nat := 10000
def torx_lensDecimals : Nat := 18
inductive TorxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
