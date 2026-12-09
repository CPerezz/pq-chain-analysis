---
id: ethcellv2-ebbb037f-signed-shortcut-lost
format: 2
title: Signed release approvals stop for owners whose code answers no ERC-1271
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an owner's account takes real code that answers no ERC-1271; the owner can still approve directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xebbb037f5113bfabb9f4870b764a48b981dc18c7"
  name: "EthCellV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xebbb037f5113bfabb9f4870b764a48b981dc18c7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 2
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Owners whose accounts take real code approve with approveRelease, or give that code an ERC-1271 answer.
evidence_level: source
checks:
- id: permit
  source: "0xebbb037f5113bfabb9f4870b764a48b981dc18c7"
  file: src/v2/CellCoreV2.sol
  line: 368
  has: "if (!SignatureChecker.isValidSignatureNow(owner, digest, sig)) revert BadSignature();"
  says: permitRelease checks the owner's signature with OpenZeppelin's SignatureChecker
  for: [what, evidence-1]
- id: code-first
  source: "0xebbb037f5113bfabb9f4870b764a48b981dc18c7"
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  lines: [23, 27]
  has: "return isValidERC1271SignatureNow(signer, hash, signature);"
  says: an owner with code is asked through ERC-1271, one without is recovered with ECDSA
  for: [what, justification, action]
- id: permit-foreign
  call: "0xebbb037f5113bfabb9f4870b764a48b981dc18c7"
  data: "0xb252705b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x5cd5d233"
  says: a permit whose signature recovers anyone but a code-less owner is refused (BadSignature)
  for: [evidence-1]
- id: approve-src
  source: "0xebbb037f5113bfabb9f4870b764a48b981dc18c7"
  file: src/v2/CellCoreV2.sol
  line: 350
  has: "function approveRelease(uint256 releaseId, address operator) external {"
  says: approveRelease is the direct path
  for: [action, evidence-2]
- id: approve
  call: "0xebbb037f5113bfabb9f4870b764a48b981dc18c7"
  data: "0x1a6652850000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x000000000000000000000000000000000000dead"
  is: "0x"
  says: anyone can set its own operator directly
  for: [evidence-2, justification]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [notes]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permitRelease uses SignatureChecker (CellCoreV2.sol 368): ECDSA for a code-less owner, ERC-1271 otherwise; approveRelease (350) sets the caller's operator directly."
  claims: "0e2b83ef6ae4e33cbc51dfab5c33f9f09889cbf88736de621e6372d73dfd77be"
related: []
---

## What happens

This cell lets the owner of a release approve an operator by a signature, checked by ECDSA, or by ERC-1271 once the
owner has code, or directly with approveRelease. An owner whose account takes real code that answers no ERC-1271 loses
the signed approval; the direct one stays.

## Evidence

- [permitRelease](https://etherscan.io/address/0xebbb037f5113bfabb9f4870b764a48b981dc18c7#code) checks the owner's signature with OpenZeppelin's
  SignatureChecker.
- [approveRelease](https://etherscan.io/address/0xebbb037f5113bfabb9f4870b764a48b981dc18c7#code) sets the caller's own operator without a signature.

## Reviewer notes

### Mechanism

permitRelease (CellCoreV2.sol, lines 357-371) builds an EIP-712 digest and requires SignatureChecker.isValidSignatureNow
(line 368), which asks ERC-1271 of an owner with code and recovers with ECDSA otherwise (SignatureChecker.sol, lines
22-29). approveRelease (line 350) does the same for the caller. EIP-8151 changes nothing for a code-less owner; an
owner whose account takes real code is asked through ERC-1271. No other function of the cell checks a signature.

### Checks

- Header facts at block 26,590,000; row 1461 of the post-snapshot rows (#465, task #604), family `0x38c62e3e`.
- A permit with a foreign signature reverts BadSignature; approveRelease from any address succeeds.
- The code is checked before any recovery, so the break follows the owner's migration, as on the registry's other
  SignatureChecker cards.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #604).
