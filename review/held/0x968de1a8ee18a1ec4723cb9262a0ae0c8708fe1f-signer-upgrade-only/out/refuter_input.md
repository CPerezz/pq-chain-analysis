# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Unused plasma contract needs a plain-account operator key to sign blocks

Contract: unnamed 0x968de1a8ee18a1ec4723cb9262a0ae0c8708fe1f
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1,805, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x968de1a8ee18a1ec4723cb9262a0ae0c8708fe1f#code)

Why this severity: Breaks only if the operator's account takes real code; the owner can set another operator.

What happens: This plasma contract holds 1 ETH but has no deposit and no submitted block, so nothing can exit yet. Blocks need an operator's ECDSA signature; an operator whose account takes real code cannot submit them.

What the team can do: Set an operator with setOperator whose key stays a plain account, and replace it before it takes real code.

Evidence:
- [Block storage](https://etherscan.io/address/0xbde98bce4a4ca1f93c984388a00578b966a5bdb2#code) recovers the block signer and requires it to be an operator.

# Sentences of What happens

- what-1: This plasma contract holds 1 ETH but has no deposit and no submitted block, so nothing can exit yet.  (checks: bal, deps, blocks)
- what-2: Blocks need an operator's ECDSA signature; an operator whose account takes real code cannot submit them.  (checks: bsop, bsprefix)

# Other parts and their checks

- evidence-1: checks bsop, bsprefix
- justification: checks bsop, setop, slot7, ownercode
- action: checks setop, slot7, ownercode
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] fallback: unknown selectors go to the fixed delegate in slot 6
    {"bytecode": "0x968de1a8ee18a1ec4723cb9262a0ae0c8708fe1f", "has": "60066000905490610100"}
    found: present in 24,315 bytes
- [ok] slot7: the owner
    {"storage": "0x968de1a8ee18a1ec4723cb9262a0ae0c8708fe1f", "slot": "0x7", "is": "0x0000000000000000000000001f8ce8d75d59c4ccceb6fcf26a7a55a7ec1505b0"}
    found: 0x0000000000000000000000001f8ce8d75d59c4ccceb6fcf26a7a55a7ec1505b0
- [ok] ownercode: the owner is a plain account
    {"code": "0x1f8ce8d75d59c4ccceb6fcf26a7a55a7ec1505b0", "is": "empty"}
    found: empty, 0 bytes
- [ok] bsop: block submission looks up the recovered signer in the operator mapping
    {"bytecode": "0xbde98bce4a4ca1f93c984388a00578b966a5bdb2", "has": "600080600160008473ffffffffffffffffffffffffffffffffffffffff16"}
    found: present in 7,540 bytes
- [ok] bsprefix: block headers are signed as Ethereum signed messages
    {"bytecode": "0xbde98bce4a4ca1f93c984388a00578b966a5bdb2", "has": "19457468657265756d205369676e6564204d6573736167653a0a"}
    found: present in 7,540 bytes
- [ok] setop: the owner sets operators
    {"selector": "0x968de1a8ee18a1ec4723cb9262a0ae0c8708fe1f", "fn": "setOperator(address,uint256)"}
    found: 0x77754136 present
- [ok] blocks: 0 blocks submitted
    {"call": "0x968de1a8ee18a1ec4723cb9262a0ae0c8708fe1f", "fn": "lastBlockNumber()(uint256)", "is": 0}
    found: 0
- [ok] deps: 0 deposits
    {"call": "0x968de1a8ee18a1ec4723cb9262a0ae0c8708fe1f", "fn": "depositCounter()(uint256)", "is": 0}
    found: 0
- [ok] bal: ETH held
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x968de1a8ee18a1ec4723cb9262a0ae0c8708fe1f"], "is": "1000000000000000000"}
    found: 1000000000000000000
