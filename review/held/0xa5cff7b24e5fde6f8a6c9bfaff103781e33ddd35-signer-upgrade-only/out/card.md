[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
OMRedPackets' claim key can never be rotated: no upgrade role was granted

Contract: OMRedPackets 0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $35, users' funds
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35#code)

Why this severity: The claim signer is fixed in the code; replacing it needs an upgrade role nobody ever held.

What happens: A claimer gets a share of a wrapped red packet only with a signature from one fixed off-chain key. Replacing that key needs a contract upgrade, and no account was ever granted the role to do it. If that key's account takes real code, claims fail for good; senders can still reclaim unclaimed packets.

What the team can do: Tell senders of unclaimed packets to call retrieveFund before this signing key moves to a smart account.

Evidence:
- [_verifyClaimSignature](https://etherscan.io/address/0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35#code) recovers the claim signature and compares it with a hardcoded address.
- No account has DEFAULT_ADMIN_ROLE or UPGRADER_ROLE: [initialize](https://etherscan.io/address/0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35#code) was blocked by the constructor before it could run.
- [retrieveFund](https://etherscan.io/address/0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35#code) lets only the packet's own sender reclaim its unclaimed balance, no signature needed.
