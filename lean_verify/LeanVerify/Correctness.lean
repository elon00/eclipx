import LeanVerify.Security
namespace LeanVerify
theorem eclipx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : eclipxMint st amt val = some st') :
    st'.totalSupply <= eclipxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold eclipxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem eclipx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : eclipxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold eclipxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
