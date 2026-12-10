---
id: yieldstervaultproxy-31af04d1-owner-ecdsa-keys
format: 2
title: One forged key could move this Yieldster vault's funds through a module
status: confirmed
severity: MEDIUM
justification: Owner 2's key alone moves funds through an enabled module; the fix needs a vault transaction by both owners.
category: quantum-exposure
pattern: PQ-12
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x31af04d1782b9d9d615f698770ca8b90b1119b78'
  name: YieldsterVaultProxy
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x5be481e3858454ddfd8e45702b52c90559cc75fd#code
  proxy_of: '0x5be481e3858454ddfd8e45702b52c90559cc75fd'
  copies: 1
  family: null
  upgradeable: null
  admin: '0xde599b4a8558f44435fdf39321888011081399b0'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Disable the executor module with disableModule, then move both owners to post-quantum signers or move the funds.
evidence_level: onchain
checks:
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x31af04d1782b9d9d615f698770ca8b90b1119b78'
  is: '0'
  says: the wallet holds 0 ETH
  for:
  - evidence-3
- id: version
  call: '0x31af04d1782b9d9d615f698770ca8b90b1119b78'
  fn: VERSION()(string)
  is: '1.4.1'
  says: the singleton names itself 1.4.1
  for:
  - notes
- id: threshold
  call: '0x31af04d1782b9d9d615f698770ca8b90b1119b78'
  fn: getThreshold()(uint256)
  is: 2
  says: 2 owner signatures are needed
  for:
  - what
  - justification
- id: owners
  call: '0x31af04d1782b9d9d615f698770ca8b90b1119b78'
  fn: getOwners()(address[])
  is:
  - '0x97801e4a447d11816689f50d569e741cfe6ecac3'
  - '0xd5f051bf790323aa49096293252f3efe5a81ac78'
  says: the vault has two owners
  for:
  - what
  - evidence-1
- id: code-o1
  code: '0x97801e4a447d11816689f50d569e741cfe6ecac3'
  is: empty
  says: owner 1 has no code
  for:
  - what
- id: code-sh
  code: '0xd5f051bf790323aa49096293252f3efe5a81ac78'
  is: empty
  says: owner 2 has no code
  for:
  - what
  - evidence-2
- id: nonce-sh
  nonce: '0xd5f051bf790323aa49096293252f3efe5a81ac78'
  is: 134
  says: owner 2 is a live key that has sent 134 transactions
  for:
  - evidence-2
  - notes
- id: modules
  call: '0x31af04d1782b9d9d615f698770ca8b90b1119b78'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 10
  is:
  - - '0x03968d9d39bb186bbe0b1104882eb5a133148f8f'
    - '0x4cfe31ea54d57e1aed67a1a16f137969895005a3'
    - '0xfb4138a93e84c1082e081ca5749a39049273c830'
    - '0x18cf6e0c2c7c120a8228991e5bcc4cf6680d4989'
  - '0x0000000000000000000000000000000000000001'
  says: four modules are enabled
  for:
  - what
  - evidence-2
- id: executor
  call: '0x4cfe31ea54d57e1aed67a1a16f137969895005a3'
  fn: executor()(address)
  is: '0xd5f051bf790323aa49096293252f3efe5a81ac78'
  says: the executor module answers only owner 2's key
  for:
  - what
  - evidence-2
  - justification
- id: exec-gate
  bytecode: '0x4cfe31ea54d57e1aed67a1a16f137969895005a3'
  has: 7f000000000000000000000000d5f051bf790323aa49096293252f3efe5a81ac78161461015f57
  says: the executor compares CALLER with that constant
  for:
  - evidence-2
  - what
- id: exec-run
  call: '0x4cfe31ea54d57e1aed67a1a16f137969895005a3'
  data: '0x70043f9100000000000000000000000031af04d1782b9d9d615f698770ca8b90b1119b7800000000000000000000000000000000000000000000000000000000000f423f000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000d5f051bf790323aa49096293252f3efe5a81ac780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: execute from owner 2 runs a transfer of 0 ETH out of the vault with no other signature
  for:
  - what
  - evidence-2
  - justification
  from: '0xd5f051bf790323aa49096293252f3efe5a81ac78'
  is: 0x
- id: exec-other
  call: '0x4cfe31ea54d57e1aed67a1a16f137969895005a3'
  data: '0x70043f9100000000000000000000000031af04d1782b9d9d615f698770ca8b90b1119b7800000000000000000000000000000000000000000000000000000000000f423f000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000d5f051bf790323aa49096293252f3efe5a81ac780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the other owner is refused
  for:
  - evidence-2
  from: '0x97801e4a447d11816689f50d569e741cfe6ecac3'
  reverts_with: '0x82b42900'
- id: modexec
  selector: '0x5be481e3858454ddfd8e45702b52c90559cc75fd'
  fn: execTransactionFromModule(address,uint256,bytes,uint8)
  says: the singleton lets enabled modules execute
  for:
  - what
- id: disable
  selector: '0x5be481e3858454ddfd8e45702b52c90559cc75fd'
  fn: disableModule(address,address)
  says: modules can be disabled
  for:
  - action
- id: gs026
  bytecode: '0x5be481e3858454ddfd8e45702b52c90559cc75fd'
  has: '4753303236'
  says: the singleton carries Safe's owner check error GS026
  for:
  - notes
- id: rec1
  call: '0x0000000000000000000000000000000000000001'
  data: '0xcbd188ec3be206ab070b9e3438e4153c931959df768d9bb8caba2f796672e436000000000000000000000000000000000000000000000000000000000000001ccd2a77cdbdd25fddc5e94d76e06af697c784ab4f5acb18e38e5435a27110d9792fbb6c1dac41b84cfaa33b78169f198e13fe6f1f9e6e88230bfb770114639c83'
  says: a real owner signature recovers to owner 1
  for:
  - evidence-1
  - what
  is: '0x00000000000000000000000097801e4a447d11816689f50d569e741cfe6ecac3'
- id: rec2
  call: '0x0000000000000000000000000000000000000001'
  data: '0xcbd188ec3be206ab070b9e3438e4153c931959df768d9bb8caba2f796672e436000000000000000000000000000000000000000000000000000000000000001ccb078c7ece6d1140f81f3667bcbc326a5449fc2a3cccf6cc228f24eaf3dca9cb7c4fe66e99b8434cecbb66577213976032edd08a6c4a5bfc26bdfba88d1255e9'
  says: and the second to owner 2
  for:
  - evidence-1
  - what
  is: '0x000000000000000000000000d5f051bf790323aa49096293252f3efe5a81ac78'
- id: checksig
  call: '0x31af04d1782b9d9d615f698770ca8b90b1119b78'
  fn: checkNSignatures(bytes32,bytes,bytes,uint256)()
  args:
  - '0xcbd188ec3be206ab070b9e3438e4153c931959df768d9bb8caba2f796672e436'
  - 0x
  - '0xcd2a77cdbdd25fddc5e94d76e06af697c784ab4f5acb18e38e5435a27110d9792fbb6c1dac41b84cfaa33b78169f198e13fe6f1f9e6e88230bfb770114639c831ccb078c7ece6d1140f81f3667bcbc326a5449fc2a3cccf6cc228f24eaf3dca9cb7c4fe66e99b8434cecbb66577213976032edd08a6c4a5bfc26bdfba88d1255e91c'
  - 2
  is: []
  says: the vault accepts those two ECDSA signatures at the block
  for:
  - evidence-1
  - what
- id: checksig-bad
  call: '0x31af04d1782b9d9d615f698770ca8b90b1119b78'
  data: '0x12fb68e0cbd188ec3be206ab070b9e3438e4153c931959df768d9bb8caba2f796672e437000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082cd2a77cdbdd25fddc5e94d76e06af697c784ab4f5acb18e38e5435a27110d9792fbb6c1dac41b84cfaa33b78169f198e13fe6f1f9e6e88230bfb770114639c831ccb078c7ece6d1140f81f3667bcbc326a5449fc2a3cccf6cc228f24eaf3dca9cb7c4fe66e99b8434cecbb66577213976032edd08a6c4a5bfc26bdfba88d1255e91c000000000000000000000000000000000000000000000000000000000000'
  says: a changed hash is refused
  for:
  - evidence-1
  reverts_with: GS026
- id: tx
  tx: '0x718b4c716df0944e8d126bd1fe7782b8cefd75ed087af7aed1be16be03715aef'
  to: '0x31af04d1782b9d9d615f698770ca8b90b1119b78'
  ok: true
  says: an owner-signed execTransaction succeeded
  for:
  - evidence-1
  - notes
- id: ah-branch
  call: '0x31af04d1782b9d9d615f698770ca8b90b1119b78'
  data: '0x12fb68e0deadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeef000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004100000000000000000000000097801e4a447d11816689f50d569e741cfe6ecac3000000000000000000000000000000000000000000000000000000000000000001'
  says: a v==1 signature is refused with GS025, so the singleton has the approved-hash route
  reverts_with: GS025
  for:
  - notes
- id: cs-branch
  call: '0x31af04d1782b9d9d615f698770ca8b90b1119b78'
  data: '0x12fb68e0deadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeef000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020112233441122334411223344112233441122334411223344112233441122334400000000000000000000000000000000000000000000000000000000000000a200000000000000000000000097801e4a447d11816689f50d569e741cfe6ecac300000000000000000000000000000000000000000000000000000000000000650000000000000000000000000000000000000000000000000000000000000000650000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: a v==0 contract-signature blob whose hash does not match its data is refused with GS027, so the singleton has the contract-signature branch
  reverts_with: GS027
  for:
  - notes
- id: ep-owner
  call: '0x18cf6e0c2c7c120a8228991e5bcc4cf6680d4989'
  fn: owner()(address)
  is: '0x000000000000000000000000de599b4a8558f44435fdf39321888011081399b0'
  says: the ERC-4337 module's owner is the admin key 0xde599b4a
  for:
  - notes
- id: ep-set
  call: '0x18cf6e0c2c7c120a8228991e5bcc4cf6680d4989'
  data: '0x584465f20000000000000000000000000000000000000000000000000000000000000001'
  says: setEntryPoint is refused to an outside address
  reverts_with: '0x82b42900'
  from: '0x00000000000000000000000000000000c0ffee01'
  for:
  - notes
- id: ep-exec
  call: '0x18cf6e0c2c7c120a8228991e5bcc4cf6680d4989'
  data: '0x7bb3742800000000000000000000000031af04d1782b9d9d615f698770ca8b90b1119b780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: executeUserOp is refused to an address that is not the entry point
  reverts_with: '0x85db247d'
  from: '0x00000000000000000000000000000000c0ffee01'
  for:
  - notes
- id: ep-fallback
  storage: '0x31af04d1782b9d9d615f698770ca8b90b1119b78'
  slot: '0x6c9a6c4a39284e37ed1cf53d337577d14212a4870fb976a4366c693b939918d5'
  is: '0x00000000000000000000000018cf6e0c2c7c120a8228991e5bcc4cf6680d4989'
  says: the vault's fallback handler is the ERC-4337 module
  for:
  - notes
- id: tl-noexec
  bytecode: '0xfb4138a93e84c1082e081ca5749a39049273c830'
  has: 6a761202
  absent: true
  says: the timelock module carries no execTransactionFromModule selector
  for:
  - notes
- id: tl-owner
  call: '0xfb4138a93e84c1082e081ca5749a39049273c830'
  fn: owner()(address)
  is: '0x0000000000000000000000004e59b44847b379578588920ca78fbf26c0b4956c'
  says: the timelock module's owner is the deterministic-deployment factory, which cannot call it
  for:
  - notes
- id: pm-noexec
  bytecode: '0x03968d9d39bb186bbe0b1104882eb5a133148f8f'
  has: 6a761202
  absent: true
  says: the policy module carries no execTransactionFromModule selector
  for:
  - notes
- id: pm-policy
  call: '0x03968d9d39bb186bbe0b1104882eb5a133148f8f'
  fn: policies(address)(address)
  args:
  - '0x31af04d1782b9d9d615f698770ca8b90b1119b78'
  is: '0x00000000000000000000000097801e4a447d11816689f50d569e741cfe6ecac3'
  says: the vault's registered policy address is its own owner 1, so the module adds no authority
  for:
  - notes
- id: guard
  storage: '0x31af04d1782b9d9d615f698770ca8b90b1119b78'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no guard is set
  for:
  - notes
- id: impl
  storage: '0x31af04d1782b9d9d615f698770ca8b90b1119b78'
  slot: '0x0'
  is: '0x0000000000000000000000005be481e3858454ddfd8e45702b52c90559cc75fd'
  says: slot 0 holds the singleton
  for:
  - proxy_of
sources:
- who: skylenet:T-01a25beb-24ce-715d-b647-980772a81fba (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The singleton recovers owners by ecrecover, the executor module moves funds for one owner's key alone, and the ERC-4337 module's owner can execute through a replaced entry point."
  claims: "7e6cd3fe09a9fd8bdaefdb489952f93b46ef63d795709a0972d72348964bc29b"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every fact and check re-read at the block holds; code now names the backed proxy_of '0x5be481e, not verified on Sourcify or Blockscout (#1114)"
  claims: "0c1c2d4ec6bb70573c38a12e7542d5d4135f345b34ad58e742d181d0ad3a1d51"
related: []
---

## What happens

This Yieldster vault, a 2-of-2 wallet, checks its owners by ECDSA. Owner 2's key alone moves funds through an enabled executor module, and the key owning its ERC-4337 module can do the same through the entry point. A quantum computer that derives either key can take what the vault holds.

## Evidence

- A [real transaction](https://etherscan.io/tx/0x718b4c716df0944e8d126bd1fe7782b8cefd75ed087af7aed1be16be03715aef) carries two ECDSA signatures that recover to the vault's two owners, and the vault accepts them at the block.
- The [executor module](https://etherscan.io/address/0x4cfe31ea54d57e1aed67a1a16f137969895005a3#code) runs any transfer the fixed key 0xd5f051bf...ac78 sends, with no other signature; the other owner is refused.
- The [vault](https://etherscan.io/address/0x31af04d1782b9d9d615f698770ca8b90b1119b78) holds 0 ETH.

## Reviewer notes

### Mechanism

YieldsterVaultProxy delegates every call to 0x5be481e3858454ddfd8e45702b52c90559cc75fd (unverified, VERSION 1.4.1, Safe-like with Safe's GS error codes). Owners 0x97801e4a447d11816689f50d569e741cfe6ecac3 and 0xd5f051bf790323aa49096293252f3efe5a81ac78, threshold 2. The singleton does let a contract owner sign: its v==0 branch checks keccak(data) against the hash (GS027) and calls the owner contract's legacy isValidSignature(bytes,bytes), and its v==1 branch takes approved hashes (GS025; approveHash and approvedHashes selectors are present), so the owners can migrate their accounts in place. Four modules are enabled. The executor module 0x4cfe31ea54d57e1aed67a1a16f137969895005a3 (unverified, 1,665 bytes) compares CALLER with the immutable 0xd5f051bf790323aa49096293252f3efe5a81ac78, checks a deadline and a one-time nonce, then calls execTransactionFromModule on the vault: that one key moves funds alone, a side authority beside the owner set. The same key is also an owner and controls the other Yieldster vaults. The vault's fallback handler is the ERC-4337 module 0x18cf6e0c2c7c120a8228991e5bcc4cf6680d4989, whose owner is the admin key 0xde599b4a8558f44435fdf39321888011081399b0 (nonce 11): setEntryPoint is owner-gated and executeUserOp entry-point-gated, so that key can replace the entry point and execute in the vault with no owner signature. The timelock module 0xfb4138a9 has no execute function at all and its owner is the deterministic-deployment factory 0x4e59b44847b379578588920cA78FbF26c0B4956C, which cannot call it; the policy module 0x03968d9d is a registry whose entry for this vault is owner 1's own address. Neither moves funds.

### Checks

- Header facts: this address alone, at block 26,590,000.
- Ruled out: a guard: the guard slot is empty.
- Ruled out: a timelock or policy path into the vault (checks tl-noexec, tl-owner, pm-noexec, pm-policy).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode, decompiled modules and on-chain calls (task #557, row 97 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading; the contract-signature, entry-point and module questions answered from probe calls and the modules' bytecode (task #849).
- 2026-12-10: code names the implementation the backed proxy_of runs, #1114.
