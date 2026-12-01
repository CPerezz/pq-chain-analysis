# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BitGo-style wallet locks its funds only once all three signers take real code

Contract: unnamed 0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x0818486ff902316724ebf2bb5825532d8bc3586a7f6e34711abf4aa38a1205c7.sol)

Why this severity: A signer with real code still approves by calling the wallet; funds lock only once all three signers have real code.

What happens: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. Its 0.0003 ETH locks only once all three signers have real code.

What the team can do: Have two signers move the ETH to a wallet with replaceable signers before the last of the three signer accounts takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.

# Sentences of What happens

- what-1: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves.  (checks: callergate, ecrec, precomp, issigner, notself, slen, s3, dispatch)
- what-2: A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working.  (checks: callergate, ecrec, no1271a, no1271b)
- what-3: Its 0.0003 ETH locks only once all three signers have real code.  (checks: bal, callergate, notself, slen)

# Other parts and their checks

- evidence-1: checks callergate, ecrec, issigner, notself
- justification: checks callergate, ecrec, issigner, notself, slen
- action: checks s0, s1, s2, s3, slen, c0, c1, c2
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the wallet's function list; none replaces a signer or upgrades the code
    {"bytecode": "0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a", "has": "80630dcd7a6c1461011d5780632079fb9a146101e457806339125215146102515780637df73e271461033e578063a0b7967b14610399578063abe3219c146103c4578063fc0f392d146103f357"}
    found: present in 5,514 bytes
- [ok] callergate: sendMultiSig passes msg.sender to the isSigner routine and reverts unless the caller is a signer
    {"bytecode": "0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a", "has": "6107a933610bfc565b1515610843"}
    found: present in 5,514 bytes
- [ok] ecrec: the second signature is recovered by a call forwarding all remaining gas
    {"bytecode": "0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a", "has": "6020810390808403906000865af115"}
    found: present in 5,514 bytes
- [ok] precomp: the recovery call goes to precompile 1 (ecrecover)
    {"bytecode": "0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a", "has": "5b6001868285"}
    found: present in 5,514 bytes
- [ok] issigner: the recovered address must pass the isSigner check
    {"bytecode": "0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a", "has": "81610bfc565b1515611040"}
    found: present in 5,514 bytes
- [ok] notself: the recovered address must differ from msg.sender
    {"bytecode": "0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a", "has": "5b3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16141561110857"}
    found: present in 5,514 bytes
- [ok] no1271a: the code never asks a signer through ERC-1271
    {"selector": "0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] slen: the signers array holds three entries
    {"storage": "0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] s0: signer 0
    {"call": "0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a", "fn": "signers(uint256)(address)", "args": [0], "is": "0x8fc2b3bc8da4240ef5eb817d535ff90c70e57d9d"}
    found: 0x8fc2b3bc8da4240ef5eb817d535ff90c70e57d9d
- [ok] s1: signer 1
    {"call": "0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a", "fn": "signers(uint256)(address)", "args": [1], "is": "0x8c392cddfcbf772cbe593b79002b5506b28bc164"}
    found: 0x8c392cddfcbf772cbe593b79002b5506b28bc164
- [ok] s2: signer 2
    {"call": "0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a", "fn": "signers(uint256)(address)", "args": [2], "is": "0x7af281b9f79d3ef301b6d4dbfce3c796bf758e80"}
    found: 0x7af281b9f79d3ef301b6d4dbfce3c796bf758e80
- [ok] s3: there is no fourth signer
    {"call": "0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a", "fn": "signers(uint256)(address)", "args": [3], "reverts": true}
    found: reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidFEOpcode'})
- [ok] c0: signer 0 has no code
    {"code": "0x8fc2b3bc8da4240ef5eb817d535ff90c70e57d9d", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: signer 1 has no code
    {"code": "0x8c392cddfcbf772cbe593b79002b5506b28bc164", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: signer 2 has no code
    {"code": "0x7af281b9f79d3ef301b6d4dbfce3c796bf758e80", "is": "empty"}
    found: empty, 0 bytes
- [ok] safe: safe mode is off
    {"call": "0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a", "fn": "safeMode()(bool)", "is": false}
    found: False
- [ok] bal: the wallet holds 0.0003 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a"], "is": "300000000000000"}
    found: 300000000000000
