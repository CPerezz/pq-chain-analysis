[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Salty.io Airdrop 2 sign-ups stop if the fixed signer's account takes real code

Contract: BootstrapBallot 0x1be728c969142beea30201a609df9f3fa4caeef0 · project salty-io
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x1be728c969142beea30201a609df9f3fa4caeef0#code)

Why this severity: Nothing breaks unless the one signer key, fixed in the code, moves to real code; it can finish first.

What happens: This ballot adds wallets to Salty.io's Airdrop 2, which holds 3 million SALT, only with a signature from one key fixed in its code. Airdrop 2's claims are not open yet. If that key's account takes real code, no new wallet can be added; an EIP-7702 delegation keeps working.

What the team can do: Authorize every remaining Airdrop 2 wallet, or open its claims, before moving the airdrop signer's account to real code.

Evidence:
- [authorizeAirdrop2](https://etherscan.io/address/0x1be728c969142beea30201a609df9f3fa4caeef0#code) requires a signature that recovers to a constant signer before it authorizes the caller in Airdrop 2.
- [Airdrop 2](https://etherscan.io/address/0x6aa7751a2d83c37ae38aeade340296d612c5f1ed#code) accepts new wallets only from this ballot and only until claiming starts, which it has not.
