import LeanVerify.Transitions
namespace LeanVerify
def lattice_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lattice_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
