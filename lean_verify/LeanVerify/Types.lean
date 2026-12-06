-- Grounded in seergate-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def seergate_lensUnitCostWei : Nat := 100000
def seergate_lensMaxCap : Nat := 10000
def seergate_lensDecimals : Nat := 18
inductive SeergateLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
