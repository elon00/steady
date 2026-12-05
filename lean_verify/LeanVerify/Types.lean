-- Grounded in steady (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def steadyUnitCostWei : Nat := 1
def steadyMaxCap : Nat := 10000
def steadyDecimals : Nat := 9
inductive SteadyErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
