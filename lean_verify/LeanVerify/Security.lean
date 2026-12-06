import LeanVerify.Invariants
namespace LeanVerify
theorem sphincs_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sphincs_runMint st amt val = none := by
  simp [sphincs_runMint, hLock]

theorem sphincs_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sphincs_runUnitCostWei) : sphincs_runMint st amt val = none := by
  unfold sphincs_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem sphincs_run_zero_owner_rejected (st : ContractState) :
    sphincs_runAcceptOwner st 0 = none := by
  simp [sphincs_runAcceptOwner]
end LeanVerify
