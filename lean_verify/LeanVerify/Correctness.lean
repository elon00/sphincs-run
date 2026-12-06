import LeanVerify.Security
namespace LeanVerify
theorem sphincs_run_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : sphincs_runMint st amt val = some st') :
    st'.totalSupply <= sphincs_runMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold sphincs_runMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem sphincs_run_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : sphincs_runMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold sphincs_runMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
