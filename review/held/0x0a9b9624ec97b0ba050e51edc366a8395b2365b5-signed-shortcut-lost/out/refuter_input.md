# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Signed permit approvals fail for holders whose accounts take real code

Contract: unnamed 0x0a9b9624ec97b0ba050e51edc366a8395b2365b5
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x0a9b9624ec97b0ba050e51edc366a8395b2365b5#code)

Why this severity: A holder whose account takes real code loses the signed permit; approve still works.

What happens: Permit accepts a signature only when it recovers to the owner's own address. It never asks an owner that has code, so such an owner cannot sign a permit, but approve still works. The signed path is live, since a valid signature passes.

What the team can do: Approve spenders on chain with approve, not permit, before moving an account to real code.

Evidence:
- [Permit](https://etherscan.io/address/0x0a9b9624ec97b0ba050e51edc366a8395b2365b5#code) runs for a valid signature and reverts for another owner.

# Sentences of What happens

- what-1: Permit accepts a signature only when it recovers to the owner's own address.  (checks: pgood, pbad)
- what-2: It never asks an owner that has code, so such an owner cannot sign a permit, but approve still works.  (checks: p1271, no1271, approve)
- what-3: The signed path is live, since a valid signature passes.  (checks: pgood)

# Other parts and their checks

- evidence-1: checks pgood, pbad
- justification: checks pgood, p1271, approve
- action: checks approve, p1271
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] name: the token's name() answers this word
    {"call": "0x0a9b9624ec97b0ba050e51edc366a8395b2365b5", "fn": "name()(string)", "is": "VITALIK"}
    found: VITALIK
- [ok] pgood: permit runs and does not revert for a valid signature of a throwaway key over its own permit
    {"call": "0x0a9b9624ec97b0ba050e51edc366a8395b2365b5", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()", "args": ["0x294c22dF0531af8761E40803f1449c59c70b7CAe", "0x0000000000000000000000000000000000000001", "1", "4102444800", "27", "0x20c4eb6b97c659c536ca8f542bbb4b24639a61c9c436f46d038dc0bd802c0ee5", "0x19a070453c43d8de0bdc8c1eaced71c0bccbeef12a3bfd0397d3a96b92c7e3c1"], "is": ""}
    found: 
- [ok] pbad: the same signature for another owner reverts, naming the address the signature recovers to
    {"call": "0x0a9b9624ec97b0ba050e51edc366a8395b2365b5", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)", "args": ["0x00000000000000000000000000000000000000aa", "0x0000000000000000000000000000000000000001", "1", "4102444800", "27", "0x20c4eb6b97c659c536ca8f542bbb4b24639a61c9c436f46d038dc0bd802c0ee5", "0x19a070453c43d8de0bdc8c1eaced71c0bccbeef12a3bfd0397d3a96b92c7e3c1"], "reverts_with": "0x4b800e46000000000000000000000000794c47220d3c052aea55902622ca5bb6ce486f5200000000000000000000000000000000000000000000000000000000000000aa"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x4b800e46000000000000000000000000794c47220d3c052aea55902622ca5bb6ce486f520000000000000000000000)
- [ok] p1271: a stub answering the ERC-1271 magic value at the owner changes nothing: the owner is never asked
    {"call": "0x0a9b9624ec97b0ba050e51edc366a8395b2365b5", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)", "args": ["0x00000000000000000000000000000000000000aa", "0x0000000000000000000000000000000000000001", "1", "4102444800", "27", "0x20c4eb6b97c659c536ca8f542bbb4b24639a61c9c436f46d038dc0bd802c0ee5", "0x19a070453c43d8de0bdc8c1eaced71c0bccbeef12a3bfd0397d3a96b92c7e3c1"], "reverts_with": "0x4b800e46000000000000000000000000794c47220d3c052aea55902622ca5bb6ce486f5200000000000000000000000000000000000000000000000000000000000000aa", "override": {"0x00000000000000000000000000000000000000aa": {"code": "0x7f1626ba7e00000000000000000000000000000000000000000000000000000000600052602060006000f3"}}}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x4b800e46000000000000000000000000794c47220d3c052aea55902622ca5bb6ce486f520000000000000000000000)
- [ok] no1271: the ERC-1271 selector does not occur in the code
    {"bytecode": "0x0a9b9624ec97b0ba050e51edc366a8395b2365b5", "has": "1626ba7e", "absent": true}
    found: absent in 11,411 bytes
- [ok] ecgas: the code calls the precompile at address 1 with the GAS opcode, so all remaining gas, not a fixed amount
    {"bytecode": "0x0a9b9624ec97b0ba050e51edc366a8395b2365b5", "has": "52606082015282805260015afa15"}
    found: present in 11,411 bytes
- [ok] approve: the direct approve works from an account
    {"call": "0x0a9b9624ec97b0ba050e51edc366a8395b2365b5", "fn": "approve(address,uint256)(bool)", "args": ["0x0000000000000000000000000000000000000001", "1"], "from": "0x294c22dF0531af8761E40803f1449c59c70b7CAe", "is": "true"}
    found: True
