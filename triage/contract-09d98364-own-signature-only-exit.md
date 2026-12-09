---
id: contract-09d98364-own-signature-only-exit
format: 2
title: SkyEscrow recipient must recover shares before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the committed recovery account moves to real code that answers no ERC-1271 first.
category: migration-notice
pattern: PQ-16
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x09d983640f809382f6fa9025a18c15564306251e"
  name: "SkyEscrow"
  project:
  label:
  code: bytecode
  code_url: https://sourcify.dev/#/lookup/0xb61d97faf96ec8de617aaf54f4764d01cfd25b8b
  proxy_of: "0xb61d97faf96ec8de617aaf54f4764d01cfd25b8b"
  copies: 11
  family: "0x45f4c3d2642046d34b4e8b5ad88a7f0e9a700e691aefea097f1c639a2ead55b6"
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Have the recipient recover their shares with the recovery signature before their account takes real code
  that answers no ERC-1271.
evidence_level: source
checks:
- id: clone
  bytecode: "0x09d983640f809382f6fa9025a18c15564306251e"
  has: "73b61d97faf96ec8de617aaf54f4764d01cfd25b8b5af4"
  says: the account is a clone with no stored implementation slot, delegating every call to the fixed SkyEscrow
    address in its own code
  for: [proxy_of, name, what, upgradeable]
- id: name-src
  source: "0xb61d97faf96ec8de617aaf54f4764d01cfd25b8b"
  file: src/periphery/experiments/sky/SkyEscrow.sol
  line: 14
  has: "contract SkyEscrow is EscrowBase {"
  says: the implementation is SkyEscrow
  for: [name]
- id: route
  call: "0x09d983640f809382f6fa9025a18c15564306251e"
  fn: route()(uint8)
  is: 1
  says: the clone is initialized, with immutable args decoded as a live unstake route
  for: [what]
- id: recoverycommitment
  call: "0x09d983640f809382f6fa9025a18c15564306251e"
  fn: recoveryCommitment()(bytes32)
  is: "0x00366a3bc27cf4ab92a1639f903b5063c95ea70f7ed22f00375edfd30ce90d38"
  says: the escrow stores a commitment to the recovery account, fixed in the clone's immutable args
  for: [what, evidence-1]
- id: recipient-doc
  source: "0xb61d97faf96ec8de617aaf54f4764d01cfd25b8b"
  file: src/periphery/experiments/sky/SkyEscrow.sol
  lines: [125, 126]
  has: "withdrawal in shares instead. The escrow then holds the shares until the recipient recovers them, or a later run"
  says: the implementation's own comment names the recipient, the escrow's user, as who recovers the held shares
  for: [what, justification]
- id: recover-digest
  source: "0xb61d97faf96ec8de617aaf54f4764d01cfd25b8b"
  file: src/periphery/EscrowBase.sol
  line: 88
  has: "RecoveryAuthLib.authorize(_recoveryCommitment(), _recoverySalt, _account, _digest, _signature, _deadline);"
  says: a recovery is authorized by RecoveryAuthLib against the stored commitment
  for: [what, evidence-1]
- id: commitment-check
  source: "0xb61d97faf96ec8de617aaf54f4764d01cfd25b8b"
  file: src/periphery/RecoveryAuthLib.sol
  line: 24
  has: "RecoveryCommitmentLib.deriveRecoveryCommitment(_recoverySalt, _account) == _recoveryCommitment,"
  says: the named account must hash, with the salt, to the stored commitment
  for: [what, evidence-1]
- id: sig-check
  source: "0xb61d97faf96ec8de617aaf54f4764d01cfd25b8b"
  file: src/periphery/RecoveryAuthLib.sol
  lines: [31, 36]
  has: "if (_account.code.length == 0) {"
  says: the named account's signature is checked by ECDSA if it has no code, else through ERC-1271
  for: [what, evidence-1, action]
- id: no-onlyfactory
  source: "0xb61d97faf96ec8de617aaf54f4764d01cfd25b8b"
  file: src/periphery/EscrowBase.sol
  line: 25
  has: "modifier onlyFactory() {"
  says: only execute() is restricted to the factory; withdrawInShares has no such restriction and no admin
  for: [notes]
- id: usednonce
  call: "0x09d983640f809382f6fa9025a18c15564306251e"
  fn: usedNonces(bytes32)(bool)
  args: ["0x8071aa010a5c198adb897d68313fee631fdd93cea00f22fb0f74c5322d308d53"]
  is: false
  says: the clone's recovery nonce has not been used
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This SkyEscrow clone can hold sUSDS shares for a recipient when unstaking is paused or they prefer shares. Only a
signature from the committed recovery account gets them out; nothing else reaches them. Real code answering no
ERC-1271 locks the shares.

## Evidence

- [withdrawInShares](https://sourcify.dev/#/lookup/0xb61d97faf96ec8de617aaf54f4764d01cfd25b8b) is documented as the recipient's own path to recover shares the escrow holds, authorized by the recovery signature.
- [RecoveryAuthLib.isValidSignature](https://sourcify.dev/#/lookup/0xb61d97faf96ec8de617aaf54f4764d01cfd25b8b) checks the named account by ECDSA if it has no code, else through ERC-1271.

## Reviewer notes

### Mechanism

The address is a 205-byte clone with immutable args that delegates to SkyEscrow `0xb61d97fa`, verified on Sourcify,
which reuses the same EscrowBase recovery mechanism as the SwapEscrow and AcrossBridgeEscrow families. Its clone
args decode to the unstake route with a recoveryCommitment read back as `0x00366a3b…`. The implementation's own
comment on withdrawInShares (SkyEscrow.sol lines 125-126) says that when Sky is paused, or the recipient prefers
sUSDS, "the escrow then holds the shares until the recipient recovers them": withdrawInShares calls
_authorizeRecovery (EscrowBase.sol line 88), which calls RecoveryAuthLib.authorize. RecoveryAuthLib first checks
that the caller-supplied `_account` hashed with a salt reproduces the stored commitment (RecoveryAuthLib.sol line
24), then checks the signature against that same `_account`: ECDSA if it has no code, else ERC-1271 with the full
digest and signature (lines 31-36). Under EIP-8151 an `_account` with real code that answers no ERC-1271 can never
pass this check again. Only `execute()` is restricted to the escrow's factory (EscrowBase.sol line 25);
withdrawInShares has no such restriction and no admin override, so once the recipient's signature stops working,
nothing else in the contract reaches the shares it holds.

### Checks

- Header facts at block 26,590,000; 11 clones of the post-snapshot proxy rows (#524) run this implementation, none
  holding priced value today; this is the family's first row (no account of the family holds value at the block).
  Every clone shares the one SkyEscrow implementation and its EscrowBase recovery mechanism, so the family is
  uniform in how recovery works, though each clone's own commitment, route and nonce differ in its immutable args.
- The clone's recovery nonce is unused; it holds no DAI, consistent with either a normal stake/unstake already
  executed, or a deposit never made.
- Ruled out: a fixed gas: the recovery signature check runs with no gas limit set by the code.
- Ruled out: a direct call that gets the same shares out: execute() is restricted to the factory and runs the
  normal stake or unstake route, not a recipient-chosen share withdrawal; only withdrawInShares releases held
  shares to an address the caller names, and it needs the recovery signature.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #556, family F32 of the post-snapshot proxy rows).
