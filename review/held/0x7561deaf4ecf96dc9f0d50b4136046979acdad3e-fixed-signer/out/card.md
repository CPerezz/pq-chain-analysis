[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
A partner losing real-code signing costs stakers their bonus rate, not itself

Contract: unnamed 0x7561deaf4ecf96dc9f0d50b4136046979acdad3e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 225 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x2befa07f25a03a6aa7e5928a13a5df78428471bb8370130157070593d49503df.sol)

Why this severity: A partner's stored weight raises the staker's rate only while it still signs with ECDSA; the owner can replace it.

What happens: Staking AVINOC needs no signature and gets a base rate; a valid partner signature adds that partner's stored weight to the rate. A partner with real code can no longer raise that rate for new stakes; stakers lose the bonus. The owner can register a new partner key first.

What the team can do: Register a replacement partner key via the owner-only function (0xe0fdb1c0) before that partner's account takes real code.

Evidence:
- [Bytecode](https://etherscan.io/address/0x7561deaf4ecf96dc9f0d50b4136046979acdad3e#code): each signing partner's stored weight is summed, multiplied into the staking rate and divided by 1e18.
- [Bytecode](https://etherscan.io/address/0x7561deaf4ecf96dc9f0d50b4136046979acdad3e#code): the owner alone writes new partner entries into the same map the rate formula reads.
