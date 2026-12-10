---
id: rollupprocessorv3-ff1f2b4a-proof-signatures
format: 2
title: A quantum attacker can withdraw Aztec Connect users' notes to any address
status: confirmed
severity: MEDIUM
justification: Forged signatures in honest proofs withdraw the notes left; the only fix is holders exiting, several parties acting.
category: quantum-exposure
pattern: PQ-27
study:
as_of: 2026-12-10
block: 26601000
contract:
  address: "0xff1f2b4adb9df6fc8eafecdcbf96a2b351680455"
  name: "RollupProcessorV3"
  project: aztec
  label:
  code: verified
  code_url: https://etherscan.io/address/0xff1f2b4adb9df6fc8eafecdcbf96a2b351680455#code
  proxy_of: "0x7d657ddcf7e2a5fd118dc8a6ddc3dc308adc2728"
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc5b735d05c26579b701be9bed253bb588503b26b"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Tell users with notes left to withdraw them; no role or upgrade remains to change the circuit, the verifier or the contract.
evidence_level: source
checks:
- id: process-rollup-open
  source: '0x7d657ddcf7e2a5fd118dc8a6ddc3dc308adc2728'
  file: src/core/processors/RollupProcessorV3.sol
  lines: [665, 677]
  has: 'whenNotPaused allowAsyncReenter { (bytes memory proofData, uint256 numTxs, uint256 publicInputsHash) = decodeProof();'
  says: processRollup is guarded only by the pause flag and a reentrancy lock; it checks no rollup provider and no escape-hatch window
  for: [what, evidence-1, justification]
- id: withdraw-to-public-owner
  source: '0x7d657ddcf7e2a5fd118dc8a6ddc3dc308adc2728'
  file: src/core/processors/RollupProcessorV3.sol
  lines: [1248, 1249]
  has: 'if (proofId == 2) { withdraw(publicValue, publicOwner, assetId);'
  says: a withdrawal transaction in a verified rollup pays its public owner
  for: [what, evidence-1]
- id: public-owner-from-proof
  source: '0x7d657ddcf7e2a5fd118dc8a6ddc3dc308adc2728'
  file: src/core/processors/RollupProcessorV3.sol
  line: 1203
  has: 'publicOwner := mload(add(proofDataPtr, 0xc0))'
  says: the public owner is read from the proof's public inputs
  for: [what, notes]
- id: offchain-data
  source: '0x7d657ddcf7e2a5fd118dc8a6ddc3dc308adc2728'
  file: src/core/processors/RollupProcessorV3.sol
  line: 764
  has: 'function offchainData(uint256 _rollupId, uint256 _chunk, uint256 _totalChunks, bytes calldata /* offchainTxData */ )'
  says: offchain transaction data, account data included, is posted to this contract as calldata
  for: [evidence-3, notes]
- id: not-paused
  call: '0xff1f2b4adb9df6fc8eafecdcbf96a2b351680455'
  fn: paused()(bool)
  is: false
  says: the contract is not paused, so processRollup is open
  for: [what, justification]
- id: pause-needs-role
  source: '0x7d657ddcf7e2a5fd118dc8a6ddc3dc308adc2728'
  file: src/core/processors/RollupProcessorV3.sol
  line: 475
  has: 'function pause() public override(IRollupProcessor) whenNotPaused onlyRole(EMERGENCY_ROLE) noReenter {'
  says: only an EMERGENCY_ROLE holder can pause
  for: [justification, action]
- id: verifier-needs-role
  source: '0x7d657ddcf7e2a5fd118dc8a6ddc3dc308adc2728'
  file: src/core/processors/RollupProcessorV3.sol
  line: 556
  has: 'function setVerifier(address _verifier) public override(IRollupProcessor) onlyRole(OWNER_ROLE) noReenter {'
  says: only an OWNER_ROLE holder can replace the verifier
  for: [justification, action]
- id: admin-role-e298
  call: '0xff1f2b4adb9df6fc8eafecdcbf96a2b351680455'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0xe298a76986336686cc3566469e3520d23d1a8aad']
  is: false
  says: the last default admin no longer holds the role, so no role can be granted
  for: [justification, notes]
- id: admin-role-a173
  call: '0xff1f2b4adb9df6fc8eafecdcbf96a2b351680455'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0xa173bddf4953c1e8be2ca0695cfc07502ff3b1e7']
  is: false
  says: the first default admin does not hold the role either
  for: [justification, notes]
- id: owner-role-e298
  call: '0xff1f2b4adb9df6fc8eafecdcbf96a2b351680455'
  fn: hasRole(bytes32,address)(bool)
  args: ['0xb19546dff01e856fb3f010c267a7b1c60363cf8a4664e21cc89c26224620214e', '0xe298a76986336686cc3566469e3520d23d1a8aad']
  is: false
  says: no former OWNER_ROLE holder can replace the verifier
  for: [justification, notes]
- id: owner-role-a173
  call: '0xff1f2b4adb9df6fc8eafecdcbf96a2b351680455'
  fn: hasRole(bytes32,address)(bool)
  args: ['0xb19546dff01e856fb3f010c267a7b1c60363cf8a4664e21cc89c26224620214e', '0xa173bddf4953c1e8be2ca0695cfc07502ff3b1e7']
  is: false
  says: the first OWNER_ROLE holder no longer holds it
  for: [justification, notes]
- id: emergency-role-23f8
  call: '0xff1f2b4adb9df6fc8eafecdcbf96a2b351680455'
  fn: hasRole(bytes32,address)(bool)
  args: ['0xbf233dd2aafeb4d50879c4aa5c81e96d92f6e6945c906a58f9f2d1c1631b4b26', '0x23f8008159c0427458b948c3dd7795c6dbe8236f']
  is: false
  says: no former EMERGENCY_ROLE holder can pause
  for: [justification, notes]
- id: emergency-role-a173
  call: '0xff1f2b4adb9df6fc8eafecdcbf96a2b351680455'
  fn: hasRole(bytes32,address)(bool)
  args: ['0xbf233dd2aafeb4d50879c4aa5c81e96d92f6e6945c906a58f9f2d1c1631b4b26', '0xa173bddf4953c1e8be2ca0695cfc07502ff3b1e7']
  is: false
  says: the first EMERGENCY_ROLE holder no longer holds it
  for: [justification, notes]
- id: roles-revoked
  logs: '0xff1f2b4adb9df6fc8eafecdcbf96a2b351680455'
  topic: '0xf6391f5c32d9c69d2a47ea670b442974b53935d1edc7fd64eb21e047a839171b'
  from: 19768410
  to: 19768410
  count: 5
  says: five roles, the default admin's own included, were revoked in one block
  for: [notes]
- id: proxyadmin-owner
  call: '0xc5b735d05c26579b701be9bed253bb588503b26b'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the ProxyAdmin that can upgrade the proxy has no owner, so the proxy cannot be upgraded
  for: [justification, upgradeable, action]
- id: account-key-in-circuit
  ref: 'https://github.com/AztecProtocol/aztec-connect/blob/9374aae687ec5ea01adeb651e7b9ab0d69a1b33b/aztec-connect-cpp/src/rollup/proofs/join_split/join_split_circuit.cpp#L202-L215'
  says: the join-split circuit takes the account's Grumpkin key; the signer is that key or a registered spending key
  for: [what, evidence-2, justification]
- id: signature-in-circuit
  ref: 'https://github.com/AztecProtocol/aztec-connect/blob/9374aae687ec5ea01adeb651e7b9ab0d69a1b33b/aztec-connect-cpp/src/rollup/proofs/join_split/join_split_circuit.cpp#L257-L283'
  says: the circuit verifies a Schnorr signature by that key over the transaction, public_owner included
  for: [what, evidence-2]
- id: signed-message
  ref: 'https://github.com/AztecProtocol/aztec-connect/blob/9374aae687ec5ea01adeb651e7b9ab0d69a1b33b/aztec-connect-cpp/src/rollup/proofs/join_split/verify_signature.hpp#L10-L27'
  says: the signed message is a Pedersen hash of the public value, public owner, asset, output notes and nullifiers
  for: [evidence-2, notes]
- id: public-owner-public
  ref: 'https://github.com/AztecProtocol/aztec-connect/blob/9374aae687ec5ea01adeb651e7b9ab0d69a1b33b/aztec-connect-cpp/src/rollup/proofs/join_split/join_split_circuit.cpp#L328-L332'
  says: public_owner is a public input of the proof, chosen by whoever builds and signs the transaction
  for: [what, notes]
- id: account-keys-published
  ref: 'https://github.com/AztecProtocol/aztec-connect/blob/9374aae687ec5ea01adeb651e7b9ab0d69a1b33b/yarn-project/barretenberg.js/src/offchain_tx_data/offchain_account_data.ts#L25-L30'
  says: an account transaction's offchain data carries the account public key and both spending public keys
  for: [what, evidence-3, justification]
- id: notes-encrypted-to-account
  ref: 'https://github.com/AztecProtocol/aztec-connect/blob/9374aae687ec5ea01adeb651e7b9ab0d69a1b33b/yarn-project/barretenberg.js/src/viewing_key/index.ts#L11-L16'
  says: note data is encrypted with an ECDH secret on Grumpkin with the owner's account public key
  for: [evidence-3, notes]
- id: escape-hatch-closed
  call: '0xff1f2b4adb9df6fc8eafecdcbf96a2b351680455'
  fn: getEscapeHatchStatus()(bool,uint256)
  is:
  - 'false'
  - '360'
  says: the escape hatch view is false at the block
  for: [justification, notes]
- id: escape-delay-max
  call: '0xff1f2b4adb9df6fc8eafecdcbf96a2b351680455'
  fn: delayBeforeEscapeHatch()(uint32)
  is: '4294967295'
  says: the delay before the hatch can open is the uint32 maximum, about 136 years
  for: [justification, notes]
- id: escape-delay-setter
  source: '0x7d657ddcf7e2a5fd118dc8a6ddc3dc308adc2728'
  file: src/core/processors/RollupProcessorV3.sol
  line: 546
  has: 'function setDelayBeforeEscapeHatch(uint32 _delay) external onlyRole(OWNER_ROLE) noReenter {'
  says: only an OWNER_ROLE holder can shorten the delay; every such holder was revoked
  for: [justification, notes]
- id: project
  source: '0x7d657ddcf7e2a5fd118dc8a6ddc3dc308adc2728'
  file: src/core/processors/RollupProcessorV3.sol
  line: 2
  has: '// Copyright 2022 Aztec.'
  says: the verified source names Aztec as its author
  for: [project]
sources:
- who: "casparschwa:T-01a2607c-dd87-76cc-9121-657e70b84680"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every state read settles it: all roles revoked, ProxyAdmin ownerless, processRollup open to any proof, and the payee is a public input signed by a public Grumpkin key"
  claims: "68ae728ab75549391afda38b49511178d0778b3fb441101c916e9e3094b0baae"
related: []
---

## What happens

Aztec Connect pays a withdrawal to the address the user's proof names. The proof holds the user's Grumpkin account key and a Schnorr signature by it; its public keys are on chain. A quantum attacker who derives the key proves a withdrawal of the user's notes to itself. Anyone may submit rollups.

## Evidence

- [processRollup](https://etherscan.io/address/0x7d657ddcf7e2a5fd118dc8a6ddc3dc308adc2728#code) checks only the pause flag, and a withdrawal in a verified rollup pays the owner the proof names.
- The [join-split circuit](https://github.com/AztecProtocol/aztec-connect/blob/9374aae687ec5ea01adeb651e7b9ab0d69a1b33b/aztec-connect-cpp/src/rollup/proofs/join_split/join_split_circuit.cpp#L202-L283) needs the account's Grumpkin key and its Schnorr signature over the payee.
- Account and spending public keys are [posted on chain](https://github.com/AztecProtocol/aztec-connect/blob/9374aae687ec5ea01adeb651e7b9ab0d69a1b33b/yarn-project/barretenberg.js/src/offchain_tx_data/offchain_account_data.ts#L25-L30) with each account transaction.

## Reviewer notes

### Mechanism

A variant: the signature inside the proof is the user's own key, not another chain's validators'. processRollup (lines 665-677) verifies the rollup's PLONK proof and, for each withdrawal (proof id 2), pays publicValue to publicOwner (lines 1203, 1248-1249); it checks only the pause flag, so anyone may submit. Each join-split takes the account's Grumpkin private key as a witness (circuit lines 202-205) and verifies a Schnorr signature by the account key or a registered spending key (213-215, 257-283) over a message including public_owner. Account and spending public keys are posted in offchain account data to offchainData (line 764); note data is encrypted to the account key, so the same key reads the notes. A quantum attacker derives the keys, decrypts the notes, signs a withdrawal to itself and submits; the honest proof of the forged signature verifies.

The escape hatch is dead while the submission path stays open. getEscapeHatchStatus (line 1459) is a view no function enforces; its window needs timestamp at least lastRollupTimeStamp + delay, which reads 4294967295, the uint32 maximum, so the view stays false. Only an OWNER_ROLE holder could shorten it (setDelayBeforeEscapeHatch, line 546), and every OWNER_ROLE holder was revoked at block 19,768,410, so it can never be shortened. Nothing on chain reads the window: processRollup accepts any proof that verifies against the frozen verifier and chains the state hash and data start index, so the open path serves attacker and exiting holder alike.

### Checks

- eth_getCode at block 26,601,000: 2,739 bytes; EIP-1967 implementation slot 0x7d657ddcf7e2a5fd118dc8a6ddc3dc308adc2728; admin slot 0xc5b735d05c26579b701be9bed253bb588503b26b
- Sourcify verified both: 0xff1f2b4a proxy, 0x7d657ddc RollupProcessorV3
- value at block 26,601,000: 0.00 ETH + 1 priced token = $0; eth_getBalance re-read 0
- Roles: RoleGranted history lists 0xa173bddf, 0xe298a769, 0x23f80081, 0x68a36aa8 (lister), 0x62415c92 (resume); hasRole false for every former admin, owner and emergency holder at the block; five RoleRevoked at block 19,768,410; no _setRoleAdmin in the source, so every role's admin is the default admin; ProxyAdmin 0xc5b735d0 owner() is zero.
- Circuit source: AztecProtocol/aztec-connect at 9374aae6; no tag ties it to the deployed verification key.
- Escape hatch at the block: getEscapeHatchStatus() is (false, 360); delayBeforeEscapeHatch() is 4294967295; the window is read by nothing on chain.
- Ruled out: deposits approve with secp256k1 ECDSA (validateShieldSignatureUnpacked), a different issue.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26601000.
- 2026-12-10: judgment written for issue #1275.
- 2026-12-10: re-rated HIGH to MEDIUM by rubric step 3, the fix: the exit path stays open to each holder, so the fix is several parties acting (MEDIUM); confirmed by parithosh:01a25b36-9d47 (Zhipu), not the finder.
