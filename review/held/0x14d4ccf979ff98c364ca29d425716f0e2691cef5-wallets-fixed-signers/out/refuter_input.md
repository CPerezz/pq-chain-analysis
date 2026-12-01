# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BitGo-style wallet locks its assets only once all three signers take real code

Contract: unnamed 0x14d4ccf979ff98c364ca29d425716f0e2691cef5
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xc86a679a448b52226c064b4315f4e4448b7e7d4ce3e0e35b8194bd727a5b6087.sol)

Why this severity: Breaks only once all three signers move to real code; a signer with code still approves by calling in.

What happens: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. It holds no ETH; its assets lock once all three have real code.

What the team can do: Have two signers move the wallet's tokens to a wallet with replaceable signers before the last of the three signer accounts takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x14d4ccf979ff98c364ca29d425716f0e2691cef5#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.

# Sentences of What happens

- what-1: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves.  (checks: dispatch, callergate, ecrec, precomp, issigner, notself, slen, s3)
- what-2: A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working.  (checks: callergate, ecrec, no1271a, no1271b)
- what-3: It holds no ETH; its assets lock once all three have real code.  (checks: bal, callergate, notself, slen)

# Other parts and their checks

- evidence-1: checks callergate, ecrec, issigner, notself
- justification: checks callergate, ecrec, issigner, notself, slen
- action: checks s0, s1, s2, s3, slen, c0, c1, c2
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the wallet's function list; none replaces a signer or upgrades the code
    {"bytecode": "0x14d4ccf979ff98c364ca29d425716f0e2691cef5", "has": "630dcd7a6c146101425780632079fb9a146102095780632da034091461027657806339125215146102d957806373bb0cb5146103c65780637df73e2714610413578063a0b7967b1461046e578063a275425914610499578063a68a76cc1461055c578063abe3219c146105a6578063d258967b146105d5578063ed9989c114610672578063fc0f392d"}
    found: present in 11,578 bytes
- [ok] callergate: the sequence-id step passes msg.sender to the isSigner routine and reverts unless the caller is a signer
    {"bytecode": "0x14d4ccf979ff98c364ca29d425716f0e2691cef5", "has": "5b6000806121e53361142d565b151561225957"}
    found: present in 11,578 bytes
- [ok] ecrec: the second signature is recovered by a call forwarding all remaining gas
    {"bytecode": "0x14d4ccf979ff98c364ca29d425716f0e2691cef5", "has": "6020810390808403906000865af115801561259b57"}
    found: present in 11,578 bytes
- [ok] precomp: the recovery call goes to precompile 1 (ecrecover)
    {"bytecode": "0x14d4ccf979ff98c364ca29d425716f0e2691cef5", "has": "600186828585"}
    found: present in 11,578 bytes
- [ok] issigner: the recovered address must pass the isSigner check
    {"bytecode": "0x14d4ccf979ff98c364ca29d425716f0e2691cef5", "has": "6120b68161142d565b151561212a57"}
    found: present in 11,578 bytes
- [ok] notself: the recovered address must differ from msg.sender
    {"bytecode": "0x14d4ccf979ff98c364ca29d425716f0e2691cef5", "has": "3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614156121cc5760"}
    found: present in 11,578 bytes
- [ok] ethsend: the ETH payout call forwards all remaining gas
    {"bytecode": "0x14d4ccf979ff98c364ca29d425716f0e2691cef5", "has": "60006040518083038185875af19250505015156111ea57"}
    found: present in 11,578 bytes
- [ok] no1271a: the code never asks a signer through ERC-1271
    {"bytecode": "0x14d4ccf979ff98c364ca29d425716f0e2691cef5", "has": "1626ba7e", "absent": true}
    found: absent in 11,578 bytes
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"bytecode": "0x14d4ccf979ff98c364ca29d425716f0e2691cef5", "has": "20c13b0b", "absent": true}
    found: absent in 11,578 bytes
- [ok] slen: the signers array holds three entries
    {"storage": "0x14d4ccf979ff98c364ca29d425716f0e2691cef5", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] s0: signer 0
    {"call": "0x14d4ccf979ff98c364ca29d425716f0e2691cef5", "fn": "signers(uint256)(address)", "args": [0], "is": "0xe110abb2e909e7e1d2177b59b44f5a465edf062e"}
    found: 0xe110abb2e909e7e1d2177b59b44f5a465edf062e
- [ok] c0: signer 0 has no code
    {"code": "0xe110abb2e909e7e1d2177b59b44f5a465edf062e", "is": "empty"}
    found: empty, 0 bytes
- [ok] s1: signer 1
    {"call": "0x14d4ccf979ff98c364ca29d425716f0e2691cef5", "fn": "signers(uint256)(address)", "args": [1], "is": "0xd4e678e050d1840beab60ef7aef54c338f0ec23b"}
    found: 0xd4e678e050d1840beab60ef7aef54c338f0ec23b
- [ok] c1: signer 1 has no code
    {"code": "0xd4e678e050d1840beab60ef7aef54c338f0ec23b", "is": "empty"}
    found: empty, 0 bytes
- [ok] s2: signer 2
    {"call": "0x14d4ccf979ff98c364ca29d425716f0e2691cef5", "fn": "signers(uint256)(address)", "args": [2], "is": "0xeda319933e36ef3dc813842b9da448d353819f9f"}
    found: 0xeda319933e36ef3dc813842b9da448d353819f9f
- [ok] c2: signer 2 has no code
    {"code": "0xeda319933e36ef3dc813842b9da448d353819f9f", "is": "empty"}
    found: empty, 0 bytes
- [ok] s3: there is no fourth signer
    {"call": "0x14d4ccf979ff98c364ca29d425716f0e2691cef5", "fn": "signers(uint256)(address)", "args": [3], "reverts": true}
    found: reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidFEOpcode'})
- [ok] safe: safe mode is off
    {"call": "0x14d4ccf979ff98c364ca29d425716f0e2691cef5", "fn": "safeMode()(bool)", "is": false}
    found: False
- [ok] bal: the wallet holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x14d4ccf979ff98c364ca29d425716f0e2691cef5"], "is": "0"}
    found: 0
