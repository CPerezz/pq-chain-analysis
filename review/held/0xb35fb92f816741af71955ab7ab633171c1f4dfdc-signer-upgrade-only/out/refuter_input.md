# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Contract's signatures stop if a signer's account takes real code

Contract: unnamed 0xb35fb92f816741af71955ab7ab633171c1f4dfdc
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xb35fb92f816741af71955ab7ab633171c1f4dfdc#code)

Why this severity: Breaks only if a signer moves to real code; each signer can still act by calling the contract directly.

What happens: This contract answers ERC-1271 signature checks by recovering an ECDSA signature and accepting it from one of three addresses written into its code. A signer whose account takes real code stops counting, and can still act by calling the contract directly; an EIP-7702 delegation keeps working.

What the team can do: Act through direct calls from the signer accounts instead of signatures before moving any of them to real code.

Evidence:
- The [code](https://etherscan.io/address/0xb35fb92f816741af71955ab7ab633171c1f4dfdc#code) recovers the signer with all gas and compares it with three constant addresses.

# Sentences of What happens

- what-1: This contract answers ERC-1271 signature checks by recovering an ECDSA signature and accepting it from one of three addresses written into its code.  (checks: erc1271, rec, k1, k2, k3)
- what-2: A signer whose account takes real code stops counting, and can still act by calling the contract directly; an EIP-7702 delegation keeps working.  (checks: rec, k1, direct-fn, caller-gate)

# Other parts and their checks

- evidence-1: checks rec, k1, k2, k3
- justification: checks k1, k2, k3, direct-fn, caller-gate
- action: checks direct-fn, caller-gate
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] erc1271: the contract answers ERC-1271 isValidSignature
    {"selector": "0xb35fb92f816741af71955ab7ab633171c1f4dfdc", "fn": "isValidSignature(bytes32,bytes)"}
    found: 0x1626ba7e present
- [ok] rec: the ecrecover precompile is called with all remaining gas
    {"bytecode": "0xb35fb92f816741af71955ab7ab633171c1f4dfdc", "has": "60015afa"}
    found: present in 11,632 bytes
- [ok] k1: the recovered address is compared with constant 0x1377c01c
    {"bytecode": "0xb35fb92f816741af71955ab7ab633171c1f4dfdc", "has": "7f0000000000000000000000001377c01c263d431891ae405cc964c6ae6c2e8e66168114"}
    found: present in 11,632 bytes
- [ok] k2: else with constant 0xd0756e9e
    {"bytecode": "0xb35fb92f816741af71955ab7ab633171c1f4dfdc", "has": "7f000000000000000000000000d0756e9e2ec1310e3b8e68b5b827fca91a82a07281168214"}
    found: present in 11,632 bytes
- [ok] k3: else with constant 0x22c6e59c
    {"bytecode": "0xb35fb92f816741af71955ab7ab633171c1f4dfdc", "has": "7f00000000000000000000000022c6e59c90a58ad9d718ede3593ef3e86165f7821614"}
    found: present in 11,632 bytes
- [ok] noproxy: the address runs its own code of 11,632 bytes, not a proxy
    {"code": "0xb35fb92f816741af71955ab7ab633171c1f4dfdc", "is": "contract", "bytes": 11632}
    found: contract, 11,632 bytes
- [ok] s1: signer 0x1377c01c has no code
    {"code": "0x1377c01c263d431891ae405cc964c6ae6c2e8e66", "is": "empty"}
    found: empty, 0 bytes
- [ok] s2: signer 0xd0756e9e has no code
    {"code": "0xd0756e9e2ec1310e3b8e68b5b827fca91a82a072", "is": "empty"}
    found: empty, 0 bytes
- [ok] s3: signer 0x22c6e59c has no code
    {"code": "0x22c6e59c90a58ad9d718ede3593ef3e86165f782", "is": "empty"}
    found: empty, 0 bytes
- [ok] direct-fn: the contract has a direct arbitraryCalls entry point
    {"selector": "0xb35fb92f816741af71955ab7ab633171c1f4dfdc", "fn": "arbitraryCalls(address[],bytes[])"}
    found: 0x1f3177ba present
- [ok] caller-gate: msg.sender is compared with the signer constant 0xd0756e9e
    {"bytecode": "0xb35fb92f816741af71955ab7ab633171c1f4dfdc", "has": "337f000000000000000000000000d0756e9e2ec1310e3b8e68b5b827fca91a82a072"}
    found: present in 11,632 bytes
