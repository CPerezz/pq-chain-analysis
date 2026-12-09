# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Contract's signatures stop if its key's account takes real code

Contract: unnamed 0x3162894be4b8ed9ae4cd6e80ab4312965d46cdb4
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x3162894be4b8ed9ae4cd6e80ab4312965d46cdb4#code)

Why this severity: Breaks only if the one key moves to real code; that key can still act by calling the contract directly.

What happens: This contract answers signature checks (ERC-1271) for itself by recovering the signer with ECDSA and comparing it with one key written in its code. If that key's account takes real code, no signature validates, and the key can still call the contract directly; its EIP-7702 delegation keeps working.

What the team can do: Act through direct calls from the key instead of signatures before moving the key's account to real code.

Evidence:
- The [bytecode](https://etherscan.io/address/0x3162894be4b8ed9ae4cd6e80ab4312965d46cdb4#code) of isValidSignature recovers the signer and compares it with a constant address.

# Sentences of What happens

- what-1: This contract answers signature checks (ERC-1271) for itself by recovering the signer with ECDSA and comparing it with one key written in its code.  (checks: selector1271, verify)
- what-2: If that key's account takes real code, no signature validates, and the key can still call the contract directly; its EIP-7702 delegation keeps working.  (checks: verify, signer, direct-key-call, direct-selector)

# Other parts and their checks

- evidence-1: checks selector1271, verify
- justification: checks verify, direct-key-call, direct-selector
- action: checks direct-key-call, direct-selector
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] selector1271: the code has an isValidSignature(bytes32,bytes) function, the ERC-1271 entry point
    {"selector": "0x3162894be4b8ed9ae4cd6e80ab4312965d46cdb4", "fn": "isValidSignature(bytes32,bytes)"}
    found: 0x1626ba7e present
- [ok] verify: isValidSignature calls the ecrecover precompile with all remaining gas and compares the result with the constant key 0xad71…9b21
    {"bytecode": "0x3162894be4b8ed9ae4cd6e80ab4312965d46cdb4", "has": "60015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b2181511461011b"}
    found: present in 5,011 bytes
- [ok] signer: the fixed key's account holds an EIP-7702 delegation, not real code, at the block
    {"code": "0xad7149152a65e6ec97add7b1b1f917dcafcf9b21", "is": "delegation"}
    found: delegation, 23 bytes, delegated to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b
- [ok] direct-key-call: a code path compares CALLER with the constant key 0xad71...9b21 before its delegatecall
    {"bytecode": "0x3162894be4b8ed9ae4cd6e80ab4312965d46cdb4", "has": "3373ad7149152a65e6ec97add7b1b1f917dcafcf9b21146102fb"}
    found: present in 5,011 bytes
- [ok] direct-selector: the dispatcher compares the selector with 0xc89e4361 and jumps to the CALLER-gated delegatecall
    {"bytecode": "0x3162894be4b8ed9ae4cd6e80ab4312965d46cdb4", "has": "63c89e43611461026a"}
    found: present in 5,011 bytes
