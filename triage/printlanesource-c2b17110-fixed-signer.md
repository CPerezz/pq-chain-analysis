---
id: printlanesource-c2b17110-fixed-signer
format: 2
title: This Pyth price source rejects prints if Pyth's key takes code unreplaced
status: candidate
severity: INFORMATIONAL
justification: Breaks only if Pyth's signing key moves to real code before Pyth lists a replacement in its verifier.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xc2b1711041926c5184031dc04a019d9071d05fd6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc2b1711041926c5184031dc04a019d9071d05fd6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Pyth lists a replacement signing key in its verifier before its current key takes real code.
evidence_level: bytecode
checks:
- id: entry
  selector: "0xc2b1711041926c5184031dc04a019d9071d05fd6"
  fn: post(bytes,bool)
  says: the print-posting entry point is in the runtime
  for: [what, evidence-1]
- id: prec
  bytecode: "0xc2b1711041926c5184031dc04a019d9071d05fd6"
  has: "60015afa"
  says: it calls the ecrecover precompile with all remaining gas
  for: [what, evidence-1]
- id: pin
  bytecode: "0xc2b1711041926c5184031dc04a019d9071d05fd6"
  has: "00000000000000000000000026fb61a864c758ae9fba027a96010480658385b9"
  says: the runtime embeds the pinned Pyth key 0x26fb61a864c758ae9fba027a96010480658385b9
  for: [what, evidence-2]
- id: verifier
  bytecode: "0xc2b1711041926c5184031dc04a019d9071d05fd6"
  has: "000000000000000000000000acea761c27a909d4d3895128ebe6370fde2df481"
  says: the runtime embeds Pyth's verifier 0xacea761c27a909d4d3895128ebe6370fde2df481
  for: [what, action]
sources:
- who: "skylenet:01a26141-773e-73fc-8448-f1b9387575c2"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: [printlanesource-badee271-fixed-signer]
---

## What happens

A posted Pyth price record is kept only when its signer is the pinned Pyth key or one Pyth's verifier accepts. The signature is checked with ecrecover and the pin is fixed, so under EIP-8151 the recovery returns nothing once that key has real code and prints stop until Pyth lists a replacement.

## Evidence

- The runtime carries post(bytes,bool) and calls the ecrecover precompile with all remaining gas ([bytecode](https://etherscan.io/address/0xc2b1711041926c5184031dc04a019d9071d05fd6#code)).
- It embeds the pinned key 0x26fb61a8...85b9 and Pyth's verifier 0xacea761c...f481 ([bytecode](https://etherscan.io/address/0xc2b1711041926c5184031dc04a019d9071d05fd6#code)).

## Reviewer notes

### Mechanism

Same code as PrintLaneSource: post(bytes,bool) (0xde015fde) recovers the signer with the ecrecover precompile and keeps the print when the signer is the pinned key or the verifier's isValidSigner accepts it. This deployment differs from 0xbadee271 in two bytes of its configuration word; the pin and verifier are the same, read from config() at the block.

### Checks

- eth_getCode at block 26,590,000: 3,477 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xc2b1711041926c5184031dc04a019d9071d05fd6: not verified
- config() at the block returns front 0x35d750d1, verifier 0xacea761c, pin 0x26fb61a8, pin end 2077357410, lead 3000
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- ruled out: an ERC-1271 path (no 0x1626ba7e in the runtime)

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
