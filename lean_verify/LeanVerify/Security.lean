import LeanVerify.Invariants
namespace LeanVerify
theorem bondz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bondzMint st amt val = none := by
  simp [bondzMint, hLock]

theorem bondz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bondzUnitCostWei) : bondzMint st amt val = none := by
  unfold bondzMint
  simp [Nat.not_le_of_lt hUnder]

theorem bondz_zero_owner_rejected (st : ContractState) :
    bondzAcceptOwner st 0 = none := by
  simp [bondzAcceptOwner]
end LeanVerify
