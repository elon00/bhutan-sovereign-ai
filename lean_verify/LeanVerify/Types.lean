-- Grounded in bhutan-sovereign-ai (scripts/rea_inspector.py, scripts/rsi_engine.py, src/conway_consensus.py, src/pqc_layer.py)
namespace LeanVerify
def bhutan_sovereign_aiQuotaCap : Nat := 10000
def bhutan_sovereign_aiEpochUnit : Nat := 100000
inductive BhutanSovereignAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
