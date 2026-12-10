---
id: yieldstervaultproxy-6346e740-owner-ecdsa-keys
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
  address: '0x6346e7407681810267ee418af398f1eea9c792a3'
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
  - '0x6346e7407681810267ee418af398f1eea9c792a3'
  is: '0'
  says: the wallet holds 0 ETH
  for:
  - evidence-3
- id: version
  call: '0x6346e7407681810267ee418af398f1eea9c792a3'
  fn: VERSION()(string)
  is: '1.4.1'
  says: the singleton names itself 1.4.1
  for:
  - notes
- id: threshold
  call: '0x6346e7407681810267ee418af398f1eea9c792a3'
  fn: getThreshold()(uint256)
  is: 2
  says: 2 owner signatures are needed
  for:
  - what
  - justification
- id: owners
  call: '0x6346e7407681810267ee418af398f1eea9c792a3'
  fn: getOwners()(address[])
  is:
  - '0xcf6a27c4193e8f6819abdeabeb1e22fc3ae3a169'
  - '0xd5f051bf790323aa49096293252f3efe5a81ac78'
  says: the vault has two owners
  for:
  - what
  - evidence-1
- id: code-o1
  code: '0xcf6a27c4193e8f6819abdeabeb1e22fc3ae3a169'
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
  call: '0x6346e7407681810267ee418af398f1eea9c792a3'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 10
  is:
  - - '0x4cfe31ea54d57e1aed67a1a16f137969895005a3'
    - '0x6d45ce21cbdaaabe88eff26762a08b32974bffca'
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
  data: '0x70043f910000000000000000000000006346e7407681810267ee418af398f1eea9c792a300000000000000000000000000000000000000000000000000000000000f423f000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000d5f051bf790323aa49096293252f3efe5a81ac780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: execute from owner 2 runs a transfer of 0 ETH out of the vault with no other signature
  for:
  - what
  - evidence-2
  - justification
  from: '0xd5f051bf790323aa49096293252f3efe5a81ac78'
  is: 0x
- id: exec-other
  call: '0x4cfe31ea54d57e1aed67a1a16f137969895005a3'
  data: '0x70043f910000000000000000000000006346e7407681810267ee418af398f1eea9c792a300000000000000000000000000000000000000000000000000000000000f423f000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000d5f051bf790323aa49096293252f3efe5a81ac780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the other owner is refused
  for:
  - evidence-2
  from: '0xcf6a27c4193e8f6819abdeabeb1e22fc3ae3a169'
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
- id: ah-branch
  call: '0x6346e7407681810267ee418af398f1eea9c792a3'
  data: '0x12fb68e0deadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeef000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000cf6a27c4193e8f6819abdeabeb1e22fc3ae3a169000000000000000000000000000000000000000000000000000000000000000001'
  says: a v==1 signature is refused with GS025, so the singleton has the approved-hash route
  reverts_with: GS025
  for:
  - notes
- id: cs-branch
  call: '0x6346e7407681810267ee418af398f1eea9c792a3'
  data: '0x12fb68e0deadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeef000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020112233441122334411223344112233441122334411223344112233441122334400000000000000000000000000000000000000000000000000000000000000a2000000000000000000000000cf6a27c4193e8f6819abdeabeb1e22fc3ae3a16900000000000000000000000000000000000000000000000000000000000000650000000000000000000000000000000000000000000000000000000000000000650000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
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
  data: '0x7bb374280000000000000000000000006346e7407681810267ee418af398f1eea9c792a30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: executeUserOp is refused to an address that is not the entry point
  reverts_with: '0x85db247d'
  from: '0x00000000000000000000000000000000c0ffee01'
  for:
  - notes
- id: ep-fallback
  storage: '0x6346e7407681810267ee418af398f1eea9c792a3'
  slot: '0x6c9a6c4a39284e37ed1cf53d337577d14212a4870fb976a4366c693b939918d5'
  is: '0x00000000000000000000000018cf6e0c2c7c120a8228991e5bcc4cf6680d4989'
  says: the vault's fallback handler is the ERC-4337 module
  for:
  - notes
- id: six-impl
  storage: '0x6d45ce21cbdaaabe88eff26762a08b32974bffca'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000006b3a62361cc494e96c7052983107aebce632234'
  says: the second module is a proxy to 0x06b3a623
  for:
  - notes
- id: six-noexec
  bytecode: '0x06b3a62361cc494e96c7052983107aebce632234'
  has: 6a761202
  absent: true
  says: the second module's implementation carries no execTransactionFromModule selector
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
- id: guard
  storage: '0x6346e7407681810267ee418af398f1eea9c792a3'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no guard is set
  for:
  - notes
- id: impl
  storage: '0x6346e7407681810267ee418af398f1eea9c792a3'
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
  claims: "8e993f37c80d9f503dff392642526d0bed75cdfef5807ff359b95aa562e72889"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every fact and check re-read at the block holds; code now names the backed proxy_of '0x5be481e, not verified on Sourcify or Blockscout (#1114)"
  claims: "d5077de57e85144f5883a3065d74d342db43e8d33c5a37121a776e4af780a875"
related: []
---

## What happens

This Yieldster vault, a 2-of-2 wallet, checks its owners by ECDSA. Owner 2's key alone moves funds through an enabled executor module, and the key owning its ERC-4337 module can do the same through the entry point. A quantum computer that derives either key can take what the vault holds.

## Evidence

- The [vault](https://etherscan.io/address/0x6346e7407681810267ee418af398f1eea9c792a3#readProxyContract) needs 2 of 2 owner signatures; both owners are plain keys.
- The [executor module](https://etherscan.io/address/0x4cfe31ea54d57e1aed67a1a16f137969895005a3#code) runs any transfer the fixed key 0xd5f051bf...ac78 sends, with no other signature; the other owner is refused.
- The [vault](https://etherscan.io/address/0x6346e7407681810267ee418af398f1eea9c792a3) holds 0 ETH.

## Reviewer notes

### Mechanism

YieldsterVaultProxy delegates every call to 0x5be481e3858454ddfd8e45702b52c90559cc75fd (unverified, VERSION 1.4.1, Safe-like with Safe's GS error codes). Owners 0xcf6a27c4193e8f6819abdeabeb1e22fc3ae3a169 and 0xd5f051bf790323aa49096293252f3efe5a81ac78, threshold 2. The singleton does let a contract owner sign: its v==0 branch checks keccak(data) against the hash (GS027) and calls the owner contract's legacy isValidSignature(bytes,bytes), and its v==1 branch takes approved hashes (GS025; approveHash and approvedHashes selectors are present), so the owners can migrate their accounts in place. Four modules are enabled. The executor module 0x4cfe31ea54d57e1aed67a1a16f137969895005a3 (unverified, 1,665 bytes) compares CALLER with the immutable 0xd5f051bf790323aa49096293252f3efe5a81ac78, checks a deadline and a one-time nonce, then calls execTransactionFromModule on the vault: that one key moves funds alone, a side authority beside the owner set. The same key is also an owner and controls the other Yieldster vaults. The second module 0x6d45ce21 is a proxy to 0x06b3a623 (unverified), whose code carries no execTransactionFromModule selector, so it has no module-execution path into the vault. The timelock module 0xfb4138a9 has no execute function at all and its owner is the deterministic-deployment factory 0x4e59b44847b379578588920cA78FbF26c0B4956C, which cannot call it. The vault's fallback handler is the ERC-4337 module 0x18cf6e0c2c7c120a8228991e5bcc4cf6680d4989, whose owner is the admin key 0xde599b4a8558f44435fdf39321888011081399b0 (nonce 11): setEntryPoint is owner-gated and executeUserOp entry-point-gated, so that key can replace the entry point and execute in the vault with no owner signature.

### Checks

- Header facts: this address alone, at block 26,590,000.
- Ruled out: a guard: the guard slot is empty.
- Ruled out: a module-execution path through the second module (checks six-impl and six-noexec).
- Ruled out: a timelock path into the vault (checks tl-noexec, tl-owner).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode, decompiled modules and on-chain calls (task #557, row 99 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading; the contract-signature and entry-point questions answered from probe calls, and the second module read through its implementation (task #849).
- 2026-12-10: code names the implementation the backed proxy_of runs, #1114.
