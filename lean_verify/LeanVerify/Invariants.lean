import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_zengo_threshold_walletSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_zengo_threshold_walletMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
