-- Grounded in qmoosa-amm-protocol (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, contracts/src/QmoosaERC20.sol, contracts/src/QmoosaFactory.sol)
namespace LeanVerify
def qmoosa_amm_protocolUnitCostWei : Nat := 100000
def qmoosa_amm_protocolMaxCap : Nat := 10000
def qmoosa_amm_protocolDecimals : Nat := 18
inductive QmoosaAmmProtocolErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
