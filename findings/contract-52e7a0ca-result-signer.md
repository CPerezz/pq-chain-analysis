---
id: contract-52e7a0ca-result-signer
format: 2
title: Fhenix task manager trusts one ECDSA key to publish decryption results
status: confirmed
severity: MEDIUM
justification: Results other contracts act on rest on one forgeable key; changing the check needs an upgrade by the upgrader
  role.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x52e7a0caf234b266bcfaa6aa933a412fde58432a'
  name: "TaskManager"
  project: fhenix
  label:
  code: verified
  code_url: https://etherscan.io/address/0x52e7a0caf234b266bcfaa6aa933a412fde58432a#code
  proxy_of: '0x2f7f5e905e2322b930ffccddff5628ebe8b3b273'
  copies: 1
  family:
  upgradeable: 'yes'
  admin: '0x8e592df9dc0068b2fc9faffd0ec8a84a0db48733'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the result check to a post-quantum or threshold scheme; rotating the signer key does not remove the exposure.
evidence_level: source
checks:
- id: impl
  storage: '0x52e7a0caf234b266bcfaa6aa933a412fde58432a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x2f7f5e905e2322b930ffccddff5628ebe8b3b273'
  says: the EIP-1967 implementation slot points at the decompiled code
  for:
  - what
- id: same-code
  bytecode: '0x2f7f5e905e2322b930ffccddff5628ebe8b3b273'
  has: 60806040526004361015610011575f80fd5b5f3560e01c806301ffc9a7146104cf578063022d63fb146104ca5780630aa6220b146104c55780630d8e6e2c146104c057806318683701146104bb5780631888debd146104b6578063248a9ca3146104b15780632605ab9f146104ac57806326594a0c146104a7578063277e7776146104a2578063293f34441461049d5780632f2770db146104985780632f2ff15d1461049357806334ef1e5a1461048e57806336568abe14610489578063392e53cd146104845780
  says: the live implementation starts with the same 200 bytes as the verified TaskManager
  for:
  - what
  - notes
- id: same-code-v
  bytecode: '0x1677c40ae46d0fb8f2684a3fec8891c398911d19'
  has: 60806040526004361015610011575f80fd5b5f3560e01c806301ffc9a7146104cf578063022d63fb146104ca5780630aa6220b146104c55780630d8e6e2c146104c057806318683701146104bb5780631888debd146104b6578063248a9ca3146104b15780632605ab9f146104ac57806326594a0c146104a7578063277e7776146104a2578063293f34441461049d5780632f2770db146104985780632f2ff15d1461049357806334ef1e5a1461048e57806336568abe14610489578063392e53cd146104845780
  says: the verified TaskManager starts with those 200 bytes
  for:
  - notes
- id: lib
  bytecode: '0x2f7f5e905e2322b930ffccddff5628ebe8b3b273'
  has: 57438f655edf30fcc56819e53ffec2e671005d3a
  says: the live implementation links TaskManagerLib at 0x57438f65
  for:
  - what
- id: recover
  source: '0x1677c40ae46d0fb8f2684a3fec8891c398911d19'
  file: TaskManagerLib.sol
  line: 340
  has: ECDSA.tryRecover(messageHash, signature)
  says: a decrypt result is checked by ECDSA recovery
  for:
  - what
  - evidence-1
- id: compare
  source: '0x1677c40ae46d0fb8f2684a3fec8891c398911d19'
  file: TaskManagerLib.sol
  line: 346
  has: if (recovered != decryptResultSigner) {
  says: the recovered address must be the one stored decrypt signer
  for:
  - what
  - evidence-1
  - justification
- id: publish
  source: '0x1677c40ae46d0fb8f2684a3fec8891c398911d19'
  file: TaskManager.sol
  lines:
  - 338
  - 339
  has: _verifyDecryptResult(ctHash, result, signature, true); plaintextsStorage.storeResult(ctHash, result);
  says: a result that passes is stored as the plaintext of the handle
  for:
  - what
  - evidence-1
  - justification
- id: inputs
  source: '0x1677c40ae46d0fb8f2684a3fec8891c398911d19'
  file: TaskManagerLib.sol
  line: 483
  has: address signer = ECDSA.recover(batchHash, signature);
  says: encrypted inputs are admitted on one ECDSA signature too
  for:
  - what
- id: inputs-signer
  source: '0x1677c40ae46d0fb8f2684a3fec8891c398911d19'
  file: TaskManagerLib.sol
  line: 423
  has: if (signer != verifierSigner) {
  says: that signature must come from the stored verifier signer
  for:
  - what
- id: upgrade
  source: '0x1677c40ae46d0fb8f2684a3fec8891c398911d19'
  file: TaskManager.sol
  lines:
  - 161
  - 163
  has: onlyRole(UPGRADER_ROLE)
  says: upgrades are authorised by the upgrader role
  for:
  - justification
  - action
  - evidence-2
- id: setter
  source: '0x1677c40ae46d0fb8f2684a3fec8891c398911d19'
  file: TaskManager.sol
  line: 514
  has: function setDecryptResultSigner(address signer) external onlyRole(DECRYPT_SIGNER_MANAGER_ROLE)
  says: a role can replace the decrypt signer, by another ECDSA key
  for:
  - action
  - evidence-2
- id: live
  logs: '0x52e7a0caf234b266bcfaa6aa933a412fde58432a'
  topic: '0x023b156100bf14eedc41deb8cef114c1fce662c306697f3bfaf3dbca58130bf7'
  from: 26543000
  to: 26590000
  min: 5
  says: decryption results were published through the proxy before the block
  for:
  - what
  - justification
- id: team
  source: '0x1677c40ae46d0fb8f2684a3fec8891c398911d19'
  file: contracts/TaskManager.sol
  line: 12
  has: '@fhenixprotocol/cofhe-contracts/ICofhe.sol'
  says: the task manager's verified source imports Fhenix's CoFHE contracts
  for:
  - project
- id: impl-uups
  call: '0x2f7f5e905e2322b930ffccddff5628ebe8b3b273'
  fn: proxiableUUID()(bytes32)
  is: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  says: the implementation answers proxiableUUID with the implementation slot, so it is UUPS
  for:
  - justification
  - action
- id: decrypt-signer
  call: '0x52e7a0caf234b266bcfaa6aa933a412fde58432a'
  fn: decryptResultSigner()(address)
  is: '0x180c7400419de6e181570d0457bfe5d788e1c0dc'
  says: the stored decrypt signer at the block
  for:
  - what
  - justification
- id: decrypt-signer-code
  code: '0x180c7400419de6e181570d0457bfe5d788e1c0dc'
  is: empty
  says: the decrypt signer has no code, so it signs with ECDSA
  for:
  - what
- id: verifier-signer
  call: '0x52e7a0caf234b266bcfaa6aa933a412fde58432a'
  fn: verifierSigner()(address)
  is: '0x8fd316394f6b56e6dd1dc5a0296dc5e2b64d2302'
  says: the stored verifier signer at the block
  for:
  - what
- id: verifier-signer-code
  code: '0x8fd316394f6b56e6dd1dc5a0296dc5e2b64d2302'
  is: empty
  says: the verifier signer has no code either
  for:
  - what
- id: upgrader
  call: '0x52e7a0caf234b266bcfaa6aa933a412fde58432a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0x8e592df9dc0068b2fc9faffd0ec8a84a0db48733'
  is: true
  says: the owner holds UPGRADER_ROLE, so the upgrade path is reachable
  for:
  - action
  - justification
- id: upgrader-safe
  call: '0x8e592df9dc0068b2fc9faffd0ec8a84a0db48733'
  fn: getThreshold()(uint256)
  is: 3
  says: the upgrader is a Safe that needs three signatures of its seven owners
  for:
  - action
  - justification
sources:
- who: parithosh:01a25a43-beea
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TaskManagerLib.sol:340-346 recover and compare the decrypt signer, neither signer has code, and the owner Safe holds UPGRADER_ROLE with a threshold of 3."
  claims: "420e2e7066bbc14bc98e924bc0539a9ba9841a94df851ca2288032aa743b5f9c"
related: []
---

## What happens

The task manager of the Fhenix encrypted-compute network stores decrypted results that other contracts read and act on. A result counts if one stored key signed it, checked with ECDSA. A quantum computer that recovers that key could publish any plaintext for any encrypted value.

## Evidence

- TaskManagerLib [lines 340-346](https://etherscan.io/address/0x1677c40ae46d0fb8f2684a3fec8891c398911d19#code) recover the signer and require the stored decrypt signer; publishDecryptResult then stores the result.
- Upgrades are authorised by the upgrader role ([TaskManager](https://etherscan.io/address/0x1677c40ae46d0fb8f2684a3fec8891c398911d19#code) lines 161-163); the signer setter only swaps one ECDSA key.

## Reviewer notes

### Mechanism

Proxy 0x52e7a0ca delegates to 0x2f7f5e90, which has the same code as the verified TaskManager at 0x1677c40a except its own address as immutable (both link TaskManagerLib 0x57438f65). publishDecryptResult (TaskManager.sol 333-342) calls _verifyDecryptResult, which returns true when decryptResultSigner is zero and otherwise requires an ECDSA recovery of the result hash to equal it, then stores the plaintext. batchVerifyInputs admits encrypted inputs on one ECDSA signature by verifierSigner. No ERC-1271 path for either key. The task manager holds no value; the value is in contracts that read its results (confidential tokens and the like).

### Checks

- eth_getCode at block 26,590,000: 170 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x2f7f5e905e2322b930ffccddff5628ebe8b3b273
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: 0x8e592df9dc0068b2fc9faffd0ec8a84a0db48733
- Sourcify/Blockscout for 0x52e7a0caf234b266bcfaa6aa933a412fde58432a: verified, name ERC1155CollectionProxy
- Sourcify/Blockscout for 0x2f7f5e905e2322b930ffccddff5628ebe8b3b273: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- The live implementation and 0x1677c40a differ in 40 bytes, all at the immutable self address (compared from Blockscout bytecode).
- DecryptionResult logs: 5 between blocks 26,543,463 and 26,584,422 (Blockscout).
- The decrypt signer 0x180c7400 and the verifier signer 0x8fd31639 have no code and no transaction of their own.
- Which contracts read the stored results, and what they hold, is not readable from this address; the task manager holds nothing and the rating follows the fix (an upgrade by the three-of-seven Safe that holds UPGRADER_ROLE), not the amount.
- Ruled out an ERC-1271 path for either signer: the library compares the recovered address only.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment written from decompiled code, disassembly and Blockscout reads for issue #562.
- 2026-12-10: checked again and confirmed for issue #961, every check re-run at block 26,590,000.
