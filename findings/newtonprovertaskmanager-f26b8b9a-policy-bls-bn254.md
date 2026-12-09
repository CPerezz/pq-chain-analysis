---
id: newtonprovertaskmanager-f26b8b9a-policy-bls-bn254
format: 2
title: Newton policy approvals rely on BN254 BLS quorums
status: confirmed
severity: LOW
justification: Quantum forgery could defeat the policy check; the owner Safe can replace the signature handler by changing a setting.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xf26b8b9a8de7ec35635e8175613701cf155a7528"
  name: "NewtonProverTaskManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf26b8b9a8de7ec35635e8175613701cf155a7528#code
  proxy_of: "0xe82f28a0c197400cf5ef9bbaba52239081e3780e"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x7b0c220b870bcf9a1f76ba76ca69f9cfe303162e"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Point the task manager at a post-quantum attestation verifier with updateTaskResponseHandler, or upgrade it.
evidence_level: source
checks:
- id: direct
  source: "0xe82f28a0c197400cf5ef9bbaba52239081e3780e"
  file: src/NewtonProverTaskManagerShared.sol
  line: 296
  has: ".validateAttestationDirect(msg.sender, task, taskResponse, signatureData);"
  says: validateAttestationDirect hands the caller's task, response and signature to the attestation validator
  for: [what, evidence-1]
- id: validator
  call: "0xf26b8b9a8de7ec35635e8175613701cf155a7528"
  fn: attestationValidator()(address)
  is: "0xb679e939410a4f490d328a41b49453160eaf5e2e"
  says: the attestation validator this task manager uses
  for: [what, notes]
- id: validator-impl
  storage: "0xb679e939410a4f490d328a41b49453160eaf5e2e"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x271c2dfe72543263b4e5ee434fc2abd677a8c6d9"
  says: the validator is a proxy whose implementation is the verified AttestationValidator read below
  for: [notes]
- id: validator-verify
  source: "0x271c2dfe72543263b4e5ee434fc2abd677a8c6d9"
  file: src/middlewares/AttestationValidator.sol
  line: 346
  has: ".verifyTaskResponse(task, taskResponse, signatureData);"
  says: on the direct path the validator has the task response handler check the response's signature
  for: [what, evidence-1]
- id: validator-decision
  source: "0x271c2dfe72543263b4e5ee434fc2abd677a8c6d9"
  file: src/middlewares/AttestationValidator.sol
  line: 372
  has: "bool decision = taskResponse.allowed;"
  says: once the signature passes, the decision returned is the one written in the signed response
  for: [what, evidence-1]
- id: handler
  call: "0xf26b8b9a8de7ec35635e8175613701cf155a7528"
  fn: taskResponseHandler()(address)
  is: "0x9bab9886303b06c0ac9cf4b0010469efe79d9afe"
  says: the contract that checks response signatures
  for: [what, evidence-1, notes]
- id: attestation-unpaused
  call: "0xf26b8b9a8de7ec35635e8175613701cf155a7528"
  fn: paused(uint8)(bool)
  args: [3]
  is: false
  says: the attestation pause flag is off
  for: [what, notes]
- id: handler-bls
  source: "0x9bab9886303b06c0ac9cf4b0010469efe79d9afe"
  file: src/middlewares/SourceTaskResponseHandler.sol
  line: 58
  has: "this.checkSignatures"
  says: the handler verifies the response with EigenLayer's BLSSignatureChecker.checkSignatures
  for: [what, evidence-1, justification]
- id: handler-pairing
  source: "0x9bab9886303b06c0ac9cf4b0010469efe79d9afe"
  file: lib/eigenlayer-middleware/src/BLSSignatureChecker.sol
  line: 216
  has: "BN254.safePairing("
  says: the aggregate signature is checked against the signers' aggregate BN254 key with a pairing
  for: [what, evidence-1, justification]
- id: handler-valid
  source: "0x9bab9886303b06c0ac9cf4b0010469efe79d9afe"
  file: lib/eigenlayer-middleware/src/BLSSignatureChecker.sol
  line: 182
  has: "require(signatureIsValid, InvalidBLSSignature());"
  says: a response passes when the pairing check reports the aggregate signature valid
  for: [what, evidence-1]
- id: hook-tm
  call: "0x6155e39835451b1105e1a5758f21d39083a12aa0"
  fn: getNewtonPolicyTaskManager()(address)
  is: "0xf26b8b9a8de7ec35635e8175613701cf155a7528"
  says: the sanctions hook asks this task manager for its approvals
  for: [evidence-2]
- id: hook-registered
  call: "0x9445404e83ef6349cd11fa7645b2dcb7629a940f"
  fn: isRegisteredClient(address)(bool)
  args: ["0x6155e39835451b1105e1a5758f21d39083a12aa0"]
  is: true
  says: the hook is an active client in Newton's policy client registry
  for: [evidence-2, notes]
- id: hook-direct
  source: "0x6155e39835451b1105e1a5758f21d39083a12aa0"
  file: src/NewtonSanctionsHook.sol
  line: 492
  has: "allowed = taskManager.validateAttestationDirect(task, response, signatureData);"
  says: the hook takes a task, response and signature from the caller's hook data and asks the task manager to validate them
  for: [evidence-2, what]
- id: hook-denied
  source: "0x6155e39835451b1105e1a5758f21d39083a12aa0"
  file: src/NewtonSanctionsHook.sol
  line: 505
  has: "if (!allowed) revert PolicyDenied(taskId);"
  says: a liquidity action goes through only when the task manager approves it
  for: [evidence-2]
- id: hook-actions
  source: "0x6155e39835451b1105e1a5758f21d39083a12aa0"
  file: src/NewtonSanctionsHook.sol
  lines: [343, 373]
  has: "Action.RemoveLiquidity,"
  says: beforeAddLiquidity and beforeRemoveLiquidity both run the approval check
  for: [evidence-2, justification]
- id: hook-screen
  source: "0x6155e39835451b1105e1a5758f21d39083a12aa0"
  file: src/NewtonSanctionsHook.sol
  line: 475
  has: "actor = _screenOnchain(sender, true);"
  says: the hook also screens the acting wallet and the transaction's origin against an on-chain sanctions list
  for: [evidence-2, justification]
- id: hook-own
  source: "0x6155e39835451b1105e1a5758f21d39083a12aa0"
  file: src/NewtonSanctionsHook.sol
  line: 525
  has: "if (intent.from != actor) revert ActorMismatch(actor, intent.from);"
  says: an approval only covers an action by the wallet that signed the intent, on its own liquidity
  for: [justification]
- id: hook-used
  logs: "0x6155e39835451b1105e1a5758f21d39083a12aa0"
  topic: "0xaf68f39c22867074da3ceccb1bd96883574fd64610a33013b593d1bfba65aadc"
  from: 26393183
  to: 26403182
  min: 4
  says: the hook authorized liquidity actions after it was registered
  for: [notes]
- id: set-handler
  source: "0xe82f28a0c197400cf5ef9bbaba52239081e3780e"
  file: src/NewtonProverTaskManagerShared.sol
  lines: [225, 227]
  has: ") external onlyOwner {"
  says: updateTaskResponseHandler lets the owner replace the contract that checks signatures
  for: [justification, action, evidence-3]
- id: owner
  call: "0xf26b8b9a8de7ec35635e8175613701cf155a7528"
  fn: owner()(address)
  is: "0x44147c45abcf7fb49874ccb0eaa56842b37ae7a2"
  says: the task manager's owner
  for: [justification, action, evidence-3]
- id: admin-owner
  call: "0x7b0c220b870bcf9a1f76ba76ca69f9cfe303162e"
  fn: owner()(address)
  is: "0x44147c45abcf7fb49874ccb0eaa56842b37ae7a2"
  says: the same address owns the proxy admin that can upgrade the task manager
  for: [action, evidence-3]
- id: owner-safe
  call: "0x44147c45abcf7fb49874ccb0eaa56842b37ae7a2"
  fn: getThreshold()(uint256)
  is: 1
  says: the owner is a Safe that needs one signature
  for: [notes]
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a85-8c20, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OpenAI (GPT): The unpaused attestation path checks BN254 BLS through an owner-replaceable handler, and the registered hook uses its decisions."
  claims: "7e2dea90d9058338cc688ba7b5e0f93b425bbe2b5390dc3c1d58981c9deff126"
related: []
---

## What happens

Newton's task manager checks BN254 BLS quorum signatures on policy decisions. A quantum computer could recover enough
operator keys to produce approvals the policy would refuse. The sanctions hook that uses those approvals still
checks the wallet's intent and the on-chain sanctions list.

## Evidence

- [validateAttestationDirect](https://etherscan.io/address/0xe82f28a0c197400cf5ef9bbaba52239081e3780e#code) returns a
  response's decision once its BN254 BLS quorum signature passes a pairing check.
- A Uniswap v4 [sanctions hook](https://etherscan.io/address/0x6155e39835451b1105e1a5758f21d39083a12aa0#code) admits
  liquidity deposits and withdrawals on this approval and also screens wallets on chain.
- The [owner](https://etherscan.io/address/0x44147c45abcf7fb49874ccb0eaa56842b37ae7a2) can replace the contract that
  checks the signature, and upgrade the task manager.

## Reviewer notes

### Mechanism

validateAttestationDirect (NewtonProverTaskManagerShared.sol 283-297) calls AttestationValidator.validateAttestationDirect
with the caller as policy client. On the optimistic path (AttestationValidator.sol 301-372) no on-chain task is needed:
after sanity checks it calls the task response handler's verifyTaskResponse (line 346) and returns
taskResponse.allowed (line 372). SourceTaskResponseHandler 0x9bab…9afe passes this.checkSignatures to
OperatorVerifierLib; BLSSignatureChecker builds the signers' aggregate key from the registered BN254 keys and checks
it with BN254.safePairing (line 216). A CRQC recovers those secret keys from the public keys. Regular-path
attestations come from respondToTask, which only the task generator may call.

NewtonSanctionsHook 0x6155…2aa0 calls validateAttestationDirect or validateAttestation for beforeAddLiquidity and
beforeRemoveLiquidity. The intent must come from the acting wallet (line 525) and carry its signature, and the wallet
and tx.origin are screened against an on-chain sanctions oracle (line 475). A forged approval defeats the Newton
policy check for that liquidity action. It does not replace the intent or the sanctions checks.

The validator reads the signature handler address from the task manager. Its owner can set a new handler through
updateTaskResponseHandler, so step 3 gives LOW: one operator changes a setting. The owner also owns the task
manager's ProxyAdmin.

### Checks

- At block 26,588,000 the registry lists the sanctions hook as a client and the hook points to this task manager.
- The hook authorized liquidity actions after registration. This card makes no claim about other clients' funds.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written from the verified source of the task manager, validator, handler and hook.
