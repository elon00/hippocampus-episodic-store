-- Grounded in hippocampus-episodic-store (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hippocampus_episodic_storeUnitCostWei : Nat := 100000
def hippocampus_episodic_storeMaxCap : Nat := 10000
def hippocampus_episodic_storeDecimals : Nat := 18
inductive HippocampusEpisodicStoreErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
