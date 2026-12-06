-- Grounded in betta-splendens-dueling-ai (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def betta_splendens_dueling_aiUnitCostWei : Nat := 100000
def betta_splendens_dueling_aiMaxCap : Nat := 10000
def betta_splendens_dueling_aiDecimals : Nat := 18
inductive BettaSplendensDuelingAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
