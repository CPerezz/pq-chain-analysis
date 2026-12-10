---
id: proxy-15cbeb60-guardian-recovery
format: 2
title: Argent wallet's exposed guardian majority can replace its owner
status: confirmed
severity: MEDIUM
justification: One already-exposed guardian meets the 1-of-2 majority needed to replace the owner and drain the wallet.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-09
block: 26588000
contract:
  address: "0x15cbeb60385208b96a020ec51930aeac87c27ee9"
  name: "Proxy"
  project: "argent"
  label:
  code: verified
  code_url: https://etherscan.io/address/0x15cbeb60385208b96a020ec51930aeac87c27ee9#code
  proxy_of: "0xab00ea153c43575184ff11dd5e713c96be005573"
  copies: 33389
  family: "0xed224deaac1adc847515b2fac099a07ce03552f4448ce6ff41918a73619bdfd2"
  upgradeable: "no"
  admin: "none"
value:
  usd: 127788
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
- id: project-argent
  source: "0x15cbeb60385208b96a020ec51930aeac87c27ee9"
  file: "Proxy.sol"
  line: 1
  has: "Copyright (C) 2018  Argent Labs Ltd. <https://argent.xyz>"
  says: "the proxy's own verified source is copyright Argent Labs"
  for: [project]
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
  call: "0x15cbeb60385208b96a020ec51930aeac87c27ee9"
  fn: implementation()(address)
  is: "0xab00ea153c43575184ff11dd5e713c96be005573"
  says: the proxy's implementation, read from the proxy itself
  for:
  - notes
  - proxy_of
- id: noupgrade
  source: "0xab00ea153c43575184ff11dd5e713c96be005573"
  file: contracts/wallet/BaseWallet.sol
  lines: [29, 36]
  has: address public override owner;
  says: BaseWallet declares no upgrade function; the proxy's implementation is fixed at deployment
  for:
  - upgradeable
  - admin
  - notes
- id: authorised
  call: "0x15cbeb60385208b96a020ec51930aeac87c27ee9"
  fn: authorised(address)(bool)
  args:
  - "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  is: true
  says: ArgentModule is an authorised module on this wallet
  for:
  - what
  - notes
- id: owner
  call: "0x15cbeb60385208b96a020ec51930aeac87c27ee9"
  fn: owner()(address)
  is: "0xa6fd5af0be21cdd68c5877dbf8ba032288f4b72c"
  says: the wallet's current owner
  for:
  - action
  - notes
- id: guardiancount
  call: "0x44da3a8051ba88eab0440db3779cab9d679ae76f"
  fn: guardianCount(address)(uint256)
  args:
  - "0x15cbeb60385208b96a020ec51930aeac87c27ee9"
  is: "2"
  says: the wallet has two guardians
  for:
  - what
  - justification
- id: guardians
  call: "0x44da3a8051ba88eab0440db3779cab9d679ae76f"
  fn: getGuardians(address)(address[])
  args:
  - "0x15cbeb60385208b96a020ec51930aeac87c27ee9"
  is:
  - "0x8a06691fa7f7b8742413ea110b48ab9c05e17ce6"
  - "0x29347d911d8bbc34e76e447b4bd930ac094da46f"
  says: the wallet's two guardians
  for:
  - what
  - justification
- id: guardian1-nonce
  nonce: "0x8a06691fa7f7b8742413ea110b48ab9c05e17ce6"
  is: 0
  says: the first guardian has never signed a transaction, so its key is not shown exposed
  for:
  - notes
- id: guardian2-nonce
  nonce: "0x29347d911d8bbc34e76e447b4bd930ac094da46f"
  is: 552
  min: 1
  says: the second guardian has signed transactions, exposing its ECDSA key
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
- id: confirmrevoke-src
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: contracts/modules/SecurityManager.sol
  line: 307
  has: function confirmGuardianRevokation(address _wallet, address _guardian) external {
  says: after the security period, anyone can confirm the revocation and remove the exposed guardian
  for:
  - action
  - evidence-2
  - what
- id: transferownership-src
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: contracts/modules/SecurityManager.sol
  line: 172
  has: function transferOwnership(address _wallet, address _newOwner) external onlySelf() onlyWhenUnlocked(_wallet) {
  says: the owner can also move the wallet to a new owner address directly, while unlocked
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
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Argent recovery needs a guardian majority recovered by ECDSA, owner signature disallowed; the exposed guardians meet it; the owner can revoke them: MEDIUM."
  claims: "a6b5d238fcaa6b15a1672e3c16799a3b40e72f246d24b3d6362295cad5ab6be8"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The team line holds: the proxy's own verified source is copyright Argent Labs (line 1); the guardian, recovery and majority checks re-run at the block."
  claims: "83bc0c0f22ce49a391d3e8f6a65ba950ac7a0b294b5066948b4c9371ac2be71a"
related: []
---

## What happens

This Argent wallet's recovery lets a majority of its guardians replace the owner with no owner signature. One of its two guardians has already signed 552 transactions, exposing the ECDSA key a quantum computer would need to forge; that alone meets the majority.

## Evidence

- [executeRecovery and finalizeRecovery](https://sourcify.dev/server/repo-ui/1/0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1) set a new owner from a guardian majority, recovered by ECDSA, with the owner's own signature disallowed.
- One of the wallet's two [guardians](https://etherscan.io/address/0x29347d911d8bbc34e76e447b4bd930ac094da46f) has sent 552 transactions, exposing its key; the 1-of-2 majority needs only one.
- The owner can [revoke every guardian, which stops recovery, or move the wallet's funds out](https://sourcify.dev/server/repo-ui/1/0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1); a new guardian would still sign by ECDSA.

## Reviewer notes

### Mechanism

The proxy (implementation read live, not from a storage slot) runs BaseWallet, which declares no upgrade function, so the implementation is fixed; ArgentModule is an authorised module on the wallet. Recovery runs inside ArgentModule: executeRecovery (SecurityManager.sol line 127) is reachable only through the relayer (onlySelf), which requires, per getRequiredSignatures (ArgentModule.sol lines 91-96), a majority of guardian signatures (ceil(guardianCount/2)) and disallows the owner's signature. Each guardian signature is recovered with plain ECDSA (Utils.sol line 56); a contract guardian counts only through the ECDSA signature of its owner (Utils.sol line 149), so no guardian can be post-quantum. No guardians means recovery cannot run at all (ArgentModule.sol line 94). Once executeRecovery records a pending new owner, finalizeRecovery (SecurityManager.sol lines 140-148) is callable by anyone, with no signature, once the security period has passed, and calls BaseWallet.setOwner. The wallet has two guardians, and one has already sent 552 transactions, exposing its key (it has since taken an EIP-7702 delegation, which still signs with the same key); a quantum computer recovering it meets the wallet's 1-of-2 majority, with no need to forge the owner's key. The owner, while still in control, can revokeGuardian (line 290) and, after the security period, have anyone call confirmGuardianRevokation (line 307) to drop every guardian and stop recovery, or use multiCall (TransactionManager.sol line 68) with its own signature to move the funds out, all while unlocked (no recovery pending at the block read).

### Checks

- Header facts: this address alone, at block 26,588,000; the family's deployer (2021-04) still creates wallets from the same code. This is the richest wallet of the family whose guardian majority is shown exposed, by ETH plus the scaffold's priced tokens at the block.
- Not uniform: richer wallets of this deployer were skipped as parents where the guardian majority is not shown exposed, or where the wallet runs an older module (a VersionManager) instead of ArgentModule.
- Ruled out: the owner's own key being the forgeable one: this card is about the guardian path, which needs no owner signature at all and so stays open after the owner alone migrates.
- Undercounted, not ruled out: a guardian key that has signed only relayed (meta-)transactions shows nonce 0 on chain and is not counted as exposed here, though it may still be forgeable from an off-chain signature; the first guardian (nonce 0) is treated as not exposed on that basis.
- Ruled out: funds being unreachable to a fix: the wallet is not locked and no recovery is pending, so the owner's revokeGuardian, transferOwnership and multiCall paths are all open today.

### History

- 2026-12-09: filed from the verified ArgentModule, BaseWallet and GuardianStorage reads at block 26,588,000, as the family's richest exposed parent (replacing a less valuable one).
