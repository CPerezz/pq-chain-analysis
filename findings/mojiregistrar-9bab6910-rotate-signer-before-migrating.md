---
id: mojiregistrar-9bab6910-rotate-signer-before-migrating
format: 2
title: 'MojiRegistrar: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9bab69109127fb3e1e52f4a27293f901dd38da7d'
  name: MojiRegistrar
  code: verified
  code_url: https://etherscan.io/address/0x9bab69109127fb3e1e52f4a27293f901dd38da7d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9bab69109127fb3e1e52f4a27293f901dd38da7d'
  file: MojiRegistrar.sol
  line: 142
  has: address actualSigner = getActualMetadataSigner(subdomainBytes, metadata);
  says: register recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9bab69109127fb3e1e52f4a27293f901dd38da7d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9bab69109127fb3e1e52f4a27293f901dd38da7d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x9bab69109127fb3e1e52f4a27293f901dd38da7d'
  file: MojiRegistrar.sol
  line: 143
  has: require(actualSigner == registrarSigner, 'subdomain metadata uri is invalid');
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x9bab69109127fb3e1e52f4a27293f901dd38da7d'
  file: MojiRegistrar.sol
  line: 242
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x9bab69109127fb3e1e52f4a27293f901dd38da7d'
  fn: registrarSigner()(address)
  is: '0x99dcbb265be35b39df5f6e6c38f0a16d27cfa9d8'
  says: The signer it keeps in storage is 0x99dcbb265be35b39df5f6e6c38f0a16d27cfa9d8 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x99dcbb265be35b39df5f6e6c38f0a16d27cfa9d8'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: register ecrecovers (line 254) and requires the stored registrarSigner (line 143); no 1271 selector; changeSigner (line 242) is callable by a live EOA owner; signer has no code"
  claims: "1b1e457e5c4affca484969faf9bf914e64afbad70cc75d96deb91dd4858ebd6d"
related: []
---

## What happens

MojiRegistrar accepts a call to register only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. changeSigner changes the signer.

## Evidence

- [register](https://etherscan.io/address/0x9bab69109127fb3e1e52f4a27293f901dd38da7d#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner](https://etherscan.io/address/0x9bab69109127fb3e1e52f4a27293f901dd38da7d#code) changes the signer.
- The signer at the block is [0x99dc…a9d8](https://etherscan.io/address/0x99dcbb265be35b39df5f6e6c38f0a16d27cfa9d8), an account without code.

## Reviewer notes

### Mechanism

register (MojiRegistrar.sol, line 126) recovers a signer on line 142 and tests it on line 143 against the signer it keeps in storage (registrarSigner() returns 0x99dcbb265be35b39df5f6e6c38f0a16d27cfa9d8). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (MojiRegistrar.sol, line 242) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
