import LeanVerify.Invariants
namespace LeanVerify
theorem retrieve_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : retrieve_runMint st amt val = none := by
  simp [retrieve_runMint, hLock]

theorem retrieve_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * retrieve_runUnitCostWei) : retrieve_runMint st amt val = none := by
  unfold retrieve_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem retrieve_run_zero_owner_rejected (st : ContractState) :
    retrieve_runAcceptOwner st 0 = none := by
  simp [retrieve_runAcceptOwner]
end LeanVerify
