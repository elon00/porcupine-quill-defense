-- Grounded in porcupine-quill-defense (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def porcupine_quill_defenseUnitCostWei : Nat := 100000
def porcupine_quill_defenseMaxCap : Nat := 10000
def porcupine_quill_defenseDecimals : Nat := 18
inductive PorcupineQuillDefenseErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
