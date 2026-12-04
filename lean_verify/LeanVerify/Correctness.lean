import LeanVerify.Security
namespace LeanVerify
theorem pq_qain4_0_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : pq_qain4_0Mint st amt val = some st') :
    st'.totalSupply <= pq_qain4_0MaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold pq_qain4_0Mint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem pq_qain4_0_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : pq_qain4_0Mint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold pq_qain4_0Mint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
