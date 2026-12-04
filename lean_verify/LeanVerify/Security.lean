import LeanVerify.Invariants
namespace LeanVerify
theorem flatz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : flatzMint st amt val = none := by
  simp [flatzMint, hLock]

theorem flatz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * flatzUnitCostWei) : flatzMint st amt val = none := by
  unfold flatzMint
  simp [Nat.not_le_of_lt hUnder]

theorem flatz_zero_owner_rejected (st : ContractState) :
    flatzAcceptOwner st 0 = none := by
  simp [flatzAcceptOwner]
end LeanVerify
