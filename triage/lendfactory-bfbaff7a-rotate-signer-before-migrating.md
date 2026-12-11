---
id: lendfactory-bfbaff7a-rotate-signer-before-migrating
format: 2
title: Lend factory's investments stop if its backend signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Investing needs the stored backend signer's signature; the diamond owner can re-key it before any migration.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061"
  name: "LendFactory"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc11f4c91a201461a22eee735e7ef6f07cdececbf"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Re-key the backend signer with updateBackendSigner before its account takes real code.
evidence_level: source
checks:
- id: invest-recover
  source: "0x07f1de33737d5cea52a3a6aae306f0e6468372d5"
  file: Invest.sol
  line: 192
  has: bool isValid = recovered == s.backendSigner;
  says: an investment needs a signature over the operation, buyer, amount and nonce that recovers to the stored backend signer
  for: [what, evidence-1]
- id: invest-revert
  source: "0x07f1de33737d5cea52a3a6aae306f0e6468372d5"
  file: Invest.sol
  line: 51
  has: if (!isSignatureValid) revert Events.InvalidSignature();
  says: a signature from any other key reverts the investment
  for: [what]
- id: fiat-recover
  source: "0x07f1de33737d5cea52a3a6aae306f0e6468372d5"
  file: Invest.sol
  line: 166
  has: bool isValid = recovered == s.backendSigner;
  says: fiat investments check the same backend signer
  for: [what, notes]
- id: finished-guard
  source: "0x07f1de33737d5cea52a3a6aae306f0e6468372d5"
  file: Invest.sol
  line: 29
  has: bool isOpFinished
  says: an investment reverts once its operation has sold all its shares
  for: [what, justification, notes]
- id: rekey
  source: "0x732c8f8406364d93fb76f0e2e2e0fd8fd48a4643"
  file: Admin.sol
  lines: [133, 139]
  has: s.backendSigner = newBackendSigner;
  says: the diamond owner alone replaces the backend signer
  for: [action, justification]
- id: void-recover
  source: "0x732c8f8406364d93fb76f0e2e2e0fd8fd48a4643"
  file: Admin.sol
  line: 257
  has: recovered != s.backendSigner
  says: voidNonce, open to anyone, also accepts a nonce void signed by the backend signer
  for: [notes]
- id: cut-owner
  source: "0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061"
  file: DiamondProxy.sol
  lines: [75, 76]
  has: LibDiamond.enforceIsContractOwner();
  says: only the diamond owner changes the facets, which makes the diamond upgradeable
  for: [upgradeable, notes]
- id: invest-facet
  call: "0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061"
  fn: facetAddress(bytes4)(address)
  args: ["0x06cb655b"]
  is: "0x07f1de33737d5cea52a3a6aae306f0e6468372d5"
  says: the diamond routes its invest functions to this Invest facet
  for: [what, notes]
- id: signer
  storage: "0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061"
  slot: "0x59e0e729f2834cb0c17527364da274fd4616a74109d139d3cbf722794f6d3ac4"
  is: "0x000000000000000000000000499603a70dc410c50a435d0cd40c656bef4685fd"
  says: the stored backend signer at the block
  for: [what, evidence-2]
- id: signer-code
  code: "0x499603a70dc410c50a435d0cd40c656bef4685fd"
  is: empty
  says: the backend signer is a plain key today, so it still signs
  for: [justification]
- id: owner
  call: "0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061"
  fn: owner()(address)
  is: "0xc11f4c91a201461a22eee735e7ef6f07cdececbf"
  says: the diamond owner at the block
  for: [admin, action]
- id: owner-safe
  call: "0xc11f4c91a201461a22eee735e7ef6f07cdececbf"
  fn: getThreshold()(uint256)
  is: "2"
  says: the owner is a Safe that needs two approvals
  for: [notes]
- id: op-count
  call: "0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061"
  fn: operationCount()(uint256)
  is: "4"
  says: four operations exist at the block
  for: [notes, evidence-2]
- id: op1-progress
  call: "0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061"
  fn: fundingProgress(uint256)(uint256)
  args: ["1"]
  is: "500000000000"
  says: operation 1 has sold 500,000,000,000 of its 500,000,000,000 shares, all of them
  for: [notes, justification]
- id: op2-progress
  call: "0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061"
  fn: fundingProgress(uint256)(uint256)
  args: ["2"]
  is: "364250000000"
  says: operation 2 has sold 364,250,000,000 of its 364,250,000,000 shares, all of them
  for: [notes, justification]
- id: op3-progress
  call: "0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061"
  fn: fundingProgress(uint256)(uint256)
  args: ["3"]
  is: "744040000000"
  says: operation 3 has sold 744,040,000,000 of its 744,040,000,000 shares, all of them
  for: [notes, justification]
- id: op4-progress
  call: "0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061"
  fn: fundingProgress(uint256)(uint256)
  args: ["4"]
  is: "1250000000000"
  says: operation 4 has sold 1,250,000,000,000 of its 1,250,000,000,000 shares, all of them
  for: [notes, justification]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L436
  says: the post-snapshot bytecode sweep found the Admin facet comparing an ecrecover result with a stored address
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
- who: "casparschwa:T-01a262bb-a804-7019-8993-34a5de3c62ed, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

A lending factory (a diamond) sells shares of its operations only on a signature from its stored backend signer, a plain key. All four operations are sold out at the block, so the path is dormant until the owner Safe starts a new one. A signer that takes real code would stop every investment.

## Evidence

- The [Invest facet](https://etherscan.io/address/0x07f1de33737d5cea52a3a6aae306f0e6468372d5#code) reverts an investment unless its signature recovers to the stored backend signer.
- The backend signer is 0x499603a7…85fd, a plain key, and all four operations are sold out at block 26,590,000 ([the diamond](https://etherscan.io/address/0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061)).

## Reviewer notes

### Mechanism

The diamond (LendFactory) routes invest and investEur to the Invest facet 0x07f1de33, whose _verifySignature (line 175) recovers a personal-message signature over (this diamond, chain id, operation, buyer, amount, nonce) with a bare ecrecover and requires the stored AppStorage.backendSigner (line 192). fiatInvest, open to anyone, checks the same signer (line 166) and mints to a named holder. The Admin facet 0x732c8f84 lets the diamond owner replace the signer (updateBackendSigner, line 133) and lets anyone void a nonce with the signer's signature (voidNonce, line 257). No path checks ERC-1271, and no function lets the signer or a buyer invest without the signature. Under EIP-8151 a signer account with real code stops investments until the owner re-keys.

### Checks

- The signed investment path is dormant: operations 1 to 4 have sold all their shares, so invest reverts at line 29 (isOpFinished). The diamond owner, a Safe needing two approvals, reopens it with a new operation, and can change any facet (diamondCut, owner only).
- voidNonce stays live but only burns nonces; nothing moves through it.
- The per-operation lend tokens keep their own whitelist signers; they are other contracts.
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000, moved from the Admin facet entry admin-732c8f84 (#1553).
