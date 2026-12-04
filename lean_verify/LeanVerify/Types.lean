-- Grounded in pledgx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pledgxUnitCostWei : Nat := 1
def pledgxMaxCap : Nat := 10000
def pledgxDecimals : Nat := 9
inductive PledgxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
