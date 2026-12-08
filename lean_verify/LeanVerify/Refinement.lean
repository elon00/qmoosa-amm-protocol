import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_amm_protocolInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_amm_protocolMint qmoosa_amm_protocolInit 2 (2 * qmoosa_amm_protocolUnitCostWei)).isSome = true := by decide
example : qmoosa_amm_protocolMint { qmoosa_amm_protocolInit with locked := 2 } 1 qmoosa_amm_protocolUnitCostWei = none := by decide
example : qmoosa_amm_protocolAcceptOwner qmoosa_amm_protocolInit 0 = none := by decide
end LeanVerify
