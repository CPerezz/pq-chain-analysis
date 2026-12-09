---
id: inscriptedsatoshisordinals-29c8040d-rotate-signer-before-migrating
format: 2
title: 'This contract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x29c8040d8f886e25b0dc1d8601a3d2e64aa72b9a'
  name: InscriptedSatoshisOrdinals
  code: verified
  code_url: https://etherscan.io/address/0x29c8040d8f886e25b0dc1d8601a3d2e64aa72b9a#code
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
  source: '0x29c8040d8f886e25b0dc1d8601a3d2e64aa72b9a'
  file: InscriptedSatoshisOrdinals.sol
  line: 169
  has: return keccak256(abi.encodePacked(minter, amount, slotId, validUntil)).toEthSignedMessageHash().recover(signat
  says: _canMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x29c8040d8f886e25b0dc1d8601a3d2e64aa72b9a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x29c8040d8f886e25b0dc1d8601a3d2e64aa72b9a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x29c8040d8f886e25b0dc1d8601a3d2e64aa72b9a'
  file: InscriptedSatoshisOrdinals.sol
  line: 99
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x29c8040d8f886e25b0dc1d8601a3d2e64aa72b9a'
  fn: signer()(address)
  is: '0x0dfa87c18e85c388f68568341865d9e08e55fcf3'
  says: The signer it keeps in storage is 0x0dfa87c18e85c388f68568341865d9e08e55fcf3 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x0dfa87c18e85c388f68568341865d9e08e55fcf3'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _canMint (line 169) compares the ECDSA-recovered address to the stored signer, which is a code-less account. Admin-only changeSigner (line 99) can replace it, and 4 accounts hold DEFAULT_ADMIN_ROLE."
  claims: "21f4a48ea60bcd34786d0d9687bd2c2e406563d3aef242e8ff33fd804ff71bee"
related: []
---

## What happens

This contract checks an ECDSA signature in _canMint and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. changeSigner changes the signer.

## Evidence

- [_canMint](https://etherscan.io/address/0x29c8040d8f886e25b0dc1d8601a3d2e64aa72b9a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner](https://etherscan.io/address/0x29c8040d8f886e25b0dc1d8601a3d2e64aa72b9a#code) changes the signer; only a role holder can call it.
- The signer at the block is [0x0dfa…fcf3](https://etherscan.io/address/0x0dfa87c18e85c388f68568341865d9e08e55fcf3), an account without code.

## Reviewer notes

### Mechanism

_canMint (InscriptedSatoshisOrdinals.sol, line 168) recovers a signer on line 169 and tests it on line 169 against the signer it keeps in storage (signer() returns 0x0dfa87c18e85c388f68568341865d9e08e55fcf3). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (InscriptedSatoshisOrdinals.sol, line 99) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
