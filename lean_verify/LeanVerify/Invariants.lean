import LeanVerify.Transitions
namespace LeanVerify
def porcupine_quill_defenseSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= porcupine_quill_defenseMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
