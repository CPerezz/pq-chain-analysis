[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Trading contract's signatures stop if its key's account takes real code

Contract: unnamed 0x18012cc70182d2416194e1cb1fcd3c4543b50135
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x18012cc70182d2416194e1cb1fcd3c4543b50135#code)

Why this severity: Breaks only if the one key moves to real code; that key can still act by calling the contract directly.

What happens: This trading contract answers signature checks by recovering the signer with ECDSA and accepting only one address written into its code. That address also runs the contract by direct calls. If its account takes real code, its signatures stop counting and the direct calls still work.

What the team can do: Act through direct calls from the key instead of signatures before moving the key's account to real code.

Evidence:
- [Bytecode](https://etherscan.io/address/0x18012cc70182d2416194e1cb1fcd3c4543b50135#code): isValidSignature recovers with ECDSA and compares the result with the constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21.
