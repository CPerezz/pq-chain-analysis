# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Wallet with fixed signers locks funds if all three move to real code

Contract: unnamed 0x8e3a4a7208aa489cc0a1c7290070811b07e60c87
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $9,675,269, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x8e3a4a7208aa489cc0a1c7290070811b07e60c87#code)

Why this severity: Breaks only if signers move their accounts to real code; two signers can first move the funds out.

What happens: This wallet sends ETH or tokens when one of its three signers calls it with another signer's ECDSA signature. No function changes the signers. A signer whose account takes real code can still send but not sign; once all three have real code, the funds lock. An EIP-7702 delegation keeps working.

What the team can do: Before all signers move to real code, have one signer send the funds, with another's signature, to a wallet whose signers can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x8e3a4a7208aa489cc0a1c7290070811b07e60c87#code) requires the caller to be a signer and recovers a second signer with ECDSA.
- [A send in December 2020](https://etherscan.io/tx/0x3df7d18fe222b0e5914012f187449f355bf8adf0106b7b26f309dd9d0682fe1e) succeeded; the three signers have no code at the block.

# Sentences of What happens

- what-1: This wallet sends ETH or tokens when one of its three signers calls it with another signer's ECDSA signature. No function changes the signers.  (checks: callersigner, otherthancaller, recover, dispatch, s0, s1, s2, s3)
- what-2: A signer whose account takes real code can still send but not sign; once all three have real code, the funds lock. An EIP-7702 delegation keeps working.  (checks: recover, callersigner, otherthancaller, no1271a, no1271b)

# Other parts and their checks

- evidence-1: checks callersigner, otherthancaller, recover
- evidence-2: checks sendtx, s0, s1, s2, c0, c1, c2
- justification: checks recover, callersigner, otherthancaller, dispatch, sendtx
- action: checks callersigner, otherthancaller, sendtx, s0, s1, s2
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the code has seven functions, none of which writes the signers
    {"bytecode": "0x8e3a4a7208aa489cc0a1c7290070811b07e60c87", "has": "632079fb9a1461011d5780637df73e271461018a578063959f9114146101e557806397f6c448146101fc57806398f44b9a146102dc578063a0b7967b146103a3578063abe3219c146103ce575b"}
    found: present in 3,647 bytes
- [ok] callersigner: a send reverts unless the caller is a signer
    {"bytecode": "0x8e3a4a7208aa489cc0a1c7290070811b07e60c87", "has": "5b60006108903361043b565b151561089b57600080fd5b"}
    found: present in 3,647 bytes
- [ok] otherthancaller: the recovered signer must differ from the caller
    {"bytecode": "0x8e3a4a7208aa489cc0a1c7290070811b07e60c87", "has": "5b3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415610b3557600080fd5b"}
    found: present in 3,647 bytes
- [ok] recover: the signature goes to the ecrecover precompile with all remaining gas
    {"bytecode": "0x8e3a4a7208aa489cc0a1c7290070811b07e60c87", "has": "60206040516020810390808403906000865af11580"}
    found: present in 3,647 bytes
- [ok] no1271a: the code never asks a signer through ERC-1271
    {"selector": "0x8e3a4a7208aa489cc0a1c7290070811b07e60c87", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0x8e3a4a7208aa489cc0a1c7290070811b07e60c87", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] s0: signer 0
    {"call": "0x8e3a4a7208aa489cc0a1c7290070811b07e60c87", "fn": "signers(uint256)(address)", "args": [0], "is": "0xb1e92d369c6816726797ef3d2c85a78eea305cf7"}
    found: 0xb1e92d369c6816726797ef3d2c85a78eea305cf7
- [ok] s1: signer 1
    {"call": "0x8e3a4a7208aa489cc0a1c7290070811b07e60c87", "fn": "signers(uint256)(address)", "args": [1], "is": "0x6791a83771016bc79672ee1a03575b1fc76b13d5"}
    found: 0x6791a83771016bc79672ee1a03575b1fc76b13d5
- [ok] s2: signer 2
    {"call": "0x8e3a4a7208aa489cc0a1c7290070811b07e60c87", "fn": "signers(uint256)(address)", "args": [2], "is": "0x26a7426c42965505e4dcc6e2b35c7657565103c4"}
    found: 0x26a7426c42965505e4dcc6e2b35c7657565103c4
- [ok] s3: there is no fourth signer
    {"call": "0x8e3a4a7208aa489cc0a1c7290070811b07e60c87", "fn": "signers(uint256)(address)", "args": [3], "reverts": true}
    found: reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidFEOpcode'})
- [ok] c0: signer 0 has no code
    {"code": "0xb1e92d369c6816726797ef3d2c85a78eea305cf7", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: signer 1 has no code
    {"code": "0x6791a83771016bc79672ee1a03575b1fc76b13d5", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: signer 2 has no code
    {"code": "0x26a7426c42965505e4dcc6e2b35c7657565103c4", "is": "empty"}
    found: empty, 0 bytes
- [ok] sendtx: signer 1 sent a signed transfer from this wallet in December 2020
    {"tx": "0x3df7d18fe222b0e5914012f187449f355bf8adf0106b7b26f309dd9d0682fe1e", "to": "0x8e3a4a7208aa489cc0a1c7290070811b07e60c87", "ok": true}
    found: block 11,561,182, to 0x8e3a4a7208aa489cc0a1c7290070811b07e60c87, succeeded
