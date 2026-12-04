-- Grounded in ordin (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ordinUnitCostWei : Nat := 1
def ordinMaxCap : Nat := 10000
def ordinDecimals : Nat := 9
inductive OrdinErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
