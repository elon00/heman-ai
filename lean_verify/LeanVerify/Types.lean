-- Grounded in heman-ai (contracts/GrayskullPowerVault.sol, src/main.rs, src/grayskull_power_service.py, tests/reality_check_harness.py)
namespace LeanVerify
def heman_aiUnitCostWei : Nat := 100000
def heman_aiMaxCap : Nat := 10000
def heman_aiDecimals : Nat := 9
inductive HemanAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
