-- Grounded in qmoosa-zengo-threshold-wallet (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, src/lib.rs)
namespace LeanVerify
def qmoosa_zengo_threshold_walletUnitCostWei : Nat := 100000
def qmoosa_zengo_threshold_walletMaxCap : Nat := 10000
def qmoosa_zengo_threshold_walletDecimals : Nat := 9
inductive QmoosaZengoThresholdWalletErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
