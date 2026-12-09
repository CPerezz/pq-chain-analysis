---
id: pantherpoolv1-d56a3b10-shielded-pool
format: 2
title: Panther shielded pool accepts BN254 proofs a quantum computer could forge
status: confirmed
severity: LOW
justification: "This diamond has no deposit, withdraw or spend-proof facet at all; nothing can be taken through it."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xd56a3b1073eaceb7947a5061d9e03554bd5e9b75"
  name: "PantherPoolV1"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd56a3b1073eaceb7947a5061d9e03554bd5e9b75#code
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
  txs_90d: 248
  last:
impact: liveness
action: "Keep any future spend facet post-quantum before it is wired to trust this pool tree root."
evidence_level: bytecode
checks:
- id: onboard
  source: "0x22a50adf1974515a048430d9ae48b964e805d4ba"
  file: contracts/contracts/protocol/v1/trees/facets/forestTrees/BusTree.sol
  line: 205
  has: "verifyOrRevert(onboardingQueueCircuitId, inputs, proof);"
  says: onboarding a queue of notes into the bus tree needs a Groth16 proof
  for: [what, evidence-1]
- id: verify
  source: "0x22a50adf1974515a048430d9ae48b964e805d4ba"
  file: contracts/contracts/protocol/v1/verifier/Verifier.sol
  line: 20
  has: "require(verify(circuitId, input, proof), \"verification-failed\");"
  says: the proof check reverts unless it verifies
  for: [what]
- id: pairing
  source: "0x22a50adf1974515a048430d9ae48b964e805d4ba"
  file: contracts/contracts/protocol/v1/verifier/Verifier.sol
  line: 40
  has: "pairingProd4("
  says: and is a BN254 pairing product
  for: [what]
- id: facet
  call: "0xd56a3b1073eaceb7947a5061d9e03554bd5e9b75"
  fn: "facetAddress(bytes4)(address)"
  args: ["0x59cd73f8"]
  is: "0x22a50adf1974515a048430d9ae48b964e805d4ba"
  says: Panther's pool routes onboardBusQueue to the ForestTree facet
  for: [what, evidence-1]
- id: all-facets
  call: "0xd56a3b1073eaceb7947a5061d9e03554bd5e9b75"
  fn: "facetAddresses()(address[])"
  is: ["0xDD1fD1a7b4482Dce1287aFFE6Ca8EA128C7a9046", "0x7393690b017E3c712BCE601C707a2400fC14FDCa", "0x619b738CD3EaaC777d2d9a2DC6B187a7800f5286", "0x494A871aF21f1b73DaC4b6149508472d1A7E1C5B", "0x35204d09B5fd2f85b22a55574cC5c221A17E85DB", "0x93c2eB0DE3A195a6E14B8990A615fE27cC7028E2", "0xf87ab51098BB4E3D44F0695B5D1Ff0Af7c84f9d1", "0xfadbe59Cd8faFd8fC468c90A6ff91813e68070f8", "0x22A50ADf1974515a048430D9Ae48b964e805D4ba"]
  says: the diamond's complete facet set is exactly these nine addresses, enumerated via the loupe
  for: [what, justification, action]
- id: unverified-1-selectors
  call: "0xd56a3b1073eaceb7947a5061d9e03554bd5e9b75"
  fn: "facetFunctionSelectors(address)(bytes4[])"
  args: ["0x35204d09B5fd2f85b22a55574cC5c221A17E85DB"]
  is: ["0xd1f860c0", "0x58487617"]
  says: only 2 selectors; decompiled (heimdall 0.9.2) as an owner-gated network root, no proof check or transfer
  for: [justification]
- id: unverified-2-selectors
  call: "0xd56a3b1073eaceb7947a5061d9e03554bd5e9b75"
  fn: "facetFunctionSelectors(address)(bytes4[])"
  args: ["0x93c2eB0DE3A195a6E14B8990A615fE27cC7028E2"]
  is: ["0xdc6149c9", "0x939c099e", "0x7f29d913", "0xe49c81ce", "0x9c7b0a19", "0x5c1c84ae", "0xcbcd91eb", "0x75c04dbe"]
  says: only 8 selectors; decompiled (heimdall 0.9.2) as owner-gated zAsset config, no proof check or transfer
  for: [justification]
- id: pool-balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xd56a3b1073eaceb7947a5061d9e03554bd5e9b75"]
  is: "0"
  says: the pool itself holds no ETH
  for: [notes]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Panther's shielded pool (a diamond) accepts a Groth16 proof over BN254 to onboard a queue of notes into its bus
tree, a check a quantum computer could forge. This diamond has no facet that spends against that tree, and it
holds no funds itself.

## Evidence

- The [pool](https://eth.blockscout.com/address/0xd56a3b1073eaceb7947a5061d9e03554bd5e9b75?tab=contract) routes onboardBusQueue to the [ForestTree facet](https://etherscan.io/address/0x22a50adf1974515a048430d9ae48b964e805d4ba#code), which checks a Groth16 proof with a BN254 pairing.

## Reviewer notes

### Mechanism

PantherPoolV1 is an EIP-2535 diamond with exactly 9 facets (facetAddresses(), checked at the block): DiamondCut,
DiamondLoupe, BlacklistedZAccountsIdsRegistry, ProvidersKeysRegistry, ZNetworksRegistry (unverified, decompiled),
ZAssetsRegistry (unverified, decompiled), ZZonesRegistry, StaticTree and ForestTree. None of the 7 verified facets'
ABIs include a deposit, withdraw, swap, register or renew function -- Panther's "core" facets that spend against a
proof (ZTransaction.main, ZSwap, ZAccountsRegistration) are not part of this diamond at all. The two unverified
facets decompile (heimdall 0.9.2) to the same shape: owner-gated registries (a networks Merkle root, zAsset
whitelist/weights), with no proof verification and no external value transfer. onboardBusQueue (ForestTree facet)
does need a Groth16 proof to add a queue of notes to the bus tree, but nothing in this diamond spends against that
tree's root, and the pool itself holds 0 ETH. 248 delegatecalls into the ForestTree facet in the 90 days to the
block are onboarding activity, not withdrawals.

### Checks

- Block 26,588,000: the source lines and calls above; the scaffold's header facts; the facet enumeration above.
- Each of the 7 verified facets' function names (Blockscout ABI): none is a deposit/withdraw/spend function.
- heimdall 0.9.2 decompile of both unverified facets' runtime code at the block (see checks above).
- Activity from XATU traces, grouped by call type.

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: checked for #666 by CPerezz:01a257f1; closed the question (the diamond's complete facet set has no
  spend/withdraw facet at all); rated LOW (nothing takeable now), confirmed.
