import LeanVerify.Transitions
namespace LeanVerify
def ayushtrace_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= ayushtrace_aiQuotaCap
end LeanVerify
