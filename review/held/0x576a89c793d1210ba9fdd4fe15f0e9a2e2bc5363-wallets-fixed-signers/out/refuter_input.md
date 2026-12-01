# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Henesis custody wallet keys rotatable; both migrating would lock its ETH

Contract: unnamed 0x576a89c793d1210ba9fdd4fe15f0e9a2e2bc5363
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $17,396, whose funds not established (this address)
Activity: 1 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x3907e7da7b9f909e2d217412b3a38e60b35bfd33989311f9563c5d9ab95a1da3.sol)

Why this severity: Either key signs a payout; migrating a key loses only its signature, since a self-call can set new keys first.

What happens: This wallet pays out on an ECDSA signature from its account key or backup key, relayed by an allow-listed caller as a self-call. A self-call signed by either key can also set new keys, so a holder rotates its key before migrating; only an unprepared move of both keys at once would lock the funds.

What the team can do: Have one of the keys sign a self-call to the key-setter before both keys move to real code.

Evidence:
- [A real payout](https://etherscan.io/tx/0xe5736429851eccb1db180e4afe9602a433d20626709470fa8adf64d0aa7a81b8) recovered the account key's signature; its payload is a self-call, as every signed operation must target the wallet itself.
- [Selector 0x72494bd6](https://etherscan.io/address/0x769afe5a4775b56fae0a1882e62ca3faea5fef84#code), reachable only by the wallet calling itself, overwrites the stored account key and backup key.

# Sentences of What happens

- what-1: This wallet pays out on an ECDSA signature from its account key or backup key, relayed by an allow-listed caller as a self-call.  (checks: gate, sigcheck, selfonly, accountkey, backupkey, realtx)
- what-2: A self-call signed by either key can also set new keys, so a holder rotates its key before migrating; only an unprepared move of both keys at once would lock the funds.  (checks: setkeys, setkeys-body, setkeys-self, setkeys-other, no1271a, no1271b)

# Other parts and their checks

- evidence-1: checks realtx, selfonly, gate
- evidence-2: checks setkeys, setkeys-body, setkeys-self, setkeys-other
- justification: checks gate, sigcheck, setkeys, setkeys-self
- action: checks setkeys, setkeys-body, setkeys-self
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] accountkey: stored account key (slot 1)
    {"call": "0x576a89c793d1210ba9fdd4fe15f0e9a2e2bc5363", "fn": "accountKey()(address)", "is": "0x3ddCf3f173a42654aEB56c4C66a7031E44d80888"}
    found: 0x3ddcf3f173a42654aeb56c4c66a7031e44d80888
- [ok] backupkey: stored backup key (slot 2)
    {"call": "0x576a89c793d1210ba9fdd4fe15f0e9a2e2bc5363", "fn": "backupKey()(address)", "is": "0x701f962f1dFeb12Cc04bBE73dC15a9F651E034e6"}
    found: 0x701f962f1dfeb12cc04bbe73dc15a9f651e034e6
- [ok] realtx: a real signed operation succeeded
    {"tx": "0xe5736429851eccb1db180e4afe9602a433d20626709470fa8adf64d0aa7a81b8", "to": "0x576a89c793d1210ba9fdd4fe15f0e9a2e2bc5363", "ok": true}
    found: block 26,225,225, to 0x576a89c793d1210ba9fdd4fe15f0e9a2e2bc5363, succeeded
- [ok] bal: the wallet holds 9.64 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x576a89c793d1210ba9fdd4fe15f0e9a2e2bc5363"], "is": "9640000000000000000"}
    found: 9640000000000000000
- [ok] c0: the account key has no code
    {"code": "0x3ddcf3f173a42654aeb56c4c66a7031e44d80888", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: the backup key has no code
    {"code": "0x701f962f1dfeb12cc04bbe73dc15a9f651e034e6", "is": "empty"}
    found: empty, 0 bytes
- [ok] gate: the signed-execute function admits only a caller in the slot-3 allow-list, the account key or the backup key
    {"bytecode": "0x769afe5a4775b56fae0a1882e62ca3faea5fef84", "has": "3360009081526003602052604090205460ff168061120d575060015473ffffffffffffffffffffffffffffffffffffffff1633145b8061122f575060025473ffffffffffffffffffffffffffffffffffffffff1633145b611297"}
    found: present in 19,345 bytes
- [ok] sigcheck: the recovered signer must be the account key or the backup key, and must not be the caller
    {"bytecode": "0x769afe5a4775b56fae0a1882e62ca3faea5fef84", "has": "60015490915073ffffffffffffffffffffffffffffffffffffffff8083169116148061149b575060025473ffffffffffffffffffffffffffffffffffffffff8281169116145b80156114bd575073ffffffffffffffffffffffffffffffffffffffff81163314155b611523"}
    found: present in 19,345 bytes
- [ok] selfonly: the signed operation's target must equal the wallet's own address, so every operation is a self-call
    {"bytecode": "0x769afe5a4775b56fae0a1882e62ca3faea5fef84", "has": "3073ffffffffffffffffffffffffffffffffffffffff871614611388"}
    found: present in 19,345 bytes
- [ok] setkeys: selector 0x72494bd6 begins with require(msg.sender == address(this))
    {"bytecode": "0x769afe5a4775b56fae0a1882e62ca3faea5fef84", "has": "5b3330146116af576040517f08c379a000000000000000000000000000000000000000000000000000000000815260206004820152600760248201527f2177616c6c6574"}
    found: present in 19,345 bytes
- [ok] setkeys-body: and then writes its two address arguments into slot 1 (accountKey) and slot 2 (backupKey)
    {"bytecode": "0x769afe5a4775b56fae0a1882e62ca3faea5fef84", "has": "5b6001805473ffffffffffffffffffffffffffffffffffffffff8481167fffffffffffffffffffffffff0000000000000000000000000000000000000000928316811790935560028054918516919092168117909155"}
    found: present in 19,345 bytes
- [ok] setkeys-self: called by the wallet itself, the key setter succeeds
    {"call": "0x576a89c793d1210ba9fdd4fe15f0e9a2e2bc5363", "data": "0x72494bd6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef", "from": "0x576a89c793d1210ba9fdd4fe15f0e9a2e2bc5363", "is": "0x"}
    found: 0x
- [ok] setkeys-other: any other caller is refused
    {"call": "0x576a89c793d1210ba9fdd4fe15f0e9a2e2bc5363", "data": "0x72494bd6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef", "from": "0x000000000000000000000000000000000000dead", "reverts_with": "!wallet"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: !wallet', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000000000)
- [ok] gasfwd: the recovery is a STATICCALL forwarding all remaining gas
    {"bytecode": "0x769afe5a4775b56fae0a1882e62ca3faea5fef84", "has": "602081039080840390855afa"}
    found: present in 19,345 bytes
- [ok] no1271a: the implementation never asks a key through ERC-1271
    {"selector": "0x769afe5a4775b56fae0a1882e62ca3faea5fef84", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0x769afe5a4775b56fae0a1882e62ca3faea5fef84", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
