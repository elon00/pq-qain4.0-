import LeanVerify.Invariants
namespace LeanVerify
theorem pq_qain4_0_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pq_qain4_0Mint st amt val = none := by
  simp [pq_qain4_0Mint, hLock]

theorem pq_qain4_0_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pq_qain4_0UnitCostWei) : pq_qain4_0Mint st amt val = none := by
  unfold pq_qain4_0Mint
  simp [Nat.not_le_of_lt hUnder]

theorem pq_qain4_0_zero_owner_rejected (st : ContractState) :
    pq_qain4_0AcceptOwner st 0 = none := by
  simp [pq_qain4_0AcceptOwner]
end LeanVerify
