import LeanVerify.Transitions
namespace LeanVerify
def bhutan_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= bhutan_sovereign_aiQuotaCap
end LeanVerify
