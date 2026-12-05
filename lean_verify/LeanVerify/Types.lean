-- Grounded in mempoolx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mempoolx_gateUnitCostWei : Nat := 100000
def mempoolx_gateMaxCap : Nat := 10000
def mempoolx_gateDecimals : Nat := 18
inductive MempoolxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
