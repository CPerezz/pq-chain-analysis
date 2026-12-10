[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Owner-signed actions fail once the signing owner's account takes real code

Contract: unnamed 0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 14,537 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7#code)

Why this severity: Signed actions stop when the signing owner moves to real code; an owner can replace that key first.

What happens: This contract runs an action signed by one of its owner keys, recovered with ECDSA and checked against its owner list with a rising nonce. Its signing owner key has signed such actions in recent transactions; if that account moves to real code, they revert. An EIP-7702 delegation keeps working.

What the team can do: Add a new owner key with addOwner and remove the old one before moving a signing owner's account to real code.

Evidence:
- In [this transaction](https://etherscan.io/tx/0x5332639114deb1fb207228b255a08f74d2eb509db0ff8c265e3593ee3b0b97af) an owner-signed step recovers 0x33e5…9f53; with real code at that address the transaction reverts.
- The [contract's code](https://etherscan.io/address/0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7#code) is unverified; it accepts the recovered signer only if it is in the owner list, and has no ERC-1271 check.
