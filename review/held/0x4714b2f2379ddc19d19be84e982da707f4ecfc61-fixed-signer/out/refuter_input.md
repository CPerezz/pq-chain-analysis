# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Bid escrow's fixed signer must settle bids before taking real code

Contract: unnamed 0x4714b2f2379ddc19d19be84e982da707f4ecfc61
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $8, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xab09d187056cfe698f4a49e464a56a53c34a9420758fc035e6f31d1f91726d19.sol)

Why this severity: Breaks only if the signer moves its own account to real code; the signer is fixed in the code.

What happens: Bidders deposit ETH with makeBid, and it leaves only by cancelBid or claimBid; all three need an ECDSA signature of a signer written into the code. If that account takes real code, the deposits stay locked; an EIP-7702 delegation keeps working.

What the team can do: Sign the cancel or claim of every open bid before moving the signer account to real code; an EIP-7702 delegation keeps working.

Evidence:
- The [bytecode](https://etherscan.io/address/0x4714b2f2379ddc19d19be84e982da707f4ecfc61#code) compares the recovered address with the constant 0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b and reverts with bad-signature.

# Sentences of What happens

- what-1: Bidders deposit ETH with makeBid, and it leaves only by cancelBid or claimBid; all three need an ECDSA signature of a signer written into the code.  (checks: sigcmp, badsig, sel-make, sel-cancel, sel-claim)
- what-2: If that account takes real code, the deposits stay locked; an EIP-7702 delegation keeps working.  (checks: sigcmp, owner)

# Other parts and their checks

- evidence-1: checks sigcmp, badsig
- justification: checks sigcmp, owner, signer
- action: checks owner, signer
- whose (users): checks sel-make, bid0, bid1, bid2, bid3
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] sigcmp: the recovered address is compared with a constant signer
    {"bytecode": "0x4714b2f2379ddc19d19be84e982da707f4ecfc61", "has": "7351d87492c2fef5a0edf6e23208d9a02c61b0d08b14"}
    found: present in 3,794 bytes
- [ok] badsig: the code reverts with bad-signature
    {"bytecode": "0x4714b2f2379ddc19d19be84e982da707f4ecfc61", "has": "6261642d7369676e6174757265"}
    found: present in 3,794 bytes
- [ok] sel-make: the function selector is in the dispatcher
    {"bytecode": "0x4714b2f2379ddc19d19be84e982da707f4ecfc61", "has": "63912f6e36"}
    found: present in 3,794 bytes
- [ok] sel-cancel: the function selector is in the dispatcher
    {"bytecode": "0x4714b2f2379ddc19d19be84e982da707f4ecfc61", "has": "6351ae257c"}
    found: present in 3,794 bytes
- [ok] sel-claim: the function selector is in the dispatcher
    {"bytecode": "0x4714b2f2379ddc19d19be84e982da707f4ecfc61", "has": "63f1706a92"}
    found: present in 3,794 bytes
- [ok] owner: the owner is the same address as the fixed signer
    {"call": "0x4714b2f2379ddc19d19be84e982da707f4ecfc61", "fn": "owner()(address)", "args": [], "is": "0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b"}
    found: 0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b
- [ok] signer: the signer has no code at the block
    {"code": "0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b", "is": "empty"}
    found: empty, 0 bytes
- [ok] bid0: bid 5 is open (reserved)
    {"storage": "0x4714b2f2379ddc19d19be84e982da707f4ecfc61", "slot": "0xb98b78633099fa36ed8b8680c4f8092689e1e04080eb9cbb077ca38a14d7e384", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] bid1: bid 6 is open (reserved)
    {"storage": "0x4714b2f2379ddc19d19be84e982da707f4ecfc61", "slot": "0x59dd4b18488d12f51eda69757a0ed42a2010c14b564330cc74a06895e60c077b", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] bid2: bid 10 is open (reserved)
    {"storage": "0x4714b2f2379ddc19d19be84e982da707f4ecfc61", "slot": "0xd3604db978f6137b0d18816b77b2ce810487a3af08a922e0b184963be5f3adfc", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] bid3: bid 11 is open (reserved)
    {"storage": "0x4714b2f2379ddc19d19be84e982da707f4ecfc61", "slot": "0xab9952baf6478d8cfb7253ce86a6c53a7b7549582c76210b1581ae682b7e556f", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
