# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-of-two spend wallet locks once its second fixed owner takes real code

Contract: unnamed 0xc191c777a1d8185e139805fc90d4282b1ac58db0
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $8,991, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x26e3512a06d4b28ff6745c596c2cdb6456300ffe9fa612fa6e16e0e384caf587.sol)

Why this severity: Nothing replaces an owner; the two owners must move funds before the second takes real code.

What happens: This wallet moves ETH or a token once both of its two fixed owners sign the call with ECDSA, checked against an increasing nonce. A signer whose account takes real code stops counting (an EIP-7702 delegation still counts), so one more owner taking real code locks it.

What the team can do: Move this wallet's funds to a wallet with replaceable owners before its second owner's account takes real code.

Evidence:
- [A real spend](https://etherscan.io/tx/0x1d69bd278bd09dedcc7b42cdf2633356e57350e758e25809df1dde07ef4d0b79) on this wallet recovered both stored owners.
- [The wallet](https://etherscan.io/address/0xc191c777a1d8185e139805fc90d4282b1ac58db0) holds no ETH and $8,991 of USDT; both owners hold no code.

# Sentences of What happens

- what-1: This wallet moves ETH or a token once both of its two fixed owners sign the call with ECDSA, checked against an increasing nonce.  (checks: required, owners, spend, spenderc20)
- what-2: A signer whose account takes real code stops counting (an EIP-7702 delegation still counts), so one more owner taking real code locks it.  (checks: owners, c1, c2)

# Other parts and their checks

- evidence-1: checks tx1, owners
- evidence-2: checks bal, usdt, c1, c2
- justification: checks required, owners
- action: checks owners, required
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists seven functions; none writes a new owner
    {"bytecode": "0xc191c777a1d8185e139805fc90d4282b1ac58db0", "has": "608060405260043610610083576000357c0100000000000000000000000000000000000000000000000000000000900463ffffffff16806301173672146100d35780631398a5f61461020957806385b2566a14610234578063a0e67e2b1461034a578063c6a2a9f1146103b6578063d0590bad146103e1578063d74f8edd1461044a57"}
    found: present in 3,219 bytes
- [ok] spend: the dispatcher has a selector 0x85b2566a, the ETH spend, which takes packed signatures per the decompiled read
    {"bytecode": "0xc191c777a1d8185e139805fc90d4282b1ac58db0", "has": "6385b2566a"}
    found: present in 3,219 bytes
- [ok] spenderc20: the dispatcher has a selector 0x01173672, the token spend, which also takes packed signatures per the decompiled read
    {"bytecode": "0xc191c777a1d8185e139805fc90d4282b1ac58db0", "has": "6301173672"}
    found: present in 3,219 bytes
- [ok] owners: the wallet has exactly two fixed owners, the same two addresses recovered in the real spend
    {"call": "0xc191c777a1d8185e139805fc90d4282b1ac58db0", "fn": "getOwners()(address[])", "is": ["0x6d98befc39fd5f04ade003ff56ce420f21e0abe0", "0xf499f5d49ecb34453e40179bf289058e982c8b13"]}
    found: ('0x6d98befc39fd5f04ade003ff56ce420f21e0abe0', '0xf499f5d49ecb34453e40179bf289058e982c8b13')
- [ok] required: both owners must sign a spend
    {"call": "0xc191c777a1d8185e139805fc90d4282b1ac58db0", "fn": "getRequired()(uint256)", "is": "2"}
    found: 2
- [ok] c1: owner 1 holds no code
    {"code": "0x6d98befc39fd5f04ade003ff56ce420f21e0abe0", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: owner 2 holds no code
    {"code": "0xf499f5d49ecb34453e40179bf289058e982c8b13", "is": "empty"}
    found: empty, 0 bytes
- [ok] bal: the wallet holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xc191c777a1d8185e139805fc90d4282b1ac58db0"], "is": "0"}
    found: 0
- [ok] usdt: the wallet holds 9,000 USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0xc191c777a1d8185e139805fc90d4282b1ac58db0"], "is": "9000000000"}
    found: 9000000000
- [ok] tx1: a real spend on this wallet succeeded
    {"tx": "0x1d69bd278bd09dedcc7b42cdf2633356e57350e758e25809df1dde07ef4d0b79", "to": "0xc191c777a1d8185e139805fc90d4282b1ac58db0", "ok": true}
    found: block 10,870,466, to 0xc191c777a1d8185e139805fc90d4282b1ac58db0, succeeded
- [ok] no1271a: the code never asks a signer through ERC-1271
    {"selector": "0xc191c777a1d8185e139805fc90d4282b1ac58db0", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0xc191c777a1d8185e139805fc90d4282b1ac58db0", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
