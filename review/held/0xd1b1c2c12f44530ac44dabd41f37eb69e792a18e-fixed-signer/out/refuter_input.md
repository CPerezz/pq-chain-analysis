# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Bid escrow signer must release open bids before its account takes real code

Contract: unnamed 0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $14, users' funds
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e#code)

Why this severity: Works until the signer key, fixed in the code, moves its account to real code; the key holder can act first.

What happens: This bid escrow holds about 0.008 ETH and pays it out through cancelBid and claimBid, which require a signature recovered to one address fixed in the code. That address is also the owner and has no code today; once its account takes real code, no bid can leave. An EIP-7702 delegation keeps working.

What the team can do: Sign cancelBid or claimBid for every open bid before the fixed signer account moves to real code.

Evidence:
- The [contract code](https://etherscan.io/address/0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e#code) compares the recovered address with the constant 0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b.

# Sentences of What happens

- what-1: This bid escrow holds about 0.008 ETH and pays it out through cancelBid and claimBid, which require a signature recovered to one address fixed in the code.  (checks: bal, cancel, claim, cmp)
- what-2: That address is also the owner and has no code today; once its account takes real code, no bid can leave. An EIP-7702 delegation keeps working.  (checks: owner, signer, cmp)

# Other parts and their checks

- evidence-1: checks cmp
- justification: checks cmp, signer, owner
- action: checks signer, owner, cancel, claim
- whose (users): checks deposit
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] cmp: the recovered address is loaded and compared with the fixed constant
    {"bytecode": "0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e", "has": "5190507351d87492c2fef5a0edf6e23208d9a02c61b0d08b"}
    found: present in 6,665 bytes
- [ok] cancel: cancelBid takes a signature
    {"selector": "0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e", "fn": "cancelBid(uint64,bytes32,bytes32,uint8)"}
    found: 0x51ae257c present
- [ok] claim: claimBid takes a signature
    {"selector": "0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e", "fn": "claimBid(uint64,bytes32,bytes32,uint8)"}
    found: 0xf1706a92 present
- [ok] owner: the owner is the same key
    {"call": "0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e", "fn": "owner()(address)", "is": "0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b"}
    found: 0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b
- [ok] signer: the signer has no code today
    {"code": "0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b", "is": "empty"}
    found: empty, 0 bytes
- [ok] bal: the escrow holds about 0.008 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e"], "is": "8016613176194833"}
    found: 8016613176194833
- [ok] deposit: the ETH sent with a bid (CALLVALUE) is added to that bid's stored amount: the balance is bidders' deposits
    {"bytecode": "0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e", "has": "3481600101819055"}
    found: present in 6,665 bytes
