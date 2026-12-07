import LeanVerify.Correctness
namespace LeanVerify
def hippocampus_episodic_storeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hippocampus_episodic_storeMint hippocampus_episodic_storeInit 2 (2 * hippocampus_episodic_storeUnitCostWei)).isSome = true := by decide
example : hippocampus_episodic_storeMint { hippocampus_episodic_storeInit with locked := 2 } 1 hippocampus_episodic_storeUnitCostWei = none := by decide
example : hippocampus_episodic_storeAcceptOwner hippocampus_episodic_storeInit 0 = none := by decide
end LeanVerify
