---
id: web3nycminter-e13dac69-rotate-signer-before-migrating
format: 2
title: 'Web3NYCMinter: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe13dac69e52274793861a674c34604aa13032897'
  name: Web3NYCMinter
  code: verified
  code_url: https://etherscan.io/address/0xe13dac69e52274793861a674c34604aa13032897#code
  copies: 2
  family: 03d92e49d862c38a70777b3808387529
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe13dac69e52274793861a674c34604aa13032897'
  file: contracts/nycMinter.sol
  line: 59
  has: return (_hash(msg.sender, tokenId, price).recover(signature) == signerAddress);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe13dac69e52274793861a674c34604aa13032897'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe13dac69e52274793861a674c34604aa13032897'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe13dac69e52274793861a674c34604aa13032897'
  file: contracts/nycMinter.sol
  line: 50
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xe13dac69e52274793861a674c34604aa13032897'
  fn: signerAddress()(address)
  is: '0x7e4723a50108ac20cbe09cd9f656bd065f5b42c8'
  says: The signer it keeps in storage is 0x7e4723a50108ac20cbe09cd9f656bd065f5b42c8 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x7e4723a50108ac20cbe09cd9f656bd065f5b42c8'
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (nycMinter.sol:59) compares an ECDSA recovery with stored signerAddress, setSignerAddress (line 50) replaces it, and signer 0x7e47\u202642c8 has no code; no 1271 selector."
  claims: "1bf6aec09536b477fe3435f2ef6fdfa9c1c1079f1f495232fab5bba4a529b383"
related: []
---

## What happens

Web3NYCMinter checks an ECDSA signature in _verify and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerAddress changes the signer.

## Evidence

- [_verify](https://etherscan.io/address/0xe13dac69e52274793861a674c34604aa13032897#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0xe13dac69e52274793861a674c34604aa13032897#code) changes the signer; only a role holder can call it.
- The signer at the block is [0x7e47…42c8](https://etherscan.io/address/0x7e4723a50108ac20cbe09cd9f656bd065f5b42c8), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/nycMinter.sol, line 58) recovers a signer on line 59 and tests it on line 59 against the signer it keeps in storage (signerAddress() returns 0x7e4723a50108ac20cbe09cd9f656bd065f5b42c8). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/nycMinter.sol, line 50) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
