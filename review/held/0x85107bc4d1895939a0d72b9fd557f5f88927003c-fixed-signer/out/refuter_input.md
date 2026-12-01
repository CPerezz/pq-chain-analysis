# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Bid escrow's fixed signer must settle bids before taking real code

Contract: unnamed 0x85107bc4d1895939a0d72b9fd557f5f88927003c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $9, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xf387c3eaefe3c392824e9961110ebd182652ce28c6431e4e6aee1370fafc335d.sol)

Why this severity: Breaks only if the signer moves its own account to real code; the signer is fixed in the code.

What happens: This bid escrow pays out ETH or tokens only after an ECDSA signature that recovers to a signer address written into its code. If that account takes real code, no payout is accepted and nothing else moves the funds; an EIP-7702 delegation keeps working.

What the team can do: Sign the release of every open bid before moving the signer account to real code; an EIP-7702 delegation keeps working.

Evidence:
- The [bytecode](https://etherscan.io/address/0x85107bc4d1895939a0d72b9fd557f5f88927003c#code) compares the recovered address with the constant 0x3ab9e9c755476e6b560330e732fd3457a295a04f and reverts with bad-signature.

# Sentences of What happens

- what-1: This bid escrow pays out ETH or tokens only after an ECDSA signature that recovers to a signer address written into its code.  (checks: sigcmp, badsig)
- what-2: If that account takes real code, no payout is accepted and nothing else moves the funds; an EIP-7702 delegation keeps working.  (checks: sigcmp, owner)

# Other parts and their checks

- evidence-1: checks sigcmp, badsig
- justification: checks sigcmp, owner, signer
- action: checks owner, signer
- whose (users): checks deposit, bid0, bid1
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] sigcmp: the signer is a constant in the code
    {"bytecode": "0x85107bc4d1895939a0d72b9fd557f5f88927003c", "has": "733ab9e9c755476e6b560330e732fd3457a295a04f73ffffffffffffffffffffffffffffffffffffffff16"}
    found: present in 10,221 bytes
- [ok] badsig: the code reverts with bad-signature
    {"bytecode": "0x85107bc4d1895939a0d72b9fd557f5f88927003c", "has": "6261642d7369676e6174757265"}
    found: present in 10,221 bytes
- [ok] owner: the owner is the same address as the fixed signer
    {"call": "0x85107bc4d1895939a0d72b9fd557f5f88927003c", "fn": "owner()(address)", "args": [], "is": "0x3ab9e9c755476e6b560330e732fd3457a295a04f"}
    found: 0x3ab9e9c755476e6b560330e732fd3457a295a04f
- [ok] signer: the signer has no code at the block
    {"code": "0x3ab9e9c755476e6b560330e732fd3457a295a04f", "is": "empty"}
    found: empty, 0 bytes
- [ok] deposit: the ETH sent with a bid (CALLVALUE) is added to that bid's stored amount: the balance is bidders' deposits
    {"bytecode": "0x85107bc4d1895939a0d72b9fd557f5f88927003c", "has": "3481600101819055"}
    found: present in 10,221 bytes
- [ok] bid0: bid 534 is open (reserved)
    {"storage": "0x85107bc4d1895939a0d72b9fd557f5f88927003c", "slot": "0x14f494c65b48b2269e6f5785daed2174329ff45233af29f1ab57a83ec298b661", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] bid1: bid 535 is open (reserved)
    {"storage": "0x85107bc4d1895939a0d72b9fd557f5f88927003c", "slot": "0x6fb82ae3a889cf4e8d2c22a8349342b87eb518f9f05e15ad60fe6991d6c420cf", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
