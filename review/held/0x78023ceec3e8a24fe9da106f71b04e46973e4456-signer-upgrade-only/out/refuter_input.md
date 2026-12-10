# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Contract stops approving signatures if its fixed key moves to real code

Contract: unnamed 0x78023ceec3e8a24fe9da106f71b04e46973e4456
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x78023ceec3e8a24fe9da106f71b04e46973e4456#code)

Why this severity: Works until the key's account takes real code; the key is written into the code, so only a new deployment replaces it.

What happens: This contract approves a hash (ERC-1271) only when an ECDSA signature recovers one key written into its code. If that key's account takes real code, approvals fail; the key can still act here by direct call, and its EIP-7702 delegation keeps working. It holds no ETH at the block.

What the team can do: Act through the key's direct call, or deploy a contract that asks it through ERC-1271, before the key's account takes real code.

Evidence:
- [isValidSignature](https://etherscan.io/address/0x78023ceec3e8a24fe9da106f71b04e46973e4456#code) recovers the signature with ecrecover and approves only for one key fixed in the code.
- [The key's account](https://etherscan.io/address/0xad7149152a65e6ec97add7b1b1f917dcafcf9b21) holds an EIP-7702 delegation, not real code, at the block.

# Sentences of What happens

- what-1: This contract approves a hash (ERC-1271) only when an ECDSA signature recovers one key written into its code.  (checks: sel1271, rec65, rec64, magic)
- what-2: If that key's account takes real code, approvals fail; the key can still act here by direct call, and its EIP-7702 delegation keeps working.  (checks: rec65, rec64, noproxy, keydeleg, dcall)
- what-3: It holds no ETH at the block.  (checks: eth)

# Other parts and their checks

- evidence-1: checks sel1271, rec65, rec64, magic
- evidence-2: checks keydeleg, keynonce
- justification: checks rec65, rec64, noproxy
- action: checks rec65, dcall
- whose (operator): checks kill, dcall
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] sel1271: the dispatcher routes isValidSignature(bytes32,bytes) (0x1626ba7e) to offset 0x387
    {"bytecode": "0x78023ceec3e8a24fe9da106f71b04e46973e4456", "has": "631626ba7e811461038757"}
    found: present in 4,535 bytes
- [ok] rec65: the 65-byte branch calls the ecrecover precompile with all gas and compares the result with the constant key 0xad71...9b21
    {"bytecode": "0x78023ceec3e8a24fe9da106f71b04e46973e4456", "has": "808460015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b21865114"}
    found: present in 4,535 bytes
- [ok] rec64: the 64-byte branch does the same recovery and comparison with the same constant key
    {"bytecode": "0x78023ceec3e8a24fe9da106f71b04e46973e4456", "has": "808560015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b21875114"}
    found: present in 4,535 bytes
- [ok] magic: on a match it returns 0x0b135d3f shifted left by one bit, the ERC-1271 magic value 0x1626ba7e
    {"bytecode": "0x78023ceec3e8a24fe9da106f71b04e46973e4456", "has": "630b135d3f60e11b8252602082f3"}
    found: present in 4,535 bytes
- [ok] noproxy: the EIP-1967 implementation slot is empty: the address runs its own code, in which the key is a constant
    {"storage": "0x78023ceec3e8a24fe9da106f71b04e46973e4456", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] kill: only the key's address can call the SELFDESTRUCT function, which sends the balance to that caller
    {"bytecode": "0x78023ceec3e8a24fe9da106f71b04e46973e4456", "has": "5b6101013373ad7149152a65e6ec97add7b1b1f917dcafcf9b21146104c6565b33ff"}
    found: present in 4,535 bytes
- [ok] dcall: only the key's address can call the function that delegate-calls an address given in calldata
    {"bytecode": "0x78023ceec3e8a24fe9da106f71b04e46973e4456", "has": "5b6101ec3373ad7149152a65e6ec97add7b1b1f917dcafcf9b21146104c6565b60171936018060188537838482868660401c6001600160a01b03165af4"}
    found: present in 4,535 bytes
- [ok] keydeleg: the key's account holds an EIP-7702 delegation, not real code
    {"code": "0xad7149152a65e6ec97add7b1b1f917dcafcf9b21", "is": "delegation", "target": "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"}
    found: delegation, 23 bytes, delegated to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b
- [ok] keynonce: the key's account has sent 16,957 transactions: it is a live key
    {"nonce": "0xad7149152a65e6ec97add7b1b1f917dcafcf9b21", "min": 16957}
    found: 16957
- [ok] eth: the contract holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x78023ceec3e8a24fe9da106f71b04e46973e4456"], "is": "0"}
    found: 0
