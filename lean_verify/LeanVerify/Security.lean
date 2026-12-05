import LeanVerify.Invariants
namespace LeanVerify
theorem taxcalc_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : taxcalcMint st amt val = none := by
  simp [taxcalcMint, hLock]

theorem taxcalc_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * taxcalcUnitCostWei) : taxcalcMint st amt val = none := by
  unfold taxcalcMint
  simp [Nat.not_le_of_lt hUnder]

theorem taxcalc_zero_owner_rejected (st : ContractState) :
    taxcalcAcceptOwner st 0 = none := by
  simp [taxcalcAcceptOwner]
end LeanVerify
