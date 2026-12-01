# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Old BitGo-style wallet locks its ETH if all three signers move to real code

Contract: unnamed 0x1874c949e78174dd11e9881da35af86590cd7b32
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $8,045, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x0fa9a1a09eca8137d3b60453ae3432448beb1e2234d6f9697657eb1824c37f9e.sol)

Why this severity: A migrated signer still approves by calling directly; funds lock only once all three signers have real code.

What happens: This wallet pays out when one of three fixed signers calls it directly and a second signer's ECDSA signature approves. A signer whose account takes real code can still call, but its signature is no longer recovered; an EIP-7702 delegation keeps working.

What the team can do: Have any signer move the funds to a wallet with changeable signers before all three signer accounts take real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x1874c949e78174dd11e9881da35af86590cd7b32) gates sends on the caller being a listed signer and checks a second signer's ECDSA signature, requiring it to differ from the caller.
- [The three signers](https://etherscan.io/address/0x1874c949e78174dd11e9881da35af86590cd7b32) hold no code; one has sent 48 transactions. The wallet holds 4.46 ETH.

# Sentences of What happens

- what-1: This wallet pays out when one of three fixed signers calls it directly and a second signer's ECDSA signature approves.  (checks: callergate, ecrec, notself, fixedsigners)
- what-2: A signer whose account takes real code can still call, but its signature is no longer recovered; an EIP-7702 delegation keeps working.  (checks: callergate, ecrec, no1271a, no1271b)

# Other parts and their checks

- evidence-1: checks callergate, ecrec, notself
- evidence-2: checks s0, s1, s2, c0, c1, c2, n2, bal
- justification: checks callergate, ecrec, notself, fixedsigners
- action: checks s0, s1, s2, fixedsigners
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] callergate: the signer loop compares msg.sender against each stored signer and reverts with signer permission only if none matches
    {"bytecode": "0x1874c949e78174dd11e9881da35af86590cd7b32", "has": "5b6000805b60005481101561062f57826001600160a01b03166000828154811061060257fe5b6000918252602090912001546001600160a01b03161415610627576001915050610635565b6001016105e1565b50"}
    found: present in 6,487 bytes
- [ok] ecrec: a second signature is recovered by a call to the precompile forwarding remaining gas
    {"bytecode": "0x1874c949e78174dd11e9881da35af86590cd7b32", "has": "5160019260a0808401939192601f1981019281900390910190855afa15801561122c57"}
    found: present in 6,487 bytes
- [ok] notself: the recovered address is compared with the caller and must differ
    {"bytecode": "0x1874c949e78174dd11e9881da35af86590cd7b32", "has": "5b6001600160a01b03811633141561101b57"}
    found: present in 6,487 bytes
- [ok] no1271a: no such function exists; the call returns no data
    {"call": "0x1874c949e78174dd11e9881da35af86590cd7b32", "data": "0x1626ba7e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000", "is": "0x"}
    found: 0x
- [ok] no1271b: nor the legacy ERC-1271 selector
    {"selector": "0x1874c949e78174dd11e9881da35af86590cd7b32", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] fixedsigners: the signers array holds exactly 3 entries, and no dispatcher selector sets it
    {"storage": "0x1874c949e78174dd11e9881da35af86590cd7b32", "slot": "0x0000000000000000000000000000000000000000000000000000000000000000", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] s0: signer 0 at the block
    {"call": "0x1874c949e78174dd11e9881da35af86590cd7b32", "fn": "signers(uint256)(address)", "args": [0], "is": "0xe38e473a5d8c4f03bf3ff9503053b051e22a1c42"}
    found: 0xe38e473a5d8c4f03bf3ff9503053b051e22a1c42
- [ok] s1: signer 1 at the block
    {"call": "0x1874c949e78174dd11e9881da35af86590cd7b32", "fn": "signers(uint256)(address)", "args": [1], "is": "0xf13f011e247b0b63a667beb7b6176bc6ce72f942"}
    found: 0xf13f011e247b0b63a667beb7b6176bc6ce72f942
- [ok] s2: signer 2 at the block
    {"call": "0x1874c949e78174dd11e9881da35af86590cd7b32", "fn": "signers(uint256)(address)", "args": [2], "is": "0x10f304637c14fb68e21f7319eb03a068612266d0"}
    found: 0x10f304637c14fb68e21f7319eb03a068612266d0
- [ok] c0: signer 0 has no code
    {"code": "0xe38e473a5d8c4f03bf3ff9503053b051e22a1c42", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: signer 1 has no code
    {"code": "0xf13f011e247b0b63a667beb7b6176bc6ce72f942", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: signer 2 has no code
    {"code": "0x10f304637c14fb68e21f7319eb03a068612266d0", "is": "empty"}
    found: empty, 0 bytes
- [ok] n2: signer 2 has sent 48 transactions
    {"nonce": "0x10f304637c14fb68e21f7319eb03a068612266d0", "is": 48}
    found: 48
- [ok] bal: the wallet holds 4.458 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x1874c949e78174dd11e9881da35af86590cd7b32"], "is": "4458000000000000000"}
    found: 4458000000000000000
