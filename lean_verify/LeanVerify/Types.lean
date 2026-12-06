-- Grounded in tpmguard-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tpmguard_gateUnitCostWei : Nat := 100000
def tpmguard_gateMaxCap : Nat := 10000
def tpmguard_gateDecimals : Nat := 18
inductive TpmguardGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
