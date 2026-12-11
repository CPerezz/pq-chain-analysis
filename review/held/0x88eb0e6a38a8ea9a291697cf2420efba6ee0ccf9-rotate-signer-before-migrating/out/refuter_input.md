# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Attestation checker signer must rotate its key before moving to real code

Contract: AttestationChecker 0x88eb0e6a38a8ea9a291697cf2420efba6ee0ccf9
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 8 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x88eb0e6a38a8ea9a291697cf2420efba6ee0ccf9#code)

Why this severity: Works until the one accepted signer's account takes real code; its owner-run, delayed key change must come first.

What happens: The checker accepts a signature that recovers with ECDSA to an address its registry lists. The registry lists one signer: no code, no transactions sent. An account that takes real code stops recovering; an EIP-7702 delegation keeps working.

What the team can do: Add a new attester and remove the old key through the registry before the signer's account takes real code.

Evidence:
- [check](https://etherscan.io/address/0x88eb0e6a38a8ea9a291697cf2420efba6ee0ccf9#code) recovers the signer and returns 5 unless the registry lists it.

# Sentences of What happens

- what-1: The checker accepts a signature that recovers with ECDSA to an address its registry lists.  (checks: recover, isatt, reg)
- what-2: The registry lists one signer: no code, no transactions sent.  (checks: count, signer-attester, signer-code, signer-nonce)
- what-3: An account that takes real code stops recovering; an EIP-7702 delegation keeps working.  (checks: recover)

# Other parts and their checks

- evidence-1: checks recover, isatt
- justification: checks recover, count, propose, propose-other
- action: checks propose, propose-other, count, signer-attester
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: the signature is recovered with ECDSA
    {"source": "0x88eb0e6a38a8ea9a291697cf2420efba6ee0ccf9", "file": "src/helpers/AttestationChecker.sol", "line": 55, "has": "ECDSA.tryRecover(digest(consumer, a), signature)"}
    found: src/helpers/AttestationChecker.sol lines 55-55: (address signer, ECDSA.RecoverError err,) = ECDSA.tryRecover(digest(consumer, a), signature);
- [ok] isatt: the recovered signer must be listed by the registry, else 5
    {"source": "0x88eb0e6a38a8ea9a291697cf2420efba6ee0ccf9", "file": "src/helpers/AttestationChecker.sol", "line": 56, "has": "!registry.isAttester(signer)) return 5;"}
    found: src/helpers/AttestationChecker.sol lines 56-56: if (err != ECDSA.RecoverError.NoError || !registry.isAttester(signer)) return 5;
- [ok] reg: the checker's registry
    {"call": "0x88eb0e6a38a8ea9a291697cf2420efba6ee0ccf9", "fn": "registry()(address)", "is": "0x25576e455a87b92836ea901e89e6b26e59306be9"}
    found: 0x25576e455a87b92836ea901e89e6b26e59306be9
- [ok] count: the registry lists one attester
    {"call": "0x25576e455a87b92836ea901e89e6b26e59306be9", "fn": "attesterCount()(uint256)", "is": "1"}
    found: 1
- [ok] signer-attester: the signer recovered in the latest call is listed
    {"call": "0x25576e455a87b92836ea901e89e6b26e59306be9", "fn": "isAttester(address)(bool)", "args": ["0x5598aa9146215bc13eb26f2c692ad1461fd32982"], "is": "true"}
    found: True
- [ok] signer-code: that signer has no code
    {"code": "0x5598aa9146215bc13eb26f2c692ad1461fd32982", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-nonce: that signer has sent no transaction
    {"nonce": "0x5598aa9146215bc13eb26f2c692ad1461fd32982", "is": 0}
    found: 0
- [ok] propose: the registry owner can propose an attester change
    {"call": "0x25576e455a87b92836ea901e89e6b26e59306be9", "fn": "proposeAttester(address,bool)()", "args": ["0x0000000000000000000000000000000000000001", true], "from": "0x3c587eff6c96eacf7e3dcc2cff6416161386e48c", "is": ""}
    found: 
- [ok] propose-other: another address cannot
    {"call": "0x25576e455a87b92836ea901e89e6b26e59306be9", "fn": "proposeAttester(address,bool)()", "args": ["0x0000000000000000000000000000000000000001", true], "from": "0x0000000000000000000000000000000000000002", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x118cdaa7000000)
