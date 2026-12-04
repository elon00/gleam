-- Grounded in gleam (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gleamUnitCostWei : Nat := 1
def gleamMaxCap : Nat := 10000
def gleamDecimals : Nat := 9
inductive GleamErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
