# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Pebble holders whose accounts take real code lose gasless permit

Contract: Pebble 0xb66925c6195316c47f974bfeae71a4bbfca2ec30
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 25 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xb66925c6195316c47f974bfeae71a4bbfca2ec30#code)

Why this severity: Only a holder that moves its account to real code loses permit; it can still call approve itself.

What happens: Pebble is a token whose holders set a spender's allowance by a signed permit or by calling approve. Permit accepts only an ECDSA signature that recovers to the holder, and it is live. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit.

What the team can do: Tell holders to call approve instead of permit once their accounts take real code; an EIP-7702 delegation keeps permit working.

Evidence:
- The [contract's unverified code](https://etherscan.io/address/0xb66925c6195316c47f974bfeae71a4bbfca2ec30#code) recovers the permit signer with ecrecover and reverts with INVALID_SIGNER unless it is the holder named in the call.
- The [code](https://etherscan.io/address/0xb66925c6195316c47f974bfeae71a4bbfca2ec30#code) holds no ERC-1271 selector in either compiled form, and its approve sets the caller's allowance with no signature.

# Sentences of What happens

- what-1: Pebble is a token whose holders set a spender's allowance by a signed permit or by calling approve.  (checks: name, permit-sel, permit-write, approve-code, approve-direct)
- what-2: Permit accepts only an ECDSA signature that recovers to the holder, and it is live.  (checks: recover, owner-eq, invalid, no1271, no1271-shifted, deadline, nonce-code, no-owner, no-pause)
- what-3: A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit.  (checks: recover, owner-eq, approve-code, approve-direct)

# Other parts and their checks

- evidence-1: checks permit-sel, typehash, recover, owner-eq, invalid
- evidence-2: checks no1271, no1271-shifted, approve-code, approve-direct
- justification: checks recover, owner-eq, approve-code, approve-direct
- action: checks recover, owner-eq, approve-code, approve-direct
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode
- facts the author states beside the tool's: {"name": "Pebble"}

# The author's checks, as run

- [ok] name: the token's on-chain name is Pebble
    {"call": "0xb66925c6195316c47f974bfeae71a4bbfca2ec30", "fn": "name()(string)", "is": "Pebble"}
    found: Pebble
- [ok] permit-sel: the code has an EIP-2612 permit function
    {"selector": "0xb66925c6195316c47f974bfeae71a4bbfca2ec30", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] typehash: permit hashes the standard Permit(owner,spender,value,nonce,deadline) type
    {"bytecode": "0xb66925c6195316c47f974bfeae71a4bbfca2ec30", "has": "7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9"}
    found: present in 3,398 bytes
- [ok] deadline: permit's first test: it reverts when the deadline given in the call is before the block's time
    {"bytecode": "0xb66925c6195316c47f974bfeae71a4bbfca2ec30", "has": "4285106102cc57"}
    found: present in 3,398 bytes
- [ok] recover: permit staticcalls the ecrecover precompile with all gas, then requires a non-zero result that passes the test at 0x02b8
    {"bytecode": "0xb66925c6195316c47f974bfeae71a4bbfca2ec30", "has": "82805260015afa156102c1575f516001600160a01b0316801515806102b8575b1561028257"}
    found: present in 3,398 bytes
- [ok] owner-eq: the test at 0x02b8 compares the recovered address with the owner argument of the call
    {"bytecode": "0xb66925c6195316c47f974bfeae71a4bbfca2ec30", "has": "5b5082811461023a56"}
    found: present in 3,398 bytes
- [ok] invalid: when that test fails permit reverts with the 14-character reason INVALID_SIGNER
    {"bytecode": "0xb66925c6195316c47f974bfeae71a4bbfca2ec30", "has": "600e60248201526d24a72b20a624a22fa9a4a3a722a96091"}
    found: present in 3,398 bytes
- [ok] permit-write: on success permit stores the value as the recovered owner's allowance for the spender (mapping at slot 4)
    {"bytecode": "0xb66925c6195316c47f974bfeae71a4bbfca2ec30", "has": "5f526004825260405f20855f5282528060405f2055"}
    found: present in 3,398 bytes
- [ok] no1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0xb66925c6195316c47f974bfeae71a4bbfca2ec30", "has": "1626ba7e", "absent": true}
    found: absent in 3,398 bytes
- [ok] no1271-shifted: the code holds no shifted form of the ERC-1271 selector either
    {"bytecode": "0xb66925c6195316c47f974bfeae71a4bbfca2ec30", "has": "0b135d3f", "absent": true}
    found: absent in 3,398 bytes
- [ok] approve-code: approve stores the amount as the caller's allowance for the spender, the same mapping, with no signature
    {"bytecode": "0xb66925c6195316c47f974bfeae71a4bbfca2ec30", "has": "5b335f8181526004602090815260408083206001600160a01b039095168084529482529182902060243590819055"}
    found: present in 3,398 bytes
- [ok] approve-direct: an account sets a spender's allowance by a direct call with no signature
    {"call": "0xb66925c6195316c47f974bfeae71a4bbfca2ec30", "fn": "approve(address,uint256)(bool)", "args": ["0x0000000000000000000000000000000000000001", "1"], "from": "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf", "is": true}
    found: True
- [ok] supply: 1,000,000,000 tokens (18 decimals) exist at the block
    {"call": "0xb66925c6195316c47f974bfeae71a4bbfca2ec30", "fn": "totalSupply()(uint256)", "is": "1000000000000000000000000000"}
    found: 1000000000000000000000000000
- [ok] nonce-code: permit's one storage read before the recovery: it loads the owner's nonce (mapping at slot 5) and stores it plus one
    {"bytecode": "0xb66925c6195316c47f974bfeae71a4bbfca2ec30", "has": "9687855260058652604085209889549960018b019055"}
    found: present in 3,398 bytes
- [ok] no-owner: the code has no owner() function
    {"selector": "0xb66925c6195316c47f974bfeae71a4bbfca2ec30", "fn": "owner()", "absent": true}
    found: 0x8da5cb5b absent
- [ok] no-pause: the code has no paused() function
    {"selector": "0xb66925c6195316c47f974bfeae71a4bbfca2ec30", "fn": "paused()", "absent": true}
    found: 0x5c975abb absent
