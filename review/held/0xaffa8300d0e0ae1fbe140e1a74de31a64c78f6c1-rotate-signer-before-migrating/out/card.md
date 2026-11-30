[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
PaymentChannels notary keys must be replaced before taking real code

Contract: PaymentChannels 0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $100,463, users' and the operator's
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1#code)

Why this severity: Breaks only if a notary moves its own account to real code; the operator can replace either key first.

What happens: Every stake settlement and unstake needs the stake notary's ECDSA signature, and every claim the claim notary's. If a notary account takes real code, these stop until the operator sets a new key; an EIP-7702 delegation keeps working.

What the team can do: Before a notary account takes real code, set a new notary key and have it re-sign the commitments still held.

Evidence:
- [settleStakeCommitments and settleClaim](https://etherscan.io/address/0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1#code) require the recovered signer to equal the stored notary.
- [setStakeNotaryAddress and setClaimNotaryAddress](https://etherscan.io/address/0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1#code) let the operator, an account without code, replace them.
