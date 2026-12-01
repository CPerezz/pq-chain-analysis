# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Empty BitGo-style wallet would lock once all three signers take real code

Contract: unnamed 0x79513c52a771830fb97b3912e47cde50f0227f53
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 1 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x2ee9610dc4b5d29a9ce3981aa26bd19cab34cbe60ee46aed0e256239350093e0.sol)

Why this severity: A signer with real code still approves by calling the wallet; funds lock only once all three signers have real code.

What happens: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves; it holds no ETH at the block. A signer with real code can still call but no longer co-sign, so funds lock only once all three have real code. An EIP-7702 delegation keeps working.

What the team can do: Send no new funds here; have a signer move anything received to a wallet with replaceable signers before the last signer takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x79513c52a771830fb97b3912e47cde50f0227f53#code) requires a signer as caller and recovers a different second signer with ecrecover.
- [A signed send](https://etherscan.io/tx/0x0a0c3b26cff9e518a56e32eedf8a434e2f1f68a5843f094e90dba2b5f245f94a) on this wallet succeeded at block 25,864,021.

# Sentences of What happens

- what-1: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves; it holds no ETH at the block.  (checks: callergate, ecrec, precomp, issigner, notself, slen, s3, eth)
- what-2: A signer with real code can still call but no longer co-sign, so funds lock only once all three have real code. An EIP-7702 delegation keeps working.  (checks: callergate, notself, no1271a, no1271b)

# Other parts and their checks

- evidence-1: checks callergate, ecrec, issigner, notself
- evidence-2: checks payout
- justification: checks callergate, ecrec, issigner, notself, slen
- action: checks slen, s0, s1, s2, s3, dispatch
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the wallet's function list; none replaces a signer or upgrades the code
    {"bytecode": "0x79513c52a771830fb97b3912e47cde50f0227f53", "has": "630dcd7a6c146101335780632079fb9a146101fa5780632da034091461026757806339125215146102ca5780637df73e27146103b7578063a0b7967b14610412578063a68a76cc1461043d578063abe3219c14610494578063fc0f392d146104c3575b"}
    found: present in 5,309 bytes
- [ok] callergate: sendMultiSig passes msg.sender to the isSigner routine and reverts unless the caller is a signer
    {"bytecode": "0x79513c52a771830fb97b3912e47cde50f0227f53", "has": "6104e633610ad5565b15156104f157600080fd5b"}
    found: present in 5,309 bytes
- [ok] ecrec: the second signature is recovered by a call forwarding all remaining gas
    {"bytecode": "0x79513c52a771830fb97b3912e47cde50f0227f53", "has": "6020810390808403906000865af1158015610e07"}
    found: present in 5,309 bytes
- [ok] precomp: the recovery call goes to precompile 1 (ecrecover)
    {"bytecode": "0x79513c52a771830fb97b3912e47cde50f0227f53", "has": "5b600186828585"}
    found: present in 5,309 bytes
- [ok] issigner: the recovered address must pass the isSigner check
    {"bytecode": "0x79513c52a771830fb97b3912e47cde50f0227f53", "has": "610cfe81610ad5565b1515610d0957600080fd5b"}
    found: present in 5,309 bytes
- [ok] notself: the recovered address must differ from msg.sender
    {"bytecode": "0x79513c52a771830fb97b3912e47cde50f0227f53", "has": "5b3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415610d4257600080fd5b"}
    found: present in 5,309 bytes
- [ok] no1271a: the code never asks a signer through ERC-1271
    {"selector": "0x79513c52a771830fb97b3912e47cde50f0227f53", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0x79513c52a771830fb97b3912e47cde50f0227f53", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] slen: the signers array holds three entries
    {"storage": "0x79513c52a771830fb97b3912e47cde50f0227f53", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] s0: signer 0
    {"call": "0x79513c52a771830fb97b3912e47cde50f0227f53", "fn": "signers(uint256)(address)", "args": [0], "is": "0x8365c63000b5ed2a545d96e1a19e524315847ed7"}
    found: 0x8365c63000b5ed2a545d96e1a19e524315847ed7
- [ok] s1: signer 1
    {"call": "0x79513c52a771830fb97b3912e47cde50f0227f53", "fn": "signers(uint256)(address)", "args": [1], "is": "0x104464276b222a36e5f2834b5b12be3aee28438e"}
    found: 0x104464276b222a36e5f2834b5b12be3aee28438e
- [ok] s2: signer 2
    {"call": "0x79513c52a771830fb97b3912e47cde50f0227f53", "fn": "signers(uint256)(address)", "args": [2], "is": "0x75994abb849db112c69a5b90c1029352b718e4c2"}
    found: 0x75994abb849db112c69a5b90c1029352b718e4c2
- [ok] s3: there is no fourth signer
    {"call": "0x79513c52a771830fb97b3912e47cde50f0227f53", "fn": "signers(uint256)(address)", "args": [3], "reverts": true}
    found: reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidFEOpcode'})
- [ok] c0: signer 0 has no code
    {"code": "0x8365c63000b5ed2a545d96e1a19e524315847ed7", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: signer 1 has no code
    {"code": "0x104464276b222a36e5f2834b5b12be3aee28438e", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: signer 2 has no code
    {"code": "0x75994abb849db112c69a5b90c1029352b718e4c2", "is": "empty"}
    found: empty, 0 bytes
- [ok] safe: safe mode is off
    {"call": "0x79513c52a771830fb97b3912e47cde50f0227f53", "fn": "safeMode()(bool)", "is": false}
    found: False
- [ok] eth: the wallet holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x79513c52a771830fb97b3912e47cde50f0227f53"], "is": "0"}
    found: 0
- [ok] payout: a signed send from signer 0 on this wallet succeeded
    {"tx": "0x0a0c3b26cff9e518a56e32eedf8a434e2f1f68a5843f094e90dba2b5f245f94a", "to": "0x79513c52a771830fb97b3912e47cde50f0227f53", "ok": true}
    found: block 25,864,021, to 0x79513c52a771830fb97b3912e47cde50f0227f53, succeeded
