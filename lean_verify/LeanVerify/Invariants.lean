import LeanVerify.Transitions
namespace LeanVerify
def hippocampus_episodic_storeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hippocampus_episodic_storeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
