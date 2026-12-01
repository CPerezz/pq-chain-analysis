# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BitGo-style wallet locks its ETH only once all three signers take real code

Contract: unnamed 0xf738a52a5835caa35351996d45046354271c0eb6
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $48, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xf738a52a5835caa35351996d45046354271c0eb6#code)

Why this severity: A signer with real code still approves by calling the wallet; funds lock only once all three signers have real code.

What happens: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. Its 0.0264 ETH locks only once all three signers have real code.

What the team can do: Have two signers move the funds to a wallet with replaceable signers before the last of the three signer accounts takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xf738a52a5835caa35351996d45046354271c0eb6#code) requires a signer as caller, recovers a second signer with ECDSA and requires it to differ from the caller.

# Sentences of What happens

- what-1: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves.  (checks: callergate, ether, ecrec, precomp, issigner, notself, fixedsigners, dispatch, s3)
- what-2: A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working.  (checks: callergate, ecrec, no1271a, no1271b)
- what-3: Its 0.0264 ETH locks only once all three signers have real code.  (checks: bal, callergate, notself, fixedsigners)

# Other parts and their checks

- evidence-1: checks callergate, ecrec, precomp, issigner, notself
- justification: checks callergate, ecrec, issigner, notself, fixedsigners
- action: checks s0, s1, s2, s3, fixedsigners, dispatch, c0, c1, c2
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists nine functions; none sets signers
    {"bytecode": "0xf738a52a5835caa35351996d45046354271c0eb6", "has": "606060405260043610610099576000357c0100000000000000000000000000000000000000000000000000000000900463ffffffff1680630dcd7a6c146101335780632079fb9a146101e95780632da034091461024c57806339125215146102a45780637df73e271461037e578063a0b7967b146103cf578063a68a76cc146103f8578063abe3219c1461044d578063fc0f392d1461047a57"}
    found: present in 4,373 bytes
- [ok] callergate: sendMultiSig passes msg.sender to the isSigner routine and reverts unless the caller is a signer
    {"bytecode": "0xf738a52a5835caa35351996d45046354271c0eb6", "has": "60008061077f33610a72565b151561078a57600080fd"}
    found: present in 4,373 bytes
- [ok] ether: the gated routine hashes an ETHER operation, so it is sendMultiSig's body
    {"bytecode": "0xf738a52a5835caa35351996d45046354271c0eb6", "has": "80807f4554484552000000000000000000000000000000000000000000000000000000"}
    found: present in 4,373 bytes
- [ok] ecrec: the second signature is recovered by a call forwarding all gas but a fixed reserve
    {"bytecode": "0xf738a52a5835caa35351996d45046354271c0eb6", "has": "2060405160208103908084039060008661646e5a03f11515610ffe57600080fd"}
    found: present in 4,373 bytes
- [ok] precomp: the recovery call goes to precompile 1 (ecrecover)
    {"bytecode": "0xf738a52a5835caa35351996d45046354271c0eb6", "has": "5b6001868285"}
    found: present in 4,373 bytes
- [ok] issigner: the recovered address must pass the isSigner check
    {"bytecode": "0xf738a52a5835caa35351996d45046354271c0eb6", "has": "610eee81610a72565b1515610ef957600080fd5b"}
    found: present in 4,373 bytes
- [ok] notself: the recovered address must differ from msg.sender
    {"bytecode": "0xf738a52a5835caa35351996d45046354271c0eb6", "has": "3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415610f3257"}
    found: present in 4,373 bytes
- [ok] no1271a: the code never asks a signer through ERC-1271
    {"selector": "0xf738a52a5835caa35351996d45046354271c0eb6", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0xf738a52a5835caa35351996d45046354271c0eb6", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] fixedsigners: the signers array holds three entries
    {"storage": "0xf738a52a5835caa35351996d45046354271c0eb6", "slot": "0x0000000000000000000000000000000000000000000000000000000000000000", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] s0: signer 0 at the block
    {"call": "0xf738a52a5835caa35351996d45046354271c0eb6", "fn": "signers(uint256)(address)", "args": [0], "is": "0xe3c4e792d77066a09886e035b3e6c967bab62a36"}
    found: 0xe3c4e792d77066a09886e035b3e6c967bab62a36
- [ok] s1: signer 1 at the block
    {"call": "0xf738a52a5835caa35351996d45046354271c0eb6", "fn": "signers(uint256)(address)", "args": [1], "is": "0xca5268c4336e9cce8389bba785698a48db564256"}
    found: 0xca5268c4336e9cce8389bba785698a48db564256
- [ok] s2: signer 2 at the block
    {"call": "0xf738a52a5835caa35351996d45046354271c0eb6", "fn": "signers(uint256)(address)", "args": [2], "is": "0xfe22566eaee332edf9f1de7592ad80fb90788694"}
    found: 0xfe22566eaee332edf9f1de7592ad80fb90788694
- [ok] s3: there is no fourth signer
    {"call": "0xf738a52a5835caa35351996d45046354271c0eb6", "fn": "signers(uint256)(address)", "args": [3], "reverts": true}
    found: reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidFEOpcode'})
- [ok] c0: signer 0 has no code
    {"code": "0xe3c4e792d77066a09886e035b3e6c967bab62a36", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: signer 1 has no code
    {"code": "0xca5268c4336e9cce8389bba785698a48db564256", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: signer 2 has no code
    {"code": "0xfe22566eaee332edf9f1de7592ad80fb90788694", "is": "empty"}
    found: empty, 0 bytes
- [ok] safemode: safe mode is off at the block
    {"call": "0xf738a52a5835caa35351996d45046354271c0eb6", "fn": "safeMode()(bool)", "is": false}
    found: False
- [ok] bal: the wallet holds 0.0264 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xf738a52a5835caa35351996d45046354271c0eb6"], "is": "26400000000000000"}
    found: 26400000000000000
