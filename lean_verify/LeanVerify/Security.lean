import LeanVerify.Invariants
namespace LeanVerify
theorem mempoolx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mempoolx_gateMint st amt val = none := by
  simp [mempoolx_gateMint, hLock]

theorem mempoolx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mempoolx_gateUnitCostWei) : mempoolx_gateMint st amt val = none := by
  unfold mempoolx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem mempoolx_gate_zero_owner_rejected (st : ContractState) :
    mempoolx_gateAcceptOwner st 0 = none := by
  simp [mempoolx_gateAcceptOwner]
end LeanVerify
