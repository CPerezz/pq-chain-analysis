---
id: officialguardian-a4803058-shared-guardian-keys
format: 2
title: Loopring's OfficialGuardian is a shared ECDSA-keyed recovery signer
status: confirmed
severity: MEDIUM
justification: A forged manager key recovers the wallets it guards; Loopring can upgrade it and each owner can remove it.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xa4803058963e1314a938dbb4d9027d156e034f6f"
  name: "OfficialGuardian"
  project:
  label:
  code: verified
  code_url: https://sourcify.dev/#/lookup/0x9cf38f4db6ce5c4b0f6abd419d38429625f7a5a2
  proxy_of: "0x9cf38f4db6ce5c4b0f6abd419d38429625f7a5a2"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xdd2a08a1c1a28c1a571e098914ca10f2877d9c97"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade this guardian to a post-quantum check or remove its manager keys; wallet owners can also remove it as guardian.
evidence_level: source
checks:
- id: implementation
  call: "0xa4803058963e1314a938dbb4d9027d156e034f6f"
  fn: implementation()(address)
  is: "0x9cf38f4db6ce5c4b0f6abd419d38429625f7a5a2"
  says: the proxy delegates every call to the OfficialGuardian implementation
  for: [proxy_of, name, what]
- id: proxyowner
  call: "0xa4803058963e1314a938dbb4d9027d156e034f6f"
  fn: proxyOwner()(address)
  is: "0xdd2a08a1c1a28c1a571e098914ca10f2877d9c97"
  says: the proxy's own admin, who can retarget the implementation, is a separate contract
  for: [admin, upgradeable]
- id: isvalidsig-src
  source: "0x9cf38f4db6ce5c4b0f6abd419d38429625f7a5a2"
  file: contracts/base/OfficialGuardian.sol
  line: 33
  has: "return isManager(_signHash.recoverECDSASigner(_signature))?"
  says: this contract answers ERC-1271 true for any signature that recovers to one of its manager keys
  for: [what, evidence-1]
- id: managers-call
  call: "0xa4803058963e1314a938dbb4d9027d156e034f6f"
  fn: managers()(address[])
  is: ["0xdae82cab062453468965f1e3955a6387739c09da", "0xfa2ff833b556d23b96df5d8ad65730b97294333b"]
  says: at the block there are two manager keys
  for: [what, evidence-2]
- id: manager1-nonce
  nonce: "0xfa2ff833b556d23b96df5d8ad65730b97294333b"
  min: 1
  is: "20895"
  says: this manager key has sent 20,895 transactions, so it has signed on-chain and is exposed
  for: [what, evidence-2]
- id: manager2-nonce
  nonce: "0xdae82cab062453468965f1e3955a6387739c09da"
  is: "0"
  says: the other manager key has sent no transactions; by the undercounting rule this does not mean it is unexposed
  for: [notes]
- id: guardianowner-call
  call: "0xa4803058963e1314a938dbb4d9027d156e034f6f"
  fn: owner()(address)
  is: "0x4374d3d032b3c96785094ec9f384f07077792768"
  says: this contract's own owner can add further managers
  for: [what]
- id: guardianowner-nonce
  nonce: "0x4374d3d032b3c96785094ec9f384f07077792768"
  min: 1
  is: "2489"
  says: the owner has also signed on-chain and is exposed
  for: [what]
- id: addmanager-src
  source: "0x9cf38f4db6ce5c4b0f6abd419d38429625f7a5a2"
  file: contracts/lib/OwnerManagable.sol
  line: 63
  has: "function addManager(address manager)"
  says: the owner can add a new manager key at any time
  for: [notes]
- id: upgradeto-src
  source: "0xa4803058963e1314a938dbb4d9027d156e034f6f"
  file: contracts/thirdparty/proxies/OwnedUpgradeabilityProxy.sol
  line: 74
  has: "function upgradeTo(address implementation) public onlyProxyOwner {"
  says: the proxy's owner can point this address at a new implementation
  for: [justification, action, evidence-3]
- id: proxyowner-safe
  call: "0xdd2a08a1c1a28c1a571e098914ca10f2877d9c97"
  fn: getThreshold()(uint256)
  is: "2"
  says: the proxy's owner is a Safe that acts on two of its owners' signatures
  for: [evidence-3, notes]
- id: proxyowner-safe-owners
  call: "0xdd2a08a1c1a28c1a571e098914ca10f2877d9c97"
  fn: getOwners()(address[])
  is: ["0x0f026a3efe44e0fe34b87375efe69b16c05d0438", "0x576abc47e0dbe79c1c950190173fae9a13f8ab98", "0x1f28f10176f89f4e9985873b84d14e75751bb3d1"]
  says: the Safe has three owners
  for: [evidence-3, notes]
- id: removemanager-src
  source: "0x9cf38f4db6ce5c4b0f6abd419d38429625f7a5a2"
  file: contracts/lib/OwnerManagable.sol
  lines: [72, 74]
  has: "onlyOwner"
  says: this contract's owner can remove a manager key
  for: [action]
- id: wallet-removeguardian-src
  source: "0x5fc8a17dded0a4da0f9a1e44e6c26f80aa514145"
  file: contracts/base/SmartWallet.sol
  lines: [252, 256]
  has: "onlyFromWalletOrOwnerWhenUnlocked"
  says: a wallet's owner removes a guardian alone, with no approval from the guardian
  for: [justification, action, evidence-3]
- id: guardian-pending-period
  source: "0x5fc8a17dded0a4da0f9a1e44e6c26f80aa514145"
  file: contracts/base/libwallet/GuardianLib.sol
  line: 23
  has: "uint public constant GUARDIAN_PENDING_PERIOD = 3 days;"
  says: a guardian removed by the owner alone leaves after three days
  for: [notes]
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature answers true for an ECDSA manager key (line 33), one with 20,895 txs; a 2-of-3 Safe can upgrade it and wallet owners can remove it: MEDIUM."
  claims: "48c04c78554d2bae9a2de78e4ffd0c3cef0813e3fb4324e77ab334e29d802f52"
related: []
---

## What happens

This contract answers ERC-1271 approvals for whichever Loopring wallet names it as guardian, true for any
signature recovering to one of two ECDSA manager keys; one has sent over 20,000 transactions. Its own owner, also
an ECDSA key that has signed on-chain, can add further managers at any time.

## Evidence

- [isValidSignature](https://sourcify.dev/#/lookup/0x9cf38f4db6ce5c4b0f6abd419d38429625f7a5a2) answers true for any signature recovering to one of this contract's manager keys.
- [managers](https://sourcify.dev/#/lookup/0x9cf38f4db6ce5c4b0f6abd419d38429625f7a5a2) lists two ECDSA keys; one has sent over 20,000 transactions and is exposed.
- A 2-of-3 Safe can [upgrade](https://sourcify.dev/#/lookup/0xa4803058963e1314a938dbb4d9027d156e034f6f) this contract, and a wallet's owner can [remove it](https://sourcify.dev/#/lookup/0x5fc8a17dded0a4da0f9a1e44e6c26f80aa514145) as guardian alone.

## Reviewer notes

### Mechanism

The address is an upgradeable proxy to the verified OfficialGuardian implementation; its proxy owner, a 2-of-3 Safe,
can call upgradeTo (OwnedUpgradeabilityProxy.sol line 74). isValidSignature (OfficialGuardian.sol line 33) recovers
the signer by plain ECDSA and answers true if that address is one of its managers. managers() lists two keys at the
block; one has sent 20,895 transactions. The contract's own owner, itself a plain ECDSA address that has also signed
on-chain, can call addManager or removeManager (OwnerManagable.sol lines 63 and 72) with no involvement from the
wallets that rely on this guardian. A wallet's owner can drop it with removeGuardian (SmartWallet.sol line 252),
effective after the three-day pending period (GuardianLib.sol line 23), without the guardian's approval.

### Checks

- Header facts at block 26,588,000; this one shared contract, not a family of wallets, backs every Loopring wallet
  that names it as guardian.
- Exposure is counted only where a nonce check backs it: one manager key (nonce 20,895) and the owner (nonce 2,489)
  are exposed; the other manager (nonce 0) is not counted as exposed by this card even though a key that only signs
  relayed transactions would also show nonce 0, so this undercounts (the lead, 2026-12-09).
- Census by this card's reporter, from every wallet of the WalletFactory's WalletCreated logs, each wallet's
  getGuardians(false) read at this block through Multicall3: 37,539 of the 37,540 Loopring SmartWallets name this
  contract as a guardian; for 30,735 it is the only guardian, so it alone is a recovery majority. Those 30,735
  wallets hold $98,455, and all wallets naming it $177,495 (ETH and the 50 priced tokens, at the same block).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judged from the verified source and live reads (task #491); pattern and rating left to the lead.
- 2026-12-09: rated MEDIUM under PQ-12 by the lead's rule on #491 (step 2): Loopring's Safe can upgrade it and its
  owner can remove its managers, and each wallet's owner can remove it as guardian, all without a protocol change.
