-- Grounded in pq-qain4.0- (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def pq_qain4_0UnitCostWei : Nat := 100000
def pq_qain4_0MaxCap : Nat := 10000
def pq_qain4_0Decimals : Nat := 18
inductive PqQain40Err where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
