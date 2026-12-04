-- Grounded in eclipx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def eclipxUnitCostWei : Nat := 1
def eclipxMaxCap : Nat := 10000
def eclipxDecimals : Nat := 9
inductive EclipxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
