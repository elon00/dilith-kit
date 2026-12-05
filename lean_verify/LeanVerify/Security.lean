import LeanVerify.Invariants
namespace LeanVerify
theorem dilith_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dilith_kitMint st amt val = none := by
  simp [dilith_kitMint, hLock]

theorem dilith_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dilith_kitUnitCostWei) : dilith_kitMint st amt val = none := by
  unfold dilith_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem dilith_kit_zero_owner_rejected (st : ContractState) :
    dilith_kitAcceptOwner st 0 = none := by
  simp [dilith_kitAcceptOwner]
end LeanVerify
