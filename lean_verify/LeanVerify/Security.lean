import LeanVerify.Invariants
namespace LeanVerify
theorem coronet_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : coronetMint st amt val = none := by
  simp [coronetMint, hLock]

theorem coronet_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * coronetUnitCostWei) : coronetMint st amt val = none := by
  unfold coronetMint
  simp [Nat.not_le_of_lt hUnder]

theorem coronet_zero_owner_rejected (st : ContractState) :
    coronetAcceptOwner st 0 = none := by
  simp [coronetAcceptOwner]
end LeanVerify
