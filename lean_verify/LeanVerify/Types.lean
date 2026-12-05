-- Grounded in taxcalc (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def taxcalcUnitCostWei : Nat := 100000
def taxcalcMaxCap : Nat := 10000
def taxcalcDecimals : Nat := 18
inductive TaxcalcErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
