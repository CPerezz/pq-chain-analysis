---
id: hull-4ff5a733-passkey-signer
format: 2
title: 'Token and NFT vault with a passkey signer a quantum attacker could forge'
status: candidate
severity: MEDIUM
justification: 'A P-256 passkey is one of three signers of the vault; in the verified version, two can rotate it to another signer.'
category: classical-exposure
pattern: PQ-9
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x4ff5a7335a6dcec0f667158702da98f25b4d85c2"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x4ff5a7335a6dcec0f667158702da98f25b4d85c2#code
  proxy_of: "0x4d447c132881477350e526fc5b4d7cd4ca1dbf0f"
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Rotate the passkey and the owner wallet to contract signers that check post-quantum signatures, using two current keys.'
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0x4ff5a7335a6dcec0f667158702da98f25b4d85c2'
  has: '734d447c132881477350e526fc5b4d7cd4ca1dbf0f5af4'
  says: 'the vault is a minimal clone that delegates every call to one fixed implementation, with no upgrade path'
  for:
  - proxy_of
  - upgradeable
  - what
- id: q
  selector: '0x4d447c132881477350e526fc5b4d7cd4ca1dbf0f'
  fn: 'queue((uint8,address,uint256,uint256,address,bytes32,bytes32,bytes,uint256,uint256,uint256,uint256),bytes[3])'
  says: 'the implementation has the two-signature queue entry point of the verified Hull'
  for:
  - what
  - notes
- id: x
  selector: '0x4d447c132881477350e526fc5b4d7cd4ca1dbf0f'
  fn: 'expedite((uint8,address,uint256,uint256,address,bytes32,bytes32,bytes,uint256,uint256,uint256,uint256),bytes[3])'
  says: 'the implementation has the three-signature expedite entry point of the verified Hull'
  for:
  - what
- id: rv
  selector: '0x4d447c132881477350e526fc5b4d7cd4ca1dbf0f'
  fn: 'revoke(bytes32,uint8,bytes)'
  says: 'the implementation has the revoke entry point of the verified Hull'
  for:
  - notes
- id: p256
  bytecode: '0x4d447c132881477350e526fc5b4d7cd4ca1dbf0f'
  has: '6101005afa'
  says: 'the implementation staticcalls the P-256 precompile at 0x100'
  for:
  - evidence-1
  - what
- id: halfn
  bytecode: '0x4d447c132881477350e526fc5b4d7cd4ca1dbf0f'
  has: '7fffffff800000007fffffffffffffffde737d56d38bcf4279dce5617e3192a8'
  says: 'the implementation carries half the P-256 group order, the malleability bound of a P-256 check'
  for:
  - evidence-1
- id: bx
  call: '0x4ff5a7335a6dcec0f667158702da98f25b4d85c2'
  fn: 'signerBx()(bytes32)'
  is: '0x1cf1c7d61f6fee6a23cc95f41efabdd32e0768c41c3f2bc502f9413413492dfc'
  says: 'signer B x coordinate is set'
  for:
  - evidence-2
  - what
- id: by
  call: '0x4ff5a7335a6dcec0f667158702da98f25b4d85c2'
  fn: 'signerBy()(bytes32)'
  is: '0x715a65906ca3874714b8bea546e4ba0de6acfaadb498c6c8b9d85b32166143da'
  says: 'signer B y coordinate is non-zero: in the verified Hull that makes signer B a passkey'
  for:
  - evidence-2
  - what
- id: signera
  call: '0x4ff5a7335a6dcec0f667158702da98f25b4d85c2'
  fn: 'signerA()(address)'
  is: '0x5c04911ba3a457de6fa0357b339220e4e034e8f7'
  says: 'signer A, the owner wallet'
  for:
  - evidence-3
- id: a-code
  code: '0x5c04911ba3a457de6fa0357b339220e4e034e8f7'
  is: empty
  says: 'signer A is an address with no code, signing with an ECDSA key'
  for:
  - evidence-3
- id: signerc
  call: '0x4ff5a7335a6dcec0f667158702da98f25b4d85c2'
  fn: 'signerC()(address)'
  is: '0x02e846d7eaaa0bf80548b0e72ab1992217c196bc'
  says: 'signer C, the operator'
  for:
  - notes
- id: created
  tx: '0xff2cb7b2b141f031f4337ff70e609958b15c558a3923f55684ecdfd46b002dda'
  ok: True
  says: 'the transaction that created the vault succeeded'
  for:
  - evidence-2
  - notes
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This vault, an unverified version of Hull, keeps a user's assets under three signers; signer B is a passkey (P-256). In the verified Hull any two signers queue a withdrawal, so a quantum attacker who derives the passkey's key needs one more. Whether this version does the same is not established.

## Evidence

- The [vault code](https://etherscan.io/address/0x4d447c132881477350e526fc5b4d7cd4ca1dbf0f#code) calls the P-256 precompile and has the queue, expedite and revoke entry points of the verified Hull.
- The [creating transaction](https://etherscan.io/tx/0xff2cb7b2b141f031f4337ff70e609958b15c558a3923f55684ecdfd46b002dda) set this vault's signer B as a P-256 key; both coordinates are still set.
- Its signer A, [the owner's wallet](https://etherscan.io/address/0x5c04911ba3a457de6fa0357b339220e4e034e8f7), is an address with no code, which signs with an ECDSA key.

## Reviewer notes

### Mechanism

Same deployer (0xc7da1b9c96110b7ff3e32186826cf7d0abd94738) and same selectors (queue, execute, expedite, revoke, signerA, signerBx, signerBy, signerC) as Hull 0xb47e03c9b3634af85403d877dabee8a65525d982, whose source is verified with HullFactory 0x213ae75f2c2595ce81b58d07574caac16fa35777: there signer B with a non-zero y is checked as a WebAuthn P-256 assertion, any two signers queue an operation that runs after exitDelay, all three expedite it, and a queued RotateSigner replaces a signer. The vault is a 44-byte clone of 0x4d447c132881477350e526fc5b4d7cd4ca1dbf0f, made by factory 0xf67d4cdc1c5a5c9e2a10d5c1577c950443ef0b1b; there is no upgrade path in the clone. Signers: A 0x5c04911ba3a457de6fa0357b339220e4e034e8f7, B the passkey (0x1cf1c7d61f6fee6a..., 0x715a65906ca38747...), C 0x02e846d7eaaa0bf80548b0e72ab1992217c196bc (operator contract). exitDelay 360 seconds.

### Checks

- Value at block 26,590,000: $0. Blockscout lists 0 transactions sent to the vault.
- The implementation's runtime code differs from the verified Hull's; it was not decompiled.

### History

- 2026-12-09: filed for task #465: vault created at block 26,488,678, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.

### Questions

- Does this version, like the verified Hull, need two of the three signers to queue a withdrawal, and let two signers rotate the passkey?
- Which team runs Hull: no verified source or team statement names the project.
