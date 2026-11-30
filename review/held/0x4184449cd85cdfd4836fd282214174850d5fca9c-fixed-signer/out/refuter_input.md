# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Wallet clone stops accepting its account key once that key moves to real code

Contract: unnamed 0x4184449cd85cdfd4836fd282214174850d5fca9c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $70,678, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x75238ded1175fcd6c19d105da6537222020ea51b7c25556392977a9e173bab30.sol)

Why this severity: Breaks only if a key holder moves its account to real code; the wallet can replace its keys first.

What happens: This wallet clone holds 39.17 ETH and checks signatures with ecrecover against two stored keys; a listed relayer submits them. A key whose account takes real code stops counting (an EIP-7702 delegation still counts); a function only the wallet itself may call rewrites both keys.

What the team can do: Replace the account key through the wallet's own key setter before that key's account moves to real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x30e3da29d03702ef45d2765feaa6e98b89195241#code) calls ecrecover and stores two keys; selector 0x72494bd6 rewrites both and refuses any caller but the wallet.
- [A relayed transaction](https://etherscan.io/tx/0x789dfb890a4e26d10e31a8c0b17e2d7f3c255d1dbef30ebbd4147ed6ae5b617f) to this wallet succeeded in 2024.

# Sentences of What happens

- what-1: This wallet clone holds 39.17 ETH and checks signatures with ecrecover against two stored keys; a listed relayer submits them.  (checks: clone, ecrecover, slot1, slot2, relayer, eth)
- what-2: A key whose account takes real code stops counting (an EIP-7702 delegation still counts); a function only the wallet itself may call rewrites both keys.  (checks: ecrecover, setter-other, setter-self, setter-writes)

# Other parts and their checks

- evidence-1: checks ecrecover, slot1, slot2, setter-other, setter-self, setter-writes
- evidence-2: checks tx
- justification: checks ecrecover, slot1, setter-other, setter-self, setter-writes
- action: checks slot1, setter-other, setter-self, setter-writes
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] clone: the address is a minimal clone delegating to 0x30e3da29d03702ef45d2765feaa6e98b89195241
    {"bytecode": "0x4184449cd85cdfd4836fd282214174850d5fca9c", "has": "7330e3da29d03702ef45d2765feaa6e98b891952415af4"}
    found: present in 45 bytes
- [ok] ecrecover: the code calls the ecrecover precompile (address 1) with all remaining gas
    {"bytecode": "0x30e3da29d03702ef45d2765feaa6e98b89195241", "has": "60019060a0016020604051602081039080840390855afa"}
    found: present in 12,621 bytes
- [ok] slot1: the first stored key
    {"storage": "0x4184449cd85cdfd4836fd282214174850d5fca9c", "slot": "0x1", "is": "0x000000000000000000000000cf07452f7166027eb22d35367e15e9ee215f4894"}
    found: 0x000000000000000000000000cf07452f7166027eb22d35367e15e9ee215f4894
- [ok] slot2: the second stored key
    {"storage": "0x4184449cd85cdfd4836fd282214174850d5fca9c", "slot": "0x2", "is": "0x0000000000000000000000005f92a10520292a5c4f3ecbd627d6b53c32c49fcd"}
    found: 0x0000000000000000000000005f92a10520292a5c4f3ecbd627d6b53c32c49fcd
- [ok] code-k1: the first key has no code
    {"code": "0xcf07452f7166027eb22d35367e15e9ee215f4894", "is": "empty"}
    found: empty, 0 bytes
- [ok] code-k2: the second key has no code
    {"code": "0x5f92a10520292a5c4f3ecbd627d6b53c32c49fcd", "is": "empty"}
    found: empty, 0 bytes
- [ok] setter-other: any caller but the wallet is refused
    {"call": "0x4184449cd85cdfd4836fd282214174850d5fca9c", "data": "0x72494bd6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead", "from": "0x000000000000000000000000000000000000beef", "reverts_with": "!wallet"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: !wallet', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000000000)
- [ok] setter-self: the wallet itself may call it
    {"call": "0x4184449cd85cdfd4836fd282214174850d5fca9c", "data": "0x72494bd6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead", "from": "0x4184449cd85cdfd4836fd282214174850d5fca9c", "is": "0x"}
    found: 0x
- [ok] setter-writes: after the self-call guard, the function writes new addresses to slots 1 and 2
    {"bytecode": "0x30e3da29d03702ef45d2765feaa6e98b89195241", "has": "6001805473ffffffffffffffffffffffffffffffffffffffff8481167fffffffffffffffffffffffff0000000000000000000000000000000000000000928316811790935560028054918516919092168117909155"}
    found: present in 12,621 bytes
- [ok] relayer: the account that sent the 2024 transaction is in the wallet's relayer map
    {"call": "0x4184449cd85cdfd4836fd282214174850d5fca9c", "data": "0xacf854fc000000000000000000000000e2a0313854bc3ec0bb2ef4b725e60665213cba15", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] tx: a relayed transaction to this wallet succeeded
    {"tx": "0x789dfb890a4e26d10e31a8c0b17e2d7f3c255d1dbef30ebbd4147ed6ae5b617f", "to": "0x4184449cd85cdfd4836fd282214174850d5fca9c", "ok": true}
    found: block 20,991,305, to 0x4184449cd85cdfd4836fd282214174850d5fca9c, succeeded
- [ok] eth: the wallet holds 39.17 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x4184449cd85cdfd4836fd282214174850d5fca9c"], "is": 39166320000000000000}
    found: 39166320000000000000
