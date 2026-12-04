-- Grounded in nakam (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nakamUnitCostWei : Nat := 1
def nakamMaxCap : Nat := 10000
def nakamDecimals : Nat := 9
inductive NakamErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
