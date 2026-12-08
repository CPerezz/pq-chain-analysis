---
id: frooties-1a921a5e-rotate-signer-before-migrating
format: 2
title: 'Frooties: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a921a5e81cc401fd323c38cc26cdb27297ed4de'
  name: Frooties
  code: verified
  code_url: https://etherscan.io/address/0x1a921a5e81cc401fd323c38cc26cdb27297ed4de#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0e61a8fb14f6ac999646212d30b2192cd02080dd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setGovernance before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1a921a5e81cc401fd323c38cc26cdb27297ed4de'
  file: contracts/frooties.sol
  line: 80
  has: address signer = recoverSigner(prefixHash, signature);
  says: whitelistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1a921a5e81cc401fd323c38cc26cdb27297ed4de'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1a921a5e81cc401fd323c38cc26cdb27297ed4de'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x1a921a5e81cc401fd323c38cc26cdb27297ed4de'
  file: contracts/frooties.sol
  line: 81
  has: require(signer == whitelistSigner, "Signer does not match");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x1a921a5e81cc401fd323c38cc26cdb27297ed4de'
  file: contracts/frooties.sol
  line: 151
  has: function setGovernance
  says: setGovernance changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x1a921a5e81cc401fd323c38cc26cdb27297ed4de'
  fn: whitelistSigner()(address)
  is: '0x1f979d06b999d058a6a950452260beacf2f9d903'
  says: The signer it keeps in storage is 0x1f979d06b999d058a6a950452260beacf2f9d903 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x1f979d06b999d058a6a950452260beacf2f9d903'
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
reviews: []
related: []
---

## What happens

Frooties accepts a call to whitelistMint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setGovernance changes the signer.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x1a921a5e81cc401fd323c38cc26cdb27297ed4de#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setGovernance](https://etherscan.io/address/0x1a921a5e81cc401fd323c38cc26cdb27297ed4de#code) changes the signer; only the owner can call it.
- The signer at the block is [0x1f97…d903](https://etherscan.io/address/0x1f979d06b999d058a6a950452260beacf2f9d903), an account without code.

## Reviewer notes

### Mechanism

whitelistMint (contracts/frooties.sol, line 75) recovers a signer on line 80 and tests it on line 81 against the signer it keeps in storage (whitelistSigner() returns 0x1f979d06b999d058a6a950452260beacf2f9d903). Neither isValidSignature selector is in the code, so that account is never asked. setGovernance (contracts/frooties.sol, line 151) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
