import LeanVerify.Invariants
namespace LeanVerify
theorem ethmumbai_undercollateralized_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ethmumbai_undercollateralized_aiMint st amt val = none := by
  simp [ethmumbai_undercollateralized_aiMint, hLock]

theorem ethmumbai_undercollateralized_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ethmumbai_undercollateralized_aiUnitCostWei) : ethmumbai_undercollateralized_aiMint st amt val = none := by
  unfold ethmumbai_undercollateralized_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem ethmumbai_undercollateralized_ai_zero_owner_rejected (st : ContractState) :
    ethmumbai_undercollateralized_aiAcceptOwner st 0 = none := by
  simp [ethmumbai_undercollateralized_aiAcceptOwner]
end LeanVerify
