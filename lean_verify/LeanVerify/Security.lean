import LeanVerify.Invariants
namespace LeanVerify
theorem dynama_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dynamaMint st amt val = none := by
  simp [dynamaMint, hLock]

theorem dynama_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dynamaUnitCostWei) : dynamaMint st amt val = none := by
  unfold dynamaMint
  simp [Nat.not_le_of_lt hUnder]

theorem dynama_zero_owner_rejected (st : ContractState) :
    dynamaAcceptOwner st 0 = none := by
  simp [dynamaAcceptOwner]
end LeanVerify
