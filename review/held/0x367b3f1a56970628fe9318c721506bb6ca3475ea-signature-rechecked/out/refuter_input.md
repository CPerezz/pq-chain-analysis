# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Robonomics liability: promisor must finalize before taking real code

Contract: RobotLiability 0x367b3f1a56970628fe9318c721506bb6ca3475ea · project robonomics
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $541, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x367b3f1a56970628fe9318c721506bb6ca3475ea#code)

Why this severity: Breaks only if the promisor moves its own account to real code; it can already withhold its result signature.

What happens: This liability holds 0.3 WETH and has not been finalized since 2018. Finalizing needs the stored promisor's ECDSA signature on the result; if that account takes real code, the liability can no longer be finalized.

What the team can do: Sign the result and have the lighthouse finalize this liability before moving the promisor account to real code.

Evidence:
- [The liability](https://etherscan.io/address/0x367b3f1a56970628fe9318c721506bb6ca3475ea#code) forwards every call to unverified code at 0x02b133a8, whose finalize recovers the result signer.

# Sentences of What happens

- what-1: This liability holds 0.3 WETH and has not been finalized since 2018.  (checks: weth, unfinal, cost)
- what-2: Finalizing needs the stored promisor's ECDSA signature on the result; if that account takes real code, the liability can no longer be finalized.  (checks: finsel, promisor, pcode)

# Other parts and their checks

- evidence-1: checks slot, fwd, finsel
- justification: checks finsel, promisor, unfinal
- action: checks finsel, promisor, lighthouse
- whose (users): checks promisee, weth
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode
- facts the author states beside the tool's: {"project": "robonomics", "proxy_of": "0x02b133a8daa10f1ce6e3a75dc93959c0cfbc7bc2"}

# The author's checks, as run

- [ok] slot: the library this liability delegates to
    {"storage": "0x367b3f1a56970628fe9318c721506bb6ca3475ea", "slot": "0xe", "is": "0x00000000000000000000000002b133a8daa10f1ce6e3a75dc93959c0cfbc7bc2"}
    found: 0x00000000000000000000000002b133a8daa10f1ce6e3a75dc93959c0cfbc7bc2
- [ok] fwd: every call runs the library's code
    {"source": "0x367b3f1a56970628fe9318c721506bb6ca3475ea", "file": "RobotLiability.sol", "lines": [545, 547], "has": "require(lib.delegatecall(msg.data));"}
    found: RobotLiability.sol lines 545-547: function() public { require(lib.delegatecall(msg.data)); }
- [ok] finsel: the library has finalize
    {"selector": "0x02b133a8daa10f1ce6e3a75dc93959c0cfbc7bc2", "fn": "finalize(bytes,bool,bytes,bool)"}
    found: 0xc5213e31 present
- [ok] promisor: the stored promisor
    {"call": "0x367b3f1a56970628fe9318c721506bb6ca3475ea", "fn": "promisor()(address)", "is": "0xf73724fe11598f413dbe1f33e5816bbd26ced028"}
    found: 0xf73724fe11598f413dbe1f33e5816bbd26ced028
- [ok] pcode: the promisor has no code today
    {"code": "0xf73724fe11598f413dbe1f33e5816bbd26ced028", "is": "empty"}
    found: empty, 0 bytes
- [ok] promisee: the promisee who paid the cost
    {"call": "0x367b3f1a56970628fe9318c721506bb6ca3475ea", "fn": "promisee()(address)", "is": "0x6efba8fb2ac5b6730729a972ec224426a287c3ad"}
    found: 0x6efba8fb2ac5b6730729a972ec224426a287c3ad
- [ok] lighthouse: the lighthouse that submits the result
    {"call": "0x367b3f1a56970628fe9318c721506bb6ca3475ea", "fn": "lighthouse()(address)", "is": "0xd06eda15582ce766000f0e88ef94e34217bf8fb7"}
    found: 0xd06eda15582ce766000f0e88ef94e34217bf8fb7
- [ok] unfinal: not finalized at the block
    {"call": "0x367b3f1a56970628fe9318c721506bb6ca3475ea", "fn": "isFinalized()(bool)", "is": "false"}
    found: False
- [ok] cost: the cost is 0.3 WETH
    {"call": "0x367b3f1a56970628fe9318c721506bb6ca3475ea", "fn": "cost()(uint256)", "is": "300000000000000000"}
    found: 300000000000000000
- [ok] weth: the liability holds 0.3 WETH
    {"call": "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2", "fn": "balanceOf(address)(uint256)", "args": ["0x367b3f1a56970628fe9318c721506bb6ca3475ea"], "is": "300000000000000000"}
    found: 300000000000000000
