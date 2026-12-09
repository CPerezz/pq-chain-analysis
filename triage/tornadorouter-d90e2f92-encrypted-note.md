---
id: tornadorouter-d90e2f92-encrypted-note
format: 2
title: Tornado Cash encrypted deposit notes could be decrypted and withdrawn
status: candidate
severity: CRITICAL
justification: A published note's ciphertext holds the deposit's withdraw secret; decrypting it withdraws honestly,
  immutably.
category: quantum-exposure
pattern: PQ-38
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xd90e2f925da726b50c4ed8d0fb90ad053324f31b"
  name: "TornadoRouter"
  project: tornado-cash
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd90e2f925da726b50c4ed8d0fb90ad053324f31b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 387048035
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: Warn note-backup users to withdraw their deposits before a quantum computer exists; the pools and their note
  events cannot be changed.
evidence_level: source
checks:
- id: note-event
  source: "0xd90e2f925da726b50c4ed8d0fb90ad053324f31b"
  file: contracts/tornado-proxy/TornadoRouter.sol
  line: 17
  has: event EncryptedNote(address indexed sender, bytes encryptedNote);
  says: the router emits an encrypted note as an event
  for:
  - what
  - evidence-1
- id: deposit-emits
  source: "0xd90e2f925da726b50c4ed8d0fb90ad053324f31b"
  file: contracts/tornado-proxy/TornadoRouter.sol
  line: 55
  has: emit EncryptedNote(msg.sender, _encryptedNote);
  says: every deposit publishes the depositor's encrypted note
  for:
  - what
  - evidence-1
- id: backup-emits
  source: "0xd90e2f925da726b50c4ed8d0fb90ad053324f31b"
  file: contracts/tornado-proxy/TornadoRouter.sol
  line: 91
  has: emit EncryptedNote(msg.sender, _encryptedNotes[i]);
  says: backupNotes republishes encrypted notes on demand
  for:
  - what
  - notes
- id: echoer
  code: "0x9b27dd5bb15d42dc224fcd0b7caebbe16161df42"
  is: contract
  says: a second contract, the Echoer, publishes the data users broadcast (their static recipient keys)
  for:
  - what
  - evidence-2
- id: echo-fn
  source: "0x9b27dd5bb15d42dc224fcd0b7caebbe16161df42"
  file: Echoer.sol
  line: 6
  has: function echo(bytes calldata _data) external {
  says: anyone may broadcast a blob through the Echoer
  for:
  - evidence-2
  - notes
- id: withdraw-no-sig
  source: "0x12d66f87a04a9e220743712ce6d9bb1b5616b8fc"
  file: TornadoCash_Eth_01.sol
  line: 250
  has: require(verifier.verifyProof(_proof, [uint256(_root), uint256(_nullifierHash), uint256(_recipient),
  says: a withdrawal needs only a zk-proof of the note's secret, with no signature or owner check
  for:
  - what
  - evidence-3
  - justification
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-08
  by: ai-assisted
  verdict: reported
reviews: []
related:
- verifier-ce172ce1-forged-withdraw-proof
---

## What happens

Tornado Cash's note-backup feature publishes a ciphertext on each deposit that, per the client's note format, encrypts the deposit's withdrawal secret to a published key. A withdrawal needs only that secret, which a quantum computer recovers by decrypting the note.

## Evidence

- [TornadoRouter](https://etherscan.io/address/0xd90e2f925da726b50c4ed8d0fb90ad053324f31b#code) emits an `EncryptedNote` on every deposit and on `backupNotes`.
- The [Echoer](https://etherscan.io/address/0x9b27dd5bb15d42dc224fcd0b7caebbe16161df42#code) publishes the static recipient keys the notes are encrypted to.
- A pool's [withdraw](https://etherscan.io/address/0x12d66f87a04a9e220743712ce6d9bb1b5616b8fc#code) pays on a zk-proof of the note's secret alone, with no signature.

## Reviewer notes

### Mechanism

The router's `deposit` (line 43) forwards to the pool and emits `EncryptedNote(msg.sender, _encryptedNote)` (line 55); `backupNotes` (line 89) re-emits notes on demand. The router treats the note as opaque bytes. By the Tornado client's note format the blob is a NaCl box carrying the deposit's `nullifier`+`secret`, encrypted to the recipient's static X25519 public key, which the recipient broadcasts through the Echoer. A pool's `withdraw` (instance line 246) checks only `verifier.verifyProof(...)` over the root, the nullifier hash and the recipient (line 250): the secret alone suffices, and no signature or owner is checked. A quantum computer recovers a recipient's X25519 private key from its published public key, decrypts every note addressed to it (the per-note ephemeral key is in the note), recovers each deposit's secret, and withdraws honestly.

Separate from the filed `verifier-ce172ce1` (PQ-7), which forges a Groth16 proof over broken BN254 to withdraw with no secret. Here the broken primitive is the X25519 encryption key, the recovered secret is real and the withdrawal honest, so it survives any swap of the proof verifier, and the ciphertext is already on chain. So #262's drop of encrypted-note backups as "PQ-7 dominates" is reconsidered: different cryptography on different contracts, and neither fix addresses the other.

### Checks

- Router: 11,453 bytes, verified, not a proxy (EIP-1967 implementation slot empty), nonce 1, immutable.
- The four ETH pools are immutable (EIP-1967 implementation and admin slots empty, `owner()` reverts) and hold, at the block: 643.4 + 4,033 + 20,520 + 244,300 = 269,496.4 ETH (`cast balance`). `value.usd` is that total at the block's ETH/USD (1,436.19), an upper bound: only deposits whose owner used the note feature and has not withdrawn are exposed, a subset not measured.
- The old Proxy `0x905b63fff465b9ffbf41dea908ceb12478ec7601` emitted the same `EncryptedNote`: the same mechanism, retired emitter.
- `find.py`/`grep` for the router, Echoer and ETH pools: no card covers this; the pools appear only in `verifier-ce172ce1` (PQ-7).

### History

- 2026-12-08: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #262 (a deliberate retry of its dropped "encrypted note backups" branch).

### Questions

- That the ciphertext's plaintext is the deposit's withdraw secret rests on the Tornado client's documented note format, not on the opaque bytes on chain. Decoding a real note against a known deposit off chain would move this to confirmed; until then it stays a candidate.
- CRITICAL (as the sibling PQ-7 card: pooled user funds, immutable, dormant note-users cannot all withdraw) or lower if the note-backed un-withdrawn subset is small? The subset is not measured.
- Does the registry want a second quantum-exposure card on Tornado Cash (sanctioned, already carded under PQ-7)? An owner's call.
