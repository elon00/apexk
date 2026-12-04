import LeanVerify.Invariants
namespace LeanVerify
theorem apexk_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : apexkMint st amt val = none := by
  simp [apexkMint, hLock]

theorem apexk_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * apexkUnitCostWei) : apexkMint st amt val = none := by
  unfold apexkMint
  simp [Nat.not_le_of_lt hUnder]

theorem apexk_zero_owner_rejected (st : ContractState) :
    apexkAcceptOwner st 0 = none := by
  simp [apexkAcceptOwner]
end LeanVerify
