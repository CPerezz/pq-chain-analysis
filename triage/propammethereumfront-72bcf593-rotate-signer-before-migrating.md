---
id: propammethereumfront-72bcf593-rotate-signer-before-migrating
format: 2
title: Prop AMM front's signed maker quotes stop if a maker key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a bound maker key's account takes real code; the pool operator can bind a new key.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x72bcf59370f5404b392b71fb737464eda4e3f3ab"
  name: "PropAMMEthereumFront"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x72bcf59370f5404b392b71fb737464eda4e3f3ab#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Bind a fresh maker key for the next epoch before the current maker key's account takes real code.
evidence_level: source
checks:
- id: landing
  bytecode: '0x72bcf59370f5404b392b71fb737464eda4e3f3ab'
  has: ad790535d3a2945e3de90d3ab71daac91ec04843
  says: the front's code names the landing logic 0xad790535 it delegates to
  for:
  - what
- id: recover
  source: '0xad790535d3a2945e3de90d3ab71daac91ec04843'
  file: src/propamm/libraries/PropAMMKeys.sol
  line: 79
  has: return k != 0 && sig.length == 64 && k == uint160(recover2098(h, bytes32(sig[0:32]), bytes32(sig[32:64])));
  says: a posted depth or control word counts only if ECDSA recovers the epoch's maker key
  for:
  - what
  - evidence-1
- id: tryrecover
  source: '0xad790535d3a2945e3de90d3ab71daac91ec04843'
  file: src/propamm/libraries/PropAMMKeys.sol
  line: 58
  has: (a,) = ECDSA.tryRecover(h, r, vs);
  says: recovered with OpenZeppelin's ECDSA, no ERC-1271 branch
  for:
  - what
  - evidence-1
- id: quote
  source: '0xad790535d3a2945e3de90d3ab71daac91ec04843'
  file: src/propamm/PropAMMLandingRegistry.sol
  lines:
  - 860
  - 861
  has: if (!PropAMMKeys.isMaker(id, e, signer)) {
  says: a taker's firm quote counts only if it recovers the maker key
  for:
  - what
  - evidence-1
- id: bind
  source: '0xad790535d3a2945e3de90d3ab71daac91ec04843'
  file: src/propamm/PropAMMLandingRegistry.sol
  line: 356
  has: $.makerKeys[PropAMMKeys.keyId(listing, e)] = uint160(key);
  says: binding writes the maker key of the next epoch
  for:
  - justification
  - action
  - evidence-2
- id: operator-only
  source: '0xad790535d3a2945e3de90d3ab71daac91ec04843'
  file: src/propamm/PropAMMLandingRegistry.sol
  line: 341
  has: if ((!birth && msg.sender != operator) || operator != address(uint160(d.w0))) revert Unauthorized();
  says: only the pool's operator rebinds
  for:
  - justification
  - evidence-2
- id: desk-1
  call: '0x72bcf59370f5404b392b71fb737464eda4e3f3ab'
  data: '0x99362bd40000000000000000000000000000000000000000000000000000000000000001'
  is: '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: deskOf(1) is empty at the block
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "skylenet:T-01a25b83-63cd-71c8-936a-45baeb9161e6 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This front lets market makers post depth and firm quotes for their listings, each signed by the epoch's maker key
and recovered with ECDSA. If a maker key's account takes real code, its quotes stop counting until the pool's
operator binds a new key.

## Evidence

- [PropAMMKeys](https://etherscan.io/address/0xad790535d3a2945e3de90d3ab71daac91ec04843#code) accepts a posted word or firm quote only if ECDSA recovers the listing's maker key for the epoch.
- [_bind](https://etherscan.io/address/0xad790535d3a2945e3de90d3ab71daac91ec04843#code) lets the pool's operator set the next epoch's maker key.

## Reviewer notes

### Mechanism

The front delegates to the landing logic 0xad790535, whose code it names. postDepth and the controls post
(PropAMMLandingCore, lines 196-251) call verifyPost (PropAMMKeys, lines 77-80), and a taker's firm quote calls
recover2098 and isMaker (PropAMMLandingRegistry, lines 859-863); both recover with OpenZeppelin's tryRecover and
compare with makerKeys[listing, epoch]. _bind (lines 332-360), called by the pool's operator, writes the next
epoch's key. A maker can still pause its listing by a direct call (line 282). Under EIP-8151 a maker key whose
account has real code is not recovered.

### Checks

- eth_getCode at block 26,590,000: 23,988 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x72bcf59370f5404b392b71fb737464eda4e3f3ab: verified, name PropAMMEthereumFront
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,590,000: deskOf(1) and doorView(1) return all zeros; the front holds nothing priced.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified landing logic (task #558, row 105).

### Questions

- Whether any listing is live with a bound maker key at the block is not read: only desk and listing 1 were read, and the node's log range limit kept a scan of MakerKeySet out. If none is, the path is dormant until an operator lists and binds.
