[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Bridge validator key must be replaced before it moves to real code

Contract: L1AdotNativeTokenPredicate 0x24ac12f0593c67abde37ea05c42039cdcaf66da3
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $7, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd#code)

Why this severity: Works until the validator's account takes real code; the registry's admin key can then replace that key.

What happens: This bridge pays out ETH withdrawals when registry validators with enough power sign with ECDSA; today one validator's signature alone meets the threshold. If that validator's account takes real code, withdrawals stop until the registry's admin key replaces it; an EIP-7702 delegation keeps working.

What the team can do: Replace the validator in the bridge registry with modifyValidators before moving that validator's account to real code.

Evidence:
- [syncWithdraw](https://etherscan.io/address/0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd#code) recovers each signature with ECDSA and requires it to come from a valid validator of the registry.
- [A withdrawal](https://etherscan.io/tx/0xd60285592b0e5ab2095a45c56d20995afccb0794b7e8fb56c0074a51f0f7b64a) that this bridge paid out on the validators' signatures.
