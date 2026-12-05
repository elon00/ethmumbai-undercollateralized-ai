-- Grounded in ethmumbai-undercollateralized-ai (contracts/EMLENDProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def ethmumbai_undercollateralized_aiUnitCostWei : Nat := 100000
def ethmumbai_undercollateralized_aiMaxCap : Nat := 10000
def ethmumbai_undercollateralized_aiDecimals : Nat := 9
inductive EthmumbaiUndercollateralizedAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
