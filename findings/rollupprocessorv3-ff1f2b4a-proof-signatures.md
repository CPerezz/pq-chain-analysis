---
id: rollupprocessorv3-ff1f2b4a-proof-signatures
format: 2
title: A quantum attacker can withdraw Aztec Connect users' notes to any address
status: confirmed
severity: HIGH
justification: Users' Grumpkin keys are public; a forged signature in an honest proof withdraws their notes, and nobody can change it.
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
- id: escape-hatch-closed
  call: '0xff1f2b4adb9df6fc8eafecdcbf96a2b351680455'
  fn: delayBeforeEscapeHatch()(uint32)
  is: 4294967295
  says: the escape hatch delay is the maximum uint32, so the window never opens
  for: [what, notes]
- id: escape-hatch-status
  call: '0xff1f2b4adb9df6fc8eafecdcbf96a2b351680455'
  fn: getEscapeHatchStatus()(bool,uint256)
  is: [false, 360]
  says: at the block the escape hatch is closed; the nominal next window is 360 blocks away
  for: [what, notes]
- id: v2-provider-check
  ref: 'https://github.com/AztecProtocol/aztec-connect/blob/9374aae687ec5ea01adeb651e7b9ab0d69a1b33b/contracts/src/core/processors/RollupProcessorV2.sol#L686-L700'
  says: the V2 implementation required a rollup provider or an open escape hatch before processRollup, a check V3 removed
  for: [what, notes]
- id: verifier-address
  call: '0xff1f2b4adb9df6fc8eafecdcbf96a2b351680455'
  fn: verifier()(address)
  is: '0xb7baa1420f88b7758e341c93463426a2b7651cfb'
  says: the rollup processor points at Verifier28x32 0xb7baA142
  for: [notes, action]
- id: verifier-key-constant
  source: '0xb7baa1420f88b7758e341c93463426a2b7651cfb'
  file: src/core/verifier/keys/VerificationKey28x32.sol
  line: 8
  has: 'return 0x58ef3faae858309785d95440f2ae3192ad9e3a640d7d078a48f5200acd68dabd;'
  says: the verifier's key is a constant in its verified code
  for: [notes, action]
- id: verifier-not-proxy
  storage: '0xb7baa1420f88b7758e341c93463426a2b7651cfb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the verifier has no EIP-1967 implementation behind it, so its code cannot be replaced by an upgrade
  for: [notes, action]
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
- who: "skylenet:T-01a2610a-5933-7463-b2bb-b92f0f281687, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: processRollup has no provider or escape-hatch gate, a withdrawal pays publicOwner from the proof, and the join-split circuit checks the user's Grumpkin Schnorr signature; no role or upgrade remains."
  claims: "760ae52d23dc2b96f4b8ec60ce528e2e3ade6549578bf4e19e28997996be4553"
related: []
---

## What happens

Aztec Connect pays a withdrawal to the address the user's proof names. The proof proves knowledge of the user's Grumpkin key and its Schnorr signature (or a spending key); the public keys are on chain. A quantum attacker who derives them withdraws the user's notes. Anyone may submit rollups.

## Evidence

- [processRollup](https://etherscan.io/address/0x7d657ddcf7e2a5fd118dc8a6ddc3dc308adc2728#code) checks only the pause flag, and a withdrawal in a verified rollup pays the owner the proof names.
- The [join-split circuit](https://github.com/AztecProtocol/aztec-connect/blob/9374aae687ec5ea01adeb651e7b9ab0d69a1b33b/aztec-connect-cpp/src/rollup/proofs/join_split/join_split_circuit.cpp#L202-L283) needs the account's Grumpkin key and a Schnorr signature by it or a registered spending key over the payee.
- Account and spending public keys are [posted on chain](https://github.com/AztecProtocol/aztec-connect/blob/9374aae687ec5ea01adeb651e7b9ab0d69a1b33b/yarn-project/barretenberg.js/src/offchain_tx_data/offchain_account_data.ts#L25-L30) with each account transaction.

## Reviewer notes

### Mechanism

A variant of this pattern: the signature checked inside the proof is the user's own key, not another chain's validators'. processRollup (RollupProcessorV3 lines 665-677) decodes a rollup, verifies its PLONK proof and, for each withdrawal (proof id 2), pays publicValue of the asset to publicOwner (lines 1203, 1248-1249). It checks no rollup provider and no escape-hatch window, only that the contract is not paused, so anyone may submit a rollup; V2 had that check at lines 686-700 and V3 removed it. Inside the proof, each join-split takes the account's Grumpkin private key as a witness (circuit lines 202-205), and verifies a Schnorr signature by the account key, or by a registered spending key when the notes require one (lines 213-215, 257-283), over a message that includes public_owner (verify_signature.hpp). The account and spending public keys are published in offchain account data, posted to offchainData (line 764) as calldata; note data is encrypted to the account key, so the same key reads the notes. A quantum attacker derives the keys, decrypts a user's notes, signs a withdrawal to its own address and submits the rollup; the honest proof of that forged signature verifies, and a post-quantum proof system would not stop it.

### Checks

- eth_getCode at block 26,601,000: 2,739 bytes
- EIP-1967 implementation slot at block 26,601,000: 0x7d657ddcf7e2a5fd118dc8a6ddc3dc308adc2728
- EIP-1967 admin slot at block 26,601,000: 0xc5b735d05c26579b701be9bed253bb588503b26b
- Sourcify/Blockscout for 0xff1f2b4adb9df6fc8eafecdcbf96a2b351680455: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x7d657ddcf7e2a5fd118dc8a6ddc3dc308adc2728: verified, name RollupProcessorV3
- value at block 26,601,000: 0.00 ETH + 1 priced token = $0
- Roles: the contract's RoleGranted history lists holders 0xa173bddf, 0xe298a769, 0x23f80081, 0x68a36aa8 (lister) and 0x62415c92 (resume); hasRole is false for every admin, owner and emergency holder at the block; five RoleRevoked events at block 19,768,410 (the default admin renounced its own role). No _setRoleAdmin in the source, so every role's admin is the default admin.
- Upgrade: the EIP-1967 admin is ProxyAdmin 0xc5b735d0, whose owner() is zero.
- Escape hatch: delayBeforeEscapeHatch is 2^32-1, so getEscapeHatchStatus() is (false, 360) at the block; V2 required a provider or an open window (V2 lines 686-700), V3 reads neither.
- Verifier: 0xb7baA142 is a Verifier28x32 with no EIP-1967 slot and the key 0x58ef3faa... as a constant; setVerifier needs OWNER_ROLE, which no address holds.
- The circuit source is AztecProtocol/aztec-connect at 9374aae6 (its last commit); no tag ties it to the deployed verification key.
- Ruled out of this card: deposits approve with secp256k1 ECDSA (validateShieldSignatureUnpacked), a different issue.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26601000.
- 2026-12-10: judgment written for issue #1275.
