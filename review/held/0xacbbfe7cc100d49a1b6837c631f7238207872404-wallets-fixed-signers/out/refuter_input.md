# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Old BitGo-style wallet locks its funds if all three signers move to real code

Contract: unnamed 0xacbbfe7cc100d49a1b6837c631f7238207872404
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $118, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x7be420f5ae338aeacb39cfd1fa3a33f6bea87f5ae661bfce8bb78f3cb07ffa90.sol)

Why this severity: A signer with real code can still call; funds lock only once all three signers have real code.

What happens: This wallet pays out when one of three fixed signers calls it and a second, different signer's ECDSA signature approves. A signer whose account takes real code can still call but no longer signs; an EIP-7702 delegation keeps working.

What the team can do: Have two signers move the funds to a wallet with replaceable signers before all three signer accounts take real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xacbbfe7cc100d49a1b6837c631f7238207872404) requires the caller to be a signer and recovers a second signer's ECDSA signature, which must differ from the caller.
- [A token send](https://etherscan.io/tx/0x7a66ec4178d18c407039270d54a9819de7cbd7ae6decc0d246031b58213342c2) by signer 0 succeeded; the three signers hold no code.

# Sentences of What happens

- what-1: This wallet pays out when one of three fixed signers calls it and a second, different signer's ECDSA signature approves.  (checks: callergate, loop, ecrec, notself, fixedsigners)
- what-2: A signer whose account takes real code can still call but no longer signs; an EIP-7702 delegation keeps working.  (checks: callergate, loop, ecrec, no1271a, no1271b)

# Other parts and their checks

- evidence-1: checks callergate, ecrec, notself
- evidence-2: checks tx, s0, c0, c1, c2, fixedsigners
- justification: checks callergate, loop, ecrec, notself, fixedsigners
- action: checks s0, s1, s2, c0, c1, c2, fixedsigners
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] callergate: the paying functions require the caller to be a stored signer
    {"bytecode": "0xacbbfe7cc100d49a1b6837c631f7238207872404", "has": "61048d336106f5565b151561049857600080fd"}
    found: present in 2,727 bytes
- [ok] loop: the signer test loops over the signers array in slot 0 and compares plain addresses
    {"bytecode": "0xacbbfe7cc100d49a1b6837c631f7238207872404", "has": "5b6000805b60005481101561"}
    found: present in 2,727 bytes
- [ok] ecrec: the second signature is recovered by a call to the precompile forwarding the remaining gas
    {"bytecode": "0xacbbfe7cc100d49a1b6837c631f7238207872404", "has": "52925160019360a0808501949193601f19840193928390039091019190865af1"}
    found: present in 2,727 bytes
- [ok] notself: the recovered address must be a signer and must differ from the caller
    {"bytecode": "0xacbbfe7cc100d49a1b6837c631f7238207872404", "has": "600160a060020a0381163314156108ed57600080fd5b6108f6816106f5565b1515"}
    found: present in 2,727 bytes
- [ok] fixedsigners: the signers array holds 3 entries
    {"storage": "0xacbbfe7cc100d49a1b6837c631f7238207872404", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] no1271a: isValidSignature(bytes32,bytes) is not in the code
    {"selector": "0xacbbfe7cc100d49a1b6837c631f7238207872404", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: isValidSignature(bytes,bytes) is not in the code
    {"selector": "0xacbbfe7cc100d49a1b6837c631f7238207872404", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] nosetter: setSigners(address[]) is not in the code
    {"selector": "0xacbbfe7cc100d49a1b6837c631f7238207872404", "fn": "setSigners(address[])", "absent": true}
    found: 0xa3772662 absent
- [ok] s0: signer 0 at the block
    {"call": "0xacbbfe7cc100d49a1b6837c631f7238207872404", "fn": "signers(uint256)(address)", "args": [0], "is": "0x798cd65c34b9071a9ec415ab501e96499b6af81b"}
    found: 0x798cd65c34b9071a9ec415ab501e96499b6af81b
- [ok] c0: signer 0 has no code
    {"code": "0x798cd65c34b9071a9ec415ab501e96499b6af81b", "is": "empty"}
    found: empty, 0 bytes
- [ok] n0: signer 0 has sent 4 transactions
    {"nonce": "0x798cd65c34b9071a9ec415ab501e96499b6af81b", "is": 4}
    found: 4
- [ok] s1: signer 1 at the block
    {"call": "0xacbbfe7cc100d49a1b6837c631f7238207872404", "fn": "signers(uint256)(address)", "args": [1], "is": "0x5fc2ec092eb899a39cecb624241f1e4495f3ca13"}
    found: 0x5fc2ec092eb899a39cecb624241f1e4495f3ca13
- [ok] c1: signer 1 has no code
    {"code": "0x5fc2ec092eb899a39cecb624241f1e4495f3ca13", "is": "empty"}
    found: empty, 0 bytes
- [ok] n1: signer 1 has sent 0 transactions
    {"nonce": "0x5fc2ec092eb899a39cecb624241f1e4495f3ca13", "is": 0}
    found: 0
- [ok] s2: signer 2 at the block
    {"call": "0xacbbfe7cc100d49a1b6837c631f7238207872404", "fn": "signers(uint256)(address)", "args": [2], "is": "0xdea911540ec9684ed83f398db5f8daefe4db7383"}
    found: 0xdea911540ec9684ed83f398db5f8daefe4db7383
- [ok] c2: signer 2 has no code
    {"code": "0xdea911540ec9684ed83f398db5f8daefe4db7383", "is": "empty"}
    found: empty, 0 bytes
- [ok] n2: signer 2 has sent 0 transactions
    {"nonce": "0xdea911540ec9684ed83f398db5f8daefe4db7383", "is": 0}
    found: 0
- [ok] bal: the wallet holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xacbbfe7cc100d49a1b6837c631f7238207872404"], "is": "0"}
    found: 0
- [ok] tx: signer 0 called a token send that succeeded
    {"tx": "0x7a66ec4178d18c407039270d54a9819de7cbd7ae6decc0d246031b58213342c2", "to": "0xacbbfe7cc100d49a1b6837c631f7238207872404", "ok": true}
    found: block 7,140,357, to 0xacbbfe7cc100d49a1b6837c631f7238207872404, succeeded
