import LeanVerify.Invariants
namespace LeanVerify
theorem lattice_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lattice_kitMint st amt val = none := by
  simp [lattice_kitMint, hLock]

theorem lattice_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lattice_kitUnitCostWei) : lattice_kitMint st amt val = none := by
  unfold lattice_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem lattice_kit_zero_owner_rejected (st : ContractState) :
    lattice_kitAcceptOwner st 0 = none := by
  simp [lattice_kitAcceptOwner]
end LeanVerify
