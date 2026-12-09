---
id: contract-11b45cd4-rotate-signer-before-migrating
format: 2
title: DepositAddress refund signer must move funds out before taking real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the refund signer moves to real code; flush and refund stay open to anyone.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x11b45cd4192b03d4746d60fb9ced95d4d5dd3fbc"
  name: "DepositAddress"
  project:
  label:
  code: bytecode
  code_url: https://sourcify.dev/#/lookup/0xa5da6cdef7b5955075b9a1157296b0e79783964b
  proxy_of: "0xa5da6cdef7b5955075b9a1157296b0e79783964b"
  copies: 15
  family: "0x2c371352e3c29a761154c746358201a872f6bf7a5fb358757b1154517f1972c3"
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have the refund signer redirect any pending refundTo before its account takes real code; flush and plain
  refund keep working for anyone.
evidence_level: source
checks:
- id: clone
  bytecode: "0x11b45cd4192b03d4746d60fb9ced95d4d5dd3fbc"
  has: "73a5da6cdef7b5955075b9a1157296b0e79783964b5af4"
  says: the account is a clone with no stored implementation slot, delegating every call to the fixed
    DepositAddress address in its own code
  for: [proxy_of, name, what, upgradeable]
- id: name-src
  source: "0xa5da6cdef7b5955075b9a1157296b0e79783964b"
  file: src/DepositAddress.sol
  line: 32
  has: "contract DepositAddress {"
  says: the implementation is DepositAddress
  for: [name]
- id: refundsigner-fn
  source: "0xa5da6cdef7b5955075b9a1157296b0e79783964b"
  file: src/DepositAddress.sol
  lines: [75, 76]
  has: "function refundTo(address asset, address to, uint256 deadline, bytes calldata signature) external {\n        (ZERC20 token,,, address refundSigner,,,,) = _args();"
  says: refundTo reads the refund signer from the clone's immutable args
  for: [what, evidence-1]
- id: refund-digest
  source: "0xa5da6cdef7b5955075b9a1157296b0e79783964b"
  file: src/DepositAddress.sol
  lines: [81, 82]
  has: "address signer = ECDSA.recover(digest, signature);\n        require(signer == refundSigner, WrongSigner(signer));"
  says: refundTo requires the signature to recover to that stored refund signer, by ECDSA only
  for: [what, evidence-1, justification]
- id: args-comment
  source: "0xa5da6cdef7b5955075b9a1157296b0e79783964b"
  file: src/DepositAddress.sol
  lines: [22, 23]
  has: "/// @dev Deployed by DepositAddressFactory as a CREATE2 clone whose immutable args are"
  says: the refund signer is fixed in the clone's immutable args at deployment, with no setter
  for: [what, justification]
- id: flush-open
  source: "0xa5da6cdef7b5955075b9a1157296b0e79783964b"
  file: src/DepositAddress.sol
  line: 45
  has: "function flush() external {"
  says: flush is permissionless and needs no signature
  for: [evidence-2, action]
- id: refund-open
  source: "0xa5da6cdef7b5955075b9a1157296b0e79783964b"
  file: src/DepositAddress.sol
  line: 65
  has: "function refund(address asset) external {"
  says: plain refund, to the fixed refund address, is permissionless and needs no signature
  for: [evidence-2, action]
- id: refundsigner-args
  bytecode: "0x11b45cd4192b03d4746d60fb9ced95d4d5dd3fbc"
  has: "00000000000000000000000009f3a6fb07b688a0bf918e118f06a8590b6b71f0"
  says: the clone's immutable args carry a non-zero refund signer, not a fixed refund address
  for: [what]
- id: refundsigner-code
  code: "0x09f3a6fb07b688a0bf918e118f06a8590b6b71f0"
  is: empty
  says: the refund signer has no code
  for: [what, justification]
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

This DepositAddress clone sends any asset to a recipient its fixed refund signer signs for. If that signer takes
real code, the signature stops recovering and this path stops; the clone's normal flush and fixed-address refund
still work for anyone.

## Evidence

- [refundTo](https://sourcify.dev/#/lookup/0xa5da6cdef7b5955075b9a1157296b0e79783964b) pays any recipient the signer names, needing only an ECDSA signature from the clone's fixed refund signer.
- [flush](https://sourcify.dev/#/lookup/0xa5da6cdef7b5955075b9a1157296b0e79783964b) and [refund](https://sourcify.dev/#/lookup/0xa5da6cdef7b5955075b9a1157296b0e79783964b) need no signature and keep paying out to their fixed addresses.

## Reviewer notes

### Mechanism

The address is a clone with immutable args that delegates to DepositAddress `0xa5da6cde`, verified on Sourcify. Its
args fix a refund signer (one of two mutually exclusive refund modes, DepositAddress.sol lines 22-31): this clone's
decoded args read `(token, burnAddress, refundAddress=0, refundSigner=0x09f3a6fb…, feeRecipient, fee, referrer=0,
referralBps=0)`, so its refund mode is the signer, not a fixed address. refundTo (line 75) reads that stored signer
and checks a caller-submitted signature over a digest of the chain, this address, the asset, the recipient and a
deadline with `ECDSA.recover` (lines 81-82), which reverts rather than returning an address when recovery fails and
has no ERC-1271 fallback. Under EIP-8151 a signer with real code makes `ecrecover` return no address, so recovery
always fails and refundTo can never again be called for this clone. The refund signer is fixed in the clone's
immutable args with no setter in the implementation, so no function lets the signer replace itself; only a new
clone, deployed with a fresh signer, restores the path. flush (line 45) and plain refund (line 65), which pay out
to the fixed burn and refund addresses from the same immutable args, are permissionless and need no signature at
all, so the clone is never fully locked: only the signed refund-to-anyone path is lost.

### Checks

- Header facts at block 26,590,000; 15 clones of the post-snapshot proxy rows (#524) run this implementation, none
  holding priced value today; this is the family's first row (no account of the family holds value at the block).
- The refund signer `0x09f3a6fb…` is a plain address with no code.
- Ruled out: a fixed gas: ECDSA.recover runs with no gas limit set by the code.
- Ruled out: a locked contract: flush and refund pay out the clone's whole balance of an asset with no signature,
  to addresses fixed at deployment; only refundTo, which can send to any address the signer names, is lost.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #555, family F25 of the post-snapshot proxy rows).
