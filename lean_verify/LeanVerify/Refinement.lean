import LeanVerify.Correctness
namespace LeanVerify
def mempoolx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mempoolx_gateMint mempoolx_gateInit 2 (2 * mempoolx_gateUnitCostWei)).isSome = true := by decide
example : mempoolx_gateMint { mempoolx_gateInit with locked := 2 } 1 mempoolx_gateUnitCostWei = none := by decide
example : mempoolx_gateAcceptOwner mempoolx_gateInit 0 = none := by decide
end LeanVerify
