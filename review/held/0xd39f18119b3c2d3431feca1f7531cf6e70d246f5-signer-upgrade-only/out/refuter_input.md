# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Bot contract's signatures stop if its key's account takes real code

Contract: unnamed 0xd39f18119b3c2d3431feca1f7531cf6e70d246f5
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0xd39f18119b3c2d3431feca1f7531cf6e70d246f5#code)

Why this severity: Breaks only if the one key moves to real code; that key can still act by calling the contract directly.

What happens: This unverified bot contract answers ERC-1271 checks by recovering the signer and comparing it with one address in its code. If that key's account takes real code, its signatures stop counting; a 7702 delegation keeps working, and the key can still call the contract directly.

What the team can do: Act through direct calls from the key instead of signatures before moving the key's account to real code.

Evidence:
- The [bytecode](https://etherscan.io/address/0xd39f18119b3c2d3431feca1f7531cf6e70d246f5#code) recovers the signer and compares it with a constant address; the same address alone may call the contract directly.

# Sentences of What happens

- what-1: This unverified bot contract answers ERC-1271 checks by recovering the signer and comparing it with one address in its code.  (checks: erc1271, recover)
- what-2: If that key's account takes real code, its signatures stop counting; a 7702 delegation keeps working, and the key can still call the contract directly.  (checks: signer-code, recover, direct-delegatecall, direct-destroy)

# Other parts and their checks

- evidence-1: checks recover, erc1271, direct-delegatecall
- justification: checks recover, direct-delegatecall
- action: checks direct-delegatecall
- whose (operator): checks owner-direct
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] erc1271: the contract answers ERC-1271 signature checks
    {"selector": "0xd39f18119b3c2d3431feca1f7531cf6e70d246f5", "fn": "isValidSignature(bytes32,bytes)"}
    found: 0x1626ba7e present
- [ok] recover: the code calls the ecrecover precompile with all gas and compares the result with the constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21
    {"bytecode": "0xd39f18119b3c2d3431feca1f7531cf6e70d246f5", "has": "60015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b2186511415"}
    found: present in 3,464 bytes
- [ok] owner-direct: the same constant key gates the contract's direct calls, so it is the operator's
    {"bytecode": "0xd39f18119b3c2d3431feca1f7531cf6e70d246f5", "has": "3373ad7149152a65e6ec97add7b1b1f917dcafcf9b2114"}
    found: present in 3,464 bytes
- [ok] signer-code: the signer key holds an EIP-7702 delegation, not real code
    {"code": "0xad7149152a65e6ec97add7b1b1f917dcafcf9b21", "is": "delegation"}
    found: delegation, 23 bytes, delegated to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b
- [ok] key-deleg: the key holds an EIP-7702 delegation
    {"code": "0xad7149152a65e6ec97add7b1b1f917dcafcf9b21", "is": "delegation"}
    found: delegation, 23 bytes, delegated to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b
- [ok] direct-delegatecall: CALLER == the key gates a DELEGATECALL to an address taken from the calldata
    {"bytecode": "0xd39f18119b3c2d3431feca1f7531cf6e70d246f5", "has": "3373ad7149152a65e6ec97add7b1b1f917dcafcf9b21146104c3565b60171936018060188537838482868660401c6001600160a01b03165af4"}
    found: present in 3,464 bytes
- [ok] direct-destroy: CALLER == the key gates SELFDESTRUCT to the caller
    {"bytecode": "0xd39f18119b3c2d3431feca1f7531cf6e70d246f5", "has": "3373ad7149152a65e6ec97add7b1b1f917dcafcf9b21146104c3565b33ff"}
    found: present in 3,464 bytes
