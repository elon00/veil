-- Grounded in veil (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def veilUnitCostWei : Nat := 1
def veilMaxCap : Nat := 10000
def veilDecimals : Nat := 9
inductive VeilErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
