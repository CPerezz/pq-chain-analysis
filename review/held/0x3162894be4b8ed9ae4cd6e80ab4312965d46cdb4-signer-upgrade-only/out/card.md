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
