import LeanVerify.Invariants
namespace LeanVerify
theorem seergate_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : seergate_lensMint st amt val = none := by
  simp [seergate_lensMint, hLock]

theorem seergate_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * seergate_lensUnitCostWei) : seergate_lensMint st amt val = none := by
  unfold seergate_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem seergate_lens_zero_owner_rejected (st : ContractState) :
    seergate_lensAcceptOwner st 0 = none := by
  simp [seergate_lensAcceptOwner]
end LeanVerify
