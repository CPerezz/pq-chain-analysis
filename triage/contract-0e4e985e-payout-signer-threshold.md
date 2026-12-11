---
id: contract-0e4e985e-payout-signer-threshold
format: 2
title: Payout records rest on two of three stored signer keys
status: candidate
severity: MEDIUM
justification: Forging two signer keys creates payouts from the pool; the fix is the admin's contract upgrade.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0e4e985e7c849ea3551a2e8a34f17e44efeba693"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xabc7550350c7ae5d3e986063133e8ff8f1d789c8#code
  proxy_of: "0xabc7550350c7ae5d3e986063133e8ff8f1d789c8"
  copies: 1
  family: "0x0b0a2c5c4967c5f01760f95bfa68469824c055a2def4be7f73274092ff7565a2"
  upgradeable: "yes"
  admin:
value:
  usd: 464
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the verification to a post-quantum scheme, or have the admin withdraw the pool until then.
evidence_level: bytecode
checks:
- id: impl-ecrecover
  bytecode: "0xabc7550350c7ae5d3e986063133e8ff8f1d789c8"
  has: "60019060a0016020604051602081039080840390855afa"
  says: the implementation staticcalls precompile 1, ecrecover, with all remaining gas
  for: [what, evidence-1]
- id: member
  bytecode: "0xabc7550350c7ae5d3e986063133e8ff8f1d789c8"
  has: "20549050805f0361235657"
  says: a recovered address with no entry in the current signer mapping reverts
  for: [what, evidence-1]
- id: count
  call: "0x0e4e985e7c849ea3551a2e8a34f17e44efeba693"
  data: "0x7ca548c6"
  is: "0x0000000000000000000000000000000000000000000000000000000000000003"
  says: signerCount() is 3
  for: [what, evidence-2]
- id: threshold
  call: "0x0e4e985e7c849ea3551a2e8a34f17e44efeba693"
  data: "0x42cde4e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000002"
  says: threshold() is 2
  for: [what, evidence-2]
- id: slot-0
  storage: "0x0e4e985e7c849ea3551a2e8a34f17e44efeba693"
  slot: "0x0"
  is: "0x000000000000000000000000544751260982e146877b9ecdbacf5277d9545930"
  says: slot 0, the admin that upgradeTo and adminWithdraw require, is 0x5447...5930
  for: [justification, action, evidence-3]
- id: admin-code
  code: "0x544751260982e146877b9ecdbacf5277d9545930"
  is: empty
  says: the admin has no code
  for: [notes]
- id: upgrade-sel
  selector: "0xabc7550350c7ae5d3e986063133e8ff8f1d789c8"
  fn: "upgradeTo(address)"
  says: upgradeTo(address) is in the implementation
  for: [justification, action, evidence-3]
- id: withdraw-sel
  selector: "0xabc7550350c7ae5d3e986063133e8ff8f1d789c8"
  fn: "adminWithdraw(address,uint256)"
  says: adminWithdraw(address,uint256) is in the implementation
  for: [action, evidence-3]
- id: signer-0
  call: "0x0e4e985e7c849ea3551a2e8a34f17e44efeba693"
  data: "0x2079fb9a0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000ade41bbf80acee92f52acdf794252bec2de51bed"
  says: signers(0) is 0xade4...1bed
  for: [evidence-2]
- id: signer-1
  call: "0x0e4e985e7c849ea3551a2e8a34f17e44efeba693"
  data: "0x2079fb9a0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000008401811ff8213b96869826372ef33db183284347"
  says: signers(1) is 0x8401...4347
  for: [evidence-2]
- id: signer-2
  call: "0x0e4e985e7c849ea3551a2e8a34f17e44efeba693"
  data: "0x2079fb9a0000000000000000000000000000000000000000000000000000000000000002"
  is: "0x000000000000000000000000237c7a71499523995906e1f0c51d61cb8eed4985"
  says: signers(2) is 0x237c...4985
  for: [evidence-2]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-5
reviews: []
related: []
---

## What happens

This payout vault creates payout records (0xb5f14173, 0xffc585e8) only on signatures from its stored signers, two of three, recovered with ecrecover; claim then pays them out of the pool. Someone who forges two of those keys can create payouts and take what it holds.

## Evidence

- [The implementation](https://etherscan.io/address/0xabc7550350c7ae5d3e986063133e8ff8f1d789c8#code) recovers each signature and requires an entry in the current signer mapping.
- [The vault](https://etherscan.io/address/0x0e4e985e7c849ea3551a2e8a34f17e44efeba693#readProxyContract) holds three signers with threshold 2 at the block.
- The admin [0x5447...5930](https://etherscan.io/address/0x544751260982e146877b9ecdbacf5277d9545930) in slot 0 alone may upgradeTo or adminWithdraw.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of 0xabc75503. 0xb5f14173 and 0xffc585e8 write payout records after the signature check; 0x9fe4eace replaces the signer set and pause(address,bytes) and unpause(address,bytes) toggle a token's pause, all on the same check: each signature is recovered (ecrecover), and the address is looked up in a mapping keyed by the current generation (slot 3, then slot 4); no entry reverts (pc 0x2316). claim(bytes32,bytes32) pays a recorded payout without a signature. upgradeTo, adminWithdraw, setLimits and changeAdmin require CALLER == slot 0. A quantum attacker who recovers two signer keys can write payouts; the admin can upgrade the verification or withdraw the pool, a contract upgrade by one operator.

### Checks

- Header facts: this address alone, at block 26,590,000; it holds 464 dollars of priced tokens.
- Guards read: no caller check on 0xb5f14173 or 0xffc585e8, and no contract-wide pause (no paused() or pause()); pause(address,bytes) pauses one token under the same signer check.
- Second reading at block 26,590,000: runtimes read from the node and matched; signerCount, threshold, signers(0..2), slots 0 and 3 read; the signed entries found by a symbolic run over the disassembly.
- Re-rated from LOW to MEDIUM (rubric step 3): the fix is a contract upgrade, not a setting; signers rotating themselves keeps ecrecover.
- The vault holds $464 of priced tokens at the block.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: read the signer set, threshold and verification loop at the block; the compare target is the stored signer mapping and the guard is the threshold loop. parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-11: confirmed at the stamp; dropped the owner re-key and direct-path wording the checks do not back, and emptied the action. parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-11: returned to candidate in triage/ per the lead's ruling on #1563; the stamp is removed and the narrowed question (which call re-keys the set, and who may call it) stated. parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-11: second reading (#1386): compare target (generation-keyed signer mapping), threshold and admin read; LOW to MEDIUM by step 3; stays a candidate until the setLimits bounds are read.
- 2026-12-11: rebased on #1563's reading; this reading keeps the generation-keyed signer mapping; the open question is now the setLimits bounds.

### Questions

- Do the limits the admin sets with setLimits bound the payouts 0xb5f14173 and 0xffc585e8 create, and what are they at the block? Until they are read, the signed path is not shown live.
