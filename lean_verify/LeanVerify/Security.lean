import LeanVerify.Invariants
namespace LeanVerify
theorem charge_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : chargeMint st amt val = none := by
  simp [chargeMint, hLock]

theorem charge_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * chargeUnitCostWei) : chargeMint st amt val = none := by
  unfold chargeMint
  simp [Nat.not_le_of_lt hUnder]

theorem charge_zero_owner_rejected (st : ContractState) :
    chargeAcceptOwner st 0 = none := by
  simp [chargeAcceptOwner]
end LeanVerify
