---
id: obsidianaaveproxy-0d9a211a-rotate-signer-before-migrating
format: 2
title: ObsidianAaveProxy's signed fee discounts stop if its fee signer moves to code
status: candidate
severity: INFORMATIONAL
justification: A migrated fee signer's quotes stop recovering and users pay the default fee; the owner can rotate the signer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0d9a211aba11d3cd025dfbd88ec37ec944d50087"
  name: "ObsidianAaveProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0d9a211aba11d3cd025dfbd88ec37ec944d50087#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x3fd228fd760f67dbc00c72e2384ac044ace4ba1a"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new fee signer with setFeeSigner before moving the fee signer's account to code.
evidence_level: source
checks:
- id: recover
  source: "0x0d9a211aba11d3cd025dfbd88ec37ec944d50087"
  file: contracts/ObsidianProxyBase.sol
  line: 224
  has: "got != signer"
  says: a signed fee quote is recovered with ECDSA and must match the stored feeSigner
  for: [what, evidence-1, justification]
- id: signer
  call: "0x0d9a211aba11d3cd025dfbd88ec37ec944d50087"
  fn: feeSigner()(address)
  is: "0x0843b57dea340d698f5e06863a3bd1d3b50c64cb"
  says: the stored fee signer at the block
  for: [what, evidence-1]
- id: signer-code
  code: "0x0843b57dea340d698f5e06863a3bd1d3b50c64cb"
  is: empty
  says: the fee signer's account has no code today, so it still signs
  for: [justification]
- id: rotate
  source: "0x0d9a211aba11d3cd025dfbd88ec37ec944d50087"
  file: contracts/ObsidianProxyBase.sol
  line: 167
  has: "function setFeeSigner(address signer) external onlyOwner"
  says: the proxy's owner replaces the fee signer at once
  for: [action, justification]
- id: default
  call: "0x0d9a211aba11d3cd025dfbd88ec37ec944d50087"
  fn: defaultFeeBps()(uint256)
  is: 20
  says: the default fee the user pays when no valid quote is presented, so opening stays possible
  for: [impact]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L18
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This proxy opens Aave loop positions for its owner. Opening without a quote pays the default fee; with a signed quote
the stored `feeSigner` can lower it. If the fee signer's account takes real code, those quotes stop recovering and
every opening falls back to the default fee until the owner sets another signer.

## Evidence

- The [verified source](https://etherscan.io/address/0x0d9a211aba11d3cd025dfbd88ec37ec944d50087#code) recovers each
  fee quote with ECDSA and requires the stored `feeSigner`.
- [`setFeeSigner`](https://etherscan.io/address/0x0d9a211aba11d3cd025dfbd88ec37ec944d50087#code) is `onlyOwner`; the
  default fee is 20 bps, so an opening never needs a quote.

## Reviewer notes

### Mechanism

`_openFee` uses the default `defaultFeeBps` unless the user presents a `FeeQuote` with a deadline; then it hashes the
quote with EIP-712, recovers it with `ECDSA.tryRecoverCalldata` and requires `got == feeSigner` (and a signer set at
all). A signed rate only ever lowers the fee. Under EIP-8151 a migrated fee signer's quotes stop recovering and users
pay the default fee; nothing is locked and no position is touched. `setFeeSigner` is `onlyOwner` (the owner is the
proxy user 0x3fd228fd…, a plain key at the block — this proxy is per-user). The fee itself goes to `feeRecipient`.

### Checks

- eth_getCode at block 26,590,000: 11,010 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0x3fd228fd760f67dbc00c72e2384ac044ace4ba1a
- Sourcify/Blockscout for 0x0d9a211aba11d3cd025dfbd88ec37ec944d50087: verified, name ObsidianAaveProxy
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- feeSigner() at block 26,590,000: 0x0843b57d…, a plain key (no code), so the signed path is live
- defaultFeeBps() at block 26,590,000: 20; paused(): false

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from verified source (task #536, rows 401 to 500).
