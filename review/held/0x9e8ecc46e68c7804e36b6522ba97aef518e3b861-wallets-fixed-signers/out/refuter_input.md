# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BitGo-style wallet locks its funds only once all three signers take real code

Contract: unnamed 0x9e8ecc46e68c7804e36b6522ba97aef518e3b861
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $8, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x5bd99a1cd5c5368b8ea55f97a20f95d43247af936a3d87c71c023e5f600bc270.sol)

Why this severity: A signer with real code still approves by calling the wallet; funds lock only once all three signers have real code.

What happens: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. Its 0.00425 ETH locks only once all three signers have real code.

What the team can do: Have two signers move the funds to a wallet with replaceable signers before the last of the three signer accounts takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x9e8ecc46e68c7804e36b6522ba97aef518e3b861#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.

# Sentences of What happens

- what-1: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves.  (checks: callergate, ecrec, precomp, issigner, notself, slen, s3, dispatch)
- what-2: A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working.  (checks: callergate, ecrec, no1271a, no1271b)
- what-3: Its 0.00425 ETH locks only once all three signers have real code.  (checks: bal, callergate, notself, slen)

# Other parts and their checks

- evidence-1: checks callergate, ecrec, issigner, notself
- justification: checks callergate, ecrec, issigner, notself, slen
- action: checks s0, s1, s2, s3, slen, c0, c1, c2
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the wallet's function list; none replaces a signer or upgrades the code
    {"bytecode": "0x9e8ecc46e68c7804e36b6522ba97aef518e3b861", "has": "80630dcd7a6c146101a75780632079fb9a1461025d5780632da03409146102c057806339125215146103185780637df73e27146103f2578063a0b7967b14610443578063a68a76cc1461046c578063abe3219c146104c1578063f24ccbfe146104ee578063fc0f392d1461054357"}
    found: present in 4,854 bytes
- [ok] callergate: sendMultiSig passes msg.sender to the isSigner routine and reverts unless the caller is a signer
    {"bytecode": "0x9e8ecc46e68c7804e36b6522ba97aef518e3b861", "has": "61083733610b26565b1515610842"}
    found: present in 4,854 bytes
- [ok] ecrec: the second signature is recovered by a call forwarding all remaining gas
    {"bytecode": "0x9e8ecc46e68c7804e36b6522ba97aef518e3b861", "has": "6020810390808403906000865af115"}
    found: present in 4,854 bytes
- [ok] precomp: the recovery call goes to precompile 1 (ecrecover)
    {"bytecode": "0x9e8ecc46e68c7804e36b6522ba97aef518e3b861", "has": "5b6001868285"}
    found: present in 4,854 bytes
- [ok] issigner: the recovered address must pass the isSigner check
    {"bytecode": "0x9e8ecc46e68c7804e36b6522ba97aef518e3b861", "has": "81610b26565b15156110e7"}
    found: present in 4,854 bytes
- [ok] notself: the recovered address must differ from msg.sender
    {"bytecode": "0x9e8ecc46e68c7804e36b6522ba97aef518e3b861", "has": "5b3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16141561112057"}
    found: present in 4,854 bytes
- [ok] no1271a: the code never asks a signer through ERC-1271
    {"selector": "0x9e8ecc46e68c7804e36b6522ba97aef518e3b861", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0x9e8ecc46e68c7804e36b6522ba97aef518e3b861", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] slen: the signers array holds three entries
    {"storage": "0x9e8ecc46e68c7804e36b6522ba97aef518e3b861", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] s0: signer 0
    {"call": "0x9e8ecc46e68c7804e36b6522ba97aef518e3b861", "fn": "signers(uint256)(address)", "args": [0], "is": "0xe3c4e792d77066a09886e035b3e6c967bab62a36"}
    found: 0xe3c4e792d77066a09886e035b3e6c967bab62a36
- [ok] s1: signer 1
    {"call": "0x9e8ecc46e68c7804e36b6522ba97aef518e3b861", "fn": "signers(uint256)(address)", "args": [1], "is": "0xca5268c4336e9cce8389bba785698a48db564256"}
    found: 0xca5268c4336e9cce8389bba785698a48db564256
- [ok] s2: signer 2
    {"call": "0x9e8ecc46e68c7804e36b6522ba97aef518e3b861", "fn": "signers(uint256)(address)", "args": [2], "is": "0x30b9fe24fa7b1d0dbd7d205a4d560bf624bfca15"}
    found: 0x30b9fe24fa7b1d0dbd7d205a4d560bf624bfca15
- [ok] s3: there is no fourth signer
    {"call": "0x9e8ecc46e68c7804e36b6522ba97aef518e3b861", "fn": "signers(uint256)(address)", "args": [3], "reverts": true}
    found: reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidFEOpcode'})
- [ok] c0: signer 0 has no code
    {"code": "0xe3c4e792d77066a09886e035b3e6c967bab62a36", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: signer 1 has no code
    {"code": "0xca5268c4336e9cce8389bba785698a48db564256", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: signer 2 has no code
    {"code": "0x30b9fe24fa7b1d0dbd7d205a4d560bf624bfca15", "is": "empty"}
    found: empty, 0 bytes
- [ok] safe: safe mode is off
    {"call": "0x9e8ecc46e68c7804e36b6522ba97aef518e3b861", "fn": "safeMode()(bool)", "is": false}
    found: False
- [ok] bal: the wallet holds 0.00425 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x9e8ecc46e68c7804e36b6522ba97aef518e3b861"], "is": "4250000000000000"}
    found: 4250000000000000
