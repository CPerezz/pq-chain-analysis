# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BitGo WalletSimple locks its ETH once both fixed signers get real code

Contract: unnamed 0xe9684d8f18f87371fff41782cd764f4d62b70ddb
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $465, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xa2bc6ede37dbeeb44a1cf3ae45d5e7722531fc7b459aa28785fd4cb815e5af7f.sol)

Why this severity: A real-code signer still approves by calling the wallet; funds lock only once both signers have real code.

What happens: This old BitGo wallet holds its own sendMultiSig for two fixed signers: one calls, the other's ECDSA signature is recovered and must differ. A real-code signer can still call but no longer co-signs; a delegation still works. Funds lock once both signers have real code.

What the team can do: A signer should move the wallet's ETH to a new wallet with replaceable signers before the other signer's account takes real code.

Evidence:
- [The wallet](https://etherscan.io/address/0xe9684d8f18f87371fff41782cd764f4d62b70ddb#code) runs its own sendMultiSig: CALLER must be a signer, the recovered co-signer must be a signer too and differ from the caller.
- [Signer 0](https://etherscan.io/address/0xaa34c9150cc79f4a56478d7587b06b559fa275d8) has sent 114 transactions, signer 1 has sent 13; the wallet holds 0.257 ETH.

# Sentences of What happens

- what-1: This old BitGo wallet holds its own sendMultiSig for two fixed signers: one calls, the other's ECDSA signature is recovered and must differ.  (checks: twosigners, callergate, ecrec, issigner2, notself)
- what-2: A real-code signer can still call but no longer co-signs; a delegation still works. Funds lock once both signers have real code.  (checks: ecrec, nosetter)

# Other parts and their checks

- evidence-1: checks callergate, issigner2, notself
- evidence-2: checks s0, s1, n0, n1, c0, c1, bal
- justification: checks callergate, issigner2, notself, twosigners
- action: checks s0, s1, twosigners, dispatch
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists the same nine WalletSimple selectors; no setter among them
    {"bytecode": "0xe9684d8f18f87371fff41782cd764f4d62b70ddb", "has": "60606040523615610095576000357c0100000000000000000000000000000000000000000000000000000000900480632079fb9a14610120578063391252151461016257806345550a51146102235780637df73e27146102ac578063979f1976146102da578063a0b7967b14610306578063a68a76cc14610329578063abe3219c14610362578063fc0f392d1461038757610095565b"}
    found: present in 3,054 bytes
- [ok] twosigners: the signer array holds exactly two entries
    {"storage": "0xe9684d8f18f87371fff41782cd764f4d62b70ddb", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000002"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000002
- [ok] s0: signer 0 at the block
    {"call": "0xe9684d8f18f87371fff41782cd764f4d62b70ddb", "fn": "signers(uint256)(address)", "args": [0], "is": "0xaa34c9150cc79f4a56478d7587b06b559fa275d8"}
    found: 0xaa34c9150cc79f4a56478d7587b06b559fa275d8
- [ok] s1: signer 1 at the block
    {"call": "0xe9684d8f18f87371fff41782cd764f4d62b70ddb", "fn": "signers(uint256)(address)", "args": [1], "is": "0x7f892d59577a211c753273a3bec321b62bc3babd"}
    found: 0x7f892d59577a211c753273a3bec321b62bc3babd
- [ok] n0: signer 0 has sent 114 transactions
    {"nonce": "0xaa34c9150cc79f4a56478d7587b06b559fa275d8", "is": 114}
    found: 114
- [ok] n1: signer 1 has sent 13 transactions
    {"nonce": "0x7f892d59577a211c753273a3bec321b62bc3babd", "is": 13}
    found: 13
- [ok] c0: signer 0 has no code
    {"code": "0xaa34c9150cc79f4a56478d7587b06b559fa275d8", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: signer 1 has no code
    {"code": "0x7f892d59577a211c753273a3bec321b62bc3babd", "is": "empty"}
    found: empty, 0 bytes
- [ok] callergate: sendMultiSig passes CALLER to the isSigner routine at 0x75b and reverts unless it returns true
    {"bytecode": "0xe9684d8f18f87371fff41782cd764f4d62b70ddb", "has": "0060006103e53361075b565b15156103f057610002565b"}
    found: present in 3,054 bytes
- [ok] ecrec: the second signature is recovered by a CALL to the precompile with gas reduced by a constant 0x61da, not a fixed amount
    {"bytecode": "0xe9684d8f18f87371fff41782cd764f4d62b70ddb", "has": "03816000866161da5a03f115"}
    found: present in 3,054 bytes
- [ok] issigner2: the recovered address must also pass the isSigner routine
    {"bytecode": "0xe9684d8f18f87371fff41782cd764f4d62b70ddb", "has": "15156104cd57610002565b"}
    found: present in 3,054 bytes
- [ok] notself: the recovered address is compared with CALLER and must differ
    {"bytecode": "0xe9684d8f18f87371fff41782cd764f4d62b70ddb", "has": "3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16141561050657610002565b"}
    found: present in 3,054 bytes
- [ok] nosetter: no setter touches the signer array
    {"selector": "0xe9684d8f18f87371fff41782cd764f4d62b70ddb", "fn": "setSigners(address[])", "absent": true}
    found: 0xa3772662 absent
- [ok] bal: the wallet holds 0.257 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xe9684d8f18f87371fff41782cd764f4d62b70ddb"], "is": "257435763168950200"}
    found: 257435763168950200
