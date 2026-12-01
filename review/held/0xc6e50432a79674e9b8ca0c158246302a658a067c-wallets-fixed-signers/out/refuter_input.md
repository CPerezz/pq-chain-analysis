# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Wallet holding 623,239 USDC locks only if all three signers take real code

Contract: unnamed 0xc6e50432a79674e9b8ca0c158246302a658a067c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $623,082, whose funds not established (this address)
Activity: 6 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xedcabd6bb4ab6f079dc0f57b4dad5f1cf6713f48f120bd4cda81b9c558ac331e.sol)

Why this severity: A signer with real code still approves by calling; funds lock only once all three signers have real code.

What happens: This wallet pays out when one of three fixed signers calls it and a second signer's ECDSA signature is recovered. A signer whose account takes real code can still call, but its signature fails; a delegation still works. Funds lock once all three take real code.

What the team can do: Before all three signers take real code, have one call and another sign a transfer of the funds to a wallet with changeable signers.

Evidence:
- [A real USDC payout](https://etherscan.io/tx/0xd76fc809a622388b1be734725c26fff7dff98d9d630d1898696b97be87414516) reverts under EIP-8151 when its co-signer has real code, and passes with a delegation.
- [The wallet](https://etherscan.io/address/0xc6e50432a79674e9b8ca0c158246302a658a067c) holds 623,239 USDC and no ETH; its three signers hold no code.

# Sentences of What happens

- what-1: This wallet pays out when one of three fixed signers calls it and a second signer's ECDSA signature is recovered.  (checks: gateno, gateyes, selfstr, replaytx, dispatch)
- what-2: A signer whose account takes real code can still call, but its signature fails; a delegation still works. Funds lock once all three take real code.  (checks: replaycode, replaydeleg, gateyes, no1271a, no1271b)

# Other parts and their checks

- evidence-1: checks replaytx, replaycode, replaydeleg
- evidence-2: checks usdc, bal, c0, c1, c2
- justification: checks gateno, gateyes, selfstr, replaycode, replaydeleg
- action: checks s0, s1, s2, c0, c1, c2, gateyes
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level executed

# The author's checks, as run

- [ok] dispatch: the dispatcher lists the wallet's functions; none sets signers
    {"bytecode": "0xc6e50432a79674e9b8ca0c158246302a658a067c", "has": "6080604052600436106100c5576000357c0100000000000000000000000000000000000000000000000000000000900463ffffffff1680630dcd7a6c146101425780632079fb9a146102095780632da034091461027657806339125215146102d957806373bb0cb5146103c65780637df73e2714610413578063a0b7967b1461046e578063a275425914610499578063a68a76cc1461055c578063abe3219c146105a6578063d258967b146105d5578063ed9989c114610672578063fc0f392d146106b357"}
    found: present in 11,779 bytes
- [ok] gateno: sendMultiSig from a non-signer reverts at the caller check
    {"call": "0xc6e50432a79674e9b8ca0c158246302a658a067c", "data": "0x391252150000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "from": "0x000000000000000000000000000000000000dead", "reverts_with": "Invalid signer"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Invalid signer', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000)
- [ok] gateyes: the same call from stored signer 0 passes the caller check by address alone
    {"call": "0xc6e50432a79674e9b8ca0c158246302a658a067c", "data": "0x391252150000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "from": "0xe110abb2e909e7e1d2177b59b44f5a465edf062e", "reverts_with": "Transaction has expired"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Transaction has expired', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000)
- [ok] selfstr: the recovered signer must differ from the caller
    {"bytecode": "0xc6e50432a79674e9b8ca0c158246302a658a067c", "has": "43616e6e6f742073656c6620617070726f7665207472616e73616374696f6e"}
    found: present in 11,779 bytes
- [ok] replaytx: the replayed payout is a direct call to this wallet
    {"tx": "0xd76fc809a622388b1be734725c26fff7dff98d9d630d1898696b97be87414516", "to": "0xc6e50432a79674e9b8ca0c158246302a658a067c", "ok": true}
    found: block 26,385,856, to 0xc6e50432a79674e9b8ca0c158246302a658a067c, succeeded
- [ok] replaytoday: the payout still succeeds under EIP-8151 with nobody migrating
    {"replay": "0xd76fc809a622388b1be734725c26fff7dff98d9d630d1898696b97be87414516", "run": "eip8151", "ok": true}
    found: eip8151: succeeded
- [ok] replaycode: the payout reverts under EIP-8151 when the recovered signer has real code
    {"replay": "0xd76fc809a622388b1be734725c26fff7dff98d9d630d1898696b97be87414516", "run": "eip8151_signer_code", "ok": false}
    found: eip8151_signer_code: failed
- [ok] replaydeleg: it still succeeds when that signer only has an EIP-7702 delegation
    {"replay": "0xd76fc809a622388b1be734725c26fff7dff98d9d630d1898696b97be87414516", "run": "eip8151_signer_delegated", "ok": true}
    found: eip8151_signer_delegated: succeeded
- [ok] usdc: the wallet holds 623,239.37 USDC
    {"call": "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "fn": "balanceOf(address)(uint256)", "args": ["0xc6e50432a79674e9b8ca0c158246302a658a067c"], "is": "623239368280"}
    found: 623239368280
- [ok] bal: the wallet holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xc6e50432a79674e9b8ca0c158246302a658a067c"], "is": "0"}
    found: 0
- [ok] safemode: safe mode is off
    {"call": "0xc6e50432a79674e9b8ca0c158246302a658a067c", "fn": "safeMode()(bool)", "is": false}
    found: False
- [ok] no1271a: the code never asks a signer through ERC-1271
    {"selector": "0xc6e50432a79674e9b8ca0c158246302a658a067c", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0xc6e50432a79674e9b8ca0c158246302a658a067c", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] s0: stored signer 0 at the block
    {"call": "0xc6e50432a79674e9b8ca0c158246302a658a067c", "fn": "signers(uint256)(address)", "args": [0], "is": "0xe110abb2e909e7e1d2177b59b44f5a465edf062e"}
    found: 0xe110abb2e909e7e1d2177b59b44f5a465edf062e
- [ok] c0: signer 0 has no code
    {"code": "0xe110abb2e909e7e1d2177b59b44f5a465edf062e", "is": "empty"}
    found: empty, 0 bytes
- [ok] n0: signer 0 has sent 59 transactions
    {"nonce": "0xe110abb2e909e7e1d2177b59b44f5a465edf062e", "is": 59}
    found: 59
- [ok] s1: stored signer 1 at the block
    {"call": "0xc6e50432a79674e9b8ca0c158246302a658a067c", "fn": "signers(uint256)(address)", "args": [1], "is": "0xd4e678e050d1840beab60ef7aef54c338f0ec23b"}
    found: 0xd4e678e050d1840beab60ef7aef54c338f0ec23b
- [ok] c1: signer 1 has no code
    {"code": "0xd4e678e050d1840beab60ef7aef54c338f0ec23b", "is": "empty"}
    found: empty, 0 bytes
- [ok] n1: signer 1 has sent 0 transactions
    {"nonce": "0xd4e678e050d1840beab60ef7aef54c338f0ec23b", "is": 0}
    found: 0
- [ok] s2: stored signer 2 at the block
    {"call": "0xc6e50432a79674e9b8ca0c158246302a658a067c", "fn": "signers(uint256)(address)", "args": [2], "is": "0xeda319933e36ef3dc813842b9da448d353819f9f"}
    found: 0xeda319933e36ef3dc813842b9da448d353819f9f
- [ok] c2: signer 2 has no code
    {"code": "0xeda319933e36ef3dc813842b9da448d353819f9f", "is": "empty"}
    found: empty, 0 bytes
- [ok] n2: signer 2 has sent 0 transactions
    {"nonce": "0xeda319933e36ef3dc813842b9da448d353819f9f", "is": 0}
    found: 0
