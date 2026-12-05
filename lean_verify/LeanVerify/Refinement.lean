import LeanVerify.Correctness
namespace LeanVerify
def ayushtrace_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (ayushtrace_aiExecute ayushtrace_aiInitNode 101 5 true).isSome = true := by decide
example : ayushtrace_aiExecute ayushtrace_aiInitNode 101 5 false = none := by decide
example : ayushtrace_aiExecute { ayushtrace_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
