---
id: attestationcenter-9969f9eb-bls-task-userop
format: 2
title: Ditto workflow operations are approved by a BN254 BLS quorum of four operators
status: confirmed
severity: LOW
justification: A forged BN254 quorum gets Ditto operations approved; the hook's owner Safe can repoint the hook with one setting.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x9969f9ebd5210679d0b33d4e820283583a1cafa8"
  name: "AttestationCenter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9969f9ebd5210679d0b33d4e820283583a1cafa8#code
  proxy_of: "0xd343d5e916667582b21ad2182662c99b2b7b6fbd"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x74d9fb2b522cf886872ac333480dc4779a4bb214"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Repoint the Ditto hook with setAttestationCenter to a post-quantum attestation path, or drop the hook's permission from the accounts.
evidence_level: source
checks:
- id: hook-set
  call: "0x9969f9ebd5210679d0b33d4e820283583a1cafa8"
  fn: avsLogic()(address)
  is: "0xee9eb9bc1860b3d803568b4feb2447b191018df9"
  says: the center runs Ditto's hook on every task it accepts
  for: [what, evidence-2]
- id: hook-before
  source: "0xd343d5e916667582b21ad2182662c99b2b7b6fbd"
  file: lib/contracts/src/NetworkManagement/L2/AttestationCenter.sol
  line: 370
  has: "_avsLogic.beforeTaskSubmission("
  says: submitTask calls the hook in the same transaction as the signature check
  for: [what, notes]
- id: aggregate-check
  source: "0xd343d5e916667582b21ad2182662c99b2b7b6fbd"
  file: lib/contracts/src/NetworkManagement/L2/AttestationCenter.sol
  line: 710
  has: "_obls.verifySignature("
  says: a task is accepted only once OBLS verifies the attesters' aggregate signature
  for: [what, evidence-1]
- id: obls
  call: "0x9969f9ebd5210679d0b33d4e820283583a1cafa8"
  fn: obls()(address)
  is: "0x08525854f4974054efd772d0f203abd77a199a95"
  says: the center's BLS verifier is the OBLS proxy at 0x08525854
  for: [evidence-1, notes]
- id: obls-beacon
  storage: "0x08525854f4974054efd772d0f203abd77a199a95"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: "0x0000000000000000000000008f13034feab511161b833dadc8e23c6892e07ea4"
  says: OBLS is a beacon proxy behind beacon 0x8f13034f
  for: [notes]
- id: obls-impl
  call: "0x8f13034feab511161b833dadc8e23c6892e07ea4"
  fn: implementation()(address)
  is: "0xc7172c5dc062dedfaed4a91be7ae2f7c96b4b9aa"
  says: that beacon runs the OBLS code at 0xc7172c5d
  for: [notes]
- id: obls-quorum
  source: "0xc7172c5dc062dedfaed4a91be7ae2f7c96b4b9aa"
  file: lib/contracts/src/NetworkManagement/Common/OBLS.sol
  line: 82
  has: "BLS.verifySingle(_signature, _aggPubkey, _message);"
  says: OBLS checks one signature against the attesters' aggregate public key
  for: [evidence-1, justification]
- id: bn254-pairing
  source: "0xc7172c5dc062dedfaed4a91be7ae2f7c96b4b9aa"
  file: lib/contracts/src/NetworkManagement/Common/BLS.sol
  line: 99
  has: "staticcall(gas(), 8, input, 384, out, 0x20)"
  says: the check is a pairing with the BN254 pairing precompile
  for: [evidence-1, justification]
- id: bn254-field
  source: "0xc7172c5dc062dedfaed4a91be7ae2f7c96b4b9aa"
  file: lib/contracts/src/NetworkManagement/Common/BLS.sol
  line: 47
  has: "21_888_242_871_839_275_222_246_405_745_257_275_088_696_311_157_297_823_662_689_037_894_645_226_208_583"
  says: the library's field order is BN254's
  for: [justification]
- id: operators
  call: "0x9969f9ebd5210679d0b33d4e820283583a1cafa8"
  fn: numOfActiveOperators()(uint256)
  is: 4
  says: four operators are active
  for: [what]
- id: hook-impl
  storage: "0xee9eb9bc1860b3d803568b4feb2447b191018df9"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000006aa27afa2b971d0046690e743cad1cd1b01968a9"
  says: the hook runs DittoOthenticHook at 0x6aa27afa
  for: [notes]
- id: hook-approves
  source: "0x6aa27afa2b971d0046690e743cad1cd1b01968a9"
  file: src/othentic/DittoOthenticHook.sol
  line: 188
  has: "isApprovedUserOpHash[userOpHash] = true;"
  says: the hook marks the task's UserOperation as approved
  for: [what, evidence-2]
- id: hook-executes
  source: "0x6aa27afa2b971d0046690e743cad1cd1b01968a9"
  file: src/othentic/DittoOthenticHook.sol
  line: 194
  has: "entryPoint.handleOps(userOps, payable(beneficiary))"
  says: the hook then executes that UserOperation through the EntryPoint
  for: [what, evidence-2]
- id: hook-required-attesters
  source: "0x6aa27afa2b971d0046690e743cad1cd1b01968a9"
  file: src/othentic/DittoOthenticHook.sol
  line: 179
  has: "require((attestersMask & dittoAttestersMask) == dittoAttestersMask, MissingDittoAttesters());"
  says: the attesters must include Ditto's required operators
  for: [notes]
- id: hook-repoint
  source: "0x6aa27afa2b971d0046690e743cad1cd1b01968a9"
  file: src/othentic/DittoOthenticHook.sol
  line: 104
  has: "function setAttestationCenter(address _newAttestationCenter) external onlyOwner {"
  says: the hook's owner can point it at another attestation center
  for: [justification, action]
- id: hook-owner
  call: "0xee9eb9bc1860b3d803568b4feb2447b191018df9"
  fn: owner()(address)
  is: "0x8560c667ae72f28d09465b342a480dab28821f6b"
  says: the hook's owner is 0x8560c667
  for: [justification]
- id: hook-owner-code
  code: "0x8560c667ae72f28d09465b342a480dab28821f6b"
  is: contract
  says: the owner is a contract (171 bytes, a Safe proxy)
  for: [justification]
- id: account-permission
  call: "0xed0836b2925c9b318396eca7ec71784d19bae470"
  data: "0xc3e589785281d50800000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006a6f069e2a08c2468e7724ab3250cdbfba14d4ff0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000300009a52283276a0ec8740df50bf01b28a80d880eaf20000000000000000000000007bc0c021e8b7850155b7e0156055bf3b5427c88f000000000000000000000000b9f8f524be6ecd8c945b1b87f9ae5c192fdce20f00000000000000000000"
  says: the Kernel account's permission 0x5281d508 uses an ECDSA signer and a policy at 0x7bc0c021
  for: [evidence-2, notes]
- id: policy-hook
  storage: "0x7bc0c021e8b7850155b7e0156055bf3b5427c88f"
  slot: "0x0"
  is: "0x000000000000000000000000ee9eb9bc1860b3d803568b4feb2447b191018df9"
  says: that policy stores Ditto's hook as the contract it asks
  for: [evidence-2, notes]
- id: policy-impl
  storage: "0x7bc0c021e8b7850155b7e0156055bf3b5427c88f"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000376f04601b55cc122652439c4372741b226314c4"
  says: the policy runs DittoPolicy at 0x376f0460
  for: [notes]
- id: policy-asks-hook
  selector: "0x376f04601b55cc122652439c4372741b226314c4"
  fn: isApprovedUserOpHash(bytes32)
  says: the policy's code calls the hook's isApprovedUserOpHash
  for: [evidence-2, notes]
- id: policy-rejects
  source: "0x376f04601b55cc122652439c4372741b226314c4"
  file: src/module/DittoPolicy.sol
  lines: [88, 89]
  has: "if (!dittoHook.isApprovedUserOpHash(userOpHash)) { return 1; // Rejected"
  says: the policy rejects a UserOperation the hook has not approved; it is one condition of the permission, beside its signer
  for: [evidence-2, notes]
- id: latest-task
  tx: "0x9b866f190b9de54f3f7f56f94c3bf4720b900ba31c835f40956b2eb466ad8e77"
  to: "0x9969f9ebd5210679d0b33d4e820283583a1cafa8"
  ok: true
  says: a task was accepted on 2026-10-16 and executed the Kernel account's UserOperation
  for: [evidence-3]
- id: task-count
  call: "0x9969f9ebd5210679d0b33d4e820283583a1cafa8"
  fn: taskNumber()(uint32)
  is: 1575
  says: the next task number is 1,575 (task numbers start at 1)
  for: [evidence-3, notes]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a25d61-1e56-72e4-bef2-9c8d7d98af13, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OBLS pairing (OBLS.sol 82, BLS.sol 99) gates submitTask; the hook approves and runs the UserOperation (188, 194); DittoPolicy rejects unapproved ones (88-89)"
  claims: "6ebafa4f4ce91310883f950f94805fdcb1475fc93cf3279b5c24aec681b01c93"
related: []
---

## What happens

This Othentic attestation center accepts a Ditto task once its operators' combined BN254 BLS signature verifies. In that call, Ditto's hook approves and runs the task as a UserOperation for a Kernel account that trusts it. Forged operator keys get an operation approved; a session key still signs.

## Evidence

- [submitTask](https://etherscan.io/address/0xd343d5e916667582b21ad2182662c99b2b7b6fbd#code) accepts a task once OBLS verifies the attesters' aggregate signature with a BN254 pairing.
- Ditto's [hook](https://etherscan.io/address/0x6aa27afa2b971d0046690e743cad1cd1b01968a9#code) approves the task's UserOperation and executes it; the account's permission asks the hook for that approval.
- The [latest task](https://etherscan.io/tx/0x9b866f190b9de54f3f7f56f94c3bf4720b900ba31c835f40956b2eb466ad8e77) was accepted on 2026-10-16, after 1,573 before it.

## Reviewer notes

### Mechanism

submitTask (AttestationCenter.sol 362-438) calls the hook's beforeTaskSubmission (370), then verifies the attesters' aggregate (710): OBLS (beacon 0x8f13034f, code 0xc7172c5d) sums their registered BN254 keys, requires their voting power and checks one pairing (OBLS.sol 71-84, BLS.sol 99); a revert anywhere undoes the hook. DittoOthenticHook (proxy 0xee9e, code 0x6aa27afa) requires Ditto's attesters (mask 6, line 179), decodes the task data as a PackedUserOperation, sets isApprovedUserOpHash (188) and calls EntryPoint v0.7 handleOps (194). The Kernel account 0xed08 validates with permission 0x5281d508: an ECDSA signer and three policies, CallPolicy, DittoPolicy (proxy 0x7bc0c021, code 0x376f0460), which rejects what the hook has not approved (88-89), and TimestampPolicy. Forging the quorum alone is not enough: the session key's ECDSA signature and the CallPolicy's limits still apply. The hook's owner, a Safe, can repoint it (line 104) or upgrade it (UUPS); the center's and OBLS's beacons are owned by Safe 0x74d9fb2b.

### Checks

- block 26,588,000: a 295-byte BeaconProxy on beacon 0x0c294861 (implementation 0xd343d5e9, AttestationCenter), whose owner is Safe 0x74d9fb2b; value 0 ETH and 0 priced tokens = $0

- Blockscout, for the factory 0xf8492808 (Othentic): seven AttestationCenter proxies; this one is the only one with tasks after 2025-08. The 100 most recent tasks (to 2026-08-05) all ran UserOperations of the Kernel account 0xed08, which holds 0.0018 ETH at the block.
- Permission 0x5281d508: an ECDSASigner, CallPolicy 0x9a522832, DittoPolicy and TimestampPolicy 0xb9f8f524.
- The latest task's UserOperation updated guard state on 0xd8b3208a, an unverified proxy created by the hook's beneficiary 0x7c0bfca4.
- Treasury 0xc679a237 (L2AvsTreasury, unverified) holds nothing at the block; rewards are credited per task (RewardAccumulated) and paid through it.
- XATU traces, blocks 22,000,000 to 26,588,000: only DittoPolicy 0x7bc0c021 calls isApprovedUserOpHash; four accounts installed it (0xed0836b2, 0x051386b3, 0xb5ee5708, 0x41305e11), none uninstalled it.
- Not read, and not needed for the rating: what the CallPolicy allows (kept per call hash) and what the guard 0xd8b3208a gates (unverified); both only narrow what the session key can sign.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #426, as a candidate, LOW (classical-exposure table: one known operator, the hook's owner Safe, changes a setting).
- 2026-12-10: narrowed the questions for #918; the rest needs an off-chain allowlist, the guard's unverified logic or the account set. LOW kept.
- 2026-12-10: confirmed LOW for #960 by casparschwa: DittoPolicy, now verified, is one condition beside the session key's signature; its accounts read from traces; the team stays empty.
