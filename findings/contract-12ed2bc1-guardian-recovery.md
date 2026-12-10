---
id: contract-12ed2bc1-guardian-recovery
format: 2
title: Loopring wallet's sole guardian is a shared ECDSA-keyed contract
status: confirmed
severity: MEDIUM
justification: The owner can remove the shared guardian and move funds directly; fixable without a protocol change.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x12ed2bc1192ddbcc57dfc17e6ab250a2221e226d"
  name:
  project:
  label:
  code: bytecode
  code_url: https://sourcify.dev/#/lookup/0x5fc8a17dded0a4da0f9a1e44e6c26f80aa514145
  proxy_of: "0xa8280e16647767782fa313ddac9837ba217fe15b"
  copies: 37540
  family: "0xb717380f5c9a74d593369fc6cef2762a8f31b2801cf341b973dad0f8af7b8da3"
  upgradeable: "yes"
  admin:
value:
  usd: 13283
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Remove OfficialGuardian with removeGuardian and add a post-quantum guardian; migrating the owner alone
  does not protect this wallet.
evidence_level: source
checks:
- id: mastercopy
  storage: "0x12ed2bc1192ddbcc57dfc17e6ab250a2221e226d"
  slot: 0
  is: "0xa8280e16647767782fa313ddac9837ba217fe15b"
  says: the wallet proxy's masterCopy slot names the current logic contract it delegates every call to
  for: [proxy_of, upgradeable, what]
- id: owner-call
  call: "0x12ed2bc1192ddbcc57dfc17e6ab250a2221e226d"
  fn: wallet()(address,uint64,uint256,bool,address,uint32,uint64)
  is: ["0xcc764808f42ab6cb905b7b247c4a067540535fd5", "1655557512", "1678800578048", false, "0x0000000000000000000000000000000000000000", "0", "1668346235"]
  says: the wallet's owner is 0xcc764808f42ab6cb905b7b247c4a067540535fd5, and the wallet is unlocked
  for: [what, action]
- id: owner-code
  code: "0xcc764808f42ab6cb905b7b247c4a067540535fd5"
  is: empty
  says: the owner is a plain ECDSA-keyed address
  for: [what, justification]
- id: guardians-call
  call: "0x12ed2bc1192ddbcc57dfc17e6ab250a2221e226d"
  fn: getGuardians(bool)((address,uint64)[])
  args: ["false"]
  is: [["0xa4803058963e1314a938dbb4d9027d156e034f6f", "1"]]
  says: the wallet's only active guardian is the OfficialGuardian contract (status 1, added)
  for: [what, evidence-1, justification]
- id: og-code
  code: "0xa4803058963e1314a938dbb4d9027d156e034f6f"
  is: contract
  says: the guardian is a contract, so its approval is checked through ERC-1271, not ecrecover on an EOA
  for: [what, evidence-1]
- id: og-managers
  call: "0xa4803058963e1314a938dbb4d9027d156e034f6f"
  fn: managers()(address[])
  is: ["0xdae82cab062453468965f1e3955a6387739c09da", "0xfa2ff833b556d23b96df5d8ad65730b97294333b"]
  says: the OfficialGuardian's ERC-1271 approval is any one of these ECDSA manager keys
  for: [what, evidence-1]
- id: manager-nonce
  nonce: "0xfa2ff833b556d23b96df5d8ad65730b97294333b"
  min: 1
  is: "20895"
  says: one manager key has sent 20,895 transactions, so it has signed on-chain and is exposed to a quantum computer
  for: [evidence-2, justification]
- id: og-owner-nonce
  nonce: "0x4374d3d032b3c96785094ec9f384f07077792768"
  min: 1
  is: "2489"
  says: the OfficialGuardian's own owner, who can add or remove managers, has also signed on-chain
  for: [notes]
- id: recover-src
  source: "0x5fc8a17dded0a4da0f9a1e44e6c26f80aa514145"
  file: contracts/base/libwallet/RecoverLib.sol
  line: 47
  has: "SigRequirement.MAJORITY_OWNER_NOT_ALLOWED,"
  says: recovery, which installs a new owner, explicitly disallows the current owner's own signature
  for: [what, evidence-1, justification]
- id: majority-owner-src
  source: "0x5fc8a17dded0a4da0f9a1e44e6c26f80aa514145"
  file: contracts/base/libwallet/GuardianLib.sol
  line: 211
  has: "} else if (requirement == SigRequirement.MAJORITY_OWNER_NOT_ALLOWED) {"
  says: the owner's signature is rejected outright for this requirement
  for: [what, evidence-1, justification]
- id: majority-formula-src
  source: "0x5fc8a17dded0a4da0f9a1e44e6c26f80aa514145"
  file: contracts/base/libwallet/GuardianLib.sol
  line: 221
  has: "return signers.length >= (numExtendedSigners >> 1) + 1;"
  says: with one guardian the majority threshold is one, so the sole guardian alone can approve a recovery
  for: [what, evidence-1]
- id: iscontract-src
  source: "0x5fc8a17dded0a4da0f9a1e44e6c26f80aa514145"
  file: contracts/lib/SignatureUtil.sol
  line: 66
  has: "return signer.isContract()?"
  says: a guardian with code is checked through ERC-1271 instead of ecrecover
  for: [what, evidence-1]
- id: erc1271-call-src
  source: "0x5fc8a17dded0a4da0f9a1e44e6c26f80aa514145"
  file: contracts/lib/SignatureUtil.sol
  lines: [154, 163]
  has: "bytes memory callData = abi.encodeWithSelector("
  says: the guardian contract's own isValidSignature is called with the approval's digest and signature
  for: [what, evidence-1]
- id: og-isvalidsig-src
  source: "0x9cf38f4db6ce5c4b0f6abd419d38429625f7a5a2"
  file: contracts/base/OfficialGuardian.sol
  line: 33
  has: "return isManager(_signHash.recoverECDSASigner(_signature))?"
  says: the OfficialGuardian answers ERC-1271 for any signature that recovers to one of its ECDSA manager keys
  for: [what, evidence-1, justification]
- id: addmanager-src
  source: "0x9cf38f4db6ce5c4b0f6abd419d38429625f7a5a2"
  file: contracts/lib/OwnerManagable.sol
  line: 63
  has: "function addManager(address manager)"
  says: the OfficialGuardian's own owner can add further manager keys at any time
  for: [notes]
- id: addguardian-src
  source: "0x5fc8a17dded0a4da0f9a1e44e6c26f80aa514145"
  file: contracts/base/SmartWallet.sol
  line: 233
  has: "function addGuardian("
  says: addGuardian is callable by the wallet owner directly, while unlocked
  for: [action, evidence-2]
- id: removeguardian-src
  source: "0x5fc8a17dded0a4da0f9a1e44e6c26f80aa514145"
  file: contracts/base/SmartWallet.sol
  line: 252
  has: "function removeGuardian("
  says: removeGuardian is callable by the wallet owner directly, while unlocked
  for: [action, evidence-2]
- id: transfertoken-src
  source: "0x5fc8a17dded0a4da0f9a1e44e6c26f80aa514145"
  file: contracts/base/SmartWallet.sol
  line: 497
  has: "function transferToken("
  says: transferToken, which moves the wallet's held tokens, is also callable by the owner directly
  for: [action, evidence-2]
- id: addguardian-sim
  call: "0x12ed2bc1192ddbcc57dfc17e6ab250a2221e226d"
  data: "0xa526d83b000000000000000000000000000000000000000000000000000000000000beef"
  from: "0xcc764808f42ab6cb905b7b247c4a067540535fd5"
  is: "0x"
  says: the owner's direct call to addGuardian would succeed, replayed read-only at the block
  for: [action, evidence-2]
- id: removeguardian-sim
  call: "0x12ed2bc1192ddbcc57dfc17e6ab250a2221e226d"
  data: "0x71404156000000000000000000000000a4803058963e1314a938dbb4d9027d156e034f6f"
  from: "0xcc764808f42ab6cb905b7b247c4a067540535fd5"
  is: "0x"
  says: the owner's direct call to remove the OfficialGuardian would succeed, replayed read-only at the block
  for: [action, evidence-2]
- id: transfertoken-sim
  call: "0x12ed2bc1192ddbcc57dfc17e6ab250a2221e226d"
  data: "0xb9806d990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xcc764808f42ab6cb905b7b247c4a067540535fd5"
  is: "0x"
  says: the owner's direct call to transferToken would succeed, replayed read-only at the block
  for: [action, evidence-2]
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Sole guardian is OfficialGuardian (ERC-1271 by ECDSA manager keys, one exposed); one guardian meets the majority; owner can removeGuardian directly: MEDIUM."
  claims: "5301ea33dafa00d5bc5ddbfd0cc6ad523c7f4fbf641e11ab81c8581b15d61374"
related: []
---

## What happens

This wallet's only guardian is Loopring's shared OfficialGuardian, which approves a recovery for any signature
recovering to one of its ECDSA manager keys; one has sent over 20,000 transactions. It alone meets the recovery
majority and can install a new owner.

## Evidence

- [getGuardians](https://sourcify.dev/#/lookup/0x5fc8a17dded0a4da0f9a1e44e6c26f80aa514145) shows the wallet's only guardian is the shared OfficialGuardian contract.
- [OfficialGuardian](https://sourcify.dev/#/lookup/0x9cf38f4db6ce5c4b0f6abd419d38429625f7a5a2) answers any manager's ECDSA signature as valid; one manager key has sent over 20,000 transactions.

## Reviewer notes

### Mechanism

The address is a generic proxy whose masterCopy slot names the current logic contract; its owner is a plain
address with no code. getGuardians shows one active guardian, the OfficialGuardian proxy, a contract. Recovery
(RecoverLib.recover) requires SigRequirement.MAJORITY_OWNER_NOT_ALLOWED, which GuardianLib.requireMajority enforces
by rejecting the current owner's own signature outright and computing the threshold as half the guardian count,
rounded down, plus one; with one guardian that threshold is one, so the sole guardian's approval alone installs a
new owner. A guardian with code is verified through ERC-1271 rather than ecrecover: SignatureUtil calls the
guardian's own isValidSignature with the approval's digest and signature, and OfficialGuardian answers true for any
signature that recovers (plain ecrecover) to one of its manager keys. The wallet owner can instead remove this
guardian and add a different one, or move the wallet's held tokens directly, with no guardian signature at all.

### Checks

- Header facts at block 26,588,000; one of 37,540 wallets of this family created by the same factory, the richest
  whose guardian majority is shown exposed (a nonce check backs it); another richer wallet has three guardians of
  which only one is exposed, so was not chosen.
- The wallet's own masterCopy differs from the family's creation-time implementation (an on-chain upgrade, gated by
  a majority-and-owner approval); its owner, guardian and recovery behaviour, replayed read-only at the block,
  match the verified implementation's interface exactly.
- Exposure is counted only where a nonce check backs it: one manager key (nonce 20,895) is exposed; the other
  manager (nonce 0) and the OfficialGuardian's own owner are not counted as exposed by this card even though the
  owner has also signed on-chain, since only the manager key signs the guardian's approvals. A manager key that
  only ever signs relayed (meta-)transactions would show nonce 0 and still be exposed; this undercounts.
- Ruled out: a locked wallet: removeGuardian, addGuardian and transferToken all succeed for the owner in a
  read-only replay at the block, so the owner is not stuck even with the shared guardian in place.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judged from the verified implementation and live reads (task #491).
