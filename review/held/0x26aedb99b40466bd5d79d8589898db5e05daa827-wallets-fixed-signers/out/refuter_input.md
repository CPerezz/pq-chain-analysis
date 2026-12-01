# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BitGo clone wallet locks its ETH only once all three signers get real code

Contract: unnamed 0x26aedb99b40466bd5d79d8589898db5e05daa827
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1,805, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0xf64912b997bbf25a6ebba8983c6560064eee9aa0387c466a202467f4436b7cb2.sol)

Why this severity: Every payout needs one signer's ECDSA signature and no signer can be replaced; it locks once all three have real code.

What happens: A 47-byte proxy forwards every call to a fixed BitGo implementation holding this wallet's signer list. It pays out when a fixed signer calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; a delegation keeps working.

What the team can do: Have two signers move the funds to a wallet with replaceable signers before the last of the three signer accounts takes real code.

Evidence:
- [The proxy](https://etherscan.io/address/0x26aedb99b40466bd5d79d8589898db5e05daa827#code) delegates to 0x3fcc636d, whose sendMultiSig gates on isSigner(msg.sender), recovers a second signer and requires it to differ from the caller.
- [Signer 2](https://etherscan.io/address/0xb1790627bde4bd577119fdb44be185644d8c8981) holds no code and has sent 61 transactions; the wallet holds 1.0 ETH.

# Sentences of What happens

- what-1: A 47-byte proxy forwards every call to a fixed BitGo implementation holding this wallet's signer list.  (checks: proxycode, dispatch)
- what-2: It pays out when a fixed signer calls it and a second signer's ECDSA signature approves.  (checks: callergate, ecrec, issigner, notself, fixedsigners)
- what-3: A signer with real code can still call, but its signature no longer recovers; a delegation keeps working.  (checks: callergate, ecrec, no1271a, no1271b)

# Other parts and their checks

- evidence-1: checks proxycode, callergate, ecrec, notself
- evidence-2: checks s0, s1, s2, c0, c1, c2, n2, bal
- justification: checks callergate, ecrec, issigner, notself, fixedsigners
- action: checks s0, s1, s2, s3, fixedsigners, dispatch
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] proxycode: the whole runtime is a 47-byte forwarder delegating to 0x3fcc636dedf7df6357b552076df837667c62e6ae
    {"code": "0x26aedb99b40466bd5d79d8589898db5e05daa827", "is": "contract", "bytes": 47}
    found: contract, 47 bytes
- [ok] dispatch: the implementation's dispatcher lists nine functions; none sets signers
    {"bytecode": "0x3fcc636dedf7df6357b552076df837667c62e6ae", "has": "606060405236156100775760e060020a60003504632079fb9a81146100f1578063391252151461013657806345550a51146101d65780637df73e2714610238578063979f1976146102a4578063a0b7967b146102ba578063a68a76cc146102f9578063abe3219c14610307578063fc0f392d14610313575b"}
    found: present in 2,053 bytes
- [ok] callergate: sendMultiSig ends by passing msg.sender (CALLER) to the isSigner routine at 0x023f before continuing
    {"bytecode": "0x3fcc636dedf7df6357b552076df837667c62e6ae", "has": "0060006103643361023f565b"}
    found: present in 2,053 bytes
- [ok] ecrec: the second signature is recovered by a CALL to the precompile with gas reduced by a constant 0x61da, not a fixed amount
    {"bytecode": "0x3fcc636dedf7df6357b552076df837667c62e6ae", "has": "00866161da5a03f115"}
    found: present in 2,053 bytes
- [ok] issigner: after recovering the second signature, the code checks the recovered address is a signer too
    {"bytecode": "0x3fcc636dedf7df6357b552076df837667c62e6ae", "has": "042a8161023f565b"}
    found: present in 2,053 bytes
- [ok] notself: the recovered address is compared with msg.sender and must differ
    {"bytecode": "0x3fcc636dedf7df6357b552076df837667c62e6ae", "has": "33600160a060020a031681600160a060020a0316141561045457610002565b"}
    found: present in 2,053 bytes
- [ok] no1271a: the ERC-1271 selector comes back as the echoed call data, not a real answer
    {"call": "0x26aedb99b40466bd5d79d8589898db5e05daa827", "data": "0x1626ba7e", "is": "0x1626ba7e00000000000000000000000000000000000000000000000000000000"}
    found: 0x1626ba7e00000000000000000000000000000000000000000000000000000000
- [ok] no1271b: the legacy ERC-1271 selector echoes back the same way
    {"call": "0x26aedb99b40466bd5d79d8589898db5e05daa827", "data": "0x20c13b0b", "is": "0x20c13b0b00000000000000000000000000000000000000000000000000000000"}
    found: 0x20c13b0b00000000000000000000000000000000000000000000000000000000
- [ok] noop: a junk selector echoes back identically, proving no selector is actually matched
    {"call": "0x26aedb99b40466bd5d79d8589898db5e05daa827", "data": "0xdeadbeef", "is": "0xdeadbeef00000000000000000000000000000000000000000000000000000000"}
    found: 0xdeadbeef00000000000000000000000000000000000000000000000000000000
- [ok] fixedsigners: the clone's own signers array holds three entries
    {"storage": "0x26aedb99b40466bd5d79d8589898db5e05daa827", "slot": "0x0000000000000000000000000000000000000000000000000000000000000000", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] s0: signer 0 at the block
    {"call": "0x26aedb99b40466bd5d79d8589898db5e05daa827", "fn": "signers(uint256)(address)", "args": [0], "is": "0xd89bb303e3abe03701aaba0cdbf0307c629aebe7"}
    found: 0xd89bb303e3abe03701aaba0cdbf0307c629aebe7
- [ok] s1: signer 1 at the block
    {"call": "0x26aedb99b40466bd5d79d8589898db5e05daa827", "fn": "signers(uint256)(address)", "args": [1], "is": "0x0909fbdf0ec3584f330212a8871410039423ddf1"}
    found: 0x0909fbdf0ec3584f330212a8871410039423ddf1
- [ok] s2: signer 2 at the block
    {"call": "0x26aedb99b40466bd5d79d8589898db5e05daa827", "fn": "signers(uint256)(address)", "args": [2], "is": "0xb1790627bde4bd577119fdb44be185644d8c8981"}
    found: 0xb1790627bde4bd577119fdb44be185644d8c8981
- [ok] s3: there is no fourth signer
    {"call": "0x26aedb99b40466bd5d79d8589898db5e05daa827", "fn": "signers(uint256)(address)", "args": [3], "reverts": true}
    found: reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidJump'})
- [ok] c0: signer 0 has no code
    {"code": "0xd89bb303e3abe03701aaba0cdbf0307c629aebe7", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: signer 1 has no code
    {"code": "0x0909fbdf0ec3584f330212a8871410039423ddf1", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: signer 2 has no code
    {"code": "0xb1790627bde4bd577119fdb44be185644d8c8981", "is": "empty"}
    found: empty, 0 bytes
- [ok] n2: signer 2 has sent 61 transactions
    {"nonce": "0xb1790627bde4bd577119fdb44be185644d8c8981", "is": 61}
    found: 61
- [ok] bal: the wallet holds 1.0 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x26aedb99b40466bd5d79d8589898db5e05daa827"], "is": "999999870000000000"}
    found: 999999870000000000
