-- Grounded in apexk (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def apexkUnitCostWei : Nat := 1
def apexkMaxCap : Nat := 10000
def apexkDecimals : Nat := 9
inductive ApexkErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
