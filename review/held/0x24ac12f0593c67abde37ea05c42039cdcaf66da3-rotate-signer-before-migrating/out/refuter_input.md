# The card, as a reader sees it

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

# Sentences of What happens

- what-1: This bridge pays out ETH withdrawals when registry validators with enough power sign with ECDSA; today one validator's signature alone meets the threshold.  (checks: recover, match, valid, power, pay, registry, v-valid, v-power, threshold, not-paused)
- what-2: If that validator's account takes real code, withdrawals stop until the registry's admin key replaces it; an EIP-7702 delegation keeps working.  (checks: recover, match, rotate, multisig)

# Other parts and their checks

- evidence-1: checks recover, match, valid
- evidence-2: checks tx, pay
- justification: checks recover, match, rotate, multisig, ms-live
- action: checks rotate, rotate-guard, multisig
- whose (users): checks deposit, no-receive, balance
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: each validator signature is recovered with ECDSA
    {"source": "0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd", "file": "contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol", "line": 161, "has": "address signer = _messageHash.toEthSignedMessageHash().recover(_signatures[i]);"}
    found: contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol lines 161-161: address signer = _messageHash.toEthSignedMessageHash().recover(_signatures[i]);
- [ok] match: the recovered address must equal the validator named for it, or the withdrawal reverts
    {"source": "0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd", "file": "contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol", "line": 162, "has": "require(signer == _currentValidators[i], \"Validator signature does not match.\");"}
    found: contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol lines 162-162: require(signer == _currentValidators[i], "Validator signature does not match.");
- [ok] valid: the recovered address must be a valid validator of the bridge registry
    {"source": "0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd", "file": "contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol", "line": 163, "has": "require(IBridgeRegistry(bridgeRegistry).validValidator(signer), \"Invalid validator\");"}
    found: contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol lines 163-163: require(IBridgeRegistry(bridgeRegistry).validValidator(signer), "Invalid validator");
- [ok] power: the signing validators' power must reach the registry's threshold
    {"source": "0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd", "file": "contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol", "line": 179, "has": "require(cumulativePower >= _powerThreshold"}
    found: contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol lines 179-179: require(cumulativePower >= _powerThreshold, "Submitted validator set signatures do not have enough power.");
- [ok] pay: after the signatures pass, syncWithdraw sends the ETH to the recipient
    {"source": "0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd", "file": "contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol", "line": 90, "has": "(bool success, ) = to.call{ value: amount }(\"\");"}
    found: contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol lines 90-90: (bool success, ) = to.call{ value: amount }("");
- [ok] deposit: users deposit ETH into the bridge
    {"source": "0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd", "file": "contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol", "line": 54, "has": "function deposit(address _l1Token) external payable {"}
    found: contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol lines 54-54: function deposit(address _l1Token) external payable {
- [ok] no-receive: plain ETH transfers are refused, so the ETH held comes from deposits
    {"source": "0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd", "file": "contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol", "line": 45, "has": "revert(\"Not supported\");"}
    found: contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol lines 45-45: revert("Not supported");
- [ok] recovery-fn: the admin key can send the bridge's ETH out without validator signatures
    {"source": "0x9e0d74becd397d2e0b0cb0f84312cedbb12494fd", "file": "contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol", "line": 48, "has": "function recovery(address _to) external requireMultisig {"}
    found: contracts/bridge/L1/predicates/L1AdotNativeTokenPredicate.sol lines 48-48: function recovery(address _to) external requireMultisig {
- [ok] registry: the bridge registry this bridge asks
    {"call": "0x24ac12f0593c67abde37ea05c42039cdcaf66da3", "fn": "bridgeRegistry()(address)", "is": "0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2"}
    found: 0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2
- [ok] not-paused: withdrawals are not paused
    {"call": "0x24ac12f0593c67abde37ea05c42039cdcaf66da3", "fn": "isPaused()(bool)", "is": false}
    found: False
- [ok] threshold: the power threshold is 80
    {"call": "0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2", "fn": "consensusPowerThreshold()(uint256)", "is": 80}
    found: 80
- [ok] v-valid: 0xb1c2… is a valid validator
    {"call": "0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2", "fn": "validValidator(address)(bool)", "args": ["0xb1c20e3d123e5e58e80e3256eba28c3369afbeb5"], "is": true}
    found: True
- [ok] v-power: that validator alone has power 80, the whole threshold
    {"call": "0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2", "fn": "getPower(address)(uint256)", "args": ["0xb1c20e3d123e5e58e80e3256eba28c3369afbeb5"], "is": 80}
    found: 80
- [ok] v-code: the validator's account has no code today
    {"code": "0xb1c20e3d123e5e58e80e3256eba28c3369afbeb5", "is": "empty"}
    found: empty, 0 bytes
- [ok] multisig: the registry's admin key
    {"call": "0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2", "fn": "getMultisig()(address)", "is": "0xce68a565c0f46c99ba5596cf369ddea741b677a5"}
    found: 0xce68a565c0f46c99ba5596cf369ddea741b677a5
- [ok] ms-live: the admin key's account has sent transactions and is live
    {"nonce": "0xce68a565c0f46c99ba5596cf369ddea741b677a5", "min": 21}
    found: 21
- [ok] rotate: modifyValidators succeeds when the admin key calls it
    {"call": "0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2", "data": "0x761c91c1000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b1c20e3d123e5e58e80e3256eba28c3369afbeb500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000050", "from": "0xce68a565c0f46c99ba5596cf369ddea741b677a5", "is": "0x"}
    found: 0x
- [ok] rotate-guard: anyone else, the validator included, cannot change the validators
    {"call": "0x3b6ccb19e46c7a1d27f32c64ba746833e01b84f2", "data": "0x761c91c1000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b1c20e3d123e5e58e80e3256eba28c3369afbeb500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000050", "from": "0xb1c20e3d123e5e58e80e3256eba28c3369afbeb5", "reverts_with": "Multisig required"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Multisig required', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000)
- [ok] tx: a successful syncWithdraw to this bridge
    {"tx": "0xd60285592b0e5ab2095a45c56d20995afccb0794b7e8fb56c0074a51f0f7b64a", "to": "0x24ac12f0593c67abde37ea05c42039cdcaf66da3", "ok": true}
    found: block 20,338,299, to 0x24ac12f0593c67abde37ea05c42039cdcaf66da3, succeeded
- [ok] balance: the bridge holds 0.0041 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x24ac12f0593c67abde37ea05c42039cdcaf66da3"], "is": 4100000000000000}
    found: 4100000000000000
