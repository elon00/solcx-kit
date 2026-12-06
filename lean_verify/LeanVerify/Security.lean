import LeanVerify.Invariants
namespace LeanVerify
theorem solcx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : solcx_kitMint st amt val = none := by
  simp [solcx_kitMint, hLock]

theorem solcx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * solcx_kitUnitCostWei) : solcx_kitMint st amt val = none := by
  unfold solcx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem solcx_kit_zero_owner_rejected (st : ContractState) :
    solcx_kitAcceptOwner st 0 = none := by
  simp [solcx_kitAcceptOwner]
end LeanVerify
