import LeanVerify.Invariants
namespace LeanVerify
theorem ordin_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ordinMint st amt val = none := by
  simp [ordinMint, hLock]

theorem ordin_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ordinUnitCostWei) : ordinMint st amt val = none := by
  unfold ordinMint
  simp [Nat.not_le_of_lt hUnder]

theorem ordin_zero_owner_rejected (st : ContractState) :
    ordinAcceptOwner st 0 = none := by
  simp [ordinAcceptOwner]
end LeanVerify
