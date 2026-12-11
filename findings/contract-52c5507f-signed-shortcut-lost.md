---
id: contract-52c5507f-signed-shortcut-lost
format: 2
title: MiniChain depositors lose signed withdrawals if their account takes code
status: confirmed
severity: INFORMATIONAL
justification: A depositor whose account takes real code stops recovering in withdrawFor; the direct withdraw stays.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x52c5507fb3abc86842eeb792c0ceceec9da16ac1"
  name: "MiniChain"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x20155a9704c5a939b9e8a52a62f4697ad917c945#code
  proxy_of: "0x20155a9704c5a939b9e8a52a62f4697ad917c945"
  copies: 8
  family: "0x1ccecef5fb6a2e6092475be8cc8ecac151521ba73012c3908571d1b2ee245c9a"
  upgradeable: "no"
  admin: "0x019817ad02a31b990433542097be29d97613e8cb"
value:
  usd: 1624
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Use the direct withdraw after an account takes code; the signed withdrawFor stops for it.
evidence_level: source
checks:
- id: clone
  bytecode: "0x52c5507fb3abc86842eeb792c0ceceec9da16ac1"
  has: "3d3d3d3d363d3d37363d7320155a9704c5a939b9e8a52a62f4697ad917c9455af43d3d93803e602a57fd5bf3"
  says: the account is a PUSH0 minimal-proxy clone that delegates every call to the MiniChain implementation; the
    target is fixed in its code
  for: [proxy_of, name, upgradeable, what, evidence-1]
- id: withdraw-src
  source: "0x20155a9704c5a939b9e8a52a62f4697ad917c945"
  file: src/MiniChain.sol
  lines: [214, 216]
  has: "function withdraw(uint256 amount, address payable recipient) external nonReentrant {"
  says: withdraw burns the caller's own internal balance by direct call, no signature
  for: [justification, action, evidence-2]
- id: withdraw-for-src
  source: "0x20155a9704c5a939b9e8a52a62f4697ad917c945"
  file: src/MiniChain.sol
  lines: [221, 229]
  has: "function withdrawFor(Withdrawal calldata request, bytes calldata signature) external nonReentrant {"
  says: withdrawFor relays a signed withdrawal; the signature must recover to request.from
  for: [what, evidence-1, justification]
- id: recover-src
  source: "0x20155a9704c5a939b9e8a52a62f4697ad917c945"
  file: src/MiniChain.sol
  line: 224
  has: "SignatureCheckerLib.isValidSignatureNowCalldata(request.from, withdrawalHash(request), signature)"
  says: the signed path recovers with ecrecover against the depositor's address
  for: [what]
- id: deposits
  call: "0x52c5507fb3abc86842eeb792c0ceceec9da16ac1"
  fn: totalDeposits()(uint256)
  is: 1149855313566133712
  says: the instance holds 1.15 ETH of depositors' credit, its whole ETH balance
  for: [whose]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-19
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: withdrawFor relays a signed withdrawal recovering to request.from (withdraw-for-src, recover-src) while withdraw burns the caller's balance by direct call (withdraw-src)"
  claims: "9ff81d7e0485e11548d6ef128776114b633c615d0845dbbe35ddc3d7cdce8a41"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every fact and check re-read at the block holds; code now names the backed proxy_of 0x20155a97, verified on Sourcify or Blockscout (#1114)"
  claims: "6bc691225eebbdacf7bc9ba4f89f4999990f9bd6a357c214bf1ec336ad3fe8b7"
related: []
---

## What happens

This MiniChain instance (a virtual-chain deployment that credits depositors an internal balance) lets a depositor leave by a relayed, signed withdrawal. A depositor whose account takes real code stops recovering in withdrawFor; the direct withdraw still works.

## Evidence

- [withdrawFor](https://etherscan.io/address/0x20155a9704c5a939b9e8a52a62f4697ad917c945#code) relays a withdrawal only when the signature recovers to request.from.
- [withdraw](https://etherscan.io/address/0x20155a9704c5a939b9e8a52a62f4697ad917c945#code) burns the caller's own balance by direct call.

## Reviewer notes

### Mechanism

The account is a PUSH0-variant EIP-1167 clone of MiniChain 0x20155a9704c5a939b9e8a52a62f4697ad917c945 (the exact-match clone rule of tools/new_finding.py missed it; the stub names the implementation). withdrawFor (src/MiniChain.sol lines 221-229) checks the deadline and nonce, then SignatureCheckerLib.isValidSignatureNowCalldata(request.from, ...) — ecrecover against the depositor's address, with an ERC-1271 ask only when the signer already has code. withdraw (lines 214-216) does the same act by direct call. The instance also checks transaction signatures for its relayed execute (_authorised, lines 384-391), whose direct execute exists (line 286). A depositor whose account takes real code loses the signed paths and keeps the direct ones; nothing is locked. The instance's ETH balance equals totalDeposits(), so what it holds is depositors' credit.

### Checks

- Header facts: the family counts 8 addresses running this implementation at block 26,590,000; this one is the richest, the other seven hold nothing.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: code names the implementation the backed proxy_of runs, #1114.
