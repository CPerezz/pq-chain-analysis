# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
PassionToken holders whose accounts take real code lose delegation by signature

Contract: unnamed 0x0dac7219bd73f60eeb18763ea8186e9f42c1225b
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x0dac7219bd73f60eeb18763ea8186e9f42c1225b#code)

Why this severity: Signed delegation stops for an account with real code; delegating by a direct call stays open.

What happens: PassionToken lets a holder delegate votes by ECDSA signature, with no ERC-1271 path. A holder whose account takes real code loses that path; a direct delegate call still works. The path is live, but the total supply is only 647 of the smallest unit.

What the team can do: Delegate votes with a direct call from the account itself before moving that account to real code.

Evidence:
- [Contract bytecode](https://etherscan.io/address/0x0dac7219bd73f60eeb18763ea8186e9f42c1225b#code) has no ERC-1271 function; a valid ECDSA signature is accepted.

# Sentences of What happens

- what-1: PassionToken lets a holder delegate votes by ECDSA signature, with no ERC-1271 path.  (checks: name, sigok, no1271, no1271b)
- what-2: A holder whose account takes real code loses that path; a direct delegate call still works. The path is live, but the total supply is only 647 of the smallest unit.  (checks: direct, supply, expired, nonce)

# Other parts and their checks

- evidence-1: checks sigok, no1271, no1271b
- justification: checks sigok, no1271, no1271b, direct
- action: checks direct
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] name: the token is named PassionToken
    {"call": "0x0dac7219bd73f60eeb18763ea8186e9f42c1225b", "fn": "name()(string)", "is": "PassionToken"}
    found: PassionToken
- [ok] supply: the total supply is 647 of the smallest unit
    {"call": "0x0dac7219bd73f60eeb18763ea8186e9f42c1225b", "fn": "totalSupply()(uint256)", "is": "647"}
    found: 647
- [ok] sigok: delegateBySig accepts a valid signature of a key that is not the caller
    {"call": "0x0dac7219bd73f60eeb18763ea8186e9f42c1225b", "fn": "delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()", "args": ["0x000000000000000000000000000000000000dEaD", 0, 99999999999, 28, "0x31b5e715532e4b316bd52df745c797b754e69e962254a8059389e70ee4439b45", "0x230dcdfdf9c65221bdcd3aa38da351d6a8260273db87b4e4c4548a44ccf9c6f9"], "from": "0x2222222222222222222222222222222222222222", "is": []}
    found: 
- [ok] expired: an expired signature is refused
    {"call": "0x0dac7219bd73f60eeb18763ea8186e9f42c1225b", "fn": "delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()", "args": ["0x000000000000000000000000000000000000dEaD", 0, 1, 28, "0x31b5e715532e4b316bd52df745c797b754e69e962254a8059389e70ee4439b45", "0x230dcdfdf9c65221bdcd3aa38da351d6a8260273db87b4e4c4548a44ccf9c6f9"], "reverts_with": "PSF::delegateBySig: signature expired"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: PSF::delegateBySig: signature expired', 'data': '0x08c379a000000000000000000000000000000000000000000000000)
- [ok] nonce: a signature with a wrong nonce is refused
    {"call": "0x0dac7219bd73f60eeb18763ea8186e9f42c1225b", "fn": "delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()", "args": ["0x000000000000000000000000000000000000dEaD", 1, 99999999999, 28, "0x31b5e715532e4b316bd52df745c797b754e69e962254a8059389e70ee4439b45", "0x230dcdfdf9c65221bdcd3aa38da351d6a8260273db87b4e4c4548a44ccf9c6f9"], "reverts_with": "PSF::delegateBySig: invalid nonce"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: PSF::delegateBySig: invalid nonce', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000)
- [ok] direct: delegate works from any account by a direct call
    {"call": "0x0dac7219bd73f60eeb18763ea8186e9f42c1225b", "fn": "delegate(address)()", "args": ["0x000000000000000000000000000000000000dEaD"], "from": "0x2222222222222222222222222222222222222222", "is": []}
    found: 
- [ok] no1271: the ERC-1271 function is not in the code
    {"selector": "0x0dac7219bd73f60eeb18763ea8186e9f42c1225b", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: the legacy ERC-1271 function (0x20c13b0b) is not in the code
    {"selector": "0x0dac7219bd73f60eeb18763ea8186e9f42c1225b", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
