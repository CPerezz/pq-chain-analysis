# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Weighted multisig: fixed owners, funds lock if enough of them get real code

Contract: unnamed 0x67cac8b75357e944d893d426d349f64013ddba76
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $927, whose funds not established (this address)
Activity: 1,480 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0x2292f359a7f12f381115525c993737376254f796b80aca2fec58a64a8c83d5b6.sol)

Why this severity: Works until owners move to real code; owners are fixed, so losing enough signing weight locks funds.

What happens: This wallet pays out when an owner calls it with ECDSA signatures of owners whose weights reach 3; the three fixed owners weigh 2, 1 and 1. An owner with real code no longer adds weight; an EIP-7702 delegation keeps working. If the weight-2 owner or both others take real code, the funds lock.

What the team can do: Owners: move the funds to a wallet with replaceable owners before owner 0x924c…2b2d, or both other owners, move their accounts to real code.

Evidence:
- [A real transfer](https://etherscan.io/tx/0x000ab01904fef9623a27be6930e6142ae1cf5567489382a5543cfe811de5c611) passes today and reverts on the fork once co-signer 0xd3c0…a78b has real code.
- [The wallet](https://etherscan.io/address/0x67cac8b75357e944d893d426d349f64013ddba76#code) is in use: owner 0x924c…2b2d has sent 6,083 transactions; no owner has code.

# Sentences of What happens

- what-1: This wallet pays out when an owner calls it with ECDSA signatures of owners whose weights reach 3; the three fixed owners weigh 2, 1 and 1.  (checks: owners, w0, w1, w2, thresh, notowner, weightadd, thresholdcmp)
- what-2: An owner with real code no longer adds weight; an EIP-7702 delegation keeps working. If the weight-2 owner or both others take real code, the funds lock.  (checks: replaycode, replaydeleg, weightadd, dispatch)

# Other parts and their checks

- evidence-1: checks tx, replaycode, replaydeleg
- evidence-2: checks n0, c0, c1, c2, tx2
- justification: checks dispatch, weightadd, thresh, n0, n1, n2
- action: checks owners, w0, w1, w2, thresh
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists eleven functions: execute plus views; none sets owners, weights or the threshold
    {"bytecode": "0x67cac8b75357e944d893d426d349f64013ddba76", "has": "6080604052600436106100a05760003560e01c806396c82e571161006457806396c82e5714610205578063a0e67e2b14610230578063a7cac8461461025b578063abde249a14610298578063affed0e0146102d5578063e75235b814610300576100f5565b8063025e7c27146100fa5780632f54bf6e146101375780633aecd0e31461017457806342cde4e8146101b157806384d2176c146101dc576100f5565b"}
    found: present in 8,811 bytes
- [ok] notowner: execute reverts 'not owner' unless the caller is an owner
    {"bytecode": "0x67cac8b75357e944d893d426d349f64013ddba76", "has": "6e6f74206f776e6572"}
    found: present in 8,811 bytes
- [ok] invalid: a recovered address that is not an owner reverts 'Invalid signer'
    {"bytecode": "0x67cac8b75357e944d893d426d349f64013ddba76", "has": "496e76616c6964207369676e6572"}
    found: present in 8,811 bytes
- [ok] weightadd: each recovered signer's weight is read from the weights mapping and added to the running sum
    {"bytecode": "0x67cac8b75357e944d893d426d349f64013ddba76", "has": "6000205483610883919061"}
    found: present in 8,811 bytes
- [ok] thresholdcmp: the sum is compared with the threshold in slot 4
    {"bytecode": "0x67cac8b75357e944d893d426d349f64013ddba76", "has": "506004548110156108df57"}
    found: present in 8,811 bytes
- [ok] owners: the wallet has three owners
    {"call": "0x67cac8b75357e944d893d426d349f64013ddba76", "data": "0xa0e67e2b", "is": "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000924c7387c0dabe05dfd644be2c0586d961701b2d000000000000000000000000ce37e8fb5698f9ca2474e8630bb265434b7907a2000000000000000000000000d3c0d33895fffb4519b220b57a0ee004a4daa78b"}
    found: 0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000924c7387c0dabe05dfd644be2c0586d961701b2d00000000
- [ok] thresh: the threshold is 3
    {"storage": "0x67cac8b75357e944d893d426d349f64013ddba76", "slot": "0x4", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] w0: owner 0x924c weighs 2
    {"storage": "0x67cac8b75357e944d893d426d349f64013ddba76", "slot": "0xe34dabfaae9285a65c95e9baa1498c6485ea2ecd267e87785bccee5a8f5a23ae", "is": "0x0000000000000000000000000000000000000000000000000000000000000002"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000002
- [ok] w1: owner 0xce37 weighs 1
    {"storage": "0x67cac8b75357e944d893d426d349f64013ddba76", "slot": "0x3aed8be38aed61fe2b199a5dda47e5071e68928c398247747e32c042e2a0db8b", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] w2: owner 0xd3c0 weighs 1
    {"storage": "0x67cac8b75357e944d893d426d349f64013ddba76", "slot": "0x93b3316373f8fb4416a9e022d75009adaef1226d74ca7e668aa91e21754cb9c8", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] c0: owner 0x924c has no code
    {"code": "0x924c7387c0dabe05dfd644be2c0586d961701b2d", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: owner 0xce37 has no code
    {"code": "0xce37e8fb5698f9ca2474e8630bb265434b7907a2", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: owner 0xd3c0 has no code
    {"code": "0xd3c0d33895fffb4519b220b57a0ee004a4daa78b", "is": "empty"}
    found: empty, 0 bytes
- [ok] n0: owner 0x924c has sent 6,083 transactions
    {"nonce": "0x924c7387c0dabe05dfd644be2c0586d961701b2d", "is": 6083}
    found: 6083
- [ok] n1: owner 0xce37 has sent 229 transactions
    {"nonce": "0xce37e8fb5698f9ca2474e8630bb265434b7907a2", "is": 229}
    found: 229
- [ok] n2: owner 0xd3c0 signs but has never sent a transaction
    {"nonce": "0xd3c0d33895fffb4519b220b57a0ee004a4daa78b", "is": 0}
    found: 0
- [ok] tx: a real execute call to this wallet succeeded
    {"tx": "0x000ab01904fef9623a27be6930e6142ae1cf5567489382a5543cfe811de5c611", "to": "0x67cac8b75357e944d893d426d349f64013ddba76", "ok": true}
    found: block 26,415,898, to 0x67cac8b75357e944d893d426d349f64013ddba76, succeeded
- [ok] tx2: another recent execute call succeeded
    {"tx": "0x96412a1bbe14f0b5c2f241df4ea2ab35153a0a62efb9057c15e6014ac4788f92", "to": "0x67cac8b75357e944d893d426d349f64013ddba76", "ok": true}
    found: block 26,343,003, to 0x67cac8b75357e944d893d426d349f64013ddba76, succeeded
- [ok] replaycode: with real code at co-signer 0xd3c0 the transfer reverts
    {"replay": "0x000ab01904fef9623a27be6930e6142ae1cf5567489382a5543cfe811de5c611", "run": "eip8151_signer_code", "ok": false}
    found: eip8151_signer_code: failed
- [ok] replaydeleg: with an EIP-7702 delegation at the co-signer it still passes
    {"replay": "0x000ab01904fef9623a27be6930e6142ae1cf5567489382a5543cfe811de5c611", "run": "eip8151_signer_delegated", "ok": true}
    found: eip8151_signer_delegated: succeeded
