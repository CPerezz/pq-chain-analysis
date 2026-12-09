---
id: proxy-25229cfe-guardian-recovery
format: 2
title: Argent wallet's one exposed guardian alone can replace its owner
status: candidate
severity: MEDIUM
justification: The wallet's only guardian has already signed transactions; forging that one key alone meets the 1-of-1 majority.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-09
block: 26588000
contract:
  address: "0x25229cfe0bd20e97aafcfaf82c57bb681c21db90"
  name: "Proxy"
  project: "argent"
  label:
  code: verified
  code_url: https://etherscan.io/address/0x25229cfe0bd20e97aafcfaf82c57bb681c21db90#code
  proxy_of: "0xb1dd690cc9af7bb1a906a9b5a94f94191cc553ce"
  copies: 16087
  family: "0x83baa4b265772664a88dcfc8be0e24e1fe969a3c66f03851c6aa2f5da73cd7fd"
  upgradeable: "no"
  admin: "none"
value:
  usd: 140962
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Revoke every guardian, since Argent guardians sign only by ECDSA and recovery needs one, or move the funds
  to post-quantum control.
evidence_level: source
checks:
- id: no-guardian-no-recovery
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: contracts/modules/ArgentModule.sol
  line: 94
  has: "require(numberOfSignaturesRequired > 0, \"AM: no guardians set on wallet\");"
  says: recovery cannot run on a wallet with no guardians
  for: [action, evidence-3]
- id: contract-guardian-ecdsa
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: contracts/modules/common/Utils.sol
  line: 149
  has: "if (isContract(_guardians[i]) && isGuardianOwner(_guardians[i], _guardian)) {"
  says: a contract guardian counts only through the ECDSA signature of its owner, so no guardian can be post-quantum
  for: [action, evidence-3]
- id: impl
  call: "0x25229cfe0bd20e97aafcfaf82c57bb681c21db90"
  fn: implementation()(address)
  is: "0xb1dd690cc9af7bb1a906a9b5a94f94191cc553ce"
  says: the proxy's implementation, read from the proxy itself
  for:
  - notes
  - proxy_of
- id: noupgrade
  source: "0xb1dd690cc9af7bb1a906a9b5a94f94191cc553ce"
  file: BaseWallet.sol
  line: 44
  has: address public owner;
  says: BaseWallet declares no upgrade function; the proxy's implementation is fixed at deployment
  for:
  - upgradeable
  - admin
  - notes
- id: authorised
  call: "0x25229cfe0bd20e97aafcfaf82c57bb681c21db90"
  fn: authorised(address)(bool)
  args:
  - "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  is: true
  says: ArgentModule is an authorised module on this wallet
  for:
  - what
  - notes
- id: owner
  call: "0x25229cfe0bd20e97aafcfaf82c57bb681c21db90"
  fn: owner()(address)
  is: "0x1e8c405a8c182f0156e9f45b88deccb9c0f91424"
  says: the wallet's current owner
  for:
  - action
  - notes
- id: guardiancount
  call: "0x44da3a8051ba88eab0440db3779cab9d679ae76f"
  fn: guardianCount(address)(uint256)
  args:
  - "0x25229cfe0bd20e97aafcfaf82c57bb681c21db90"
  is: "1"
  says: the wallet has one guardian
  for:
  - what
  - justification
- id: guardians
  call: "0x44da3a8051ba88eab0440db3779cab9d679ae76f"
  fn: getGuardians(address)(address[])
  args:
  - "0x25229cfe0bd20e97aafcfaf82c57bb681c21db90"
  is:
  - "0x7859821024e633c5dc8a4fcf86fc52e7720ce525"
  says: the wallet's one guardian
  for:
  - what
  - justification
- id: guardian-nonce
  nonce: "0x7859821024e633c5dc8a4fcf86fc52e7720ce525"
  is: 124
  min: 1
  says: the guardian has signed transactions, exposing its ECDSA key
  for:
  - evidence-1
  - justification
  - what
- id: executerecovery-src
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: contracts/modules/SecurityManager.sol
  line: 127
  has: function executeRecovery(address _wallet, address _recovery) external onlySelf() notWhenRecovery(_wallet) {
  says: executeRecovery, reachable only through the relayer, sets a pending new owner
  for:
  - evidence-1
  - what
- id: finalizerecovery-src
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: contracts/modules/SecurityManager.sol
  lines: [140, 148]
  has: IWallet(_wallet).setOwner(recoveryOwner);
  says: finalizeRecovery, callable by anyone once the recovery period is over, sets the new owner
  for:
  - evidence-1
  - what
- id: majority-src
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: contracts/modules/ArgentModule.sol
  lines: [91, 96]
  has: uint numberOfSignaturesRequired = _majorityOfGuardians(_wallet);
  says: executeRecovery needs a majority of guardian signatures and disallows the owner's signature
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover-src
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: contracts/modules/common/Utils.sol
  line: 56
  has: address recoveredAddress = ecrecover(_signedHash, v, r, s);
  says: each guardian signature is recovered with plain ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: addguardian-src
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: contracts/modules/SecurityManager.sol
  line: 236
  has: function addGuardian(address _wallet, address _guardian) external onlyWalletOwnerOrSelf(_wallet) onlyWhenUnlocked(_wallet) {
  says: the owner can add a second guardian directly
  for:
  - action
  - evidence-2
  - what
- id: revoke-src
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: contracts/modules/SecurityManager.sol
  line: 290
  has: function revokeGuardian(address _wallet, address _guardian) external onlyWalletOwnerOrSelf(_wallet) {
  says: the owner can start revoking the exposed guardian directly
  for:
  - action
  - evidence-2
  - what
- id: multicall-src
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: contracts/modules/TransactionManager.sol
  line: 68
  has: function multiCall(
  says: the owner's own signature alone, relayed, lets the wallet move its funds out while unlocked
  for:
  - action
  - evidence-2
  - what
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-12
reviews: []
related: []
---

## What happens

This Argent wallet's recovery lets its guardian replace the owner with no owner signature. Its only guardian has already signed 124 transactions, exposing the ECDSA key a quantum computer would need to forge to take it over.

## Evidence

- [executeRecovery and finalizeRecovery](https://sourcify.dev/server/repo-ui/1/0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1) set a new owner from a guardian majority, recovered by ECDSA, with the owner's own signature disallowed.
- The wallet's only [guardian](https://etherscan.io/address/0x7859821024e633c5dc8a4fcf86fc52e7720ce525) has sent 124 transactions, exposing its key; the 1-of-1 majority needs only itself.
- The owner can [revoke every guardian, which stops recovery, or move the wallet's funds out](https://sourcify.dev/server/repo-ui/1/0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1); a new guardian would still sign by ECDSA.

## Reviewer notes

### Mechanism

The proxy (implementation read live, not from a storage slot) runs BaseWallet, which declares no upgrade function, so the implementation is fixed; ArgentModule is an authorised module on the wallet. Recovery runs entirely inside ArgentModule: executeRecovery (SecurityManager.sol line 127) is reachable only through the relayer (onlySelf), which requires, per getRequiredSignatures (ArgentModule.sol lines 91-96), a majority of guardian signatures (ceil(guardianCount/2)) and explicitly disallows the owner's signature (OwnerSignature.Disallowed). Each guardian signature is recovered with plain ECDSA (Utils.sol line 56, called from RelayerManager.validateSignatures) and matched against the wallet's guardian list. Once executeRecovery records a pending new owner, finalizeRecovery (SecurityManager.sol lines 140-148) is callable by anyone, with no further signature, once the security period has passed, and calls BaseWallet.setOwner. The wallet has exactly one guardian, and that guardian has already sent 124 transactions, exposing its public key on chain; with a 1-of-1 majority, a quantum computer that recovers this one key alone can execute and finalize a recovery, with no need to forge the owner's key or wait for it to move anywhere. The owner, while still in control, can addGuardian (line 236) to bring in a fresh, unexposed guardian so the exposed one is no longer a sufficient majority, revokeGuardian (line 290) to start removing the exposed one outright, or use multiCall (TransactionManager.sol line 68) with its own single signature to move the wallet's funds to a safer wallet, all while the wallet is unlocked (no recovery is pending at the block read).

### Checks

- Header facts: this address alone, at block 26,588,000; the family's deployer (2019-02) is this deployer's oldest.
- Not uniform: richer wallets of this deployer were skipped as parents where the guardian majority is not shown exposed, or where the wallet runs an older module (a VersionManager) instead of ArgentModule.
- Ruled out: the owner's own key being the forgeable one: this card is about the guardian path, which needs no owner signature at all (OwnerSignature.Disallowed) and so stays open after the owner alone migrates.
- Undercounted, not ruled out: a guardian key that has signed only relayed (meta-)transactions shows nonce 0 on chain and is not counted as exposed here; this wallet's single guardian shows nonce 124, so no such undercounting applies to it.
- Ruled out: funds being unreachable to a fix: the wallet is not locked and no recovery is pending, so the owner's addGuardian, revokeGuardian and multiCall paths are all open today.

### History

- 2026-12-09: filed from the verified ArgentModule, BaseWallet and GuardianStorage reads at block 26,588,000.
