---
id: contract-0e6c65b3-own-signature-only-exit
format: 2
title: SwapEscrow recovery key must act before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the committed recovery account moves to real code that answers no ERC-1271 first.
category: migration-notice
pattern: PQ-16
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0e6c65b32303accfd3ae51a22972e52262e16b1d"
  name: "SwapEscrow"
  project:
  label:
  code: bytecode
  code_url: https://sourcify.dev/#/lookup/0xc953308e66da19881d8ddd240e6369db8ef72ab9
  proxy_of: "0xc953308e66da19881d8ddd240e6369db8ef72ab9"
  copies: 23
  family: "0xf2479ca24d805fc01ef56e0a52b30177840a5223da042837e584671283070729"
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
action: Recover the escrow's balance with its recovery signature before the recovery account takes real code that
  answers no ERC-1271.
evidence_level: source
checks:
- id: clone
  bytecode: "0x0e6c65b32303accfd3ae51a22972e52262e16b1d"
  has: "73c953308e66da19881d8ddd240e6369db8ef72ab95af4"
  says: the account is a clone with no stored implementation slot, delegating every call to the fixed SwapEscrow
    address in its own code
  for: [proxy_of, name, what, upgradeable]
- id: name-src
  source: "0xc953308e66da19881d8ddd240e6369db8ef72ab9"
  file: src/periphery/swap_on_withdraw_feature/SwapEscrow.sol
  line: 19
  has: "contract SwapEscrow is EscrowBase {"
  says: the implementation is SwapEscrow
  for: [name]
- id: balance
  call: "0x0e6c65b32303accfd3ae51a22972e52262e16b1d"
  fn: route()(uint8)
  is: 2
  says: the clone is initialized, with immutable args decoded as a live route
  for: [what]
- id: recoverycommitment
  call: "0x0e6c65b32303accfd3ae51a22972e52262e16b1d"
  fn: recoveryCommitment()(bytes32)
  is: "0x00bd8f1bb549f0cacdbf7a07cc9b86a815a17554f6491289be72361ae51edcba"
  says: the escrow stores a commitment to the recovery account, fixed in the clone's immutable args
  for: [what, evidence-1]
- id: recover-fn
  source: "0xc953308e66da19881d8ddd240e6369db8ef72ab9"
  file: src/periphery/EscrowBase.sol
  line: 36
  has: "function recoverERC20("
  says: recoverERC20 lets anyone submit a recovery, naming the recovery account and its signature
  for: [what, evidence-1]
- id: recover-digest
  source: "0xc953308e66da19881d8ddd240e6369db8ef72ab9"
  file: src/periphery/EscrowBase.sol
  line: 88
  has: "RecoveryAuthLib.authorize(_recoveryCommitment(), _recoverySalt, _account, _digest, _signature, _deadline);"
  says: a recovery is authorized by RecoveryAuthLib against the stored commitment
  for: [what, evidence-1]
- id: commitment-check
  source: "0xc953308e66da19881d8ddd240e6369db8ef72ab9"
  file: src/periphery/RecoveryAuthLib.sol
  line: 24
  has: "RecoveryCommitmentLib.deriveRecoveryCommitment(_recoverySalt, _account) == _recoveryCommitment,"
  says: the named account must hash, with the salt, to the stored commitment
  for: [what, evidence-1]
- id: sig-check
  source: "0xc953308e66da19881d8ddd240e6369db8ef72ab9"
  file: src/periphery/RecoveryAuthLib.sol
  lines: [31, 36]
  has: "if (_account.code.length == 0) {"
  says: the named account's signature is checked by ECDSA if it has no code, else through ERC-1271
  for: [what, evidence-1, action]
- id: no-onlyfactory
  source: "0xc953308e66da19881d8ddd240e6369db8ef72ab9"
  file: src/periphery/EscrowBase.sol
  line: 25
  has: "modifier onlyFactory() {"
  says: only execute() is restricted to the factory; recovery has no such restriction and no admin
  for: [notes]
- id: usednonce
  call: "0x0e6c65b32303accfd3ae51a22972e52262e16b1d"
  fn: usedNonces(bytes32)(bool)
  args: ["0x2db6605e87b70959833ec4023a035b86eb351f98a8dbccf4c2d620bf2a6d1ef0"]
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

This SwapEscrow clone holds swap funds in trust. If the swap never executes, only a signature from the escrow's
committed recovery account releases them; nothing else reaches them. If that account takes real code answering no
ERC-1271, the funds stay locked.

## Evidence

- [recoverERC20 and recoverETH](https://sourcify.dev/#/lookup/0xc953308e66da19881d8ddd240e6369db8ef72ab9) pay out only to a signature from the account committed to at deployment.
- [RecoveryAuthLib.isValidSignature](https://sourcify.dev/#/lookup/0xc953308e66da19881d8ddd240e6369db8ef72ab9) checks that account by ECDSA if it has no code, else through ERC-1271.

## Reviewer notes

### Mechanism

The address is a 269-byte clone with immutable args that delegates to SwapEscrow `0xc953308e`, verified on Sourcify.
Its clone args fix a recoveryCommitment, read back as `0x00bd8f1b…`. recoverERC20 and recoverETH (EscrowBase.sol
lines 36 and 54) take a caller-supplied `_recoverySalt` and `_account`, derive a digest over the escrow, the target
and the asset, and call `_authorizeRecovery` (line 48/65), which calls RecoveryAuthLib.authorize (line 88).
RecoveryAuthLib first checks that `_account` hashed with the salt reproduces the stored commitment
(RecoveryAuthLib.sol line 24), then checks the signature against that same `_account`: ECDSA if it has no code,
else ERC-1271 with the full digest and signature (lines 31-36). Under EIP-8151 an `_account` with real code that
answers no ERC-1271 can never pass this check again. Only `execute()` is restricted to the escrow's factory
(EscrowBase.sol line 25); recovery has no such restriction and no admin override, so once the recovery account's
signature stops working, nothing else in the contract reaches the balance.

### Checks

- Header facts at block 26,590,000; 23 clones of the post-snapshot proxy rows (#524) run this implementation, none
  holding priced value today; this is the family's first row (no account of the family holds value at the block).
  Its recovery account is never named in storage, only committed to by a salted hash, so no owner-code or owner-nonce
  check can read it before a recovery is invoked.
- The clone's recovery nonce is unused, consistent with a balance of zero (either never funded, or already swept by
  a successful execute()).
- Ruled out: a fixed gas: the recovery signature check runs with no gas limit set by the code.
- Ruled out: a direct call that gets the same funds out: execute() is restricted to the factory and pays a route
  fixed at deployment, not the caller; only recoverERC20/recoverETH release the balance to an address the caller
  names, and both need the recovery signature.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #555, family F21 of the post-snapshot proxy rows).

### Questions

- Whose key is the recovery account: the depositor's own, or an operator's or the app's? The recovery account is
  never named on chain except inside a salted commitment, the deploy call takes only the commitment (never a plain
  account), and no recovery has ever been invoked for this family (every member holds zero DAI, so no recoverERC20
  or recoverETH call has revealed one). The verified source carries no comment on whose key it is, unlike the sibling
  AcrossBridgeEscrow family, whose source says the depositor recovers.
