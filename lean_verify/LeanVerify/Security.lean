import LeanVerify.Invariants
namespace LeanVerify
theorem torx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : torx_lensMint st amt val = none := by
  simp [torx_lensMint, hLock]

theorem torx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * torx_lensUnitCostWei) : torx_lensMint st amt val = none := by
  unfold torx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem torx_lens_zero_owner_rejected (st : ContractState) :
    torx_lensAcceptOwner st 0 = none := by
  simp [torx_lensAcceptOwner]
end LeanVerify
