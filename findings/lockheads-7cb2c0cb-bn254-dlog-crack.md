---
id: lockheads-7cb2c0cb-bn254-dlog-crack
format: 2
title: An NFT game hands any token still locked to whoever solves its BN254 key
status: confirmed
severity: MEDIUM
justification: One BN254 discrete log takes a Locked token; only its holder paying to migrate it protects it.
category: classical-exposure
pattern: PQ-31
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x7cb2c0cb3db3f2703d26f14e65e1e6da808ab934"
  name: "Lockheads"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7cb2c0cb3db3f2703d26f14e65e1e6da808ab934#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x7eb9a381985d71d7a253baf2b957718d7d9609d9"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Tell holders that a Locked token can be taken once BN254 falls, and that migrate() makes it safe for good.
evidence_level: source
checks:
- id: lock
  source: "0x7cb2c0cb3db3f2703d26f14e65e1e6da808ab934"
  file: src/Lockheads.sol
  lines: [451, 459]
  has: LOCKHEADS-BN254
  says: each token's lock point is a BN254 G1 point hashed from its id, so nobody holds its discrete log
  for:
  - what
- id: crack
  source: "0x7cb2c0cb3db3f2703d26f14e65e1e6da808ab934"
  file: src/Lockheads.sol
  lines: [314, 331]
  has: _update(msg.sender, tokenId, address(0))
  says: revealCrack moves a still-Locked token to the caller, without the holder's approval, when k times G equals the lock point
  for:
  - what
  - evidence-1
  - justification
- id: ecmul
  source: "0x7cb2c0cb3db3f2703d26f14e65e1e6da808ab934"
  file: src/Lockheads.sol
  line: 485
  has: staticcall(gas(), 0x07, m, 0x60, m, 0x40)
  says: the check is a BN254 scalar multiplication (precompile 0x07), with no pairing
  for:
  - what
- id: migrate
  source: "0x7cb2c0cb3db3f2703d26f14e65e1e6da808ab934"
  file: src/Lockheads.sol
  lines: [253, 262]
  has: function migrate(uint256 tokenId) external payable
  says: anyone paying the fixed fee moves a Locked token to Migrated, which revealCrack refuses
  for:
  - evidence-2
  - action
  - justification
- id: reveal-selector
  selector: "0x7cb2c0cb3db3f2703d26f14e65e1e6da808ab934"
  fn: revealCrack(uint256,uint256,bytes32)
  says: the deployed code has revealCrack
  for:
  - notes
sources:
- who: "CPerezz:01a257fe/Pq31Cards, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: revealCrack transfers a Locked token on ecMul(G,k) equal to its BN254 lock point; migrate() for the fee protects it; immutable, so only holders acting fix it: MEDIUM"
  claims: "c3bc6eae7968271b10c3330d271ce5fbb54038f38d3e31d989b838dd3cbe2e7a"
related: []
---

## What happens

Every Lockhead is minted Locked behind a point on the BN254 curve. Whoever finds the number that, multiplied by the curve's generator, gives that point takes the token from its holder, with no approval. Breaking BN254 thus takes every token whose holder has not paid the fee to migrate it.

## Evidence

- [revealCrack](https://etherscan.io/address/0x7cb2c0cb3db3f2703d26f14e65e1e6da808ab934#code) moves a still-Locked token to whoever reveals the discrete log of its lock point.
- [migrate](https://etherscan.io/address/0x7cb2c0cb3db3f2703d26f14e65e1e6da808ab934#code) lets anyone pay a fixed fee to make a Locked token safe for good.

## Reviewer notes

### Mechanism

Lock point: x from keccak of a domain tag, the token id and a counter, y by a square root through modexp, canonical even y; cofactor 1, so it is in G1's prime-order group and nobody knows its log. commitCrack(h) stores the block of h = keccak(tokenId, k, cracker, salt); revealCrack in a later block requires the token Locked, k in (0, n), ecMul(G, k) equal to the lock point, then marks it Cracked and transfers it with auth 0. migrate() sets Migrated for the fixed fee, after which revealCrack reverts NotLocked. The crack is the game's stated rule, not a fault: the card is for holders who may not know BN254 is now advised insecure. No pairing is called. Immutable: no proxy, the owner can only open the mint, withdraw fees, set a link and hand over ownership. Rated MEDIUM (step 3): the fix is each holder migrating, several parties acting; nothing pooled is taken through the crack.

### Checks

- eth_getCode at block 26,590,000: 15,524 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0x7eb9a381985d71d7a253baf2b957718d7d9609d9
- Sourcify/Blockscout for 0x7cb2c0cb3db3f2703d26f14e65e1e6da808ab934: verified, name Lockheads
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged under PQ-31, MEDIUM.
- 2026-12-09: confirmed for #675 by a participant other than the finder (parithosh:01a257ba-645f).
