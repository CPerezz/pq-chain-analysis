---
id: ethmerkledistributor-de20403d-signed-shortcut-lost
format: 2
title: Keeper claims stop for claimants whose code answers no ERC-1271
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a claimant's account takes real code that answers no ERC-1271; that claimant can still claim directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xde20403db85cda61c266041ccbb313f6733b3103"
  name: "EthMerkleDistributor"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xde20403db85cda61c266041ccbb313f6733b3103#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xdf2c270f610dc35d8ffda5b453e74db5471e126b"
value:
  usd: 20660
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Claimants whose accounts take real code claim directly, or give that code an ERC-1271 answer for keeper claims.
evidence_level: source
checks:
- id: claim-direct
  source: "0xde20403db85cda61c266041ccbb313f6733b3103"
  file: EthMerkleDistributor.sol
  line: 4348
  has: "_claim(msg.sender, cumulativeAmount, merkleProof);"
  says: a claimant can claim its own amount by calling directly
  for: [what, justification, action, evidence-2]
- id: keeper-only
  source: "0xde20403db85cda61c266041ccbb313f6733b3103"
  file: EthMerkleDistributor.sol
  line: 4358
  has: "if (msg.sender != keeper || keeper == address(0)) {"
  says: claimFor is the keeper's
  for: [what, evidence-1]
- id: claimant-signature
  source: "0xde20403db85cda61c266041ccbb313f6733b3103"
  file: EthMerkleDistributor.sol
  line: 4369
  has: "if (!SignatureChecker.isValidSignatureNow(account, digest, signature)) revert InvalidClaimSignature();"
  says: and needs the claimant's signature
  for: [what, evidence-1]
- id: code-first
  source: "0xde20403db85cda61c266041ccbb313f6733b3103"
  file: EthMerkleDistributor.sol
  lines: [4047, 4053]
  has: "if (signer.code.length == 0) {"
  says: an account with code is asked through ERC-1271, one without is recovered with ECDSA
  for: [what, justification, action]
- id: keeper
  call: "0xde20403db85cda61c266041ccbb313f6733b3103"
  fn: keeper()(address)
  is: "0x938b8664cb72af2c7897349b163f03ee1fd39a5a"
  says: the keeper is 0x938b...9a5a
  for: [evidence-1]
- id: keeper-gate
  call: "0xde20403db85cda61c266041ccbb313f6733b3103"
  data: "0xe552b1f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xc0fe76eb000000000000000000000000000000000000000000000000000000000000dead"
  says: anyone else is refused (UnauthorizedKeeper)
  for: [evidence-1]
- id: keeper-signature
  call: "0xde20403db85cda61c266041ccbb313f6733b3103"
  data: "0xe552b1f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x938b8664cb72af2c7897349b163f03ee1fd39a5a"
  reverts_with: "0x8964e19b"
  says: the keeper with a claimant's missing signature is refused (InvalidClaimSignature)
  for: [evidence-1]
- id: deadline
  call: "0xde20403db85cda61c266041ccbb313f6733b3103"
  fn: claimDeadline()(uint64)
  is: "1810202400"
  says: claims stay open until 1,810,202,400 (2027-05-12)
  for: [evidence-2]
- id: open
  call: "0xde20403db85cda61c266041ccbb313f6733b3103"
  fn: distributionClosed()(bool)
  is: false
  says: the distribution is open
  for: [evidence-2]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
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
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: claimFor is keeper-gated and checks the claimant through SignatureChecker; the direct claim stays; the keeper has no code."
  claims: "86c6d5aa57ac88709e25ca49e23ee2b915b584e416e60b2ee14dc8ef70a15d9c"
related: []
---

## What happens

This distributor pays ETH to the accounts of a Merkle list. A keeper can claim for an account with that account's
signature, checked by ECDSA, or by ERC-1271 once the account has code. An account whose code answers no ERC-1271 loses
keeper claims; it can still claim directly.

## Evidence

- [claimFor](https://etherscan.io/address/0xde20403db85cda61c266041ccbb313f6733b3103#code) is the keeper's and needs the claimant's signature, checked with
  OpenZeppelin's SignatureChecker.
- [The distributor](https://etherscan.io/address/0xde20403db85cda61c266041ccbb313f6733b3103#readContract) is open until 2027-05-12, and claim pays a
  claimant who calls it directly.

## Reviewer notes

### Mechanism

claim (lines 4347-4349) pays msg.sender's Merkle amount. claimFor (lines 4351-4371) is the keeper's (line 4358) and
checks the claimant's EIP-712 authorization with SignatureChecker (line 4369), which asks ERC-1271 of an account with
code and recovers with ECDSA otherwise (lines 4047-4053). Under EIP-8151 nothing changes for a code-less claimant; a
claimant whose account takes real code is asked through ERC-1271, so a keeper claim needs code that answers it. The
direct claim stays.

### Checks

- Header facts at block 26,590,000; row 1402 of the post-snapshot rows (#465, task #600), family `0x21017fea`.
- claimFor from anyone but the keeper reverts UnauthorizedKeeper; from the keeper with an empty signature,
  InvalidClaimSignature. The keeper has no code and nonce 30; the contract holds 14.63 ETH.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #600).
