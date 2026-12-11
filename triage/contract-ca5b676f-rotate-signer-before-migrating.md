---
id: contract-ca5b676f-rotate-signer-before-migrating
format: 2
title: Token-bound account's ERC-1271 answers die with its configured key
status: candidate
severity: INFORMATIONAL
justification: The account checks signatures from one configured key; a migrated key stops recovering until the account is rebound.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xca5b676f2f910aeeea4a34bcacac08297eb50664"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xca5b676f2f910aeeea4a34bcacac08297eb50664#code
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
impact: liveness
action:
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: "0xca5b676f2f910aeeea4a34bcacac08297eb50664"
  has: 60015afa
  says: the code calls the ecrecover precompile once, in the shared recovery used by its signature checks
  for: [what, evidence-1]
- id: compare
  bytecode: "0xca5b676f2f910aeeea4a34bcacac08297eb50664"
  has: 1490505f8061168b56
  says: the recovered signer is compared (EQ at 0x16a9) with an expected signer computed from the account's own code and chain id
  for: [what]
- id: erc1271-fallback
  bytecode: "0xca5b676f2f910aeeea4a34bcacac08297eb50664"
  has: 1626ba7e
  says: the account answers ERC-1271, and falls back to an ERC-1271 check on the expected signer when it has code
  for: [what, evidence-1]
- id: state
  call: "0xca5b676f2f910aeeea4a34bcacac08297eb50664"
  fn: state()(uint256)
  is: 0
  says: the account's state counter is 0 at the block
  for: [notes]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L8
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

This unverified token-bound account answers ERC-1271 by recovering a signature and matching it with the one key its
code configures, falling back to ERC-1271 on that key's account. If the key's account takes real code, the recovery
fails and the account stops answering until it is rebound.

## Evidence

- The [code](https://etherscan.io/address/0xca5b676f2f910aeeea4a34bcacac08297eb50664#code) compares the recovered
  signer (EQ at 0x16a9) with an expected signer derived from the account's own code and chain id.

## Reviewer notes

### Mechanism

The dispatch table decodes to `isValidSignature(bytes32,bytes)`, `isValidSigner(address,bytes)`,
`execute(address,uint256,bytes,uint8)`, `supportsInterface(bytes4)`, `owner()`, `salt()`, `state()`,
`revokePermission(bytes32)` and the ERC-165/721/1155 receiver hooks, plus nine selectors no signature database names.
`isValidSignature` computes the expected signer from the account's own code (a self-EXTCODECOPY of embedded
arguments) and the chain id, recovers the signature with ecrecover and requires a match (EQ at 0x16a9); when the
expected signer has code (EXTCODESIZE branch at 0x166f) it asks that account's isValidSignature instead. Under EIP-8151
a migrated key stops recovering, and the fallback answers only if the key's new code implements this account's domain.

### Checks

- eth_getCode at block 26,590,000: 7,712 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xca5b676f2f910aeeea4a34bcacac08297eb50664: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- state() at block 26,590,000: 0; storage slots 0 to 5 all zero
- the account was created between blocks 26,589,419 and 26,589,420 by an internal call (no creation transaction in its
  block); which factory or registry was not established

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode (task #536, rows 401 to 500).

### Questions

- Where does the expected signer come from: arguments embedded in the account's code (ERC-6551-style), or a value the
  account reads elsewhere? The self-EXTCODECOPY reads its own code, but the exact argument offset was not resolved, and
  nine of the code's selectors are not in any signature database.
- Is the signed path live at the block (state() is 0, nothing held)? Nothing was found that exercises it.
