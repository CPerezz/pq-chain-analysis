---
id: predictfinanceconditionaltoken-77777777-point-sum-collection-ids
format: 2
title: "Predict.finance tokens name positions by adding BN254 points"
status: confirmed
severity: MEDIUM
justification: "Colliding IDs redeem collateral twice; only owner-allowed oracles make conditions, so the owner's key decides."
category: classical-exposure
pattern: PQ-30
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x777777777777cee77a45e6920081b9f461d8c550"
  name: "PredictFinanceConditionalToken"
  project: predict-finance
  label:
  code: verified
  code_url: https://etherscan.io/address/0x777777777777cee77a45e6920081b9f461d8c550#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf502325ad3f940891ce8b0cb38c8b66a6b7421c3"
value:
  usd: 1005
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Keep the oracle allowlist to trusted contracts, move the owner to a post-quantum account, and plan a hash-ID successor."
evidence_level: source
checks:
- id: hash-to-point
  source: "0x777777777777cee77a45e6920081b9f461d8c550"
  file: contracts/libraries/CTHelpers.sol
  line: 32
  has: "uint256 x1 = uint256(keccak256(abi.encodePacked(conditionId, indexSet)));"
  says: an outcome collection starts from a hash taken as an x coordinate on the curve
  for: [what, evidence-1]
- id: point-sum
  source: "0x777777777777cee77a45e6920081b9f461d8c550"
  file: contracts/libraries/CTHelpers.sol
  line: 52
  has: "(bool success, bytes memory ret) = address(6).staticcall(abi.encode(x1, y1, x2, y2));"
  says: a nested collection's ID is the parent's point plus the new point, added by the ecAdd precompile
  for: [what, evidence-1]
- id: position-id
  source: "0x777777777777cee77a45e6920081b9f461d8c550"
  file: contracts/libraries/CTHelpers.sol
  line: 71
  has: "return uint256(keccak256(abi.encodePacked(collateralToken, collectionId, decimalOffset)));"
  says: a position's token depends only on the collateral, the collection ID and the offset, not on the path
  for: [what, evidence-2]
- id: payout
  source: "0x777777777777cee77a45e6920081b9f461d8c550"
  file: contracts/ConditionalTokens.sol
  line: 595
  has: "_collateralToken.safeTransfer(msg.sender, totalPayout * 10**_decimalOffset);"
  says: redeeming pays from the contract's own collateral balance
  for: [what, evidence-2, justification]
- id: oracle-gate
  source: "0x777777777777cee77a45e6920081b9f461d8c550"
  file: contracts/ConditionalTokens.sol
  line: 159
  has: 'require(allowedOracle[msg.sender], "oracle not allowed");'
  says: only an allowed oracle can prepare a condition
  for: [justification, action, evidence-2]
- id: allowlist
  source: "0x777777777777cee77a45e6920081b9f461d8c550"
  file: contracts/ConditionalTokens.sol
  line: 697
  has: "function setAllowedOracle(address _oracle, bool _isAllowed) external onlyOwner {"
  says: the owner decides which oracles are allowed
  for: [justification, action]
- id: owner
  call: "0x777777777777cee77a45e6920081b9f461d8c550"
  fn: "owner()(address)"
  is: "0xf502325ad3f940891ce8b0cb38c8b66a6b7421c3"
  says: the owner, which also deployed the contract
  for: [justification, action]
- id: no-proxy
  storage: "0x777777777777cee77a45e6920081b9f461d8c550"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [action, notes]
- id: team
  source: "0x777777777777cee77a45e6920081b9f461d8c550"
  file: contracts/PredictFinanceConditionalToken.sol
  line: 7
  has: 'string public constant name = "Predict.finance Conditional Token";'
  says: the verified source names Predict.finance
  for: [notes, project]
- id: owner-live
  nonce: "0xf502325ad3f940891ce8b0cb38c8b66a6b7421c3"
  min: 1
  says: the owner account has sent transactions and is presumed live
  for: [justification, notes]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CTHelpers lines 32/52/71 hash to BN254 points, sum via ecAdd and key the token on the sum; redeem pays shared collateral; oracles gated by owner (line 159/697)"
  claims: "51cf36b1ae509ecab43e606614ab087b5cdbef47065858204be556a742b8c447"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: `project: predict-finance` is now backed by the existing `team` source check (line 7: \"string public constant name = \"Predict.finance Conditional Token\";\"), which re-runs ok at the block."
  claims: "d8af78fba0de50c6dd834e5806ad31a18b1b1ac877a98767a9caa4e4c29918f2"
related: []
---

## What happens

This Conditional Tokens contract holds every market's collateral and names outcome positions by adding BN254 points.
Whoever takes discrete logarithms on the curve and controls conditions can give two positions one name and redeem a
deposit twice. Only owner-allowed oracles create conditions.

## Evidence

- [CTHelpers lines 32 and 52](https://etherscan.io/address/0x777777777777cee77a45e6920081b9f461d8c550#code) hash each outcome to a BN254 point and add it to the parent's point with the ecAdd precompile.
- [Line 71 of CTHelpers](https://etherscan.io/address/0x777777777777cee77a45e6920081b9f461d8c550#code) makes the token depend only on that sum; redemptions pay from the shared collateral, and only allowed oracles prepare conditions.

## Reviewer notes

### Mechanism

getCollectionId (CTHelpers.sol 26-60) maps keccak256(conditionId, indexSet) to a BN254 point by try-and-increment and
adds the parent collection's point with ecAdd; getPositionId hashes the collateral, that ID and the decimal offset. Two
nesting paths with equal point sums mint the same ERC-1155 token. With discrete logarithms of many hashed points an
attacker finds two chains of conditions with equal sums, splits one deposit down one chain and redeems along both,
paid from the collateral every market shares. Unlike Gnosis's open deployments, prepareCondition here needs an
oracle the owner allowed, and split asks the oracle's canSplit; the attacker needs such an oracle, or the owner's or an
allowed oracle's key, which a quantum computer also forges. The ID scheme cannot change (no proxy). Rated MEDIUM: the
owner and allowed oracles keeping their keys out of reach (migrating) stops the attack. The only condition ever
prepared (one FIFA 2022 market, block 16,680,574) came through the one oracle ever allowed, 0xc273de87, a contract
whose own createCondition is gated by this same owner key; no event marks allowlist changes, so other oracles that
were allowed but never used cannot be ruled out on chain.

### Checks

- eth_getCode at block 26,588,000: 24,171 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0xf502325ad3f940891ce8b0cb38c8b66a6b7421c3
- Sourcify/Blockscout for 0x777777777777cee77a45e6920081b9f461d8c550: verified, name PredictFinanceConditionalToken
- value at block 26,588,000: 0.00 ETH + 1 priced token = $1,005
- Source lines above, from the verified source (Sourcify and Blockscout, solc 0.8.13). owner() and the proxy slot at
  block 26,588,000.
- The only OwnershipTransferred event is at creation (block 16,040,785), to the deployer.
- Team from the token's name (PredictFinanceConditionalToken.sol line 7): Predict.finance.
- The last call in XATU traces is at block 16,680,574.

### History

- 2026-12-09: team name checked for #926: `project` is now backed by the source check quoted above.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #417.
- 2026-12-09: second reading: the point-sum and position-id derivation, the oracle gate and its one ever-used
  oracle, the owner's active nonce (presumed live). Which other oracles were ever allowed cannot be checked on
  chain (no event marks it) but does not change the rating, which rests on the fix needing a new, hash-based
  deployment and migration. Rated MEDIUM at step 3 of the quantum-exposure table.
