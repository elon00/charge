-- Grounded in charge (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def chargeUnitCostWei : Nat := 1
def chargeMaxCap : Nat := 10000
def chargeDecimals : Nat := 9
inductive ChargeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
