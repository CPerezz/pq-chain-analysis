[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BVGS bag keys must rotate before their accounts take real code

Contract: unnamed 0x45d199cd85a607bafe25ee823188b48436c4f34c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $7, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x45d199cd85a607bafe25ee823188b48436c4f34c#code)

Why this severity: Breaks only if a bag key moves to real code; the bag owner and the current key can first rotate it.

What happens: This BVGS contract keeps assets in 13 bags, each with its own signing key. Withdrawing ETH needs the bag owner's call and an ECDSA signature by the bag's key. A key whose account takes real code can no longer sign; an EIP-7702 delegation keeps working.

What the team can do: Tell bag owners to rotate each bag's key with the key-rotation function before that key's account takes real code.

Evidence:
- The [contract code](https://etherscan.io/address/0x45d199cd85a607bafe25ee823188b48436c4f34c#code) recovers the signer with ECDSA and reverts with InvalidSignature unless it is the bag's stored key.
- The [contract code](https://etherscan.io/address/0x45d199cd85a607bafe25ee823188b48436c4f34c#code) has a function that stores a new key for a bag on its owner's call and its current key's signature.
- [A withdrawal from bag 1](https://etherscan.io/tx/0x23e36dad314683c19c6d18fdb8cf3e06dfb6cd29de0467759d62da2556dddaee) went through with a signature checked against the bag's key.
