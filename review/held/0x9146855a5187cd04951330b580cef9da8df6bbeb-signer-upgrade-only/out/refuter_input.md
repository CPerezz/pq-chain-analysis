# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
ADT stakers lose signed withdrawals once their key takes real code

Contract: Proxy 0x9146855a5187cd04951330b580cef9da8df6bbeb
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: not established
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x9146855a5187cd04951330b580cef9da8df6bbeb#code)

Why this severity: Nothing breaks unless a staker's key takes real code; the staker can still act directly or name a new key.

What happens: This proxy keeps AdToken stakes. A signature from the key a staker registered withdraws that staker's tokens to it, or takes one other action for it. If that key's account takes real code, both signed calls fail; the staker can still make them directly or name a new key.

What the team can do: Name a new signing key, or call directly, before the account holding a staker's key takes real code.

Evidence:
- The unverified [code](https://etherscan.io/address/0x76c131cc28a0edf781c3ec06d090907446ec5c07#code) behind this proxy recovers the signer with ecrecover and requires the key the named staker registered.
- The same [code](https://etherscan.io/address/0x76c131cc28a0edf781c3ec06d090907446ec5c07#code) runs both actions for the caller itself, without a signature, and lets the caller replace its own key.
- This [proxy](https://etherscan.io/address/0x9146855a5187cd04951330b580cef9da8df6bbeb#code) holds 150 base units of ADT (0.00000015 ADT), equal to its recorded total stake.

# Sentences of What happens

- what-1: This proxy keeps AdToken stakes. A signature from the key a staker registered withdraws that staker's tokens to it, or takes one other action for it.  (checks: impl, token, recover, keycmp, signed-withdraw, signed-other)
- what-2: If that key's account takes real code, both signed calls fail; the staker can still make them directly or name a new key.  (checks: direct-withdraw, direct-other, setkey)

# Other parts and their checks

- evidence-1: checks impl, recover, keycmp
- evidence-2: checks direct-withdraw, direct-other, setkey
- evidence-3: checks bal, dec, total, token
- justification: checks keycmp, direct-other, direct-withdraw, setkey
- action: checks setkey, direct-other, direct-withdraw
- whose (users): checks total, bal
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode
- facts the author states beside the tool's: {"proxy_of": "0x76c131cc28a0edf781c3ec06d090907446ec5c07"}

# The author's checks, as run

- [ok] impl: the proxy runs the code at 0x76c1…5c07
    {"call": "0x9146855a5187cd04951330b580cef9da8df6bbeb", "fn": "implementation()(address)", "is": "0x76c131cc28a0edf781c3ec06d090907446ec5c07"}
    found: 0x76c131cc28a0edf781c3ec06d090907446ec5c07
- [ok] slot0: slot 0 holds the code address and the set-up flag (byte 20 is 1)
    {"storage": "0x9146855a5187cd04951330b580cef9da8df6bbeb", "slot": 0, "is": "0x00000000000000000000000176c131cc28a0edf781c3ec06d090907446ec5c07"}
    found: 0x00000000000000000000000176c131cc28a0edf781c3ec06d090907446ec5c07
- [ok] token: the staked token is AdToken (ADT)
    {"call": "0x9146855a5187cd04951330b580cef9da8df6bbeb", "fn": "token()(address)", "is": "0xd0d6d6c5fe4a677d343cc433536bb717bae167dd"}
    found: 0xd0d6d6c5fe4a677d343cc433536bb717bae167dd
- [ok] dec: ADT has 9 decimals
    {"call": "0xd0d6d6c5fe4a677d343cc433536bb717bae167dd", "fn": "decimals()(uint8)", "is": 9}
    found: 9
- [ok] bal: the proxy holds 150 base units of ADT
    {"call": "0xd0d6d6c5fe4a677d343cc433536bb717bae167dd", "fn": "balanceOf(address)(uint256)", "args": ["0x9146855a5187cd04951330b580cef9da8df6bbeb"], "is": 150}
    found: 150
- [ok] total: the total stake recorded at slot 2 is 150 base units
    {"storage": "0x9146855a5187cd04951330b580cef9da8df6bbeb", "slot": 2, "is": 150}
    found: 0x0000000000000000000000000000000000000000000000000000000000000096
- [ok] recover: the routine at 0x2f26 calls precompile 1 (ecrecover) with all remaining gas
    {"bytecode": "0x76c131cc28a0edf781c3ec06d090907446ec5c07", "has": "5b600080600187868686604051600081526020016040526040518085600019166000191681526020018460ff1660ff1681526020018360001916600019168152602001826000191660001916815260200194505050505060206040516020810390808403906000865af115"}
    found: present in 14,434 bytes
- [ok] keycmp: the recovered address must equal the key stored for the named staker in mapping slot 11, else the call reverts
    {"bytecode": "0x76c131cc28a0edf781c3ec06d090907446ec5c07", "has": "5b8073ffffffffffffffffffffffffffffffffffffffff16600b60008873ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff161415156130a357600080fd5b"}
    found: present in 14,434 bytes
- [ok] signed-other: signed entry 0x5080fb9b checks the signature (0x2f26), then runs action 0x30fe for the staker
    {"bytecode": "0x76c131cc28a0edf781c3ec06d090907446ec5c07", "has": "6118b86118b28287878787612f26565b876130fe56"}
    found: present in 14,434 bytes
- [ok] signed-withdraw: signed entry 0x8740bba2 checks the signature (0x2f26), then runs the withdrawal 0x34e3 for the staker
    {"bytecode": "0x76c131cc28a0edf781c3ec06d090907446ec5c07", "has": "611d75611d6f8287878787612f26565b876134e356"}
    found: present in 14,434 bytes
- [ok] direct-other: entry 0x56d8574e runs action 0x30fe for msg.sender, with no signature
    {"bytecode": "0x76c131cc28a0edf781c3ec06d090907446ec5c07", "has": "5b6118ca33826130fe565b"}
    found: present in 14,434 bytes
- [ok] direct-withdraw: removeTokens(uint256) runs the withdrawal 0x34e3 for msg.sender, with no signature
    {"bytecode": "0x76c131cc28a0edf781c3ec06d090907446ec5c07", "has": "5b6123d933826134e3565b"}
    found: present in 14,434 bytes
- [ok] setkey: entry 0x6c105434 writes the caller's own key in mapping slot 11
    {"bytecode": "0x76c131cc28a0edf781c3ec06d090907446ec5c07", "has": "5b80600b60003373ffffffffffffffffffffffffffffffffffffffff16"}
    found: present in 14,434 bytes
- [ok] no1271a: the final ERC-1271 selector is not in the code
    {"bytecode": "0x76c131cc28a0edf781c3ec06d090907446ec5c07", "has": "1626ba7e", "absent": true}
    found: absent in 14,434 bytes
- [ok] no1271b: the legacy ERC-1271 selector is not in the code
    {"bytecode": "0x76c131cc28a0edf781c3ec06d090907446ec5c07", "has": "20c13b0b", "absent": true}
    found: absent in 14,434 bytes
- [ok] slot1: slot 1, required non-zero on the signed path, is set
    {"storage": "0x9146855a5187cd04951330b580cef9da8df6bbeb", "slot": 1, "is": "0xae3a53dddb94e5b13157ffc78044fbf57e682e11"}
    found: 0x000000000000000000000000ae3a53dddb94e5b13157ffc78044fbf57e682e11
- [ok] setup-closed: setup can no longer run
    {"call": "0x9146855a5187cd04951330b580cef9da8df6bbeb", "fn": "setup(address,address,uint256,uint256,uint256,uint256)()", "args": ["0x0000000000000000000000000000000000000001", "0xb4b26709ffed2cd165b9b49eea1ac38d133d7975", 1, 1, 1, 1], "reverts": true}
    found: reverted (eth_call: {'message': 'execution reverted', 'data': '0x', 'code': 3})
- [ok] window: the withdrawal window is 172,800 seconds
    {"storage": "0x9146855a5187cd04951330b580cef9da8df6bbeb", "slot": 4, "is": 172800}
    found: 0x000000000000000000000000000000000000000000000000000000000002a300
- [ok] period: the rest of each period is 2,764,800 seconds
    {"storage": "0x9146855a5187cd04951330b580cef9da8df6bbeb", "slot": 5, "is": 2764800}
    found: 0x00000000000000000000000000000000000000000000000000000000002a3000
- [ok] start: the start time is 1532471396
    {"storage": "0x9146855a5187cd04951330b580cef9da8df6bbeb", "slot": 3, "is": 1532471396}
    found: 0x000000000000000000000000000000000000000000000000000000005b57a864
