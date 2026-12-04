import LeanVerify.Correctness
namespace LeanVerify
def quantumcoinproject999Init : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (quantumcoinproject999Mint quantumcoinproject999Init 2 (2 * quantumcoinproject999UnitCostWei)).isSome = true := by decide
example : quantumcoinproject999Mint { quantumcoinproject999Init with locked := 2 } 1 quantumcoinproject999UnitCostWei = none := by decide
example : quantumcoinproject999AcceptOwner quantumcoinproject999Init 0 = none := by decide
end LeanVerify
