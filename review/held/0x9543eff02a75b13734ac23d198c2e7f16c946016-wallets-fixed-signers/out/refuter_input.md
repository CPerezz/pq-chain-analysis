# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BitGo-style wallet locks its funds only once all three signers take real code

Contract: unnamed 0x9543eff02a75b13734ac23d198c2e7f16c946016
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $9, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xe425283a2f538b36f20c4c28c5c364adad1b6f019cd5b622f382e206f9326720.sol)

Why this severity: A signer with real code still approves by calling the wallet; funds lock only once all three signers have real code.

What happens: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. Its 0.0047 ETH locks only once all three signers have real code.

What the team can do: Have two signers move the ETH to a wallet with replaceable signers before the last of the three signer accounts takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x9543eff02a75b13734ac23d198c2e7f16c946016#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.

# Sentences of What happens

- what-1: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves.  (checks: callergate, ecrec, issigner, notself, slen, s3, dispatch)
- what-2: A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working.  (checks: callergate, ecrec, no1271a, no1271b)
- what-3: Its 0.0047 ETH locks only once all three signers have real code.  (checks: bal, callergate, notself, slen)

# Other parts and their checks

- evidence-1: checks callergate, ecrec, issigner, notself
- justification: checks callergate, ecrec, issigner, notself, slen
- action: checks s0, s1, s2, s3, slen, c0, c1, c2
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the wallet's function list; none replaces a signer or upgrades the code
    {"bytecode": "0x9543eff02a75b13734ac23d198c2e7f16c946016", "has": "630dcd7a6c81146101175780632079fb9a146101935780632da03409146101c757806339125215146101ee5780637df73e27146102a2578063a0b7967b146102d7578063a68a76cc146102fe578063abe3219c14610313578063fc0f392d14610328575b"}
    found: present in 3,756 bytes
- [ok] callergate: the payout path passes msg.sender to the isSigner routine and reverts unless the caller is a signer
    {"bytecode": "0x9543eff02a75b13734ac23d198c2e7f16c946016", "has": "61054d336107b6565b15156105585760"}
    found: present in 3,756 bytes
- [ok] ecrec: the second signature is recovered by a call to precompile 1 forwarding all remaining gas
    {"bytecode": "0x9543eff02a75b13734ac23d198c2e7f16c946016", "has": "60019360a0808501949193601f19840193928390039091019190865af115"}
    found: present in 3,756 bytes
- [ok] issigner: the recovered address must pass the isSigner check
    {"bytecode": "0x9543eff02a75b13734ac23d198c2e7f16c946016", "has": "610936816107b6565b1515610941"}
    found: present in 3,756 bytes
- [ok] notself: the recovered address must differ from msg.sender
    {"bytecode": "0x9543eff02a75b13734ac23d198c2e7f16c946016", "has": "600160a060020a03811633141561095757600080fd"}
    found: present in 3,756 bytes
- [ok] no1271a: the code never asks a signer through ERC-1271
    {"selector": "0x9543eff02a75b13734ac23d198c2e7f16c946016", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0x9543eff02a75b13734ac23d198c2e7f16c946016", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] slen: the signers array holds three entries
    {"storage": "0x9543eff02a75b13734ac23d198c2e7f16c946016", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] s0: signer 0
    {"call": "0x9543eff02a75b13734ac23d198c2e7f16c946016", "fn": "signers(uint256)(address)", "args": [0], "is": "0xbc17029c2fdac6176ff42090914980a07a396d57"}
    found: 0xbc17029c2fdac6176ff42090914980a07a396d57
- [ok] s1: signer 1
    {"call": "0x9543eff02a75b13734ac23d198c2e7f16c946016", "fn": "signers(uint256)(address)", "args": [1], "is": "0xb79ff94b53a4dc526095b2c12d2157d4bf61f9d0"}
    found: 0xb79ff94b53a4dc526095b2c12d2157d4bf61f9d0
- [ok] s2: signer 2
    {"call": "0x9543eff02a75b13734ac23d198c2e7f16c946016", "fn": "signers(uint256)(address)", "args": [2], "is": "0x420493d79fb6bfc1e7d6de4654f1ad5f35063375"}
    found: 0x420493d79fb6bfc1e7d6de4654f1ad5f35063375
- [ok] s3: there is no fourth signer
    {"call": "0x9543eff02a75b13734ac23d198c2e7f16c946016", "fn": "signers(uint256)(address)", "args": [3], "reverts": true}
    found: reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidFEOpcode'})
- [ok] c0: signer 0 has no code
    {"code": "0xbc17029c2fdac6176ff42090914980a07a396d57", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: signer 1 has no code
    {"code": "0xb79ff94b53a4dc526095b2c12d2157d4bf61f9d0", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: signer 2 has no code
    {"code": "0x420493d79fb6bfc1e7d6de4654f1ad5f35063375", "is": "empty"}
    found: empty, 0 bytes
- [ok] safe: safe mode is off
    {"call": "0x9543eff02a75b13734ac23d198c2e7f16c946016", "fn": "safeMode()(bool)", "is": false}
    found: False
- [ok] bal: the wallet holds 0.0047176 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x9543eff02a75b13734ac23d198c2e7f16c946016"], "is": "4717600000000000"}
    found: 4717600000000000
