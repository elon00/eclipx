import LeanVerify.Invariants
namespace LeanVerify
theorem eclipx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : eclipxMint st amt val = none := by
  simp [eclipxMint, hLock]

theorem eclipx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * eclipxUnitCostWei) : eclipxMint st amt val = none := by
  unfold eclipxMint
  simp [Nat.not_le_of_lt hUnder]

theorem eclipx_zero_owner_rejected (st : ContractState) :
    eclipxAcceptOwner st 0 = none := by
  simp [eclipxAcceptOwner]
end LeanVerify
