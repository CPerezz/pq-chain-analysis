[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Pearl bridge attesters must be replaced before moving to real code

Contract: BridgeController 0xa6571b73489d4ebfa269a107208665df7c80aef5 · deployed by PearlBridge Bridged WPRL (Ethereum): Deployer
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 4,264 transactions in 90 days
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xf73ed14e53c834ad06353b44be3dbcac74d96620#code)

Why this severity: Works until two attesters move to real code; the admin can grant the role to new keys first.

What happens: This bridge mints wrapped Pearl when at least two of its three attesters sign the mint with ECDSA. An attester whose account takes real code stops counting, while an EIP-7702 delegation keeps working; if two attesters move, mints stop until the admin grants the role to new keys.

What the team can do: Grant the attester role to a new key and revoke the old one before an attester moves its account to real code.

Evidence:
- [executeMint](https://etherscan.io/address/0xf73ed14e53c834ad06353b44be3dbcac74d96620#code) recovers each signature with ECDSA, requires the attester role, and needs at least the threshold, 2.
- The [admin](https://etherscan.io/address/0xc07c5b10fa35c0db94ab47484b9f667b7b649762), a contract with a one-day minimum delay, can grant and revoke the attester role.
- A [real mint](https://etherscan.io/tx/0x88e523dc1ebcd19235da058ef694a34f92e4ea697c68920fb63ab1023b9b6663) still succeeds under the change, and reverts once one of its signing attesters has real code.
