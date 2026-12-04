import LeanVerify.Invariants
namespace LeanVerify
theorem nakam_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nakamMint st amt val = none := by
  simp [nakamMint, hLock]

theorem nakam_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nakamUnitCostWei) : nakamMint st amt val = none := by
  unfold nakamMint
  simp [Nat.not_le_of_lt hUnder]

theorem nakam_zero_owner_rejected (st : ContractState) :
    nakamAcceptOwner st 0 = none := by
  simp [nakamAcceptOwner]
end LeanVerify
