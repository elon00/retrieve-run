-- Grounded in retrieve-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def retrieve_runUnitCostWei : Nat := 100000
def retrieve_runMaxCap : Nat := 10000
def retrieve_runDecimals : Nat := 18
inductive RetrieveRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
