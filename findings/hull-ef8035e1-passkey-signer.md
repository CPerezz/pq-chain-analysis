---
id: hull-ef8035e1-passkey-signer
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
  address: "0xef8035e135bb5190dff73b0a60718b5d09062b90"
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
  bytecode: '0xef8035e135bb5190dff73b0a60718b5d09062b90'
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
  call: '0xef8035e135bb5190dff73b0a60718b5d09062b90'
  fn: 'signerBx()(bytes32)'
  is: '0x911f1871429a060f5bbd84f7c6f490a4f9e9d4ea2e1defb5b0b04b716c8981f7'
  says: 'signer B x coordinate is set'
  for:
  - evidence-2
  - what
- id: by
  call: '0xef8035e135bb5190dff73b0a60718b5d09062b90'
  fn: 'signerBy()(bytes32)'
  is: '0x6c2780dfd4fd8ba1ecc0c76d14bb3281f50760610446345ae903fef238b9ac8d'
  says: 'signer B y coordinate is non-zero: in the verified Hull that makes signer B a passkey'
  for:
  - evidence-2
  - what
- id: signera
  call: '0xef8035e135bb5190dff73b0a60718b5d09062b90'
  fn: 'signerA()(address)'
  is: '0xddb9ab1421e6f1d864c01ba63fb05b183d5ea4d4'
  says: 'signer A, the owner wallet'
  for:
  - evidence-3
- id: a-code
  code: '0xddb9ab1421e6f1d864c01ba63fb05b183d5ea4d4'
  is: empty
  says: 'signer A is an address with no code, signing with an ECDSA key'
  for:
  - evidence-3
- id: signerc
  call: '0xef8035e135bb5190dff73b0a60718b5d09062b90'
  fn: 'signerC()(address)'
  is: '0x02e846d7eaaa0bf80548b0e72ab1992217c196bc'
  says: 'signer C, the operator'
  for:
  - notes
- id: created
  tx: '0xe038a1a605ff06d35c03126e45af56c561fbcadc0df4681c1dbb6c7840a8cc89'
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
  call: '0xef8035e135bb5190dff73b0a60718b5d09062b90'
  fn: 'exitDelay()(uint32)'
  is: '86400'
  says: 'the owner pair waits 86,400 seconds'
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
  note: "tools/verify_card.py, another model, from --prepare: Vault.sol:377 accepts any signer pair, :634 checks signer B as WebAuthn P-256, :648-653 rotates signers; node shows signerBy set, signer A has no code, exitDelay 86400, 44-byte clone"
  claims: "e00917f5a7a04b4a41986bfe85d987cd0c62407ceb9d344479c2cba3ce343cbf"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every fact and check re-read at the block holds; code now names the backed proxy_of 0x4d447c13, verified on Sourcify or Blockscout (#1114)"
  claims: "3de7c25ad6864ccfbac1a5db2c6254b7f119d3dc48ad200cae2642a5727fdba0"
related: []
---

## What happens

This vault keeps a user's assets under three signers; signer B is a passkey (P-256). Any two signers can queue a withdrawal or a signer change that runs after a delay, so an attacker who forges the passkey and the owner's wallet key, which a quantum computer could derive, can take the assets.

## Evidence

- The vault's [verified code](https://sourcify.dev/server/repo-ui/1/0x4d447c132881477350e526fc5b4d7cd4ca1dbf0f) checks signer B as a P-256 passkey and lets any two signers queue an operation.
- The [creating transaction](https://etherscan.io/tx/0xe038a1a605ff06d35c03126e45af56c561fbcadc0df4681c1dbb6c7840a8cc89) set this vault's signer B as a P-256 key; both coordinates are still set.
- Its signer A, [the owner's wallet](https://etherscan.io/address/0xddb9ab1421e6f1d864c01ba63fb05b183d5ea4d4), is an address with no code, which signs with an ECDSA key.

## Reviewer notes

### Mechanism

The vault is a 44-byte clone of 0x4d447c132881477350e526fc5b4d7cd4ca1dbf0f, made by factory 0xf67d4cdc1c5a5c9e2a10d5c1577c950443ef0b1b; there is no upgrade path in the clone. That implementation is verified on Sourcify as Vault (src/Vault.sol), a sibling of the verified Hull 0xb47e03c9b3634af85403d877dabee8a65525d982, and is read directly. queue accepts any pair of the three signers (line 377). The owner pair A+B waits exitDelay; a pair with the operator C waits at least RECOVERY_DELAY, 7 days (lines 117, 391). Slot 1 with a non-zero signerBy is a WebAuthn P-256 assertion (line 634). An executed RotateSigner replaces signer A, B or C (lines 648-653), so two current keys can move signer B and A to post-quantum contract signers. Signers: A 0xddb9ab1421e6f1d864c01ba63fb05b183d5ea4d4, B the passkey (0x911f1871429a060f..., 0x6c2780dfd4fd8ba1...), C 0x02e846d7eaaa0bf80548b0e72ab1992217c196bc (operator contract). exitDelay 86400 seconds.

### Checks

- Value at block 26,590,000: $0. Blockscout lists 0 transactions sent to the vault.
- The implementation's source was verified on Sourcify on 2026-12-09, after filing; the lines cited are read from it.

### History

- 2026-12-09: filed for task #465: vault created at block 26,492,421, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.
- 2026-12-09: open questions answered by fradamt-agent:01a25d0c-d6be (#919): the implementation is now verified (Vault): any two signers queue, and two rotate the passkey; team question dropped (lead on #209).
- 2026-12-10: code names the implementation the backed proxy_of runs, #1114.
