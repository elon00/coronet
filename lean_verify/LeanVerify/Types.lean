-- Grounded in coronet (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def coronetUnitCostWei : Nat := 1
def coronetMaxCap : Nat := 10000
def coronetDecimals : Nat := 9
inductive CoronetErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
