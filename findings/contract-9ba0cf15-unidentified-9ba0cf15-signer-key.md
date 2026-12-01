---
id: contract-9ba0cf15-unidentified-9ba0cf15-signer-key
format: 2
title: Emptied market-maker vault trusts two ECDSA keys its owner can replace
status: candidate
severity: LOW
justification: Its live owner can replace the one approved signer and hand ownership to a new key by a call.
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ba0cf1588e1dfa905ec948f7fe5104dd40eda31'
  code: decompiled
  code_url: code/0xdca3eba4af34dc721459027718f7301433a6da2943a10164593af2afbacfde72.sol
  copies: 1
  upgradeable: 'no'
  admin: '0xc493f943a1fd910d01dcabea86e61415ce43e787'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Clear the approved signer list with 0x363d94ab and move ownership with 0x13af4035 to a post-quantum account
  before refilling the vault.
evidence_level: bytecode
checks:
- id: sel1271
  selector: '0x9ba0cf1588e1dfa905ec948f7fe5104dd40eda31'
  fn: isValidSignature(bytes32,bytes)
  says: isValidSignature is in the code
  for:
  - evidence-1
  - what
- id: liqsig
  bytecode: '0x9ba0cf1588e1dfa905ec948f7fe5104dd40eda31'
  has: 4c69713a20696e76616c6964207369676e6174757265
  says: the code carries the vault's invalid-signature revert text
  for:
  - evidence-1
  - what
- id: setowner
  selector: '0x9ba0cf1588e1dfa905ec948f7fe5104dd40eda31'
  fn: setOwner(address)
  says: the owner setter 0x13af4035 is in the code
  for:
  - action
  - justification
- id: setotc
  bytecode: '0x9ba0cf1588e1dfa905ec948f7fe5104dd40eda31'
  has: 63363d94ab
  says: the owner-only signer-list setter 0x363d94ab is in the code
  for:
  - action
  - justification
- id: owner
  storage: '0x9ba0cf1588e1dfa905ec948f7fe5104dd40eda31'
  slot: '0x0'
  is: '0x000000000000000000000000c493f943a1fd910d01dcabea86e61415ce43e787'
  says: the owner at the block
  for:
  - action
  - justification
  - what
  - whose
- id: ownercode
  code: '0xc493f943a1fd910d01dcabea86e61415ce43e787'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: ownernonce
  nonce: '0xc493f943a1fd910d01dcabea86e61415ce43e787'
  min: 209
  says: the owner is a live account
  for:
  - justification
- id: otclen
  storage: '0x9ba0cf1588e1dfa905ec948f7fe5104dd40eda31'
  slot: '0x5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the approved signer list has one entry
  for:
  - what
- id: otc1
  storage: '0x9ba0cf1588e1dfa905ec948f7fe5104dd40eda31'
  slot: '0x658942d5cc15e49525fefd3ae996be685a782497e005feef3cc8613f417e0d5e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0xfc7993707b79f25a937c8e5ba0357c52f680a1d2 is an approved signer
  for:
  - what
- id: otccode
  code: '0xfc7993707b79f25a937c8e5ba0357c52f680a1d2'
  is: empty
  says: the approved signer is an account without code
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9ba0cf1588e1dfa905ec948f7fe5104dd40eda31'
  is: '0'
  says: the vault holds no ETH
  for:
  - what
  - whose
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review08 (bytecode, token flows, deployer siblings, on-chain reads)
  date: 2026-11-17
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-9ba0cf15, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Quantum exposure (PQ-4): the vault''s isValidSignature accepts the owner''s key and one approved
    signer (no code); the live owner can replace the signer list (0x363d94ab) and itself (0x13af4035), both owner-only
    (checked); the vault holds about 1 USDC and its venue approvals reach only that: LOW. Re-rated MEDIUM to LOW.
    Refuter agreed.'
related: []
---

## What happens

This vault answers ERC-1271 isValidSignature for trading venues by recovering an ECDSA signature. It accepts the owner's key and one approved signer key. A quantum attacker who recovers either key could sign orders that trade away whatever the vault holds; it holds no ETH at the block.

## Evidence

- [Bytecode](https://etherscan.io/address/0x9ba0cf1588e1dfa905ec948f7fe5104dd40eda31#code) answers isValidSignature and reverts with Liq: messages on a bad ECDSA signature.

## Reviewer notes

### Mechanism

Unverified code; read from the decompiler. isValidSignature(bytes32,bytes) (0x1626ba7e) requires a 65-byte signature with low s and v 27, recovers the signer with ecrecover, and returns the magic value when the signer is the owner (slot 0) or flagged 1 in the mapping at slot 2; otherwise 0xffffffff. The owner-only 0x363d94ab clears the flags of the stored list (slot 5) and flags a new list; 0x13af4035 replaces the owner. Slot 5 holds one entry, 0xfc79...a1d2, flagged 1. The owner and that signer are accounts without code. The owner has nonce 209.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: rating MEDIUM: the owner, a live account, can replace both keys by calls; no new deployment is needed.
- Ruled out: an ERC-1271 path for signers with code: the vault recovers with ecrecover only.

### Questions

- Which venues still hold token approvals from this vault, and what tokens does it hold? Needs its Approval logs and token list.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
