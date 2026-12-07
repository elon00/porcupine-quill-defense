import LeanVerify.Security
namespace LeanVerify
theorem porcupine_quill_defense_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : porcupine_quill_defenseMint st amt val = some st') :
    st'.totalSupply <= porcupine_quill_defenseMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold porcupine_quill_defenseMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem porcupine_quill_defense_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : porcupine_quill_defenseMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold porcupine_quill_defenseMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
