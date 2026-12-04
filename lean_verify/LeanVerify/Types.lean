-- Grounded in QuantumCoinProject999 (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def quantumcoinproject999UnitCostWei : Nat := 100000
def quantumcoinproject999MaxCap : Nat := 10000
def quantumcoinproject999Decimals : Nat := 18
inductive Quantumcoinproject999Err where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
