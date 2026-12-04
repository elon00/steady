import LeanVerify.Invariants
namespace LeanVerify
theorem steady_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : steadyMint st amt val = none := by
  simp [steadyMint, hLock]

theorem steady_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * steadyUnitCostWei) : steadyMint st amt val = none := by
  unfold steadyMint
  simp [Nat.not_le_of_lt hUnder]

theorem steady_zero_owner_rejected (st : ContractState) :
    steadyAcceptOwner st 0 = none := by
  simp [steadyAcceptOwner]
end LeanVerify
