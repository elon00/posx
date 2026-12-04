import LeanVerify.Invariants
namespace LeanVerify
theorem posx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : posxMint st amt val = none := by
  simp [posxMint, hLock]

theorem posx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * posxUnitCostWei) : posxMint st amt val = none := by
  unfold posxMint
  simp [Nat.not_le_of_lt hUnder]

theorem posx_zero_owner_rejected (st : ContractState) :
    posxAcceptOwner st 0 = none := by
  simp [posxAcceptOwner]
end LeanVerify
