-- Grounded in ayushtrace-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def ayushtrace_aiQuotaCap : Nat := 10000
def ayushtrace_aiEpochUnit : Nat := 100000
inductive AyushtraceAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
