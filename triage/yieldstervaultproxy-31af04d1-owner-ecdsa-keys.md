---
id: yieldstervaultproxy-31af04d1-owner-ecdsa-keys
format: 2
title: One forged key could move this Yieldster vault's funds through a module
status: candidate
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
  code: verified
  code_url: https://etherscan.io/address/0x31af04d1782b9d9d615f698770ca8b90b1119b78#code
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
reviews: []
related: []
---

## What happens

This Yieldster vault, a Safe-like 2-of-2 wallet, checks its owners by ECDSA. An enabled executor module also lets one owner's key move funds with no second signature. A quantum computer that derives that one key can take what the vault holds.

## Evidence

- A [real transaction](https://etherscan.io/tx/0x718b4c716df0944e8d126bd1fe7782b8cefd75ed087af7aed1be16be03715aef) carries two ECDSA signatures that recover to the vault's two owners, and the vault accepts them at the block.
- The [executor module](https://etherscan.io/address/0x4cfe31ea54d57e1aed67a1a16f137969895005a3#code) runs any transfer the fixed key 0xd5f051bf...ac78 sends, with no other signature; the other owner is refused.
- The [vault](https://etherscan.io/address/0x31af04d1782b9d9d615f698770ca8b90b1119b78) holds 0 ETH.

## Reviewer notes

### Mechanism

YieldsterVaultProxy delegates every call to 0x5be481e3858454ddfd8e45702b52c90559cc75fd (unverified, VERSION 1.4.1, Safe-like with Safe's GS error codes). Owners 0x97801e4a447d11816689f50d569e741cfe6ecac3 and 0xd5f051bf790323aa49096293252f3efe5a81ac78, threshold 2. Four modules are enabled. The executor module 0x4cfe31ea54d57e1aed67a1a16f137969895005a3 (unverified, 1,665 bytes) compares CALLER with the immutable 0xd5f051bf790323aa49096293252f3efe5a81ac78, checks a deadline and a one-time nonce, then calls execTransactionFromModule on the vault: that one key moves funds alone, a side authority beside the owner set. The same key is also an owner and controls the other Yieldster vaults.

### Checks

- Header facts: this address alone, at block 26,590,000.
- Ruled out: a guard: the guard slot is empty.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode, decompiled modules and on-chain calls (task #557, row 97 of the post-snapshot proxy rows of #524).

### Questions

- Whether the singleton lets a contract owner sign (ERC-1271) was not read: it carries Safe's error codes but not GS024, Safe's contract-signature error.
- The scaffold's admin 0xde599b4a is answered through the vault's fallback handler 0x18cf6e0c (an ERC-4337 module), whose owner can call setEntryPoint; whether a replaced entry point can move funds was not executed.
- The timelock module 0xfb4138a9 and the policy module were not decompiled in full.
