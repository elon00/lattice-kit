-- Grounded in lattice-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lattice_kitUnitCostWei : Nat := 100000
def lattice_kitMaxCap : Nat := 10000
def lattice_kitDecimals : Nat := 18
inductive LatticeKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
