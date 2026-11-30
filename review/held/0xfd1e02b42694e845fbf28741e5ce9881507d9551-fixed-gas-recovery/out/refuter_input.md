# The card, as a reader sees it

[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
Wallet gives signature recovery a fixed 3,072 gas; nothing leaves after EIP-8151

Contract: unnamed 0xfd1e02b42694e845fbf28741e5ce9881507d9551
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $2,327, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x46550840f29528f1c203e196cc1082e1c1423c7cddb471748db9517c485ca81d.sol)

Why this severity: The precompile gets a fixed 3,072 gas; no upgrade path exists, so no fix comes without a new wallet.

What happens: This wallet sends ETH or tokens only when two stored keys sign, and checks each signature through a call that gives the recovery precompile exactly 3,072 gas. Under EIP-8151 a recovery costs at least 3,200 gas, so every signature check fails and its 1.29 ETH can never leave.

What the team can do: Sign a transfer of the 1.29 ETH and token balance to a new wallet before EIP-8151 activates; this code has no upgrade path.

Evidence:
- [Bytecode](https://etherscan.io/address/0xfd1e02b42694e845fbf28741e5ce9881507d9551#code): the precompile call has gas 0x0c00 (3,072), and a failed call hits an invalid opcode.
- [A transfer](https://etherscan.io/tx/0x790e85fa6ccf1123973b8d1bf8accfcf1f45e8f083408125a240002a35a4a4ba) by a copy of this code succeeds today and fails when replayed under EIP-8151.

# Sentences of What happens

- what-1: This wallet sends ETH or tokens only when two stored keys sign, and checks each signature through a call that gives the recovery precompile exactly 3,072 gas.  (checks: gas, dispatch, o1, o2)
- what-2: Under EIP-8151 a recovery costs at least 3,200 gas, so every signature check fails and its 1.29 ETH can never leave.  (checks: gas, replay-today, replay-8151, bal)

# Other parts and their checks

- evidence-1: checks gas
- evidence-2: checks copy-code, copy-gas, copy-tx, replay-today, replay-8151
- justification: checks gas, dispatch, selfonly, nodelegate
- action: checks o1, o2, c1, c2, bal
- whose (users): checks o1, o2, bal
- pattern PQ-14, severity CRITICAL, impact funds-locked, evidence level executed

# The author's checks, as run

- [ok] gas: STATICCALL to 0x01 with gas 0x0c00 (3,072); a failed call jumps to INVALID
    {"bytecode": "0xfd1e02b42694e845fbf28741e5ce9881507d9551", "has": "60206000608060006001610c00fa15156100d057fe"}
    found: present in 1,041 bytes
- [ok] dispatch: the dispatcher lists seven functions and stops otherwise
    {"bytecode": "0xfd1e02b42694e845fbf28741e5ce9881507d9551", "has": "608060405260e060020a6000350463f063042d811461005c57639d55b53f811461006657637065cb4881146100705763173825d9811461007a57637fb372b0811461008457632f54bf6e811461008e5763c19d93fb811461009857005b"}
    found: present in 1,041 bytes
- [ok] selfonly: the three key-changing functions require msg.sender to be the wallet itself
    {"bytecode": "0xfd1e02b42694e845fbf28741e5ce9881507d9551", "has": "6004356000815414153033141517156101aa57fe5b60018155005b6004356001815414153033141517156101c557fe5b60008155005b600435602435600081541415600383541415303314151717156101ea57fe"}
    found: present in 1,041 bytes
- [ok] nodelegate: the wallet runs its own 1,041-byte code, not a proxy
    {"code": "0xfd1e02b42694e845fbf28741e5ce9881507d9551", "is": "contract", "bytes": 1041}
    found: contract, 1,041 bytes
- [ok] o1: 0xa168e54d… is a stored key
    {"storage": "0xfd1e02b42694e845fbf28741e5ce9881507d9551", "slot": "0x000000000000000000000000a168e54dee232e553517a5d0a7dfedda064e0963", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] o2: 0xecca2883… is a stored key
    {"storage": "0xfd1e02b42694e845fbf28741e5ce9881507d9551", "slot": "0x000000000000000000000000ecca2883b1ab175e22d48d8de14eb7feeb46600d", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] c1: key 1 has no code
    {"code": "0xa168e54dee232e553517a5d0a7dfedda064e0963", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: key 2 has no code
    {"code": "0xecca2883b1ab175e22d48d8de14eb7feeb46600d", "is": "empty"}
    found: empty, 0 bytes
- [ok] bal: the wallet holds 1.29 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xfd1e02b42694e845fbf28741e5ce9881507d9551"], "is": "1289507279268591471"}
    found: 1289507279268591471
- [ok] copy-code: the replayed wallet runs 1,041 bytes of code too
    {"code": "0x94fde2d6ac81379872dc6c7a1a6b9226662dacd2", "is": "contract", "bytes": 1041}
    found: contract, 1,041 bytes
- [ok] copy-gas: the copy has the same 3,072-gas precompile call
    {"bytecode": "0x94fde2d6ac81379872dc6c7a1a6b9226662dacd2", "has": "60206000608060006001610c00fa15156100d057fe"}
    found: present in 1,041 bytes
- [ok] copy-tx: the replayed transaction calls the copy directly and succeeded
    {"tx": "0x790e85fa6ccf1123973b8d1bf8accfcf1f45e8f083408125a240002a35a4a4ba", "to": "0x94fde2d6ac81379872dc6c7a1a6b9226662dacd2", "ok": true}
    found: block 26,353,316, to 0x94fde2d6ac81379872dc6c7a1a6b9226662dacd2, succeeded
- [ok] replay-today: the transfer passes under today's rules
    {"replay": "0x790e85fa6ccf1123973b8d1bf8accfcf1f45e8f083408125a240002a35a4a4ba", "run": "today", "ok": true}
    found: today: succeeded
- [ok] replay-8151: the same transfer fails under EIP-8151 with no signer migrated
    {"replay": "0x790e85fa6ccf1123973b8d1bf8accfcf1f45e8f083408125a240002a35a4a4ba", "run": "eip8151", "ok": false}
    found: eip8151: failed
