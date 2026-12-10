---
id: pantherpoolv1-5335839b-groth16-bn254
format: 2
title: "Panther pool releases vault assets on Groth16 proofs a quantum computer forges"
status: confirmed
severity: MEDIUM
justification: "A forged proof withdraws vault assets; the pool's owner Safe can replace the facets that check proofs."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x5335839b374e6b2c8b9f0b4930e7eae3192ce16c"
  name: "PantherPoolV1"
  project: panther-protocol
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5335839b374e6b2c8b9f0b4930e7eae3192ce16c#code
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
  txs_90d:
  last:
impact: funds-loss
action: "Have the owner Safe cut in facets that check post-quantum proofs instead of Groth16 ones."
evidence_level: source
checks:
- id: verify
  source: "0x90927ee177a38ef7a79b26d71e1a66d548f69f42"
  file: "contracts/contracts/protocol/v1/core/facets/ZTransaction.sol"
  line: 151
  has: "verifyOrRevert(circuitId, inputs, proof);"
  says: "main requires its proof to verify"
  for: [what, evidence-1]
- id: unlock
  source: "0x90927ee177a38ef7a79b26d71e1a66d548f69f42"
  file: "contracts/contracts/protocol/v1/core/facets/zTransaction/DepositAndWithdrawalHandler.sol"
  line: 144
  has: "VAULT.unlockAsset(lockData);"
  says: "a withdrawal unlocks assets from the vault"
  for: [what, evidence-1, justification]
- id: groth16
  source: "0x90927ee177a38ef7a79b26d71e1a66d548f69f42"
  file: "contracts/contracts/protocol/v1/verifier/Verifier.sol"
  lines: [39, 40]
  has: "isVerified = pairingProd4("
  says: "the proof check is a Groth16 pairing product"
  for: [what, evidence-1]
- id: pairing
  source: "0x90927ee177a38ef7a79b26d71e1a66d548f69f42"
  file: "contracts/contracts/common/crypto/EllipticCurveMath.sol"
  line: 105
  has: "success := staticcall("
  says: "computed with a static call to a precompile"
  for: [notes]
- id: swap-verify
  source: "0x8340ba9344a9e24c1dd68c555bee986a0b77a948"
  file: "contracts/contracts/protocol/v1/core/facets/ZSwap.sol"
  line: 147
  has: "verifyOrRevert(circuitId, inputs, proof);"
  says: "swapZAsset requires its proof to verify too"
  for: [evidence-2]
- id: route-main
  call: "0x5335839b374e6b2c8b9f0b4930e7eae3192ce16c"
  fn: "facetAddress(bytes4)(address)"
  args: ["0xf1603698"]
  is: "0x90927ee177a38ef7a79b26d71e1a66d548f69f42"
  says: "the pool routes main to the transaction facet"
  for: [evidence-1, evidence-2]
- id: route-swap
  call: "0x5335839b374e6b2c8b9f0b4930e7eae3192ce16c"
  fn: "facetAddress(bytes4)(address)"
  args: ["0xbd3b1f7a"]
  is: "0x8340ba9344a9e24c1dd68c555bee986a0b77a948"
  says: "and swapZAsset to the swap facet"
  for: [evidence-2]
- id: owner
  storage: "0x5335839b374e6b2c8b9f0b4930e7eae3192ce16c"
  slot: "0x727bf440e01434e77993b7e90f004fc30e73d97686694c4ace34badd87948d44"
  is: "0x000000000000000000000000b16283a233d5b010a7b290d593847207495f0284"
  says: "the diamond's owner slot holds a Safe's address"
  for: [evidence-3, justification, action]
- id: owner-code
  code: "0xb16283a233d5b010a7b290d593847207495f0284"
  is: "contract"
  says: "the owner is a contract, not a single key"
  for: [evidence-3, justification, action]
- id: team
  source: "0x90927ee177a38ef7a79b26d71e1a66d548f69f42"
  file: "contracts/contracts/protocol/v1/core/facets/ZTransaction.sol"
  line: 2
  has: "Panther Protocol Foundation"
  says: "the source names the Panther Protocol Foundation"
  for: [notes, project]
- id: vk-from-bytecode
  source: "0x90927ee177a38ef7a79b26d71e1a66d548f69f42"
  file: "contracts/contracts/protocol/v1/verifier/VerifyingKeyProvider.sol"
  lines: [16, 24]
  has: "Bytecode.read(address(circuitId), DATA_OFFSET)"
  says: "a circuit's verifying key is read from bytecode at the circuit id's own address, not a settable mapping"
  for: [notes]
- id: pairing-fixed
  source: "0x90927ee177a38ef7a79b26d71e1a66d548f69f42"
  file: "contracts/contracts/protocol/v1/verifier/Verifier.sol"
  lines: [39, 49]
  has: "pairingProd4("
  says: "verify always calls the same BN254 pairing check; a different verifying key changes only its curve points, not the scheme"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257f1, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: main and swapZAsset require a Groth16 pairing check on 0x08 (Verifier 39-49, EllipticCurveMath 105) before vault unlocks; node: diamondCut is routed and passes only for owner Safe"
  claims: "2ec1ac1b6a401dc44b7ac7769403f7bb6a26708e7a24a9ab7d9a8526180c0151"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: `project: panther-protocol` is now backed by the existing `team` source check (line 2: \"Panther Protocol Foundation\"), which re-runs ok at the block."
  claims: "ce46a0f61e4a99ebc3444b9b31f5155b74fbf8785905dc4fbda1a3db28f23401"
related: []
---

## What happens

This Panther pool is a diamond whose transaction and swap facets accept shielded transfers, deposits and withdrawals on Groth16 proofs over BN254, then unlock assets from Panther's vault. With the setup's trapdoor a quantum computer proves a withdrawal of notes it never owned.

## Evidence

- In the [transaction facet's source](https://etherscan.io/address/0x90927ee177a38ef7a79b26d71e1a66d548f69f42#code), main verifies a Groth16 proof (pairing precompile 0x08) before deposits and withdrawals, which unlock assets from the vault.
- The [pool](https://etherscan.io/address/0x5335839b374e6b2c8b9f0b4930e7eae3192ce16c) routes main to that facet and swapZAsset to the [swap facet](https://etherscan.io/address/0x8340ba9344a9e24c1dd68c555bee986a0b77a948#code), which checks the same kind of proof.
- The pool's owner, a [Safe](https://etherscan.io/address/0xb16283a233d5b010a7b290d593847207495f0284), can replace facets.

## Reviewer notes

### Mechanism

PantherPoolV1 is an EIP-2535 diamond. main (ZTransaction 76-180, selector 0xf1603698) validates the extra inputs, settles deposits and withdrawals with _processDepositAndWithdraw (141; VAULT.unlockAsset at DepositAndWithdrawalHandler 144), requires verifyOrRevert for the main circuit (151; Verifier 15-45, pairingProd4 through EllipticCurveMath, precompile 0x08) and inserts the new notes. swapZAsset (ZSwap 99-150) does the same for swaps. Verifying keys are loaded per circuit id. With a Groth16 trapdoor a forger proves spending notes it does not own and withdraws vault assets (vault 0x70c69bb8). The owner Safe 0xb16283a2 (OwnershipUpdated at block 25,882,479) can cut new facets: MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 600 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x5335839b374e6b2c8b9f0b4930e7eae3192ce16c: verified, name PantherPoolV1
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Facet routing and the owner slot at block 26,588,000; source lines from the verified facets (their sources list each file twice, under contracts/ and contracts/contracts/; the checks use the latter).

### History

- 2026-12-09: team name checked for #926: `project` is now backed by the source check quoted above.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #419.
- 2026-12-09: checked for #681 by CPerezz:01a257f1; closed the open question: each circuit id is the address of a
  small contract whose bytecode holds that circuit's verifying key, read by `Bytecode.read`, not a settable mapping;
  `verify` always calls the same BN254 `pairingProd4` regardless of which key is loaded, so a new key alone changes
  only a circuit's curve points, never the pairing scheme. Only cutting a new facet reaches a post-quantum proof,
  as the action already said. Rating MEDIUM unchanged.
