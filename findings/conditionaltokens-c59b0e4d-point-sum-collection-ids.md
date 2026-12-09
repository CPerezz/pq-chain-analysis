---
id: conditionaltokens-c59b0e4d-point-sum-collection-ids
format: 2
title: Market collateral can be redeemed twice once BN254 discrete logs fall
status: confirmed
severity: CRITICAL
justification: Pooled collateral pays twice once discrete logs fall; immutable, no admin, and holders cannot all move.
category: classical-exposure
pattern: PQ-30
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xc59b0e4de5f1248c1140964e0ff287b192407e0c"
  name: "ConditionalTokens"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc59b0e4de5f1248c1140964e0ff287b192407e0c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 463197
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Tell holders to redeem and move to a contract whose collection IDs are plain hashes; this one has no admin to change it.
evidence_level: source
checks:
- id: hash-to-point
  source: "0xc59b0e4de5f1248c1140964e0ff287b192407e0c"
  file: ConditionalTokens.sol
  line: 1053
  has: "uint x1 = uint(keccak256(abi.encodePacked(conditionId, indexSet)));"
  says: "an outcome collection starts from a hash of the condition and the index set, taken as an x coordinate on the curve"
  for: [what, evidence-1]
- id: curve-prime
  source: "0xc59b0e4de5f1248c1140964e0ff287b192407e0c"
  file: ConditionalTokens.sol
  line: 674
  has: "uint constant P = 21888242871839275222246405745257275088696311157297823662689037894645226208583;"
  says: "the curve is BN254: its field prime"
  for: [what, evidence-1]
- id: point-sum
  source: "0xc59b0e4de5f1248c1140964e0ff287b192407e0c"
  file: ConditionalTokens.sol
  line: 1075
  has: "(bool success, bytes memory ret) = address(6).staticcall(abi.encode(x1, y1, x2, y2));"
  says: "a nested collection's ID is the parent's point plus the new point, added by the ecAdd precompile"
  for: [what, evidence-1, notes]
- id: position-id
  source: "0xc59b0e4de5f1248c1140964e0ff287b192407e0c"
  file: ConditionalTokens.sol
  line: 1090
  has: "return uint(keccak256(abi.encodePacked(collateralToken, collectionId)));"
  says: "the ERC-1155 token of a position depends only on the collateral and the collection ID, not on the path that built it"
  for: [what, evidence-2, notes]
- id: open-conditions
  source: "0xc59b0e4de5f1248c1140964e0ff287b192407e0c"
  file: ConditionalTokens.sol
  line: 1160
  has: "function prepareCondition(address oracle, bytes32 questionId, uint outcomeSlotCount) external {"
  says: "anyone can prepare a condition and name itself its oracle, so an attacker chooses the parts it adds"
  for: [notes, justification]
- id: deposit
  source: "0xc59b0e4de5f1248c1140964e0ff287b192407e0c"
  file: ConditionalTokens.sol
  line: 1230
  has: "require(collateralToken.transferFrom(msg.sender, address(this), amount), \"could not receive collateral tokens\");"
  says: "splitting from collateral takes the deposit into this contract, which holds every market's collateral together"
  for: [what, notes]
- id: payout
  source: "0xc59b0e4de5f1248c1140964e0ff287b192407e0c"
  file: ConditionalTokens.sol
  line: 1344
  has: "require(collateralToken.transfer(msg.sender, totalPayout), \"could not transfer payout to message sender\");"
  says: "redeeming pays out of the contract's own collateral balance"
  for: [what, evidence-2, justification]
- id: no-owner
  call: "0xc59b0e4de5f1248c1140964e0ff287b192407e0c"
  fn: owner()(address)
  reverts: true
  says: "the contract has no owner function: nobody can change or pause it"
  for: [justification, action]
- id: gnosis-record
  ref: "https://github.com/gnosis/conditional-tokens-contracts/blob/eeefca66eb46c800a9aaab88db2064a99026fde5/networks.json#L289"
  says: "Gnosis's repository records this address as its mainnet ConditionalTokens deployment"
  for: [evidence-3, notes]
- id: in-use
  logs: "0xc59b0e4de5f1248c1140964e0ff287b192407e0c"
  topic: "0x2e6bb91f8cbcda0c93623c54d0403a43514fabc40084ec96b6d5379a74786298"
  from: 25940000
  min: 6000
  says: "more than 6,000 positions were split here in the 90 days to the block (PositionSplit events): the contract is in use"
  for: [justification, notes]
- id: conditions-90d
  logs: "0xc59b0e4de5f1248c1140964e0ff287b192407e0c"
  topic: "0xab3760c3bd2bb38b5bcf54dc79802ed67338b4cf29f3054ded67ed24661e4177"
  from: 25940000
  count: 0
  says: "no condition has been prepared here in the 90 days to the block: no front end creates new markets here today"
  for: [notes]
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: getCollectionId adds BN254 points with ecAdd, getPositionId hashes only collateral and ID; no owner function, and 6,430 recent splits show it in use."
  claims: "9edc6b56fbba550bd75adb67fefc80c48195d8ecce447c32aaae5a5262464a1c"
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: getCollectionId adds BN254 points with ecAdd, getPositionId hashes only collateral and ID; no owner function, and 6,430 recent splits show it in use."
  claims: "f869760dc7db92cda526b01637ef179511c73bd2a95e52de000daf8bc41e9dc3"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: `project` was emptied: the verified `ConditionalTokens.sol` names no team in any line and no call names one, so the name has no re-runnable check."
  claims: "d35500ec19f42c36a23bfdfeb3834850b039f5cc069e5cf1ea4d517ed73bc814"
related: [conditionaltokens-7a2e8c2e-point-sum-collection-ids, conditionaltokens-51949a17-point-sum-collection-ids, conditionaltokens-e915126e-point-sum-collection-ids]
---

## What happens

This contract holds the collateral of every prediction market built on it. It names each outcome position by adding BN254 curve points. Whoever can take discrete logarithms on that curve can give two different positions one name and redeem a single deposit twice, out of everyone's collateral.

## Evidence

- [Lines 1053 and 1075](https://etherscan.io/address/0xc59b0e4de5f1248c1140964e0ff287b192407e0c#code) hash each outcome to a BN254 point and add it to the parent's point with the `ecAdd` precompile.
- [Line 1090](https://etherscan.io/address/0xc59b0e4de5f1248c1140964e0ff287b192407e0c#code) makes the token depend only on that sum, and line 1344 pays redemptions from the contract's own collateral.
- [Gnosis's deployment record](https://github.com/gnosis/conditional-tokens-contracts/blob/eeefca66eb46c800a9aaab88db2064a99026fde5/networks.json#L289) names this address as its mainnet Conditional Tokens.

## Reviewer notes

### Mechanism

`getCollectionId` turns `keccak256(conditionId, indexSet)` into a BN254 point by try-and-increment and adds the parent collection's point with `ecAdd`; the collection ID is the sum's x coordinate with a parity bit. `getPositionId` hashes only the collateral and that ID, so two nesting paths whose point sums are equal mint the same ERC-1155 token. Finding such paths is hard only while discrete logarithms on the curve are: with the logarithms of many hashed points (cheap with a quantum computer), a k-list search finds two chains of conditions with equal sums. The attacker prepares those conditions itself (`prepareCondition` is open; it is their oracle), splits one deposit down the first chain, redeems the shared token along the second chain after resolving it, and redeems the first chain's sibling tokens after resolving its conditions their way: one deposit, two payouts, each paid from the balance shared by every market with that collateral. Repeating it empties that balance. On BN254 each logarithm is also cheaper than on secp256k1 without a quantum computer, through the pairing; a search needs many of them, so the rating rests on the quantum attacker.

### Checks

- Source lines above, from the verified source (Sourcify/Etherscan, `ConditionalTokens.sol`, solc 0.5.10).
- The scaffold read at block 26,588,000: 14,771 bytes of code, no proxy slots, no DELEGATECALL, no upgrade selector, no `owner()` or `admin()`; $463,197 in priced tokens. In the 90 days to the block, 6,438 `PositionSplit` and 1,234 `PayoutRedemption` events, the last split at block 26,586,797.
- The static census of every code at block 26,438,999 finds 31 more codes that call `0x06` and no other curve precompile. Three are separate deployments of this code (the related entries); one more, Predict.Finance's 0x77777777…c550, lets only owner-allowed oracles prepare conditions and is not filed.

### History

- 2026-12-09: team name checked for #926: emptied `project: gnosis`. The verified source (`ConditionalTokens.sol`) names no team and no call does; the only record naming Gnosis was the team's own networks.json link, a ref that no check re-runs.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000; mechanism read from the verified source; proposed CRITICAL (pooled funds, immutable, no admin).
- 2026-12-09: the finder's question is settled and closed. No condition has been prepared here in the 90 days to the block (`conditions-90d`), so no front end creates markets here today; the users at stake are the holders of positions already outstanding, who cannot all redeem while their conditions are unresolved and have no migration path. The rating rests on the contract being immutable with no admin (`no-owner`), not on whether Gnosis reaches the holders.
