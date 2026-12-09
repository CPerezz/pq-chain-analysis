# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Bot contract's signatures stop if its key's account takes real code

Contract: unnamed 0x8a2eb0a3736518bf4879639735b7207c9bb36711
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x8a2eb0a3736518bf4879639735b7207c9bb36711#code)

Why this severity: Breaks only if the one key moves to real code; that key can still act by calling the contract directly.

What happens: This contract answers signature checks for itself only when one key fixed in its code signed, recovered with ECDSA. If that key's account takes real code, the signed path stops; an EIP-7702 delegation keeps working, and the key can still call the contract directly.

What the team can do: (left empty)

Evidence:
- The [bytecode](https://etherscan.io/address/0x8a2eb0a3736518bf4879639735b7207c9bb36711#code) recovers the signer and compares it with a constant address; the same address alone may call the contract directly.

# Sentences of What happens

- what-1: This contract answers signature checks for itself only when one key fixed in its code signed, recovered with ECDSA.  (checks: sel1271, rec)
- what-2: If that key's account takes real code, the signed path stops; an EIP-7702 delegation keeps working, and the key can still call the contract directly.  (checks: rec, direct, signer)

# Other parts and their checks

- evidence-1: checks rec, direct
- justification: checks rec, direct
- whose (operator): checks direct, bal
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] sel1271: the contract has isValidSignature(bytes32,bytes)
    {"selector": "0x8a2eb0a3736518bf4879639735b7207c9bb36711", "fn": "isValidSignature(bytes32,bytes)"}
    found: 0x1626ba7e present
- [ok] rec: the ecrecover precompile is called with all gas and its result compared with a constant key before returning the ERC-1271 magic value
    {"bytecode": "0x8a2eb0a3736518bf4879639735b7207c9bb36711", "has": "60208460808360015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b218451141561013a57630b135d3f60e11b"}
    found: present in 351 bytes
- [ok] direct: the delegatecall function is open to a direct call by the same constant key
    {"bytecode": "0x8a2eb0a3736518bf4879639735b7207c9bb36711", "has": "6100723373ad7149152a65e6ec97add7b1b1f917dcafcf9b211461014d565b"}
    found: present in 351 bytes
- [ok] signer: the key's account holds an EIP-7702 delegation, which still recovers
    {"code": "0xad7149152a65e6ec97add7b1b1f917dcafcf9b21", "is": "delegation", "target": "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"}
    found: delegation, 23 bytes, delegated to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b
- [ok] bal: the contract holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x8a2eb0a3736518bf4879639735b7207c9bb36711"], "is": "0"}
    found: 0
