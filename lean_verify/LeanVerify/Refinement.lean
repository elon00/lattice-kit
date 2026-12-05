import LeanVerify.Correctness
namespace LeanVerify
def lattice_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lattice_kitMint lattice_kitInit 2 (2 * lattice_kitUnitCostWei)).isSome = true := by decide
example : lattice_kitMint { lattice_kitInit with locked := 2 } 1 lattice_kitUnitCostWei = none := by decide
example : lattice_kitAcceptOwner lattice_kitInit 0 = none := by decide
end LeanVerify
