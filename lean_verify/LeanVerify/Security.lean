import LeanVerify.Invariants
namespace LeanVerify
theorem heman_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : heman_aiMint st amt val = none := by
  simp [heman_aiMint, hLock]

theorem heman_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * heman_aiUnitCostWei) : heman_aiMint st amt val = none := by
  unfold heman_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem heman_ai_zero_owner_rejected (st : ContractState) :
    heman_aiAcceptOwner st 0 = none := by
  simp [heman_aiAcceptOwner]
end LeanVerify
