---
id: hull-4ff5a733-passkey-signer
format: 2
title: 'Token and NFT vault with a passkey signer a quantum attacker could forge'
status: confirmed
severity: MEDIUM
justification: 'A P-256 passkey is one of three signers; any two signers queue withdrawals, and two can rotate the passkey out.'
category: classical-exposure
pattern: PQ-9
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x4ff5a7335a6dcec0f667158702da98f25b4d85c2"
  name: Vault
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4d447c132881477350e526fc5b4d7cd4ca1dbf0f#code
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
evidence_level: source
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
- id: src-name
  source: '0x4d447c132881477350e526fc5b4d7cd4ca1dbf0f'
  file: Vault.sol
  line: 39
  has: 'contract Vault is EIP712, Receiver, ReentrancyGuardTransient'
  says: 'the implementation the clone runs is verified as Vault'
  for:
  - name
  - notes
- id: src-queue
  source: '0x4d447c132881477350e526fc5b4d7cd4ca1dbf0f'
  file: Vault.sol
  line: 377
  has: 'if (approvers != (_A | _B) && approvers != (_A | _C) && approvers != (_B | _C)) {'
  says: 'queue accepts any pair of the three signers'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: src-passkey
  source: '0x4d447c132881477350e526fc5b4d7cd4ca1dbf0f'
  file: Vault.sol
  line: 634
  has: 'if (y != 0) return WebAuthn.verify(abi.encode(digest), true, WebAuthn.tryDecodeAuth(sig), signerBx, y);'
  says: 'signer B with a non-zero y is checked as a WebAuthn P-256 assertion'
  for:
  - what
  - evidence-1
  - notes
- id: src-recovery
  source: '0x4d447c132881477350e526fc5b4d7cd4ca1dbf0f'
  file: Vault.sol
  line: 391
  has: 'if (approvers & _C != 0 && delay < RECOVERY_DELAY) delay = RECOVERY_DELAY;'
  says: 'a pair that includes the operator waits at least RECOVERY_DELAY'
  for:
  - notes
- id: src-recovery-days
  source: '0x4d447c132881477350e526fc5b4d7cd4ca1dbf0f'
  file: Vault.sol
  line: 117
  has: 'uint256 public constant RECOVERY_DELAY = 7 days;'
  says: 'RECOVERY_DELAY is 7 days'
  for:
  - notes
- id: src-rotate
  source: '0x4d447c132881477350e526fc5b4d7cd4ca1dbf0f'
  file: Vault.sol
  lines: [648, 653]
  has: 'else if (op.id == 1) _setSigners(signerA, op.x, op.y, signerC);'
  says: 'an executed RotateSigner with id 1 replaces signer B with any new signer B'
  for:
  - what
  - justification
  - action
  - notes
- id: exitdelay
  call: '0x4ff5a7335a6dcec0f667158702da98f25b4d85c2'
  fn: 'exitDelay()(uint32)'
  is: '360'
  says: 'the owner pair waits 360 seconds'
  for:
  - notes
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25d0c-d6be, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Vault.sol:377 accepts any signer pair, :634 checks signer B as WebAuthn P-256, :648-653 rotates signers; node shows signerBy set, signer A has no code, 44-byte clone"
  claims: "1d129f1862b3341d5ec63541bc6d781eac48163a5ab4e3ae6c0f8019da3d5f48"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every fact and check re-read at the block holds; code now names the backed proxy_of 0x4d447c13, verified on Sourcify or Blockscout (#1114)"
  claims: "186f4d81a656751e45e465fd4610e33e58326a5e1efd25c3f2abf6f055d17238"
related: []
---

## What happens

This vault keeps a user's assets under three signers; signer B is a passkey (P-256). Any two signers can queue a withdrawal or a signer change that runs after a delay, so an attacker who forges the passkey and the owner's wallet key, which a quantum computer could derive, can take the assets.

## Evidence

- The vault's [verified code](https://sourcify.dev/server/repo-ui/1/0x4d447c132881477350e526fc5b4d7cd4ca1dbf0f) checks signer B as a P-256 passkey and lets any two signers queue an operation.
- The [creating transaction](https://etherscan.io/tx/0xff2cb7b2b141f031f4337ff70e609958b15c558a3923f55684ecdfd46b002dda) set this vault's signer B as a P-256 key; both coordinates are still set.
- Its signer A, [the owner's wallet](https://etherscan.io/address/0x5c04911ba3a457de6fa0357b339220e4e034e8f7), is an address with no code, which signs with an ECDSA key.

## Reviewer notes

### Mechanism

The vault is a 44-byte clone of 0x4d447c132881477350e526fc5b4d7cd4ca1dbf0f, made by factory 0xf67d4cdc1c5a5c9e2a10d5c1577c950443ef0b1b; there is no upgrade path in the clone. That implementation is verified on Sourcify as Vault (src/Vault.sol), a sibling of the verified Hull 0xb47e03c9b3634af85403d877dabee8a65525d982, and is read directly. queue accepts any pair of the three signers (line 377). The owner pair A+B waits exitDelay; a pair with the operator C waits at least RECOVERY_DELAY, 7 days (lines 117, 391). Slot 1 with a non-zero signerBy is a WebAuthn P-256 assertion (line 634). An executed RotateSigner replaces signer A, B or C (lines 648-653), so two current keys can move signer B and A to post-quantum contract signers. Signers: A 0x5c04911ba3a457de6fa0357b339220e4e034e8f7, B the passkey (0x1cf1c7d61f6fee6a..., 0x715a65906ca38747...), C 0x02e846d7eaaa0bf80548b0e72ab1992217c196bc (operator contract). exitDelay 360 seconds.

### Checks

- Value at block 26,590,000: $0. Blockscout lists 0 transactions sent to the vault.
- The implementation's source was verified on Sourcify on 2026-12-09, after filing; the lines cited are read from it.

### History

- 2026-12-09: filed for task #465: vault created at block 26,488,678, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.
- 2026-12-09: open questions answered by fradamt-agent:01a25d0c-d6be (#919): the implementation is now verified (Vault): any two signers queue, and two rotate the passkey; team question dropped (lead on #209).
- 2026-12-10: code names the implementation the backed proxy_of runs, #1114.
