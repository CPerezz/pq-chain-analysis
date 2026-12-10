---
id: ico-ce75a553-rotate-signer-before-migrating
format: 2
title: "HireIco purchases stop when the sale signer's account takes code"
status: candidate
severity: "INFORMATIONAL"
justification: "Breaks only if the sale signer's account takes real code; the owner can set another."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xce75a55313822859745679a8775d3997d9985531"
  name: "Ico"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xce75a55313822859745679a8775d3997d9985531#code
  proxy_of:
  copies: 1
  family: "0x3d60d074659c4b6558ea68ba89a7d803b902a00843de820af90375bccd9bf203"
  upgradeable: "no"
  admin: "0x8471a5f1c068193ec4605be8a5cf308940593621"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "The owner sets another sale signer with setSigner before the signer's account takes code."
evidence_level: "source"
checks:
- id: buy-recover
  source: "0xce75a55313822859745679a8775d3997d9985531"
  file: HireIco.sol
  lines: [4776, 4776]
  has: "require(keyer == signer, \"Invalid signature!\");"
  says: every purchase requires a signature that recovers to the stored sale signer
  for: [what, evidence-1]
- id: recover-site
  source: "0xce75a55313822859745679a8775d3997d9985531"
  file: HireIco.sol
  line: 4857
  has: "keyer = ECDSA.recover(digest, signature);"
  says: validateSign recovers the EIP-712 digest over buyer, token, price, amount and deadline block
  for: [what, evidence-1]
- id: signer-set
  source: "0xce75a55313822859745679a8775d3997d9985531"
  file: HireIco.sol
  lines: [4688, 4691]
  has: "function setSigner(address newSigner) external onlyOwner {"
  says: the owner rotates the sale signer
  for: [justification, action]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-47ed-75c4-8250-1a50dd6b1c07"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This token sale prices every purchase with a signature from its stored sale signer, recovered with ecrecover over the buyer, token, price, amount and deadline block. A signer whose account takes real code is no longer recovered, so purchases stop until the owner sets another signer; the contract's settings functions keep working.

## Evidence

- [buy](https://etherscan.io/address/0xce75a55313822859745679a8775d3997d9985531#code) requires the stored signer's signature; [setSigner](https://etherscan.io/address/0xce75a55313822859745679a8775d3997d9985531#code) is the owner's rotation.

## Reviewer notes

### Mechanism

buy() checks the whitelist, the zero amounts and the deadline window (deadBlk within expiryBlock of the current block), then validateSign() builds the EIP-712 digest through a proof verifier's action hash and requires ECDSA.recover to return the stored signer, consuming a per-buyer nonce. The sale then takes the payment (ETH or a whitelisted token) and transfers the native token out. setSigner (onlyOwner) rotates the key. Under EIP-8151 a sale signer whose account has real code is not recovered, and every buy reverts Invalid signature! until rotation; an EIP-7702 delegation still recovers.

### Checks

- Header facts at block 26,590,000; row 354 of the post-snapshot rows (#465 scan, #527 file, task #535), family `0x3d60d074`, 1 address of the sweep runs this code.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).
