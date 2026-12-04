-- Grounded in dynama (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dynamaUnitCostWei : Nat := 1
def dynamaMaxCap : Nat := 10000
def dynamaDecimals : Nat := 9
inductive DynamaErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
