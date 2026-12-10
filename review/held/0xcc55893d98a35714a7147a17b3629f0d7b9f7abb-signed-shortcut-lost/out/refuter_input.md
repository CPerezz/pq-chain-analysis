# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Aurus Token's unused signed transfer would refuse holders with real code

Contract: unnamed 0xcc55893d98a35714a7147a17b3629f0d7b9f7abb
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $2, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xcc55893d98a35714a7147a17b3629f0d7b9f7abb#code)

Why this severity: Only if the owner opens signed transfers would a holder with real code lose them; transfer still works.

What happens: Aurus Token has a signed transfer: a whitelisted delegate submits a holder's ECDSA signature and the token debits the recovered holder. No whitelister or delegate is set at the block; the owner can set one. A holder whose account takes real code would lose it; transfer still works.

What the team can do: Before opening signed transfers, tell holders whose accounts take real code to use transfer instead.

Evidence:
- The [contract's code](https://etherscan.io/address/0xcc55893d98a35714a7147a17b3629f0d7b9f7abb#code) signs BetaDelegatedTransfer and refuses callers that are not whitelisted delegates.
- Its [read functions](https://etherscan.io/address/0xcc55893d98a35714a7147a17b3629f0d7b9f7abb#readContract) show no delegate whitelister set; the owner, an account without code, can set one.

# Sentences of What happens

- what-1: Aurus Token has a signed transfer: a whitelisted delegate submits a holder's ECDSA signature and the token debits the recovered holder.  (checks: gate, recover, typehash, badsig)
- what-2: No whitelister or delegate is set at the block; the owner can set one.  (checks: whitelister, owner, setwlowner, setwldeny)
- what-3: A holder whose account takes real code would lose it; transfer still works.  (checks: recover, transfer)

# Other parts and their checks

- evidence-1: checks typehash, gate, sel
- evidence-2: checks whitelister, owner, ownercode, setwlowner
- justification: checks whitelister, setwlowner, transfer
- action: checks setwlowner, transfer
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] gate: a signed transfer from a caller that is not a whitelisted delegate is refused at the block
    {"call": "0xcc55893d98a35714a7147a17b3629f0d7b9f7abb", "fn": "betaDelegatedTransfer(bytes,address,uint256,uint256,uint256,uint256)(bool)", "args": ["0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b", "0x0000000000000000000000000000000000000002", "1", "0", "0", "99999999"], "from": "0x0000000000000000000000000000000000000001", "reverts_with": "Beta feature only accepts whitelisted delegates"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Beta feature only accepts whitelisted delegates', 'data': '0x08c379a00000000000000000000000000000000000000)
- [ok] sel: the code has the signed transfer function
    {"selector": "0xcc55893d98a35714a7147a17b3629f0d7b9f7abb", "fn": "betaDelegatedTransfer(bytes,address,uint256,uint256,uint256,uint256)"}
    found: 0x21ab11f7 present
- [ok] typehash: the code holds the EIP-712 type string BetaDelegatedTransfer(address to, ...)
    {"bytecode": "0xcc55893d98a35714a7147a17b3629f0d7b9f7abb", "has": "4265746144656c6567617465645472616e73666572286164647265737320746f"}
    found: present in 16,059 bytes
- [ok] recover: the code reverts with 'error determining from address from signature' when the recovery fails
    {"bytecode": "0xcc55893d98a35714a7147a17b3629f0d7b9f7abb", "has": "6572726f722064657465726d696e696e672066726f6d20616464726573732066"}
    found: present in 16,059 bytes
- [ok] badsig: the code debits the recovered holder, reverting 'insufficient funds or bad signature'
    {"bytecode": "0xcc55893d98a35714a7147a17b3629f0d7b9f7abb", "has": "696e73756666696369656e742066756e6473206f7220626164207369676e6174"}
    found: present in 16,059 bytes
- [ok] whitelister: no delegate whitelister is set at the block
    {"call": "0xcc55893d98a35714a7147a17b3629f0d7b9f7abb", "fn": "betaDelegateWhitelister()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] owner: the token's owner at the block
    {"call": "0xcc55893d98a35714a7147a17b3629f0d7b9f7abb", "fn": "owner()(address)", "is": "0x75ba85f3c236b826f7b5921903a9e2853d9b02c6"}
    found: 0x75ba85f3c236b826f7b5921903a9e2853d9b02c6
- [ok] ownercode: the owner has no code at the block
    {"code": "0x75ba85f3c236b826f7b5921903a9e2853d9b02c6", "is": "empty"}
    found: empty, 0 bytes
- [ok] ownernonce: the owner has sent 12 transactions
    {"nonce": "0x75ba85f3c236b826f7b5921903a9e2853d9b02c6", "is": 12}
    found: 12
- [ok] setwlowner: setBetaDelegateWhitelister called by the owner succeeds at the block
    {"call": "0xcc55893d98a35714a7147a17b3629f0d7b9f7abb", "data": "0x97d60d560000000000000000000000000000000000000000000000000000000000000002", "from": "0x75ba85f3c236b826f7b5921903a9e2853d9b02c6", "is": "0x"}
    found: 0x
- [ok] setwldeny: anyone else is refused setting the whitelister
    {"call": "0xcc55893d98a35714a7147a17b3629f0d7b9f7abb", "data": "0x97d60d560000000000000000000000000000000000000000000000000000000000000002", "from": "0x0000000000000000000000000000000000000001", "reverts_with": "only Whitelister or Owner"}
    found: reverted (eth_call: {'message': 'execution reverted: only Whitelister or Owner', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000)
- [ok] transfer: a holder moves its own balance by a direct call with no signature
    {"call": "0xcc55893d98a35714a7147a17b3629f0d7b9f7abb", "fn": "transfer(address,uint256)(bool)", "args": ["0x0000000000000000000000000000000000000002", "1"], "from": "0x75ba85f3c236b826f7b5921903a9e2853d9b02c6", "is": "true"}
    found: True
