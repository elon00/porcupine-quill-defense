import LeanVerify.State
namespace LeanVerify
def porcupine_quill_defenseMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * porcupine_quill_defenseUnitCostWei then none
  else if st.totalSupply + amount > porcupine_quill_defenseMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def porcupine_quill_defenseAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
