---
id: officialguardian-a4803058-shared-guardian-keys
format: 2
title: Loopring's OfficialGuardian is a shared ECDSA-keyed recovery signer
status: candidate
severity:
justification:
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
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action:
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
  for: [what]
- id: managers-call
  call: "0xa4803058963e1314a938dbb4d9027d156e034f6f"
  fn: managers()(address[])
  is: ["0xdae82cab062453468965f1e3955a6387739c09da", "0xfa2ff833b556d23b96df5d8ad65730b97294333b"]
  says: at the block there are two manager keys
  for: [what]
- id: manager1-nonce
  nonce: "0xfa2ff833b556d23b96df5d8ad65730b97294333b"
  min: 1
  is: "20895"
  says: this manager key has sent 20,895 transactions, so it has signed on-chain and is exposed
  for: [what]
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
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract answers ERC-1271 approvals for whichever Loopring wallet names it as guardian, true for any
signature recovering to one of two ECDSA manager keys; one has sent over 20,000 transactions. Its own owner, also
an ECDSA key that has signed on-chain, can add further managers at any time.

## Evidence

- [isValidSignature](https://sourcify.dev/#/lookup/0x9cf38f4db6ce5c4b0f6abd419d38429625f7a5a2) answers true for any signature recovering to one of this contract's manager keys.
- [managers](https://sourcify.dev/#/lookup/0x9cf38f4db6ce5c4b0f6abd419d38429625f7a5a2) lists two ECDSA keys; one has sent over 20,000 transactions and is exposed.

## Reviewer notes

### Mechanism

The address is an upgradeable proxy (admin a separate contract) to the verified OfficialGuardian implementation.
isValidSignature (OfficialGuardian.sol line 33) recovers the signer by plain ECDSA and answers true if that address
is one of its managers. managers() lists two keys at the block; one has sent 20,895 transactions. The contract's
own owner, itself a plain ECDSA address that has also signed on-chain, can call addManager (OwnerManagable.sol line
63) to add further managers without any involvement from the wallets that rely on this guardian.

### Checks

- Header facts at block 26,588,000; this one shared contract, not a family of wallets, backs every Loopring wallet
  that names it as guardian.
- Exposure is counted only where a nonce check backs it: one manager key (nonce 20,895) and the owner (nonce 2,489)
  are exposed; the other manager (nonce 0) is not counted as exposed by this card even though a key that only signs
  relayed transactions would also show nonce 0, so this undercounts (the study lead, 2026-12-09).
- The study lead's own census of every wallet's getGuardians(false) at this block, not independently re-run here
  given the request-rate limit, found 37,539 of 37,540 wallets of the Loopring SmartWallet family name this
  contract as a guardian; for 30,735 of them it is the only guardian, so it alone is a recovery majority. Those
  30,735 wallets hold $97,038 combined, and all wallets naming this contract hold $162,700 (ETH, USDC, USDT, WETH,
  DAI), as of the same block.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judged from the verified source and live reads (task #491); pattern and rating left open.

### Questions

- Pattern: PQ-12 (each wallet's guardian side authority) or PQ-29 (a shared module one key set controls)? Rating?
