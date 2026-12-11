---
id: kernel-0a1c6b78-ecdsa-beside-falcon
format: 2
title: This Kernel account still accepts its owner's ECDSA key beside Falcon
status: confirmed
severity: LOW
justification: The owner's ECDSA key alone still approves operations; one setting by the account, its Falcon key approved, ends it.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x0a1c6b7863090bab1b9af0d42a376195eee6aa64"
  name: "Kernel"
  project:
  label:
  code: verified
  code_url: https://sourcify.dev/#/lookup/0xd6cedde84be40893d153be9d467cd6ad37875b28
  proxy_of: "0xd6cedde84be40893d153be9d467cd6ad37875b28"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Switch the ECDSA scheme off from the account (setSchemeAllowList(0, false) or atomicUpgradeToPQ), keeping its Falcon-and-ECDSA scheme.
evidence_level: source
checks:
- id: ecdsa-allowed
  call: '0x78fdede8bdfdb477c486c41ca2f15d2c7438bcb5'
  fn: isSchemeAllowed(address,uint256)(bool)
  args:
  - '0x0a1c6b7863090bab1b9af0d42a376195eee6aa64'
  - 0
  is: true
  says: the validator allows the plain ECDSA scheme (0) for this account
  for:
  - what
  - evidence-2
  - justification
- id: hybrid-allowed
  call: '0x78fdede8bdfdb477c486c41ca2f15d2c7438bcb5'
  fn: isSchemeAllowed(address,uint256)(bool)
  args:
  - '0x0a1c6b7863090bab1b9af0d42a376195eee6aa64'
  - 2
  is: true
  says: the validator also allows the Falcon-and-ECDSA scheme (2) for this account
  for:
  - what
  - evidence-2
- id: ecdsa-global
  call: '0x1761ed801dd7a8aa00117a5fa180dd12ff3bbb1c'
  fn: isSchemeAllowed(uint256)(bool)
  args:
  - 0
  is: true
  says: the shared signature verifier also allows the ECDSA scheme globally
  for:
  - what
  - notes
- id: ecdsa-core
  call: '0x1761ed801dd7a8aa00117a5fa180dd12ff3bbb1c'
  fn: verifiers(uint256)(address)
  args:
  - 0
  is: '0x5fd3971775bf216c5b9a83ea5d42ec2949477dd4'
  says: scheme 0 is checked by the EcdsaVerifier contract
  for:
  - notes
- id: ecdsa-recover
  source: '0x5fd3971775bf216c5b9a83ea5d42ec2949477dd4'
  file: contracts/verifiers/EcdsaVerifier.sol
  line: 27
  has: address recovered = ECDSA.recover(hash, signature);
  says: the ECDSA scheme recovers the signer with secp256k1 and compares it with the expected owner
  for:
  - what
  - notes
- id: owner
  call: '0x78fdede8bdfdb477c486c41ca2f15d2c7438bcb5'
  fn: getOwner(address)(address)
  args:
  - '0x0a1c6b7863090bab1b9af0d42a376195eee6aa64'
  is: '0x620447bbefbcc6c801428f584f3cb0c1d81f3703'
  says: the validator stores 0x620447bb as this account's owner
  for:
  - what
  - evidence-3
- id: owner-code
  code: '0x620447bbefbcc6c801428f584f3cb0c1d81f3703'
  is: empty
  says: the owner is a plain account with no code, so its key is a secp256k1 key
  for:
  - what
  - evidence-3
- id: root-validator
  call: '0x0a1c6b7863090bab1b9af0d42a376195eee6aa64'
  fn: rootValidator()(bytes21)
  is: '0x0178fdede8bdfdb477c486c41ca2f15d2c7438bcb5'
  says: the account's root validator is the Tectonic validator at 0x78fdede8
  for:
  - what
  - notes
- id: ecdsa-branch
  source: '0x346cdc35d7d78eb406c98530fe2fb846ab794426'
  file: contracts/modules/TectonicValidator.sol
  line: 307
  has: if (schemeId == ECDSA_SCHEME_ID) {
  says: the validator has a plain ECDSA branch, chosen by the scheme id inside the signature
  for:
  - what
  - evidence-1
  - justification
- id: scheme-gate
  source: '0x346cdc35d7d78eb406c98530fe2fb846ab794426'
  file: contracts/modules/TectonicValidator.sol
  line: 299
  has: if (!isSchemeAllowed(smartAccount, schemeId)) {
  says: the only gate on a scheme is the account's own allow list
  for:
  - evidence-1
  - action
- id: owner-hint
  source: '0x346cdc35d7d78eb406c98530fe2fb846ab794426'
  file: contracts/modules/TectonicValidator.sol
  line: 146
  has: address owner = getOwner(msg.sender);
  says: validateUserOp checks the ECDSA scheme against the account's stored owner
  for:
  - evidence-1
  - what
- id: upgrade-off
  source: '0x346cdc35d7d78eb406c98530fe2fb846ab794426'
  file: contracts/modules/TectonicValidator.sol
  line: 275
  has: _setSchemeAllowList(msg.sender, ECDSA_SCHEME_ID, false);
  says: atomicUpgradeToPQ, called by the account, switches the ECDSA scheme off
  for:
  - action
- id: allowlist-setter
  source: '0x346cdc35d7d78eb406c98530fe2fb846ab794426'
  file: contracts/modules/TectonicValidator.sol
  line: 362
  has: function setSchemeAllowList(uint256 schemeId, bool allowed) external virtual {
  says: the account can also switch a scheme off directly
  for:
  - action
- id: first-op
  tx: '0x2b4a4dc529f4ee2420cf2a47f40183ab481af6b9e5e61fbabcdc864a078aec82'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: the account's first operation went through EntryPoint v0.7 and succeeded
  for:
  - evidence-3
  - notes
- id: first-op-hash
  logs: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - '0xaf9c620256c469e1bc508748b3b25ae875e2324cd76ffee3117def44afc511a3'
  - '0x0000000000000000000000000a1c6b7863090bab1b9af0d42a376195eee6aa64'
  from: 24685984
  to: 24685984
  count: 1
  says: that operation of this account has the hash 0xaf9c6202
  for:
  - evidence-3
  - notes
- id: owner-signed
  call: '0x0000000000000000000000000000000000000001'
  data: '0xaf9c620256c469e1bc508748b3b25ae875e2324cd76ffee3117def44afc511a3000000000000000000000000000000000000000000000000000000000000001c3150c0829e1242f00192bc9a20f170f12dbfd650a1eb20e0700c1059d6ea074067c3baf4e555c36c4ba99662793d98f591015acbe1b72b6d35499f6938f5ca78'
  is: '0x000000000000000000000000620447bbefbcc6c801428f584f3cb0c1d81f3703'
  says: the signature that operation carried recovers the owner, so the owner's public key is public
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: owner-no-tx
  nonce: '0x620447bbefbcc6c801428f584f3cb0c1d81f3703'
  is: 0
  says: the owner has sent no transaction of its own
  for:
  - notes
- id: falcon-key
  call: '0x78fdede8bdfdb477c486c41ca2f15d2c7438bcb5'
  fn: isKeyApproved(address,uint256,bytes32)(bool)
  args:
  - '0x0a1c6b7863090bab1b9af0d42a376195eee6aa64'
  - 2
  - '0x8d9f5a6678be7d691d6285202d4a7bfcebfdc4cd1a2637ec55f5b63c16bb7c84'
  is: true
  says: the account's Falcon-and-ECDSA key is approved, so the account keeps a scheme once ECDSA is off
  for:
  - action
  - justification
- id: erc1271-path
  source: '0x346cdc35d7d78eb406c98530fe2fb846ab794426'
  file: contracts/modules/TectonicValidator.sol
  line: 176
  has: (bool valid,) = validatorSignatureVerifier(msg.sender, hash, signature, ownerIdentifier);
  says: the account's ERC-1271 signatures go through the same scheme check
  for:
  - notes
- id: no-bypass
  call: '0x78fdede8bdfdb477c486c41ca2f15d2c7438bcb5'
  fn: isBypassAllowListEnabled(address)(bool)
  args:
  - '0x0a1c6b7863090bab1b9af0d42a376195eee6aa64'
  is: false
  says: the account follows the shared verifier's global allow list
  for:
  - notes
- id: global-off
  source: '0xe3484e0277791812a81d69c271b19c2284d24f5d'
  file: contracts/core/SignatureVerifier.sol
  line: 75
  has: function disableEcdsa() external onlyOwner {
  says: the shared verifier's owner can switch ECDSA off for every account that follows the global allow list
  for:
  - notes
- id: verifier-owner
  call: '0x1761ed801dd7a8aa00117a5fa180dd12ff3bbb1c'
  fn: owner()(address)
  is: '0xd2b884d157138c115c9adea0957202564f4309b8'
  says: the shared verifier's owner is the account 0xd2b884d1
  for:
  - notes
- id: validator-proxyadmin
  storage: '0x78fdede8bdfdb477c486c41ca2f15d2c7438bcb5'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000008af3c8a0bff7a4ef847bf4d3e3c68e943f43dc59'
  says: the validator proxy's admin is the ProxyAdmin 0x8af3c8a0
  for:
  - notes
- id: verifier-proxyadmin
  storage: '0x1761ed801dd7a8aa00117a5fa180dd12ff3bbb1c'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000006e826920df6922861dbd82af64db33cb41404d0'
  says: the shared verifier proxy's admin is the ProxyAdmin 0x06e82692
  for:
  - notes
- id: validator-proxyadmin-owner
  call: '0x8af3c8a0bff7a4ef847bf4d3e3c68e943f43dc59'
  fn: owner()(address)
  is: '0xd2b884d157138c115c9adea0957202564f4309b8'
  says: the validator's ProxyAdmin is owned by the same account 0xd2b884d1
  for:
  - notes
- id: verifier-proxyadmin-owner
  call: '0x06e826920df6922861dbd82af64db33cb41404d0'
  fn: owner()(address)
  is: '0xd2b884d157138c115c9adea0957202564f4309b8'
  says: the shared verifier's ProxyAdmin is owned by the same account 0xd2b884d1
  for:
  - notes
- id: upgrade-key-used
  nonce: '0xd2b884d157138c115c9adea0957202564f4309b8'
  min: 1
  says: that account has sent transactions, so its public key is on chain
  for:
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-08
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257ad, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isSchemeAllowed is true for ECDSA (0) and Falcon+ECDSA (2); TectonicValidator.sol:299-307 accepts scheme 0 against the EOA owner 0x620447bb, whose key signed the first op"
  claims: "d552445005c617d71c2998bd93b7a4b61d3a43e2081f6857b1b037040382ef88"
- who: "skylenet:T-01a26047-4b23-77e1-8498-a99fa98a3df9, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check holds on the node: isSchemeAllowed is true for schemes 0 and 2, TectonicValidator accepts scheme 0 against the plain-address owner, whose key signed the first operation"
  claims: "22bf75008b9a3def0d6ba0972f51d71c38f30a1629b5864f0dc94e95fb79a701"
related: []
---

## What happens

This smart account approves operations through a validator that takes a Falcon-and-ECDSA signature, but its plain ECDSA scheme is still switched on. The owner's ECDSA key alone still approves any operation, so a quantum attacker with that key controls the account although it looks migrated.

## Evidence

- The [validator](https://etherscan.io/address/0x346cdc35d7d78eb406c98530fe2fb846ab794426#code) checks a plain ECDSA signature against the account's owner whenever the account allows that scheme.
- The validator's [isSchemeAllowed](https://etherscan.io/address/0x78fdede8bdfdb477c486c41ca2f15d2c7438bcb5#readProxyContract) is true for this account for the ECDSA scheme and for the Falcon-and-ECDSA scheme.
- The account's [first operation](https://etherscan.io/tx/0x2b4a4dc529f4ee2420cf2a47f40183ab481af6b9e5e61fbabcdc864a078aec82) was approved by its owner's ECDSA key alone, a plain address with no code; that signature reveals the key's public key.

## Reviewer notes

### Mechanism

The account is a Kernel v3.3 proxy whose root validator is the TectonicValidator proxy 0x78fdede8. validatorSignatureVerifier (lines 287-360) reads the scheme id from the signature and refuses a scheme only when the account's allow list has it off (line 299). For scheme 0 (line 307) it asks the shared SignatureVerifier 0x1761ed80 to check against the stored owner (line 146), and its scheme-0 contract EcdsaVerifier recovers with secp256k1 (line 27). So an operation, or an ERC-1271 signature (line 176), signed by the owner's ECDSA key alone validates. Scheme 2 (Falcon with ECDSA; its approved key is the owner's address followed by a Falcon key) is also allowed. setSchemeAllowList(0, false) (line 362) or atomicUpgradeToPQ (line 264), called by the account, turns scheme 0 off, as the sibling account 0x9d814f26 did.

### Checks

- Found from XATU traces: the account is one of two contracts whose validation reached the Falcon verifier 0xe7581500 (five transactions, blocks 24,685,371 to 24,758,438). Scheme state read with eth_call at block 26,588,000.
- Traced (debug_traceTransaction): the account's eight operations, all on 2026-03-18. The first seven were approved by EcdsaVerifier alone; the last (0xf28349c7) by scheme 2, whose verifier recovered the owner and ran the Falcon verifier. The first one's signature recovers the owner, so its public key is public although the owner has sent no transaction.
- Ruled out: no other validator is installed on the account (its own logs show only the root validator being set at block 24,685,984).
- Ruled out: the sibling account 0x9d814f26 has scheme 0 off and only scheme 2, whose verifier runs both ecrecover and Falcon; it is not filed.
- Upgrade keys: the ProxyAdmins of the validator (0x8af3c8a0) and of the shared verifier (0x06e82692), and the shared verifier itself, belong to the account 0xd2b884d1, which has sent transactions. A ProxyAdmin checks its caller, not a signature, so that is not this card's issue (the lead, on #207). The same owner can also switch ECDSA off for every account that follows the global allow list (disableEcdsa), which this account does: a second fix by one setting.
- Team: the verified source names its contracts Tectonic; no team is named there or on chain, so `project` stays empty.

### History

- 2026-12-08: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-08: judgment written for issue #207.
- 2026-12-09: confirmed by CPerezz:01a257ad (task #229); re-rated LOW from MEDIUM at step 3: the fix is one setting the account changes, and its Falcon-and-ECDSA key is already approved.
- 2026-12-10: code_url points at the implementation's Sourcify page, where its verified source is; Etherscan has no source for the proxy (task #1249).
