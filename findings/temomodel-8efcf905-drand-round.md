---
id: temomodel-8efcf905-drand-round
format: 2
title: "Temo's model adopts new weights on drand rounds a quantum computer could forge"
status: confirmed
severity: LOW
justification: "A forged round only steers which model weights pass judgment; nothing can be taken through the check."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x8efcf9052e18ecfe3c7acb16744037ed7d973a77"
  name: "TemoModel"
  project: temo
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8efcf9052e18ecfe3c7acb16744037ed7d973a77#code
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
impact: funds-loss
action:
evidence_level: source
checks:
- id: judge
  source: "0x8efcf9052e18ecfe3c7acb16744037ed7d973a77"
  file: "src/TemoModel.sol"
  line: 193
  has: "if (!DrandBeacon.verify(p.round, signature)) revert BadBeacon();"
  says: "judge requires a valid drand signature for the committed round"
  for: [what, evidence-1]
- id: seed
  source: "0x8efcf9052e18ecfe3c7acb16744037ed7d973a77"
  file: "src/TemoModel.sol"
  line: 194
  has: "bytes32 seed = DrandBeacon.randomness(signature);"
  says: "the signature seeds the sampling of trades"
  for: [what, evidence-1]
- id: adopt
  source: "0x8efcf9052e18ecfe3c7acb16744037ed7d973a77"
  file: "src/TemoModel.sol"
  line: 216
  has: "weights = p.weights;"
  says: "better-scoring weights are adopted"
  for: [what, evidence-1, justification]
- id: pairing
  source: "0x8efcf9052e18ecfe3c7acb16744037ed7d973a77"
  file: "src/libraries/DrandBeacon.sol"
  line: 86
  has: "(bool success, bytes memory out) = BLS_PAIRING.staticcall(input);"
  says: "the signature is checked with a pairing call"
  for: [what, evidence-1]
- id: precompile
  source: "0x8efcf9052e18ecfe3c7acb16744037ed7d973a77"
  file: "src/libraries/DrandBeacon.sol"
  line: 13
  has: "address private constant BLS_PAIRING = address(0x0f);"
  says: "that is the BLS12-381 pairing precompile 0x0f"
  for: [what, evidence-1]
- id: mole
  source: "0x8efcf9052e18ecfe3c7acb16744037ed7d973a77"
  file: "src/TemoModel.sol"
  line: 170
  has: "if (msg.sender != mole) revert NotMole();"
  says: "only the fixed proposer may commit new weights"
  for: [what, justification]
- id: no-owner
  source: "0x8efcf9052e18ecfe3c7acb16744037ed7d973a77"
  file: "src/TemoModel.sol"
  line: 17
  has: "weights can never be set any other way; there is no owner"
  says: "the source says there is no owner"
  for: [justification, notes]
- id: fee
  source: "0x530f27fc312db92b4f47a4cf3c5305e6110b20cc"
  file: "src/TemoHook.sol"
  line: 27
  has: "every swap pays a fee in ETH: platform 0.3% + dev 0.9% + mole 0.1% + capsule pool 0.2..1.0%"
  says: "the hook's capsule fee ranges with the score"
  for: [evidence-2, justification]
- id: hook-uses
  source: "0x530f27fc312db92b4f47a4cf3c5305e6110b20cc"
  file: "src/TemoHook.sol"
  line: 215
  has: "uint24 pips = _capsulePips(score) + DEV_FEE + MOLE_FEE;"
  says: "the fee on a swap is computed from the model's score"
  for: [what, evidence-2]
- id: bound
  call: "0x8efcf9052e18ecfe3c7acb16744037ed7d973a77"
  fn: "hook()(address)"
  is: "0x530f27fc312db92b4f47a4cf3c5305e6110b20cc"
  says: "this model is bound to that hook"
  for: [what, evidence-2]
- id: team
  source: "0x8efcf9052e18ecfe3c7acb16744037ed7d973a77"
  file: "src/TemoModel.sol"
  line: 4
  has: "// Website: https://temo.family/"
  says: "the source names Temo"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Temo's hook asks this model for a score on every trade, which sets part of the swap fee. New weights proposed by a fixed key are judged on trades sampled with a drand round, checked by a BLS12-381 pairing against drand's public key. A quantum computer forges rounds and steers which weights pass.

## Evidence

- In the [verified source](https://etherscan.io/address/0x8efcf9052e18ecfe3c7acb16744037ed7d973a77#code), judge requires a drand BLS signature, checked with the BLS12-381 pairing precompile, and adopts the new weights if they score better on the sampled trades.
- The [hook](https://etherscan.io/address/0x530f27fc312db92b4f47a4cf3c5305e6110b20cc#code) sets a fee share from the model's score on each swap.

## Reviewer notes

### Mechanism

commit (169-182) lets only the fixed mole name new weights and fixes a future drand quicknet round. judge (184-221) requires DrandBeacon.verify (82-90: hash to G1, then the BLS12-381 pairing precompile 0x0f against the stored quicknet G2 key), derives a seed from the signature, samples recorded trades and adopts the new weights only if their squared error is at least 3% lower (216). With drand's group secret a forger can produce many valid-looking rounds and pick the sample that makes the mole's committed weights pass or fail. It cannot set weights of its own, and the weights only move the capsule fee between 0.2% and 1.0% of a swap (TemoHook 27, 215), paid into the capsule pool: nothing can be taken through the check, LOW. There is no owner and no proxy; the action is left empty because nobody can change the check.

### Checks

- eth_getCode at block 26,588,000: 8,541 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x8efcf9052e18ecfe3c7acb16744037ed7d973a77: verified, name TemoModel
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Source lines from the verified model and hook; hook() at block 26,588,000.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #419.
- 2026-12-09: checked for #681 by CPerezz:01a257f1; settled the open question from the Mechanism's own reasoning
  (already on file): a forged drand round can only bias which sampled trades judge a committed weight change, so it
  moves the per-swap capsule fee within its existing 0.2%-1.0% band (TemoHook.sol, fee and hook-uses checks);
  nothing is locked or drained outside that pre-existing range. impact: funds-loss, whose: users (traders pay the
  fee differential); severity kept at LOW, consistent with the existing justification.
