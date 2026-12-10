[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
FLY reward claims stop for good if the voucher signer's account takes real code

Contract: FLYMinterVoucher 0x1109e476ee25ce6e0838e331df3e23e7ae4af443 · project metaero
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x1109e476ee25ce6e0838e331df3e23e7ae4af443#code)

Why this severity: Breaks only if the signer's account takes real code; the key is fixed in the code. Claims are blocked at this block.

What happens: This minter mints FLY to a Pilot NFT holder who shows a voucher signed by one key fixed in its code. Claims fail today: it lacks FLY's minter role and does not own Pilot; the signer's account controls both. If that account takes real code, claims fail for good; an EIP-7702 delegation keeps working.

What the team can do: Deploy a new minter with a new signer before moving the signer's account to real code.

Evidence:
- [claim](https://etherscan.io/address/0x1109e476ee25ce6e0838e331df3e23e7ae4af443#code) mints only for a voucher whose ECDSA signer equals the signer set once at deployment.
- At this block the minter lacks [FLY](https://etherscan.io/token/0x045fbcd8b31ca40f60f0535040cef485025c18f6)'s minter role; the signer account is FLY's admin and Pilot's owner.
