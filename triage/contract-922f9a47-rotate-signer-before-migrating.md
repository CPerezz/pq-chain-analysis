---
id: contract-922f9a47-rotate-signer-before-migrating
format: 2
title: Hand-written account's ECDSA path stops if its stored key moves to code
status: candidate
severity: INFORMATIONAL
justification: The account checks an ECDSA signature against a stored key; a migrated key stops recovering.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x922f9a474fa2737f9b2e5e86d8c2f3df1ccd7651"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x922f9a474fa2737f9b2e5e86d8c2f3df1ccd7651#code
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
action:
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: "0x922f9a474fa2737f9b2e5e86d8c2f3df1ccd7651"
  has: 60015afa
  says: the code calls the ecrecover precompile once, in a recovery helper
  for: [what, evidence-1]
- id: p256
  bytecode: "0x922f9a474fa2737f9b2e5e86d8c2f3df1ccd7651"
  has: c3c69bb8fe3d512ecc4cf759cc79239f7b179b0f
  says: the code embeds the FreshCryptoLib P-256 verifier constant, so a P-256 (passkey) path coexists with the ECDSA one
  for: [what, notes]
- id: erc1271
  bytecode: "0x922f9a474fa2737f9b2e5e86d8c2f3df1ccd7651"
  has: 1626ba7e
  says: the account answers ERC-1271
  for: [what]
- id: slot1
  storage: "0x922f9a474fa2737f9b2e5e86d8c2f3df1ccd7651"
  slot: "0x01"
  is: "0x000000000000000000000000a0017f68386d8d8d598022b6bfb5b26147391ab1"
  says: slot 1 holds a plain key at the block
  for: [what, evidence-1]
- id: key-code
  code: "0xa0017f68386d8d8d598022b6bfb5b26147391ab1"
  is: empty
  says: the stored key's account has no code today, so it still signs
  for: [justification]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L15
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

This hand-written account answers ERC-1271 with signatures checked against keys it stores: a P-256 verifier and an
ECDSA path compared with a stored key. If the ECDSA key's account takes real code, that path stops recovering; the
P-256 path does not use the precompile.

## Evidence

- The [code](https://etherscan.io/address/0x922f9a474fa2737f9b2e5e86d8c2f3df1ccd7651#code) calls the ecrecover
  precompile once, answers ERC-1271, and embeds the FreshCryptoLib P-256 verifier constant.
- Slot 1 holds the plain key 0xa0017f68… at block 26,590,000. ([the account](https://etherscan.io/address/0x922f9a474fa2737f9b2e5e86d8c2f3df1ccd7651))

## Reviewer notes

### Mechanism

The runtime is hand-written (no solc metadata at its head): a dispatch for ERC-1271's isValidSignature and a second
entry point that compares the caller with slot 2 (empty at the block). The code embeds FreshCryptoLib's P-256
constants (0xc3c69bb8… as pxc and the 0x7fffffff… field masks), so one path verifies P-256 (passkey) signatures
without the precompile; the single ecrecover site serves the secp256k1 path, whose result the sweep's rule saw
compared with a stored address (its eq_storage read). Slot 1 holds a plain key. Under EIP-8151 a migrated ECDSA key
stops recovering on the secp256k1 path; the P-256 path is untouched by the precompile change.

### Checks

- eth_getCode at block 26,590,000: 3,439 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x922f9a474fa2737f9b2e5e86d8c2f3df1ccd7651: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- storage slot 1 = 0xa0017f68386d8d8d598022b6bfb5b26147391ab1 (a plain key, no code); slots 0 and 2 zero

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode (task #536, rows 401 to 500).
- 2026-12-11: second reading from source and bytecode (task #1637).

### Questions

- The 65-byte check (pc 0x91a-0x9b6) tries ecrecover first and falls back to ERC-1271 when the signer has code (pc 0x935-0x9a5): which stored key it compares with (slot 1, slot 2 or another), and what the entry for selector 0x51554f54 authorises? The hand-written code was not resolved that far.
