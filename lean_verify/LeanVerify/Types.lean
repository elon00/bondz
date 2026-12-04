-- Grounded in bondz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bondzUnitCostWei : Nat := 1
def bondzMaxCap : Nat := 10000
def bondzDecimals : Nat := 9
inductive BondzErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
