import LeanVerify.Invariants
namespace LeanVerify
theorem porcupine_quill_defense_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : porcupine_quill_defenseMint st amt val = none := by
  simp [porcupine_quill_defenseMint, hLock]

theorem porcupine_quill_defense_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * porcupine_quill_defenseUnitCostWei) : porcupine_quill_defenseMint st amt val = none := by
  unfold porcupine_quill_defenseMint
  simp [Nat.not_le_of_lt hUnder]

theorem porcupine_quill_defense_zero_owner_rejected (st : ContractState) :
    porcupine_quill_defenseAcceptOwner st 0 = none := by
  simp [porcupine_quill_defenseAcceptOwner]
end LeanVerify
