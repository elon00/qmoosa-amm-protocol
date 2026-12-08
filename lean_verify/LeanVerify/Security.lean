import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_amm_protocol_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_amm_protocolMint st amt val = none := by
  simp [qmoosa_amm_protocolMint, hLock]

theorem qmoosa_amm_protocol_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_amm_protocolUnitCostWei) : qmoosa_amm_protocolMint st amt val = none := by
  unfold qmoosa_amm_protocolMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_amm_protocol_zero_owner_rejected (st : ContractState) :
    qmoosa_amm_protocolAcceptOwner st 0 = none := by
  simp [qmoosa_amm_protocolAcceptOwner]
end LeanVerify
