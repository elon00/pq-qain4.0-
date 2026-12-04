import LeanVerify.Correctness
namespace LeanVerify
def pq_qain4_0Init : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pq_qain4_0Mint pq_qain4_0Init 2 (2 * pq_qain4_0UnitCostWei)).isSome = true := by decide
example : pq_qain4_0Mint { pq_qain4_0Init with locked := 2 } 1 pq_qain4_0UnitCostWei = none := by decide
example : pq_qain4_0AcceptOwner pq_qain4_0Init 0 = none := by decide
end LeanVerify
