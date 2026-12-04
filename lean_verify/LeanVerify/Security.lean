import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_zengo_threshold_wallet_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_zengo_threshold_walletMint st amt val = none := by
  simp [qmoosa_zengo_threshold_walletMint, hLock]

theorem qmoosa_zengo_threshold_wallet_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_zengo_threshold_walletUnitCostWei) : qmoosa_zengo_threshold_walletMint st amt val = none := by
  unfold qmoosa_zengo_threshold_walletMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_zengo_threshold_wallet_zero_owner_rejected (st : ContractState) :
    qmoosa_zengo_threshold_walletAcceptOwner st 0 = none := by
  simp [qmoosa_zengo_threshold_walletAcceptOwner]
end LeanVerify
