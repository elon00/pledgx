import LeanVerify.Invariants
namespace LeanVerify
theorem pledgx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pledgxMint st amt val = none := by
  simp [pledgxMint, hLock]

theorem pledgx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pledgxUnitCostWei) : pledgxMint st amt val = none := by
  unfold pledgxMint
  simp [Nat.not_le_of_lt hUnder]

theorem pledgx_zero_owner_rejected (st : ContractState) :
    pledgxAcceptOwner st 0 = none := by
  simp [pledgxAcceptOwner]
end LeanVerify
