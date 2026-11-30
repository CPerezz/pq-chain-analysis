# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Wallet holding 15 ETH locks once three of its five fixed signers take real code

Contract: unnamed 0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $27,068, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xe87399cf8ece0316801a03f240c68d07c89fe538a0f829f6f3ed13e14e5a373f.sol)

Why this severity: Nothing replaces a signer; the owners must move the funds before three take real code.

What happens: This wallet runs any call once 3 of its 5 fixed signers sign it with ECDSA; anyone can relay it. A signer whose account takes real code stops counting (an EIP-7702 delegation still counts), so three signers taking real code lock it.

What the team can do: Move the funds to a wallet with replaceable signers before a third of the five signers moves its account to real code.

Evidence:
- [A real execute](https://etherscan.io/tx/0x54ee759a7c7a6171e8243d365e95129602fdeaac6f8a2f35fce79d9136d9bba3) on this wallet passed on its signers' ECDSA signatures.
- [The wallet](https://etherscan.io/address/0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55) holds 15 ETH and needs 3 of 5 signers; none holds code.

# Sentences of What happens

- what-1: This wallet runs any call once 3 of its 5 fixed signers sign it with ECDSA; anyone can relay it.  (checks: thr, len, o0, o1, o2, o3, o4, exec)
- what-2: A signer whose account takes real code stops counting (an EIP-7702 delegation still counts), so three signers taking real code lock it.  (checks: thr, dispatch)

# Other parts and their checks

- evidence-1: checks tx1, exec
- evidence-2: checks bal, thr, len, c0, c1, c2, c3, c4
- justification: checks dispatch, thr, len
- action: checks thr, len, dispatch
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists four functions (threshold, ownersArr, nonce, execute); none writes the signers
    {"bytecode": "0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55", "has": "6080604052600436106100615763ffffffff7c010000000000000000000000000000000000000000000000000000000060003504166342cde4e88114610063578063aa5df9e21461008a578063affed0e0146100be578063f12d394f146100d357"}
    found: present in 1,179 bytes
- [ok] exec: the wallet acts through execute, which takes the signers' v, r, s values
    {"selector": "0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55", "fn": "execute(uint8[],bytes32[],bytes32[],address,uint256,bytes)"}
    found: 0xf12d394f present
- [ok] thr: three signatures are needed
    {"call": "0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55", "fn": "threshold()(uint256)", "is": "3"}
    found: 3
- [ok] len: the signer list has five entries
    {"storage": "0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55", "slot": "0x3", "is": "0x0000000000000000000000000000000000000000000000000000000000000005"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000005
- [ok] o0: signer 1
    {"call": "0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55", "fn": "ownersArr(uint256)(address)", "args": ["0"], "is": "0x1f16fad5c48617784c751b37f84a41245a5335c9"}
    found: 0x1f16fad5c48617784c751b37f84a41245a5335c9
- [ok] o1: signer 2
    {"call": "0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55", "fn": "ownersArr(uint256)(address)", "args": ["1"], "is": "0x32f03c961718edc8fd303a4269d6fd005062d5a8"}
    found: 0x32f03c961718edc8fd303a4269d6fd005062d5a8
- [ok] o2: signer 3
    {"call": "0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55", "fn": "ownersArr(uint256)(address)", "args": ["2"], "is": "0x4987b8b16ca131a4cbdd4ee7bd8e928438122b7f"}
    found: 0x4987b8b16ca131a4cbdd4ee7bd8e928438122b7f
- [ok] o3: signer 4
    {"call": "0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55", "fn": "ownersArr(uint256)(address)", "args": ["3"], "is": "0x60218acb01ce49dbd2df707f3322c8bab37df4c5"}
    found: 0x60218acb01ce49dbd2df707f3322c8bab37df4c5
- [ok] o4: signer 5
    {"call": "0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55", "fn": "ownersArr(uint256)(address)", "args": ["4"], "is": "0xfe755479e466527ae664482623ead358eb4c0021"}
    found: 0xfe755479e466527ae664482623ead358eb4c0021
- [ok] c0: signer 1 holds no code
    {"code": "0x1f16fad5c48617784c751b37f84a41245a5335c9", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: signer 2 holds no code
    {"code": "0x32f03c961718edc8fd303a4269d6fd005062d5a8", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: signer 3 holds no code
    {"code": "0x4987b8b16ca131a4cbdd4ee7bd8e928438122b7f", "is": "empty"}
    found: empty, 0 bytes
- [ok] c3: signer 4 holds no code
    {"code": "0x60218acb01ce49dbd2df707f3322c8bab37df4c5", "is": "empty"}
    found: empty, 0 bytes
- [ok] c4: signer 5 holds no code
    {"code": "0xfe755479e466527ae664482623ead358eb4c0021", "is": "empty"}
    found: empty, 0 bytes
- [ok] n0: signer 1 never sent a transaction (presumed live)
    {"nonce": "0x1f16fad5c48617784c751b37f84a41245a5335c9", "is": 0}
    found: 0
- [ok] used: the wallet has executed 252 signed calls
    {"storage": "0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55", "slot": "0x0", "is": "0x00000000000000000000000000000000000000000000000000000000000000fc"}
    found: 0x00000000000000000000000000000000000000000000000000000000000000fc
- [ok] bal: the wallet holds 15 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55"], "is": "15000002063577777777"}
    found: 15000002063577777777
- [ok] tx1: a real execute call to this wallet succeeded
    {"tx": "0x54ee759a7c7a6171e8243d365e95129602fdeaac6f8a2f35fce79d9136d9bba3", "to": "0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55", "ok": true}
    found: block 5,943,943, to 0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55, succeeded
- [ok] no1271a: the code never asks a signer through ERC-1271
    {"selector": "0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
