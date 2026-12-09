---
id: dreams-c1182b08-drand-round
format: 2
title: 'Dreams grades minds on samples from a drand round a key holder knows early'
status: candidate
severity: CRITICAL
justification: 'Whoever recovers drand''s key knows each round''s samples in advance and can win the pot''s bounty; nothing can change it.'
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xc1182b08dd2b95f1477baa1dfd0741eb06b1ce9f"
  name: "Dreams"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc1182b08dd2b95f1477baa1dfd0741eb06b1ce9f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'No owner, setting or upgrade exists; a new Dreams with a post-quantum beacon is the only fix.'
evidence_level: source
checks:
- id: seed
  source: '0xc1182b08dd2b95f1477baa1dfd0741eb06b1ce9f'
  file: engram/Dreams.sol
  line: 232
  has: 'bytes32 rnd = BEACON.randomness(lockRound(r), signature);'
  says: seed takes the round's randomness from the drand signature the caller supplies
  for:
  - what
  - evidence-1
- id: picks
  source: '0xc1182b08dd2b95f1477baa1dfd0741eb06b1ce9f'
  file: engram/Dreams.sol
  line: 255
  has: 'uint32 k = uint32(kFirst + 1 + uint256(keccak256(abi.encode(rnd, i, j))) % n);'
  says: the randomness picks the trade segments candidates are graded on
  for:
  - what
  - evidence-1
- id: bounty
  source: '0xc1182b08dd2b95f1477baa1dfd0741eb06b1ce9f'
  file: engram/Dreams.sol
  line: 344
  has: 'if (bounty != 0) HOOK.payPot(address(this), bounty);'
  says: the round's winner is paid a bounty from the hook's pot
  for:
  - what
  - justification
- id: no-owner
  source: '0xc1182b08dd2b95f1477baa1dfd0741eb06b1ce9f'
  file: engram/Dreams.sol
  line: 61
  has: 'No owner, no settings, no pause, no upgrade.'
  says: the source states Dreams has no owner, setting, pause or upgrade
  for:
  - justification
  - action
- id: beacon
  call: '0xc1182b08dd2b95f1477baa1dfd0741eb06b1ce9f'
  fn: BEACON()(address)
  is: '0xaea57aa43db8960f13ff366d1d8fd83f340fa7d9'
  says: Dreams reads ENGRAM's drand Beacon
  for:
  - evidence-2
  - notes
- id: pairing
  source: '0xaea57aa43db8960f13ff366d1d8fd83f340fa7d9'
  file: engram/Beacon.sol
  line: 173
  has: 'called := staticcall(PAIRING_GAS, PAIRING, pin, 0x300, scratch, 0x20)'
  says: the Beacon checks the signature with a BLS12-381 pairing call
  for:
  - what
  - evidence-2
- id: clock
  call: '0xc1182b08dd2b95f1477baa1dfd0741eb06b1ce9f'
  fn: clock()(uint256)
  is: 63
  says: Dreams is 63 rounds past its genesis
  for:
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Dreams runs daily rounds in which sealed candidate trading minds are graded on trade segments drawn from a drand quicknet round; the best wins a bounty from the pool's pot and runs the pool. A quantum attacker who recovers drand's key knows the draw early and can fit a mind to it.

## Evidence

- [seed](https://etherscan.io/address/0xc1182b08dd2b95f1477baa1dfd0741eb06b1ce9f#code) draws the graded segments from the drand randomness the caller supplies; finalize pays the winner a bounty from the pot.
- The randomness comes from ENGRAM's [Beacon](https://etherscan.io/address/0xaea57aa43db8960f13ff366d1d8fd83f340fa7d9#code), which checks drand's signature with a BLS12-381 pairing.

## Reviewer notes

### Mechanism

submit (Dreams.sol 195) takes a bonded, sealed candidate; seed (226-262) reads BEACON.randomness(lockRound(r), signature) (232) and draws up to four segments with it (255); score grades candidates on those segments; finalize (312-357) makes the best candidate that beats the living and default minds by 3% the pool's mind and pays its trainer a bounty from the hook's pot (344), pulled in ETH (376). The defence is that the round is unknown when candidates are sealed. A holder of drand's group key computes the round's signature early (BLS signatures are unique: it learns the draw rather than choosing it) and can submit a mind fitted to the drawn segments, winning the bounty and the pool's mind. The sealed candidates are also time-locked to the same round (LOCK_BYTES, 95), which the same key opens early. The source says there is no owner, setting, pause or upgrade (61). CRITICAL, as for the drand-settled Forecast.

### Checks

- eth_getCode at block 26,588,000: 10,618 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xc1182b08dd2b95f1477baa1dfd0741eb06b1ce9f: verified, name Dreams
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- BEACON() is 0xaea57aa4; clock() is 63; entryCount is 0 for the rounds sampled (1, 2, 3, 5, 10) and finalizedThrough() is 0: no round has had a candidate yet.
- Found from the curve census (Beacon 0xaea57aa4, bls_map_fp and bls_pairing) and the contracts whose code embeds its address (XATU canonical_execution_contracts).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #365; proposed CRITICAL.

### Questions

- No round has had a candidate: is the pot the bounty draws from (the hook 0x0ee851f1) funded? value.usd counts only Dreams itself.
- The Beacon's key was not compared with drand quicknet's published key here.
