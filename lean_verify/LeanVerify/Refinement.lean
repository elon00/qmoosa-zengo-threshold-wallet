import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_zengo_threshold_walletInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_zengo_threshold_walletMint qmoosa_zengo_threshold_walletInit 2 (2 * qmoosa_zengo_threshold_walletUnitCostWei)).isSome = true := by decide
example : qmoosa_zengo_threshold_walletMint { qmoosa_zengo_threshold_walletInit with locked := 2 } 1 qmoosa_zengo_threshold_walletUnitCostWei = none := by decide
example : qmoosa_zengo_threshold_walletAcceptOwner qmoosa_zengo_threshold_walletInit 0 = none := by decide
end LeanVerify
