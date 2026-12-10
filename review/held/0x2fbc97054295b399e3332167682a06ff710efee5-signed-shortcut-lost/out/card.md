[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
DEED token holders lose permit if their accounts take real code

Contract: unnamed 0x2fbc97054295b399e3332167682a06ff710efee5
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 202 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x2fbc97054295b399e3332167682a06ff710efee5#code)

Why this severity: Only the signed permit stops for a holder with real code; that holder can still call approve directly.

What happens: This DEED token lets a holder grant an allowance by an ECDSA-signed permit that anyone submits. If the holder's account takes real code, that signature stops counting; an EIP-7702 delegation keeps working. The holder can still call approve directly.

What the team can do: Tell DEED holders to call approve directly, not permit, once their accounts take real code.

Evidence:
- [permit](https://etherscan.io/address/0x2fbc97054295b399e3332167682a06ff710efee5#code) recovers the signer with ECDSA and reverts unless it is the owner named in the call.
- [approve](https://etherscan.io/address/0x2fbc97054295b399e3332167682a06ff710efee5#code) sets the same allowance for the caller with no signature.
