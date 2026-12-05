import LeanVerify.Invariants
namespace LeanVerify
theorem delphi_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : delphi_lensMint st amt val = none := by
  simp [delphi_lensMint, hLock]

theorem delphi_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * delphi_lensUnitCostWei) : delphi_lensMint st amt val = none := by
  unfold delphi_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem delphi_lens_zero_owner_rejected (st : ContractState) :
    delphi_lensAcceptOwner st 0 = none := by
  simp [delphi_lensAcceptOwner]
end LeanVerify
