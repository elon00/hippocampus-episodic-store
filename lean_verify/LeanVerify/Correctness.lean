import LeanVerify.Security
namespace LeanVerify
theorem hippocampus_episodic_store_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : hippocampus_episodic_storeMint st amt val = some st') :
    st'.totalSupply <= hippocampus_episodic_storeMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold hippocampus_episodic_storeMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem hippocampus_episodic_store_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : hippocampus_episodic_storeMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold hippocampus_episodic_storeMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
