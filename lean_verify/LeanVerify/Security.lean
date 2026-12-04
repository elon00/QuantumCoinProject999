import LeanVerify.Invariants
namespace LeanVerify
theorem quantumcoinproject999_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : quantumcoinproject999Mint st amt val = none := by
  simp [quantumcoinproject999Mint, hLock]

theorem quantumcoinproject999_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * quantumcoinproject999UnitCostWei) : quantumcoinproject999Mint st amt val = none := by
  unfold quantumcoinproject999Mint
  simp [Nat.not_le_of_lt hUnder]

theorem quantumcoinproject999_zero_owner_rejected (st : ContractState) :
    quantumcoinproject999AcceptOwner st 0 = none := by
  simp [quantumcoinproject999AcceptOwner]
end LeanVerify
