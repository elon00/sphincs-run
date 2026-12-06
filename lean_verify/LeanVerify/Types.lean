-- Grounded in sphincs-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sphincs_runUnitCostWei : Nat := 100000
def sphincs_runMaxCap : Nat := 10000
def sphincs_runDecimals : Nat := 18
inductive SphincsRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
