import LeanVerify.Invariants
namespace LeanVerify
theorem veil_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : veilMint st amt val = none := by
  simp [veilMint, hLock]

theorem veil_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * veilUnitCostWei) : veilMint st amt val = none := by
  unfold veilMint
  simp [Nat.not_le_of_lt hUnder]

theorem veil_zero_owner_rejected (st : ContractState) :
    veilAcceptOwner st 0 = none := by
  simp [veilAcceptOwner]
end LeanVerify
