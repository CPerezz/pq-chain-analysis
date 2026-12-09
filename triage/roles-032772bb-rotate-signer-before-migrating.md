---
id: roles-032772bb-rotate-signer-before-migrating
format: 2
title: Zodiac Roles module signer must rotate before taking real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signing module's account takes real code that does not answer ERC-1271.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x032772bb6a911cb76e06f98caf6b512a5b6be4a6"
  name: "Roles"
  project:
  label:
  code: verified
  code_url: https://sourcify.dev/#/lookup/0xf2964ce6161ce0e75964fe7927ce114cb0b283d5
  proxy_of: "0xf2964ce6161ce0e75964fe7927ce114cb0b283d5"
  copies: 92
  family: "0x471d8b3b419f1eb955230c0326c8812176df49bf3c7b414a563fda5a3c6c10b6"
  upgradeable: "no"
  admin: "0xe8d5496117d8b946b6372f446caa92b7268e2366"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Submit a contract-format signature once the module's account has real code; or have the owner register a
  new module.
evidence_level: source
checks:
- id: clone
  bytecode: "0x032772bb6a911cb76e06f98caf6b512a5b6be4a6"
  has: "73f2964ce6161ce0e75964fe7927ce114cb0b283d55af4"
  says: the account is a clone that delegates every call to the Roles implementation
  for: [proxy_of, name, what, upgradeable]
- id: owner-call
  call: "0x032772bb6a911cb76e06f98caf6b512a5b6be4a6"
  fn: owner()(address)
  is: "0xe8d5496117d8b946b6372f446caa92b7268e2366"
  says: the clone is initialized, with an owner set
  for: [what, admin]
- id: modules-list
  call: "0x032772bb6a911cb76e06f98caf6b512a5b6be4a6"
  fn: getModulesPaginated(address,uint256)(address[],address)
  args: ["0x0000000000000000000000000000000000000001", "10"]
  is: [["0xdc330704f57607f0e018d1d6fb1657ab382aad78", "0x22cd537c39690f757b60cc1fc0747a17660a3fae"], "0x0000000000000000000000000000000000000001"]
  says: two modules are enabled on this clone, each a stored address that can sign on the clone's behalf
  for: [what, evidence-1]
- id: moduleonly-src
  source: "0xf2964ce6161ce0e75964fe7927ce114cb0b283d5"
  file: contracts/PermissionChecker.sol
  line: 27
  has: ") internal moduleOnly returns (Consumption[] memory) {"
  says: every module call is gated by moduleOnly before checking role membership
  for: [what]
- id: moduleonly-fallback
  source: "0xf2964ce6161ce0e75964fe7927ce114cb0b283d5"
  file: "@gnosis.pm/zodiac/contracts/core/Modifier.sol"
  lines: [78, 84]
  has: "modifier moduleOnly() {"
  says: a caller that is not itself a registered module may instead act by appending a signature; the recovered
    signer must be a registered module
  for: [what, evidence-1, justification]
- id: ecrecover-src
  source: "0xf2964ce6161ce0e75964fe7927ce114cb0b283d5"
  file: "@gnosis.pm/zodiac/contracts/signature/SignatureChecker.sol"
  line: 64
  has: "return (hash, ecrecover(hash, v, r, s));"
  says: an appended signature with a non-zero v recovers the signer by plain ecrecover
  for: [what, evidence-1, justification]
- id: erc1271-src
  source: "0xf2964ce6161ce0e75964fe7927ce114cb0b283d5"
  file: "@gnosis.pm/zodiac/contracts/signature/SignatureChecker.sol"
  lines: [50, 59]
  has: "address signer = address(uint160(uint256(r)));"
  says: an appended signature with v set to zero instead names a signer directly and asks that signer through
    ERC-1271, with no ecrecover
  for: [what, action]
- id: assignroles-src
  source: "0xf2964ce6161ce0e75964fe7927ce114cb0b283d5"
  file: contracts/Roles.sol
  line: 69
  has: "function assignRoles("
  says: the owner assigns and revokes role membership for any module address
  for: [action, evidence-2]
- id: enablemodule-src
  source: "0xf2964ce6161ce0e75964fe7927ce114cb0b283d5"
  file: "@gnosis.pm/zodiac/contracts/core/Modifier.sol"
  line: 131
  has: "function enableModule("
  says: the owner can enable a new module address at any time
  for: [action, evidence-2]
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
- who: "CPerezz:01a257fe (post-snapshot scan, #527)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Zodiac Roles module lets a non-module caller act by appending a signature from one. Plain ECDSA is recovered
by ecrecover with no ERC-1271 fallback; if that module's account takes real code, it must sign in the contract
format instead.

## Evidence

- [moduleOnly](https://sourcify.dev/#/lookup/0xf2964ce6161ce0e75964fe7927ce114cb0b283d5) lets a non-module caller act with a signature from a registered module, recovered by plain ecrecover.
- [getModulesPaginated](https://sourcify.dev/#/lookup/0xf2964ce6161ce0e75964fe7927ce114cb0b283d5) shows this clone has two such registered modules.

## Reviewer notes

### Mechanism

The address is a 45-byte EIP-1167 clone of Zodiac's Roles mod `0xf2964ce6`, verified on Sourcify; it is initialized
(owner `0xe8d54961`) and has two enabled modules. Every call to execTransactionFromModule, execTransactionWithRole
and their ReturnData variants runs `_authorize` (PermissionChecker.sol line 27), decorated with the inherited
`moduleOnly` modifier (Modifier.sol lines 78-84): if `msg.sender` is not itself a registered module, it instead
tries `moduleTxSignedBy()` on a signature appended to the call's calldata, and requires the recovered signer to be a
registered module; `_authorize` then checks that this resolved address (`sentOrSignedByModule()`) is a member of the
given role. The appended signature's format is chosen by whoever submits it: a non-zero `v` is treated as plain
ECDSA and recovered with `ecrecover` (SignatureChecker.sol line 64, no code check, no fallback); `v` set to zero
instead reads a signer address directly out of the signature and asks that address through ERC-1271 (lines 50-59),
with no ecrecover at all. Under EIP-8151, a signing module whose account takes real code can no longer be recovered
by the ECDSA format; it (or whoever submits on its behalf) must switch to the contract-signature format, which
needs that new code to answer ERC-1271. Module membership and role membership are both owner-controlled and
replaceable at any time: `enableModule` (Modifier.sol line 131) registers a new module, and `assignRoles`
(Roles.sol line 73) assigns or revokes a role for any module address.

### Checks

- Header facts at block 26,590,000; 92 clones of this family (post-snapshot rows, #527) run this implementation,
  none holding priced value. The family's first row, `0x001de576…`, has no module enabled at all (an empty list),
  so its signature-fallback path can never resolve to a registered module; this card is filed on the next row that
  has modules enabled, `0x032772bb…`, with two.
- Ruled out: a locked mod: a module whose account takes real code keeps every other path open (calling
  execTransactionFromModule directly as msg.sender, or appending a contract-format signature), and the owner can
  register a replacement module at any time.
- Not addressed: whether either of this clone's two registered modules signs with a plain ECDSA key today; that
  would need their own on-chain history, out of scope for this family's parent card.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #530, family F10 of the post-snapshot rows).
