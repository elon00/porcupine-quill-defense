import LeanVerify.Correctness
namespace LeanVerify
def porcupine_quill_defenseInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (porcupine_quill_defenseMint porcupine_quill_defenseInit 2 (2 * porcupine_quill_defenseUnitCostWei)).isSome = true := by decide
example : porcupine_quill_defenseMint { porcupine_quill_defenseInit with locked := 2 } 1 porcupine_quill_defenseUnitCostWei = none := by decide
example : porcupine_quill_defenseAcceptOwner porcupine_quill_defenseInit 0 = none := by decide
end LeanVerify
