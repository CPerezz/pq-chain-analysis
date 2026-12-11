# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Signed checks fail if this verifier's signer moves its account to real code

Contract: unnamed 0x4c511578f4cedb38261428a0084f7fa9e8506412
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x4c511578f4cedb38261428a0084f7fa9e8506412#code)

Why this severity: Nothing breaks unless the signer's account moves to real code, and the owner can install a new signer first.

What happens: It hands its stored signer to a verifier contract, which accepts a request only with an ECDSA signature from that signer. If that signer's account moves to real code, these checks stop passing until the owner installs a new signer after a one-day wait. An EIP-7702 delegation keeps working.

What the team can do: Install a new signer with proposeSigner and activateSigner before the current signer's account moves to real code.

Evidence:
- The [code](https://etherscan.io/address/0x4c511578f4cedb38261428a0084f7fa9e8506412#code) passes its stored signer to a [verifier](https://etherscan.io/address/0xa96161352b656ba90a6c90c1c002ba4949147926#code) that reverts unless an ECDSA signature recovers to it.
- The [signer](https://etherscan.io/address/0xf70da97812cb96acdf810712aa562db8dfa3dbef) is an account without code that has sent over 5,000,000 transactions.
- Only the [owner](https://etherscan.io/address/0x38cead400a1cec1cbb81827bdd923a54665e60e9), an account without code, can propose a new signer and activate it after a one-day wait.

# Sentences of What happens

- what-1: It hands its stored signer to a verifier contract, which accepts a request only with an ECDSA signature from that signer.  (checks: signer, pass, call4, call6, v4rec, v4cmp, v4fail, v6rec, v6cmp)
- what-2: If that signer's account moves to real code, these checks stop passing until the owner installs a new signer after a one-day wait. An EIP-7702 delegation keeps working.  (checks: v4rec, v4fail, propose, activate, delay)

# Other parts and their checks

- evidence-1: checks pass, call4, v4slot, v4rec, v4cmp, v4fail
- evidence-2: checks signer, signer-eoa, signer-nonce
- evidence-3: checks owner, owner-eoa, onlyowner, propose, activate, activate-write, delay
- justification: checks signer, v4cmp, propose, activate, owner
- action: checks propose, activate, activate-write, onlyowner
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] signer: the stored signer at the block
    {"call": "0x4c511578f4cedb38261428a0084f7fa9e8506412", "fn": "authorizedSigner()(address)", "is": "0xf70da97812cb96acdf810712aa562db8dfa3dbef"}
    found: 0xf70da97812cb96acdf810712aa562db8dfa3dbef
- [ok] signer-eoa: the signer is an account without code
    {"code": "0xf70da97812cb96acdf810712aa562db8dfa3dbef", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-nonce: the signer has sent over 5,000,000 transactions
    {"nonce": "0xf70da97812cb96acdf810712aa562db8dfa3dbef", "min": 5000000}
    found: 5045845
- [ok] pass: the stored signer (slot 12) is loaded with slots 8 and 9 into the request sent to the verifier
    {"bytecode": "0x4c511578f4cedb38261428a0084f7fa9e8506412", "has": "600c54169160085493600954956040519a610db3"}
    found: present in 4,770 bytes
- [ok] call4: a type-1 request calls 0xb1c6248e on the verifier stored in slot 4
    {"bytecode": "0x4c511578f4cedb38261428a0084f7fa9e8506412", "has": "50600480546040516358e3124760e11b"}
    found: present in 4,770 bytes
- [ok] call6: a type-2 request calls 0xb1c6248e on the verifier stored in slot 6
    {"bytecode": "0x4c511578f4cedb38261428a0084f7fa9e8506412", "has": "5b6006546040516358e3124760e11b"}
    found: present in 4,770 bytes
- [ok] v4slot: slot 4 holds the type-1 verifier
    {"storage": "0x4c511578f4cedb38261428a0084f7fa9e8506412", "slot": "0x4", "is": "0x000000000000000000000000a96161352b656ba90a6c90c1c002ba4949147926"}
    found: 0x000000000000000000000000a96161352b656ba90a6c90c1c002ba4949147926
- [ok] v4rec: the verifier hashes with the eth_sign prefix and recovers the signature with ECDSA
    {"bytecode": "0xa96161352b656ba90a6c90c1c002ba4949147926", "has": "7f19457468657265756d205369676e6564204d6573736167653a0a3332000000005f5284601c52603c5f20611e17565b5060"}
    found: present in 8,013 bytes
- [ok] v4cmp: the recovered address is compared with the request word the signer is passed in
    {"bytecode": "0xa96161352b656ba90a6c90c1c002ba4949147926", "has": "5b90506001600160a01b036103456115dd565b6001600160a01b03909216911614158261031456"}
    found: present in 8,013 bytes
- [ok] v4fail: a mismatch reverts with InvalidSignature
    {"bytecode": "0xa96161352b656ba90a6c90c1c002ba4949147926", "has": "5b5061032457602090604051908152f35b638baa579f60e01b5f5260045ffd"}
    found: present in 8,013 bytes
- [ok] v6rec: the type-2 verifier recovers the same way
    {"bytecode": "0x10c9c98cac8c48a6a4d0ed28d1ee8536ee32412b", "has": "7f19457468657265756d205369676e6564204d6573736167653a0a3332000000005f5284601c52603c5f20611864565b5060"}
    found: present in 6,549 bytes
- [ok] v6cmp: the type-2 verifier reverts with InvalidSignature on a mismatch
    {"bytecode": "0x10c9c98cac8c48a6a4d0ed28d1ee8536ee32412b", "has": "5b508115610a1e575b50610a0f57602090604051908152f35b638baa579f60e01b5f5260045ffd"}
    found: present in 6,549 bytes
- [ok] owner: the owner at the block
    {"call": "0x4c511578f4cedb38261428a0084f7fa9e8506412", "fn": "owner()(address)", "is": "0x38cead400a1cec1cbb81827bdd923a54665e60e9"}
    found: 0x38cead400a1cec1cbb81827bdd923a54665e60e9
- [ok] owner-eoa: the owner is an account without code
    {"code": "0x38cead400a1cec1cbb81827bdd923a54665e60e9", "is": "empty"}
    found: empty, 0 bytes
- [ok] onlyowner: the owner check reverts unless the caller is the owner in slot 0
    {"bytecode": "0x4c511578f4cedb38261428a0084f7fa9e8506412", "has": "5b5f546001600160a01b0316330361063b5756"}
    found: present in 4,770 bytes
- [ok] propose: proposeSigner (0x3f8a2b2c) runs the owner check, then rejects a zero signer
    {"bytecode": "0x4c511578f4cedb38261428a0084f7fa9e8506412", "has": "610753611282565b80158015"}
    found: present in 4,770 bytes
- [ok] activate: activateSigner (0x97326b4a) runs the owner check and reads the proposal in slot 13
    {"bytecode": "0x4c511578f4cedb38261428a0084f7fa9e8506412", "has": "6104b8611282565b600d54"}
    found: present in 4,770 bytes
- [ok] activate-write: once the activation time has passed, activateSigner writes the proposed signer to slot 12
    {"bytecode": "0x4c511578f4cedb38261428a0084f7fa9e8506412", "has": "ffffffffff8160a01c16421061053057600c80546001600160a01b031981168417909155"}
    found: present in 4,770 bytes
- [ok] delay: the proposal delay is 86,400 seconds (one day) and no proposal is pending
    {"storage": "0x4c511578f4cedb38261428a0084f7fa9e8506412", "slot": "0xd", "is": "0x0000000151800000000000000000000000000000000000000000000000000000"}
    found: 0x0000000151800000000000000000000000000000000000000000000000000000
