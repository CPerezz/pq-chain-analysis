[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Smart-account admins must add a new key before moving to real code

Contract: unnamed 0xcfcc4fc4ba326439a3248ae1eef0745106a4542c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xcfcc4fc4ba326439a3248ae1eef0745106a4542c#code)

Why this severity: An account admin that takes real code stops counting here; it can first add a new admin key to its account.

What happens: Relayers issue and redeem Set tokens here for smart accounts, each call ECDSA-signed by an admin of the account. An admin whose account takes real code stops counting; an EIP-7702 delegation keeps working. It is live for any Set token whose NAV issuance module is on; EmberBTCQuant left that module.

What the team can do: (left empty)

Evidence:
- [A signed issue](https://etherscan.io/tx/0x23cc01ba47e3d13fbcd0f9bb077250642378cc690cc7b3b53fb64123c89133b5) minted EmberBTCQuant; with one signature byte changed it now reverts as not the account's admin.
- [The code](https://etherscan.io/address/0xcfcc4fc4ba326439a3248ae1eef0745106a4542c#code) recovers the signer with ECDSA and asks the account isWhitelistAdmin; it has no ERC-1271 path.
- [ICA - ETH SMARTHODLING](https://etherscan.io/address/0x6d98808e46f47164e644900bbbe5458046f570b4) still has that module on, and a signed issue of it for the smart account runs at the block.
