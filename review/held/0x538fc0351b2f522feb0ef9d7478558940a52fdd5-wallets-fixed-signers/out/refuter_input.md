# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BitGo-style wallet clone locks its ETH if all three signers move to real code

Contract: unnamed 0x538fc0351b2f522feb0ef9d7478558940a52fdd5
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $978, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0x36601edc19bf2bf6090c07d715a097a7526356289d4d4fabd01efc6ee0151b5d.sol)

Why this severity: A migrated signer still approves by calling directly; funds lock only once all three signers have real code.

What happens: This proxy forwards calls to a fixed BitGo-style wallet holding 0.542 ETH, paid out when one of three signers calls directly and a second signs with ECDSA. A migrated signer still calls directly; funds lock only once all three signers take real code. A 7702 delegation still works.

What the team can do: Have a signer move the wallet's ETH to a wallet with changeable signers before all three signer accounts take real code.

Evidence:
- [The proxy's code](https://etherscan.io/address/0x538fc0351b2f522feb0ef9d7478558940a52fdd5#code) delegatecalls a fixed implementation that requires isSigner(msg.sender) and recovers a second signer with ecrecover.

# Sentences of What happens

- what-1: This proxy forwards calls to a fixed BitGo-style wallet holding 0.542 ETH, paid out when one of three signers calls directly and a second signs with ECDSA.  (checks: deleg, bal, signers0, signers1, signers2, onlysigner, ecrec)
- what-2: A migrated signer still calls directly; funds lock only once all three signers take real code. A 7702 delegation still works.  (checks: onlysigner, notself, c0, c1, c2)

# Other parts and their checks

- evidence-1: checks deleg, onlysigner, ecrec, notself
- justification: checks onlysigner, ecrec, notself, signers0, signers1, signers2, signers3
- action: checks signers0, signers1, signers2, dispatch
- whose (users): checks signers0, bal
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] deleg: the proxy's entire runtime code forwards every call via delegatecall to 0x9957e95eb9b421483c608c8291e34524d344201e, a literal in the code
    {"bytecode": "0x538fc0351b2f522feb0ef9d7478558940a52fdd5", "has": "366000803760206000366000739957e95eb9b421483c608c8291e34524d344201e60325a03f41560015760206000f3"}
    found: present in 47 bytes
- [ok] dispatch: the implementation's dispatcher lists ten functions; none is a signer setter
    {"bytecode": "0x9957e95eb9b421483c608c8291e34524d344201e", "has": "606060405236156100a2576000357c0100000000000000000000000000000000000000000000000000000000900463ffffffff1680630dcd7a6c146101435780632079fb9a146101f6578063391252151461025657806345550a511461032d5780637df73e27146103d45780638a45680314610422578063a0b7967b146104a1578063a68a76cc146104c7578063abe3219c14610519578063fc0f392d14610543575b"}
    found: present in 4,829 bytes
- [ok] onlysigner: sendMultiSig jumps with the caller's address into the isSigner subroutine before anything else
    {"bytecode": "0x9957e95eb9b421483c608c8291e34524d344201e", "has": "6000600060006105643361"}
    found: present in 4,829 bytes
- [ok] ecrec: the second signature is recovered by a call to the ecrecover precompile (address 1)
    {"bytecode": "0x9957e95eb9b421483c608c8291e34524d344201e", "has": "602060405160208103908084039060008661646e5a03f11515610c3f57fe5b5050602060405103519350"}
    found: present in 4,829 bytes
- [ok] notself: the recovered signer must also be a signer and must differ from the caller
    {"bytecode": "0x9957e95eb9b421483c608c8291e34524d344201e", "has": "610d4182610eea565b50610d4b84610c54565b1515610d575760006000fd5b3373ffffffffffffffffffffffffffffffffffffffff168473ffffffffffffffffffffffffffffffffffffffff161415610d915760006000fd5b600190505b949350505050565b"}
    found: present in 4,829 bytes
- [ok] no1271a: the implementation never asks a signer through ERC-1271
    {"selector": "0x9957e95eb9b421483c608c8291e34524d344201e", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0x9957e95eb9b421483c608c8291e34524d344201e", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] signers0: the first of three fixed signers
    {"call": "0x538fc0351b2f522feb0ef9d7478558940a52fdd5", "fn": "signers(uint256)(address)", "args": [0], "is": "0x21688102ad3046f2f13e7a3b7c74a5a7991858a0"}
    found: 0x21688102ad3046f2f13e7a3b7c74a5a7991858a0
- [ok] signers1: the second of three fixed signers
    {"call": "0x538fc0351b2f522feb0ef9d7478558940a52fdd5", "fn": "signers(uint256)(address)", "args": [1], "is": "0xa26ab4e15aec10a52478955331443f6321d2ea14"}
    found: 0xa26ab4e15aec10a52478955331443f6321d2ea14
- [ok] signers2: the third of three fixed signers
    {"call": "0x538fc0351b2f522feb0ef9d7478558940a52fdd5", "fn": "signers(uint256)(address)", "args": [2], "is": "0x6b043e9061a5cb380e589399f3e19e96fea5df18"}
    found: 0x6b043e9061a5cb380e589399f3e19e96fea5df18
- [ok] signers3: there is no fourth signer: the wallet has three
    {"call": "0x538fc0351b2f522feb0ef9d7478558940a52fdd5", "fn": "signers(uint256)(address)", "args": [3], "reverts": true}
    found: reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidJump'})
- [ok] c0: signer 1 has no code
    {"code": "0x21688102ad3046f2f13e7a3b7c74a5a7991858a0", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: signer 2 has no code
    {"code": "0xa26ab4e15aec10a52478955331443f6321d2ea14", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: signer 3 has no code
    {"code": "0x6b043e9061a5cb380e589399f3e19e96fea5df18", "is": "empty"}
    found: empty, 0 bytes
- [ok] bal: the wallet holds 0.542 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x538fc0351b2f522feb0ef9d7478558940a52fdd5"], "is": "542000000000000000"}
    found: 542000000000000000
