---
id: bridgeeth-e0579e00-rotate-signer-before-migrating
format: 2
title: 'BridgeEth: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80'
  name: BridgeEth
  code: verified
  code_url: https://etherscan.io/address/0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbd132b0a0a82906cbfac226eaebb87297bac4509'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAdmin before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80'
  file: contracts/BridgeEth.sol
  line: 18
  has: require(recoverSigner(message, signature) == admin, 'wrong signature');
  says: burn recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80'
  file: contracts/BridgeBase.sol
  line: 31
  has: function setAdmin
  says: setAdmin changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80'
  fn: admin()(address)
  is: '0xa810f74c7df59dd4504a34f28a686cae23417b47'
  says: The signer it keeps in storage is 0xa810f74c7df59dd4504a34f28a686cae23417b47 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa810f74c7df59dd4504a34f28a686cae23417b47'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: burn (BridgeEth.sol:18) accepts only ecrecover == stored admin, no 1271 selector; owner-only setAdmin rotates it; admin 0xa810\u20267b47 has no code; owner is a live account."
  claims: "eabbc00bcff8ea83f68bc942f88e388f89f301210a6c886f314d43f9dc643338"
related: []
---

## What happens

BridgeEth accepts a call to burn only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAdmin changes the signer.

## Evidence

- [burn](https://etherscan.io/address/0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAdmin](https://etherscan.io/address/0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80#code) changes the signer; only the owner can call it.
- The signer at the block is [0xa810…7b47](https://etherscan.io/address/0xa810f74c7df59dd4504a34f28a686cae23417b47), an account without code.

## Reviewer notes

### Mechanism

burn (contracts/BridgeEth.sol, line 9) recovers a signer on line 18 and tests it on line 18 against the signer it keeps in storage (admin() returns 0xa810f74c7df59dd4504a34f28a686cae23417b47). Neither isValidSignature selector is in the code, so that account is never asked. setAdmin (contracts/BridgeBase.sol, line 31) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
