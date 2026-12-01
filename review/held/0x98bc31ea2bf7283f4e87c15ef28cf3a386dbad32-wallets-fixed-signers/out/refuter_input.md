# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BitGo-style wallet locks its funds only once all three signers take real code

Contract: unnamed 0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $18, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x0bbbe59db782bfb9a4a3612ddaf398043d0240f4749f25502a0c0fd298d559bc.sol)

Why this severity: A signer with real code still approves by calling the wallet; funds lock only once all three signers have real code.

What happens: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. Its 17.8 USDT locks only once all three signers have real code.

What the team can do: Have two signers move the funds to a wallet with replaceable signers before the last of the three signer accounts takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.

# Sentences of What happens

- what-1: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves.  (checks: callergate, ecrec, precomp, issigner, notself, slen, s3, dispatch)
- what-2: A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working.  (checks: callergate, ecrec, no1271a, no1271b)
- what-3: Its 17.8 USDT locks only once all three signers have real code.  (checks: bal, callergate, notself, slen)

# Other parts and their checks

- evidence-1: checks callergate, ecrec, issigner, notself
- justification: checks callergate, ecrec, issigner, notself, slen
- action: checks s0, s1, s2, s3, slen, c0, c1, c2
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the wallet's function list; none replaces a signer or upgrades the code
    {"bytecode": "0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32", "has": "80630dcd7a6c146101425780632079fb9a146102095780632da034091461027657806339125215146102d957806373bb0cb5146103c65780637df73e2714610413578063a0b7967b1461046e578063a275425914610499578063a68a76cc1461055c578063abe3219c146105a6578063d258967b146105d5578063ed9989c114610672578063fc0f392d146106b357"}
    found: present in 11,715 bytes
- [ok] callergate: sendMultiSig passes msg.sender to the isSigner routine and reverts unless the caller is a signer
    {"bytecode": "0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32", "has": "610e65336114b6565b1515610ed9"}
    found: present in 11,715 bytes
- [ok] ecrec: the second signature is recovered by a call forwarding all remaining gas
    {"bytecode": "0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32", "has": "6020810390808403906000865af115"}
    found: present in 11,715 bytes
- [ok] precomp: the recovery call goes to precompile 1 (ecrecover)
    {"bytecode": "0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32", "has": "5b6001868285"}
    found: present in 11,715 bytes
- [ok] issigner: the recovered address must pass the isSigner check
    {"bytecode": "0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32", "has": "816114b6565b15156121b3"}
    found: present in 11,715 bytes
- [ok] notself: the recovered address must differ from msg.sender
    {"bytecode": "0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32", "has": "5b3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16141561225557"}
    found: present in 11,715 bytes
- [ok] no1271a: the code never asks a signer through ERC-1271
    {"selector": "0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] slen: the signers array holds three entries
    {"storage": "0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] s0: signer 0
    {"call": "0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32", "fn": "signers(uint256)(address)", "args": [0], "is": "0xe110abb2e909e7e1d2177b59b44f5a465edf062e"}
    found: 0xe110abb2e909e7e1d2177b59b44f5a465edf062e
- [ok] s1: signer 1
    {"call": "0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32", "fn": "signers(uint256)(address)", "args": [1], "is": "0xd4e678e050d1840beab60ef7aef54c338f0ec23b"}
    found: 0xd4e678e050d1840beab60ef7aef54c338f0ec23b
- [ok] s2: signer 2
    {"call": "0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32", "fn": "signers(uint256)(address)", "args": [2], "is": "0xeda319933e36ef3dc813842b9da448d353819f9f"}
    found: 0xeda319933e36ef3dc813842b9da448d353819f9f
- [ok] s3: there is no fourth signer
    {"call": "0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32", "fn": "signers(uint256)(address)", "args": [3], "reverts": true}
    found: reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidFEOpcode'})
- [ok] c0: signer 0 has no code
    {"code": "0xe110abb2e909e7e1d2177b59b44f5a465edf062e", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: signer 1 has no code
    {"code": "0xd4e678e050d1840beab60ef7aef54c338f0ec23b", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: signer 2 has no code
    {"code": "0xeda319933e36ef3dc813842b9da448d353819f9f", "is": "empty"}
    found: empty, 0 bytes
- [ok] safe: safe mode is off
    {"call": "0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32", "fn": "safeMode()(bool)", "is": false}
    found: False
- [ok] bal: the wallet holds 17.8 USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32"], "is": "17800000"}
    found: 17800000
