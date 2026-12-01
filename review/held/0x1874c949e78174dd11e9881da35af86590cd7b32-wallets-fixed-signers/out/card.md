[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Old BitGo-style wallet locks its ETH if all three signers move to real code

Contract: unnamed 0x1874c949e78174dd11e9881da35af86590cd7b32
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $8,045, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x0fa9a1a09eca8137d3b60453ae3432448beb1e2234d6f9697657eb1824c37f9e.sol)

Why this severity: A migrated signer still approves by calling directly; funds lock only once all three signers have real code.

What happens: This wallet pays out when one of three fixed signers calls it directly and a second signer's ECDSA signature approves. A signer whose account takes real code can still call, but its signature is no longer recovered; an EIP-7702 delegation keeps working.

What the team can do: Have any signer move the funds to a wallet with changeable signers before all three signer accounts take real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x1874c949e78174dd11e9881da35af86590cd7b32) gates sends on the caller being a listed signer and checks a second signer's ECDSA signature, requiring it to differ from the caller.
- [The three signers](https://etherscan.io/address/0x1874c949e78174dd11e9881da35af86590cd7b32) hold no code; one has sent 48 transactions. The wallet holds 4.46 ETH.
