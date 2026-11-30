[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
PaymentChannels notary key must be replaced before taking real code

Contract: PaymentChannels 0xd60eea947aae39e507430b30ce11f142304d9cb1
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $6,594, users' and the operator's
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xd60eea947aae39e507430b30ce11f142304d9cb1#code)

Why this severity: Breaks only if the notary moves its own account to real code; the operator can replace the key first.

What happens: Stake settlements, unstakes, claims and reserve settlements each need one notary's ECDSA signature; one key fills all three notary roles. If that account takes real code, these stop until the operator sets a new key; an EIP-7702 delegation keeps working.

What the team can do: Before the notary account takes real code, set a new notary key and have it re-sign the commitments still held.

Evidence:
- [settleStakeCommitments, claim and settleReserveCommitments](https://etherscan.io/address/0xd60eea947aae39e507430b30ce11f142304d9cb1#code) require the recovered signer to equal the stored notary.
- [setStakeNotaryAddress, setClaimNotaryAddress, setReserveNotaryAddress](https://etherscan.io/address/0xd60eea947aae39e507430b30ce11f142304d9cb1#code) let the operator replace them.
