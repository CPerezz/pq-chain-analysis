# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-signature wallet locks its USDT once owners take real code

Contract: unnamed 0xb96b4c37ea1b11ca02397206100f0501f975a326
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $240, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xb00e670c4898db513332b22b9a374145b48306f7cf091a677b0fc6330adc1f5a.sol)

Why this severity: Each payout needs two owners' ECDSA signatures and the owners are fixed; a direct call is not enough.

What happens: This wallet pays ETH or tokens when an owner calls it with ECDSA signatures of two distinct fixed owners. An owner whose account takes real code no longer signs; with the two owners seen, either one doing so locks the funds. An EIP-7702 delegation keeps working.

What the team can do: Have the owners move the funds to a wallet with replaceable owners before either owner account takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xb96b4c37ea1b11ca02397206100f0501f975a326) requires an owner caller and two recovered owner signatures.
- [A payout](https://etherscan.io/tx/0xf35cffef87f375f5a13c6ac24c0232f781310bb95a5bcb5113691eaad9f98ec8) was signed by both owners seen, who hold no code. The wallet holds 236.79 USDT.

# Sentences of What happens

- what-1: This wallet pays ETH or tokens when an owner calls it with ECDSA signatures of two distinct fixed owners.  (checks: callerowner, ecrec, recowner, required, req2)
- what-2: An owner whose account takes real code no longer signs; with the two owners seen, either one doing so locks the funds. An EIP-7702 delegation keeps working.  (checks: callerowner, ecrec, recowner, required, req2, o1, o2, no1271a, no1271b)

# Other parts and their checks

- evidence-1: checks callerowner, ecrec, recowner, required, req2
- evidence-2: checks tx, o1, o2, c1, c2, usdt
- justification: checks callerowner, ecrec, recowner, required, req2
- action: checks callerowner, ecrec, recowner, required, req2, o1, o2, c1, c2
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] callerowner: tranCoin requires the caller to be an owner (mapping in slot 1)
    {"bytecode": "0xb96b4c37ea1b11ca02397206100f0501f975a326", "has": "60015f3373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff16610235"}
    found: present in 4,648 bytes
- [ok] ecrec: each signature is recovered by a staticcall to the precompile forwarding the remaining gas
    {"bytecode": "0xb96b4c37ea1b11ca02397206100f0501f975a326", "has": "565b6020604051602081039080840390855afa1580156105b2"}
    found: present in 4,648 bytes
- [ok] recowner: a recovered address counts only if it is an owner
    {"bytecode": "0xb96b4c37ea1b11ca02397206100f0501f975a326", "has": "60015f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff16610612"}
    found: present in 4,648 bytes
- [ok] required: the count of distinct owner signatures is compared with the value in slot 2
    {"bytecode": "0xb96b4c37ea1b11ca02397206100f0501f975a326", "has": "600254821015"}
    found: present in 4,648 bytes
- [ok] req2: two owner signatures are required
    {"storage": "0xb96b4c37ea1b11ca02397206100f0501f975a326", "slot": "0x2", "is": "0x0000000000000000000000000000000000000000000000000000000000000002"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000002
- [ok] o1: 0xe49d… is an owner
    {"call": "0xb96b4c37ea1b11ca02397206100f0501f975a326", "fn": "isOwner(address)(bool)", "args": ["0xe49d13fc77098e85e5d0fffcd9fe8037f94beab0"], "is": true}
    found: True
- [ok] o2: 0xb838… is an owner
    {"call": "0xb96b4c37ea1b11ca02397206100f0501f975a326", "fn": "isOwner(address)(bool)", "args": ["0xb8388584ce45bd044aaeffd62211ce7232734a2c"], "is": true}
    found: True
- [ok] c1: owner 0xe49d… has no code
    {"code": "0xe49d13fc77098e85e5d0fffcd9fe8037f94beab0", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: owner 0xb838… has no code
    {"code": "0xb8388584ce45bd044aaeffd62211ce7232734a2c", "is": "empty"}
    found: empty, 0 bytes
- [ok] n2: owner 0xb838… has sent 1,872 transactions
    {"nonce": "0xb8388584ce45bd044aaeffd62211ce7232734a2c", "is": 1872}
    found: 1872
- [ok] tx: a tranCoin call by 0xb838… that succeeded; its two signatures recover 0xe49d… and 0xb838…
    {"tx": "0xf35cffef87f375f5a13c6ac24c0232f781310bb95a5bcb5113691eaad9f98ec8", "to": "0xb96b4c37ea1b11ca02397206100f0501f975a326", "ok": true}
    found: block 23,911,172, to 0xb96b4c37ea1b11ca02397206100f0501f975a326, succeeded
- [ok] no1271a: isValidSignature(bytes32,bytes) is not in the code
    {"selector": "0xb96b4c37ea1b11ca02397206100f0501f975a326", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: isValidSignature(bytes,bytes) is not in the code
    {"selector": "0xb96b4c37ea1b11ca02397206100f0501f975a326", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] noset: no owner-adding function
    {"selector": "0xb96b4c37ea1b11ca02397206100f0501f975a326", "fn": "addOwner(address)", "absent": true}
    found: 0x7065cb48 absent
- [ok] bal: the wallet holds 0.002 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xb96b4c37ea1b11ca02397206100f0501f975a326"], "is": "2000000000000000"}
    found: 2000000000000000
- [ok] usdt: the wallet holds 236.79 USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0xb96b4c37ea1b11ca02397206100f0501f975a326"], "is": "236790883"}
    found: 236790883
