import LeanVerify.Invariants
namespace LeanVerify
theorem hippocampus_episodic_store_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hippocampus_episodic_storeMint st amt val = none := by
  simp [hippocampus_episodic_storeMint, hLock]

theorem hippocampus_episodic_store_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hippocampus_episodic_storeUnitCostWei) : hippocampus_episodic_storeMint st amt val = none := by
  unfold hippocampus_episodic_storeMint
  simp [Nat.not_le_of_lt hUnder]

theorem hippocampus_episodic_store_zero_owner_rejected (st : ContractState) :
    hippocampus_episodic_storeAcceptOwner st 0 = none := by
  simp [hippocampus_episodic_storeAcceptOwner]
end LeanVerify
