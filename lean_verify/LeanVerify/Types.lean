-- Grounded in solcx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def solcx_kitUnitCostWei : Nat := 100000
def solcx_kitMaxCap : Nat := 10000
def solcx_kitDecimals : Nat := 18
inductive SolcxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
