---
id: contract-e8d3160d-rotate-signer-before-migrating
format: 2
title: Prop AMM front's signed maker posts stop if a maker key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a maker key's holder moves its account to real code; the desk's cold key can set another key first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xe8d3160d0254c9c7cb39780d8dae17aed4f49814"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe8d3160d0254c9c7cb39780d8dae17aed4f49814#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new word key with setWordKey before a desk's current key's account takes real code.
evidence_level: bytecode
checks:
- id: logic
  bytecode: '0xe8d3160d0254c9c7cb39780d8dae17aed4f49814'
  has: ebaa93deb22598882534ca2540aa9b136f48f100
  says: the front's code names the logic 0xebaa93de it delegates to
  for:
  - what
- id: set-word-key
  bytecode: '0xebaa93deb22598882534ca2540aa9b136f48f100'
  has: 63ea93b8e5
  says: the logic has setWordKey(uint32,address), the call that replaces a desk's signing key
  for:
  - action
  - evidence-2
- id: open-desk
  bytecode: '0xebaa93deb22598882534ca2540aa9b136f48f100'
  has: 638ce50ce9
  says: the logic has openDesk(address,address,address,address), as the verified Prop AMM landing logic does
  for:
  - what
  - notes
- id: no-1271
  bytecode: '0xebaa93deb22598882534ca2540aa9b136f48f100'
  has: 1626ba7e
  absent: true
  says: the logic never names isValidSignature, so the check is ECDSA only
  for:
  - what
  - evidence-1
- id: desk-1
  call: '0xe8d3160d0254c9c7cb39780d8dae17aed4f49814'
  fn: deskOf(uint32)(uint256,address,address)
  args:
  - 1
  is:
  - 0
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  says: no first desk is open at the block
  for:
  - notes
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/cb450684de17c6136eb42531c929481fa893d39e/review/sweeps/post-snapshot-proxy-rows.tsv#L5168
  says: the post-snapshot bytecode sweep found this front comparing an ecrecover result with a stored address
  for:
  - what
  - evidence-1
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "skylenet:T-01a25c2a-91a3-73fa-85c0-fa914438ea25 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: [propammethereumfront-48c6efab-rotate-signer-before-migrating, propammethereumfront-72bcf593-rotate-signer-before-migrating]
---

## What happens

This front lets makers post signed quotes and words, each recovered with ECDSA and compared with a stored maker or desk key, with no ERC-1271 path. If such a key's account takes real code, its posts stop until a new key is set. An EIP-7702 delegation keeps working. No desk is open at the block.

## Evidence

- The front's [logic](https://etherscan.io/address/0xebaa93deb22598882534ca2540aa9b136f48f100#code) compares an ecrecover result with a stored key and has no ERC-1271 call.
- The [logic](https://etherscan.io/address/0xebaa93deb22598882534ca2540aa9b136f48f100#code) has setWordKey, by which a desk's cold key replaces its signing key.

## Reviewer notes

### Mechanism

The front delegates to unverified logic 0xebaa93de, whose address is in its code. That logic carries the same functions as the verified Prop AMM landing logic 0x968a6d20 (openDesk, setWordKey, setStopKey, pauseMaker, deskOf), where verifyPost and isMaker recover with ECDSA and compare with the epoch's maker key, and a desk's cold key sets its word key. The two codes differ by 110 bytes. Under EIP-8151 a key whose account has real code is not recovered.

### Checks

- eth_getCode at block 26,590,000: 23,989 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xe8d3160d0254c9c7cb39780d8dae17aed4f49814: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Compared the logic's selectors with the verified landing logic 0x968a6d20: setWordKey 0xea93b8e5, pauseMaker 0xa648b513, openDesk 0x8ce50ce9 and every unresolved selector appear in both.
- deskOf(1) returns zeros at the block; no MakerKeySet scan was run.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from bytecode beside the verified Prop AMM landing logic (task #558, row 154).
- 2026-12-10: compared the two codes' full disassemblies (parithosh:01a25b36-9d47): 36 call sites each, one to one with a small offset drift; the landing logic's two extra blocks (about 165 and 146 bytes) contain no call sites, and the recovered-signature call sites sit at matching positions; the tail constants differ. Whether the maker-key comparison itself differs was not read.

### Questions

- Whether the maker-key comparison itself is the same in the front's logic as in the verified landing logic: the call sites correspond one to one, but the codes differ beyond jump shifts (two extra guard-like blocks in the landing logic, one region with both insertions and deletions, different tail constants), and the logic is unverified.
- Is any listing live with a bound maker key at the block? Only desk 1 was read; if none is, the path is dormant until a desk opens.
