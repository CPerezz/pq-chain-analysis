---
id: floorammviewsv2-9643a111-rotate-signer-before-migrating
format: 2
title: "Floor AMM referral attestations stop if the authority key takes code"
status: candidate
severity: "INFORMATIONAL"
justification: "Referral links and handle binds need the stored authority's signature; governance can replace it."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x9643a111db15b0654ea998a610ffb0f00c485edb"
  name: "FloorAmmViewsV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9643a111db15b0654ea998a610ffb0f00c485edb#code
  proxy_of:
  copies: 1
  family: "0xe5e7c67a0458e08754c1261196ec42958afeb6f969fb032c320d18a09c43ee9e"
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Replace the referral authority key by governance before its account takes real code."
evidence_level: "source"
checks:
- id: authority
  call: "0x9643a111db15b0654ea998a610ffb0f00c485edb"
  fn: referralAuthority()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: no referral authority is set at the block, so no attestation can pass
  for: [what, evidence-2]
- id: recover
  source: "0x232e688a964bdcf02c6969539210ef956e5f3c7f"
  file: src/v2/FloorAmmGovV2.sol
  lines: [220, 224]
  has: "function _authorized(bytes32 h, uint256 deadline, bytes calldata authSig) internal view {"
  says: attestations must recover to the stored referralAuthority
  for: [what, evidence-1]
- id: setter
  source: "0x232e688a964bdcf02c6969539210ef956e5f3c7f"
  file: src/v2/FloorAmmGovV2.sol
  line: 81
  has: "function setReferralAuthority(address r) external onlyAuthority {"
  says: governance replaces the authority
  for: [justification, action]
- id: consent
  source: "0x232e688a964bdcf02c6969539210ef956e5f3c7f"
  file: src/v2/FloorAmmGovV2.sol
  lines: [227, 229]
  has: "function _consented(address who, bytes32 h, bytes calldata sig) internal view {"
  says: the wallet consents by sending the call itself, beside the ERC-1271-aware check
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25b90-7e03-75cb-81d4-1962b0139171"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
related: []
---

## What happens

This AMM's governance module opens referral links and binds handles only against the stored referral authority's attestation; governance replaces the key. The authority is unset at the block, so no attestation can pass until one is set; once set, a migrated authority key pauses those features.

## Evidence

- [_authorized](https://etherscan.io/address/0x232e688a964bdcf02c6969539210ef956e5f3c7f#code) requires the stored referralAuthority's EIP-191 attestation, ECDSA only.
- [referralAuthority](https://etherscan.io/address/0x9643a111db15b0654ea998a610ffb0f00c485edb#readContract) reads zero at the block.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of FloorAmmGovV2, the governance module of the Floor AMM. setTraderRef and bindHandle require an EIP-191 attestation that recovers to the stored referralAuthority (FloorAmmGovV2.sol, lines 220-224), which the source notes is an EOA checked by ECDSA only. setReferralAuthority is onlyAuthority, a two-step governance change (lines 60-63, 81). At the block the authority is unset, so no attestation can pass until governance sets a key; once set, a key whose account takes real code stops attesting until it is replaced. The user's own consent has a direct path (line 228) and an ERC-1271-aware check, so trading and claims do not depend on the signature.

### Checks

- Header facts at block 26,590,000; row 215 of the post-snapshot proxy rows (#524, task #559), family `0xe5e7c67a`, 1 address of the sweep run this code.


### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #559).