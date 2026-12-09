---
id: proxy-0eef9ff2-guardian-recovery
format: 2
title: Argent wallet's two exposed guardians meet its 2-of-4 majority
status: confirmed
severity: MEDIUM
justification: Two of the wallet's four guardians have already signed transactions; forging those two meets the 2-of-4 majority.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-09
block: 26588000
contract:
  address: "0x0eef9ff29a845403dc29ed4501ccffe406a16728"
  name: "Proxy"
  project: "argent"
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0eef9ff29a845403dc29ed4501ccffe406a16728#code
  proxy_of: "0xb6d64221451edbac7736d4c3da7fc827457dec03"
  copies: 15335
  family: "0x0b44c9be520023d9f6091278e7e5a8853257eb9fb3d78e6951315df59679e3b2"
  upgradeable: "no"
  admin: "none"
value:
  usd: 36881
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
  source: "0x0eef9ff29a845403dc29ed4501ccffe406a16728"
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
  call: "0x0eef9ff29a845403dc29ed4501ccffe406a16728"
  fn: implementation()(address)
  is: "0xb6d64221451edbac7736d4c3da7fc827457dec03"
  says: the proxy's implementation, read from the proxy itself
  for:
  - notes
  - proxy_of
- id: noupgrade
  source: "0xb6d64221451edbac7736d4c3da7fc827457dec03"
  file: BaseWallet.sol
  line: 58
  has: address public owner;
  says: BaseWallet declares no upgrade function; the proxy's implementation is fixed at deployment
  for:
  - upgradeable
  - admin
  - notes
- id: authorised
  call: "0x0eef9ff29a845403dc29ed4501ccffe406a16728"
  fn: authorised(address)(bool)
  args:
  - "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  is: true
  says: ArgentModule is an authorised module on this wallet
  for:
  - what
  - notes
- id: owner
  call: "0x0eef9ff29a845403dc29ed4501ccffe406a16728"
  fn: owner()(address)
  is: "0xc228894219a8b919988c45685292a2f4d826a0a5"
  says: the wallet's current owner
  for:
  - action
  - notes
- id: guardiancount
  call: "0x44da3a8051ba88eab0440db3779cab9d679ae76f"
  fn: guardianCount(address)(uint256)
  args:
  - "0x0eef9ff29a845403dc29ed4501ccffe406a16728"
  is: "4"
  says: the wallet has four guardians
  for:
  - what
  - justification
- id: guardians
  call: "0x44da3a8051ba88eab0440db3779cab9d679ae76f"
  fn: getGuardians(address)(address[])
  args:
  - "0x0eef9ff29a845403dc29ed4501ccffe406a16728"
  is:
  - "0x447d553ceeb35f82829f1ab9e6469379ac092aa4"
  - "0xaca1c3cd49f9579572b3917d1106cccfc37630b3"
  - "0x3084fd3ee1355405b5c59d920288244c0554b186"
  - "0x6c7bf7824fcfcb8a999ce030c8ca16dd635cd87d"
  says: the wallet's four guardians
  for:
  - what
  - justification
- id: guardian1-nonce
  nonce: "0x447d553ceeb35f82829f1ab9e6469379ac092aa4"
  is: 0
  says: the first guardian has never signed a transaction, so its key is not shown exposed
  for:
  - notes
- id: guardian2-nonce
  nonce: "0xaca1c3cd49f9579572b3917d1106cccfc37630b3"
  is: 48
  min: 1
  says: the second guardian has signed transactions, exposing its ECDSA key
  for:
  - evidence-1
  - justification
  - what
- id: guardian3-nonce
  nonce: "0x3084fd3ee1355405b5c59d920288244c0554b186"
  is: 1
  min: 1
  says: the third guardian has signed a transaction, exposing its ECDSA key
  for:
  - evidence-1
  - justification
  - what
- id: guardian4-code
  code: "0x6c7bf7824fcfcb8a999ce030c8ca16dd635cd87d"
  is: contract
  says: the fourth guardian is a contract, signing through its own owner
  for:
  - notes
  - what
- id: guardian4-owner
  call: "0x6c7bf7824fcfcb8a999ce030c8ca16dd635cd87d"
  fn: owner()(address)
  is: "0xb18469949d86c525614b41d7c39c827e02efbe8a"
  says: the contract guardian's own owner, who signs on its behalf
  for:
  - notes
  - what
- id: guardian4-owner-nonce
  nonce: "0xb18469949d86c525614b41d7c39c827e02efbe8a"
  is: 0
  says: the contract guardian's owner has never signed a transaction, so its key is not shown exposed
  for:
  - notes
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
- id: guardianowner-src
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: contracts/modules/common/Utils.sol
  lines: [168, 180]
  has: function isGuardianOwner(address _guardian, address _owner) internal view returns (bool) {
  says: a contract guardian signs through whichever address its own owner() returns
  for:
  - notes
  - what
- id: revoke-src
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: contracts/modules/SecurityManager.sol
  line: 290
  has: function revokeGuardian(address _wallet, address _guardian) external onlyWalletOwnerOrSelf(_wallet) {
  says: the owner can start revoking an exposed guardian directly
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
  note: "tools/verify_card.py, another model, from --prepare: Recovery needs a guardian majority by ECDSA with the owner's signature disallowed; two of four guardians are exposed; owner can revoke them or move funds: MEDIUM."
  claims: "f588d1598afb60315425f43f347140dbfdc1c4bdab2e5af5d2d097aa533373fa"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The team line holds: the proxy's own verified source is copyright Argent Labs (line 1); the guardian, recovery and majority checks re-run at the block."
  claims: "49feb03da3a6ebbad7ecbb8cd10bcb584ac15d5e9e54dfafe9cb95306f61f4fe"
related: []
---

## What happens

This Argent wallet's recovery lets a majority of its guardians replace the owner with no owner signature. Two of its four guardians have already signed transactions, exposing the ECDSA keys a quantum computer would need to forge; that meets the majority.

## Evidence

- [executeRecovery and finalizeRecovery](https://sourcify.dev/server/repo-ui/1/0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1) set a new owner from a guardian majority, recovered by ECDSA, with the owner's own signature disallowed.
- Two of the wallet's four [guardians](https://etherscan.io/address/0x44da3a8051ba88eab0440db3779cab9d679ae76f#readContract) have signed transactions (48 and 1), exposing their keys; the 2-of-4 majority needs exactly that many.
- The owner can [revoke every guardian, which stops recovery, or move the wallet's funds out](https://sourcify.dev/server/repo-ui/1/0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1); a new guardian would still sign by ECDSA.

## Reviewer notes

### Mechanism

The proxy (implementation read live, not from a storage slot) runs BaseWallet, which declares no upgrade function, so the implementation is fixed; ArgentModule is an authorised module on the wallet. Recovery runs inside ArgentModule: executeRecovery (SecurityManager.sol line 127) is reachable only through the relayer (onlySelf), which requires, per getRequiredSignatures (ArgentModule.sol lines 91-96), a majority of guardian signatures (ceil(guardianCount/2)) and disallows the owner's signature. Each guardian signature is recovered with plain ECDSA (Utils.sol line 56); a contract guardian instead signs through whichever address its own owner() call returns (Utils.sol isGuardianOwner, lines 168-180). Once executeRecovery records a pending new owner, finalizeRecovery (SecurityManager.sol lines 140-148) is callable by anyone, with no signature, once the security period has passed, and calls BaseWallet.setOwner. The wallet has four guardians and needs 2; two EOA guardians have already sent transactions (48 and 1), exposing their keys, which alone meets the majority; the first EOA guardian and the contract guardian's own owner both show nonce 0 and are not counted. A quantum computer recovering those two exposed keys meets the wallet's 2-of-4 majority, with no need to forge the owner's key. The owner, while still in control, can revokeGuardian (line 290) and, after the security period, have anyone call confirmGuardianRevokation (line 307) to drop an exposed guardian, or use multiCall (TransactionManager.sol line 68) with its own signature to move the funds out, all while unlocked (no recovery is pending at the block read).

### Checks

- Header facts: this address alone, at block 26,588,000; the family's deployer (2020-03) created this family's code.
- Not uniform: richer wallets of this deployer were skipped as parents where the guardian majority is not shown exposed, or where the wallet runs an older module (a VersionManager) instead of ArgentModule.
- Ruled out: the owner's own key being the forgeable one: this card is about the guardian path, which needs no owner signature at all (OwnerSignature.Disallowed) and so stays open after the owner alone migrates.
- Undercounted, not ruled out: a guardian key that has signed only relayed (meta-)transactions shows nonce 0 on chain and is not counted as exposed here; the first EOA guardian and the contract guardian's owner (both nonce 0) are treated as not exposed on that basis, though either could still be forgeable from an off-chain signature.
- Ruled out: funds being unreachable to a fix: the wallet is not locked and no recovery is pending, so the owner's revokeGuardian and multiCall paths are both open today.

### History

- 2026-12-09: filed from the verified ArgentModule, BaseWallet and GuardianStorage reads at block 26,588,000.
