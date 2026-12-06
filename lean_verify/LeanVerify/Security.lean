import LeanVerify.Invariants
namespace LeanVerify
theorem tpmguard_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tpmguard_gateMint st amt val = none := by
  simp [tpmguard_gateMint, hLock]

theorem tpmguard_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tpmguard_gateUnitCostWei) : tpmguard_gateMint st amt val = none := by
  unfold tpmguard_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem tpmguard_gate_zero_owner_rejected (st : ContractState) :
    tpmguard_gateAcceptOwner st 0 = none := by
  simp [tpmguard_gateAcceptOwner]
end LeanVerify
