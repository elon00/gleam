import LeanVerify.Invariants
namespace LeanVerify
theorem gleam_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gleamMint st amt val = none := by
  simp [gleamMint, hLock]

theorem gleam_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gleamUnitCostWei) : gleamMint st amt val = none := by
  unfold gleamMint
  simp [Nat.not_le_of_lt hUnder]

theorem gleam_zero_owner_rejected (st : ContractState) :
    gleamAcceptOwner st 0 = none := by
  simp [gleamAcceptOwner]
end LeanVerify
