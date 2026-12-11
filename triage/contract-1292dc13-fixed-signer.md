---
id: contract-1292dc13-fixed-signer
format: 2
title: A recovered signer is compared with this contract's fixed key
status: candidate
severity:
justification: The comparison is read; what its callers do with the answer is not.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x1292dc130df0f76cd6f808345cf5c95f1c192318"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x1292dc130df0f76cd6f808345cf5c95f1c192318#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action:
evidence_level: bytecode
checks:
- id: getter
  call: "0x1292dc130df0f76cd6f808345cf5c95f1c192318"
  data: "0x123719be"
  is: "0x00000000000000000000000021540d97155eeabec3ec5098bc1596a74894876d"
  says: the 0x123719be getter returns 0x21540d97155eeabec3ec5098bc1596a74894876d
  for:
  - what
  - evidence-1
- id: entry
  bytecode: "0x1292dc130df0f76cd6f808345cf5c95f1c192318"
  has: "7e6f4c9e"
  says: the dispatcher has the 0x7e6f4c9e view entry point
  for:
  - what
- id: prec
  bytecode: "0x1292dc130df0f76cd6f808345cf5c95f1c192318"
  has: "60015afa"
  says: it calls the ecrecover precompile with all remaining gas
  for:
  - evidence-2
- id: compare
  bytecode: "0x1292dc130df0f76cd6f808345cf5c95f1c192318"
  has: "fa156107ed575f516001600160a01b037f00000000000000000000000021540d97155eeabec3ec5098bc1596a74894876d811691160361018c57"
  says: at 0x7b2-0x7eb the ecrecover return is masked, compared with 0x21540d97...876d and jumps on a mismatch
  for:
  - what
  - evidence-1
sources:
- who: "skylenet:01a26141-773e-73fc-8448-f1b9387575c2"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

One view entry point recovers a signer with ecrecover and requires it to equal the fixed 0x21540d97...876d; a second getter names a profit wallet. What its callers do with that answer is not read.

## Evidence

- the 0x123719be getter() is 0x21540d97155eeabec3ec5098bc1596a74894876d at block 26,590,000 ([contract](https://etherscan.io/address/0x1292dc130df0f76cd6f808345cf5c95f1c192318#code)).
- The runtime calls the ecrecover precompile with all remaining gas and embeds that address ([bytecode](https://etherscan.io/address/0x1292dc130df0f76cd6f808345cf5c95f1c192318#code)).

## Reviewer notes

### Mechanism

the 0x7e6f4c9e view entry point calls the ecrecover precompile. The runtime embeds 0x21540d97155eeabec3ec5098bc1596a74894876d and the getter returns it. At 0x7b2-0x7eb the returned word is masked and compared with that constant, and a mismatch jumps to the revert path.

### Checks

- eth_getCode at block 26,590,000: 6,252 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x1292dc130df0f76cd6f808345cf5c95f1c192318: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
