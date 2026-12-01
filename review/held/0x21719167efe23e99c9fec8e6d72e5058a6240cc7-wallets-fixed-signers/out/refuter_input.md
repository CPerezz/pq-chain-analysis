# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BitGo-style wallet locks its ETH only once all three signers take real code

Contract: unnamed 0x21719167efe23e99c9fec8e6d72e5058a6240cc7
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $4, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x5472bd44a478e30089e438daec473fec7b6f49cb17e5ad654b9dc79484cb584d.sol)

Why this severity: Breaks only once all three signers move to real code; a signer with code still approves by calling in.

What happens: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. Its 0.0024 ETH locks only once all three signers have real code.

What the team can do: Have two signers move the ETH to a wallet with replaceable signers before the last of the three signer accounts takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x21719167efe23e99c9fec8e6d72e5058a6240cc7#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.

# Sentences of What happens

- what-1: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves.  (checks: dispatch, callergate, ecrec, precomp, issigner, notself, slen, s3)
- what-2: A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working.  (checks: callergate, ecrec, no1271a, no1271b)
- what-3: Its 0.0024 ETH locks only once all three signers have real code.  (checks: bal, callergate, notself, slen)

# Other parts and their checks

- evidence-1: checks callergate, ecrec, issigner, notself
- justification: checks callergate, ecrec, issigner, notself, slen
- action: checks s0, s1, s2, s3, slen, c0, c1, c2
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the wallet's function list; none replaces a signer or upgrades the code
    {"bytecode": "0x21719167efe23e99c9fec8e6d72e5058a6240cc7", "has": "0dcd7a6c81146100e25780632079fb9a146101025780632da0340914610138578063687be797146101585780637df73e2714610178578063a0b7967b146101a5578063a68a76cc146101c7578063abe3219c146101dc578063fc0f392d146101f157"}
    found: present in 4,918 bytes
- [ok] callergate: the sequence-id step passes msg.sender to the isSigner routine and reverts unless the caller is a signer
    {"bytecode": "0x21719167efe23e99c9fec8e6d72e5058a6240cc7", "has": "600080610841336105df565b151561084c57"}
    found: present in 4,918 bytes
- [ok] ecrec: the second signature is recovered by a call forwarding all remaining gas
    {"bytecode": "0x21719167efe23e99c9fec8e6d72e5058a6240cc7", "has": "60206040516020810390808403906000865af115"}
    found: present in 4,918 bytes
- [ok] precomp: the recovery call goes to precompile 1 (ecrecover)
    {"bytecode": "0x21719167efe23e99c9fec8e6d72e5058a6240cc7", "has": "600186828585"}
    found: present in 4,918 bytes
- [ok] issigner: the recovered address must pass the isSigner check
    {"bytecode": "0x21719167efe23e99c9fec8e6d72e5058a6240cc7", "has": "610764816105df565b151561076f57"}
    found: present in 4,918 bytes
- [ok] notself: the recovered address must differ from msg.sender
    {"bytecode": "0x21719167efe23e99c9fec8e6d72e5058a6240cc7", "has": "600160a060020a03811633141561078557600080fd"}
    found: present in 4,918 bytes
- [ok] no1271a: the code never asks a signer through ERC-1271
    {"bytecode": "0x21719167efe23e99c9fec8e6d72e5058a6240cc7", "has": "1626ba7e", "absent": true}
    found: absent in 4,918 bytes
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"bytecode": "0x21719167efe23e99c9fec8e6d72e5058a6240cc7", "has": "20c13b0b", "absent": true}
    found: absent in 4,918 bytes
- [ok] slen: the signers array holds three entries
    {"storage": "0x21719167efe23e99c9fec8e6d72e5058a6240cc7", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] s0: signer 0
    {"call": "0x21719167efe23e99c9fec8e6d72e5058a6240cc7", "fn": "signers(uint256)(address)", "args": [0], "is": "0xa6e532657fea10124140bc019de6f180da75fde7"}
    found: 0xa6e532657fea10124140bc019de6f180da75fde7
- [ok] s1: signer 1
    {"call": "0x21719167efe23e99c9fec8e6d72e5058a6240cc7", "fn": "signers(uint256)(address)", "args": [1], "is": "0x2b2b62d08414308a9f85330873564a3fcd1718bf"}
    found: 0x2b2b62d08414308a9f85330873564a3fcd1718bf
- [ok] s2: signer 2
    {"call": "0x21719167efe23e99c9fec8e6d72e5058a6240cc7", "fn": "signers(uint256)(address)", "args": [2], "is": "0x60379ef6998f09dbce0914e5a0de503ad73c8aba"}
    found: 0x60379ef6998f09dbce0914e5a0de503ad73c8aba
- [ok] s3: there is no fourth signer
    {"call": "0x21719167efe23e99c9fec8e6d72e5058a6240cc7", "fn": "signers(uint256)(address)", "args": [3], "reverts": true}
    found: reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidFEOpcode'})
- [ok] c0: signer 0 has no code
    {"code": "0xa6e532657fea10124140bc019de6f180da75fde7", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: signer 1 has no code
    {"code": "0x2b2b62d08414308a9f85330873564a3fcd1718bf", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: signer 2 has no code
    {"code": "0x60379ef6998f09dbce0914e5a0de503ad73c8aba", "is": "empty"}
    found: empty, 0 bytes
- [ok] safe: safe mode is off
    {"call": "0x21719167efe23e99c9fec8e6d72e5058a6240cc7", "fn": "safeMode()(bool)", "is": false}
    found: False
- [ok] bal: the wallet holds 0.00237185 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x21719167efe23e99c9fec8e6d72e5058a6240cc7"], "is": "2371850000000000"}
    found: 2371850000000000
