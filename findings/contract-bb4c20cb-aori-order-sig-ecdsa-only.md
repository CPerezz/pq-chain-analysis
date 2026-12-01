---
id: contract-bb4c20cb-aori-order-sig-ecdsa-only
format: 2
title: Old Aori trusts ECDSA-only order signatures; owner can pause
status: candidate
severity: LOW
justification: One live owner can pause orders or remove solvers by a call; that owner's ECDSA key could also unpause
  or re-add them.
category: quantum-exposure
pattern: PQ-1
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbb4c20cb237f3629d1afc3ecb3e84148fa426c12'
  code: decompiled
  code_url: code/0xa9dd8f22c788b1f6dc9b8726eca9db9691d5fa828a32e69cbd28121b68f0ecaa.sol
  copies: 1
  upgradeable: 'no'
  admin: '0xb4afac168ca0cce40c5b4d4e8e49a1e18a630b40'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Pause this deployment with pause() and keep it paused; ask users to revoke approvals to it.
evidence_level: bytecode
checks:
- id: owner
  call: '0xbb4c20cb237f3629d1afc3ecb3e84148fa426c12'
  fn: owner()(address)
  is: '0xb4afac168ca0cce40c5b4d4e8e49a1e18a630b40'
  says: the owner at the block
  for:
  - justification
- id: ownercode
  code: '0xb4afac168ca0cce40c5b4d4e8e49a1e18a630b40'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: ownernonce
  nonce: '0xb4afac168ca0cce40c5b4d4e8e49a1e18a630b40'
  min: 630
  says: the owner is a live account
  for:
  - justification
- id: paused
  call: '0xbb4c20cb237f3629d1afc3ecb3e84148fa426c12'
  fn: paused()(bool)
  is: 'false'
  says: not paused at the block
  for:
  - notes
- id: pause-gate
  call: '0xbb4c20cb237f3629d1afc3ecb3e84148fa426c12'
  fn: pause()
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead'
  says: pause is owner-only (OwnableUnauthorizedAccount)
  for:
  - action
  - evidence-1
- id: pause-owner
  call: '0xbb4c20cb237f3629d1afc3ecb3e84148fa426c12'
  from: '0xb4afac168ca0cce40c5b4d4e8e49a1e18a630b40'
  is: 0x
  says: the owner can pause
  data: '0x8456cb59'
  for:
  - action
  - justification
- id: enforced
  bytecode: '0xbb4c20cb237f3629d1afc3ecb3e84148fa426c12'
  has: d93c0665
  says: the code carries the EnforcedPause check
  for:
  - justification
- id: solver
  bytecode: '0xbb4c20cb237f3629d1afc3ecb3e84148fa426c12'
  has: 77686974656c697374656420736f6c766572
  says: the code reverts 'Only whitelisted solver can ...' for callers off the allowlist
  for:
  - notes
- id: notsolver
  call: '0xbb4c20cb237f3629d1afc3ecb3e84148fa426c12'
  fn: isAllowedSolver(address)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  is: 'false'
  says: a plain address is not a solver
  for:
  - notes
- id: rec
  bytecode: '0xbb4c20cb237f3629d1afc3ecb3e84148fa426c12'
  has: 602060016080600060015afa
  says: the code calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0xbb4c20cb237f3629d1afc3ecb3e84148fa426c12'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 call
  for:
  - evidence-1
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbb4c20cb237f3629d1afc3ecb3e84148fa426c12'
  is: '0'
  says: holds no ETH
  for:
  - what
- id: s1solver
  call: '0xbb4c20cb237f3629d1afc3ecb3e84148fa426c12'
  fn: isAllowedSolver(address)(bool)
  args:
  - '0x2002d368c670f5db65f732152f8887677933d830'
  is: 'true'
  says: 0x2002…d830, the main recovered signer, is an allowlisted solver
  for:
  - what
- id: s2notsolver
  call: '0xbb4c20cb237f3629d1afc3ecb3e84148fa426c12'
  fn: isAllowedSolver(address)(bool)
  args:
  - '0xff54ec0dc3bb987a40b4a56e52e73bc3f9189ba4'
  is: 'false'
  says: '0xff54…ba4, the other recovered signer, is not a solver: a user offerer'
  for:
  - what
- id: s1code
  bytecode: '0x2002d368c670f5db65f732152f8887677933d830'
  has: ef0100
  says: 0x2002…d830 is an EIP-7702-delegated account (ECDSA key still controls it)
  for:
  - what
- id: s1nonce
  nonce: '0x2002d368c670f5db65f732152f8887677933d830'
  min: 193933
  says: 0x2002…d830 is a live account
  for:
  - notes
- id: s2code
  code: '0xff54ec0dc3bb987a40b4a56e52e73bc3f9189ba4'
  is: empty
  says: 0xff54…ba4 is a plain EOA
  for:
  - whose
- id: a2usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: allowance(address,address)(uint256)
  args:
  - '0xff54ec0dc3bb987a40b4a56e52e73bc3f9189ba4'
  - '0xbb4c20cb237f3629d1afc3ecb3e84148fa426c12'
  is: '115792089237316195423570985008687907853269984665640564039457584007913097639935'
  says: 0xff54ec approves 0xa0b869 to the contract
  for:
  - action
  - what
  - whose
- id: a2weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: allowance(address,address)(uint256)
  args:
  - '0xff54ec0dc3bb987a40b4a56e52e73bc3f9189ba4'
  - '0xbb4c20cb237f3629d1afc3ecb3e84148fa426c12'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: 0xff54ec approves 0xc02aaa to the contract
  for:
  - what
  - whose
- id: a1usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: allowance(address,address)(uint256)
  args:
  - '0x2002d368c670f5db65f732152f8887677933d830'
  - '0xbb4c20cb237f3629d1afc3ecb3e84148fa426c12'
  is: '115792089237316195423570985008687907853269984665640564039457584007905532729935'
  says: 0x2002d3 approves 0xa0b869 to the contract
  for:
  - what
- id: a1weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: allowance(address,address)(uint256)
  args:
  - '0x2002d368c670f5db65f732152f8887677933d830'
  - '0xbb4c20cb237f3629d1afc3ecb3e84148fa426c12'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: 0x2002d3 approves 0xc02aaa to the contract
  for:
  - what
- id: unpause-owner-sel
  selector: '0xbb4c20cb237f3629d1afc3ecb3e84148fa426c12'
  fn: unpause()
  says: unpause() is present
  for:
  - notes
- id: remove-solver
  call: '0xbb4c20cb237f3629d1afc3ecb3e84148fa426c12'
  fn: removeAllowedSolver(address)()
  from: '0x000000000000000000000000000000000000dead'
  args:
  - '0x2002d368c670f5db65f732152f8887677933d830'
  reverts_with: '0x118cdaa7'
  says: removeAllowedSolver is owner-only
  for:
  - justification
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review13 (deployer trace, selector match against verified Aori, owner/pause reads; former finding unidentified-7dec965c-user-sig-ecdsa-only)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
- study: top-callers-classification
  who: Review23 (finding review)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
- study: eip-8151-impact
  who: Claude (the study family's recovery functions read, a real transaction replayed four ways; not reviewed by
    a person)
  date: 2026-11-19
  by: ai-assisted
  verdict: confirmed
  rating: ''
  pattern: PQ-1
reviews:
- who: r-bb4c20cb-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification/what: the card no longer says the owner''s own ECDSA key (0xb4af…0b40) can unpause
    or re-add solvers, so a pause is not a permanent close; a LOW setting fix must state that (unpause() present,
    check unpause-owner-sel). (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Quantum exposure (PQ-1): Aori order signatures are checked by ecrecover alone (no ERC-1271);
    the solver allowlist does not stop a forger (the solver is an ECDSA-controlled account); the address holds nothing
    and had no call in 90 days, but standing unlimited USDC and WETH approvals from a user and the solver keep it
    a finding; one live owner can pause or remove solvers by a call (its own ECDSA key could unpause): LOW. Re-rated
    MEDIUM to LOW (candidate). The first refuter''s objections were applied by the author; the second round''s (the
    owner-key caveat) by the reader.'
related: []
---

## What happens

This old Aori pulls an order's tokens from its signer, checked by ecrecover only. Idle and empty, it is at stake via approvals: unlimited USDC/WETH from user 0xff54…ba4; USDC and unlimited WETH from solver 0x2002…d830. The solver gate stops no forger: the solver is an ECDSA account.

## Evidence

- [Code](https://etherscan.io/address/0xbb4c20cb237f3629d1afc3ecb3e84148fa426c12#code) calls ecrecover, has no ERC-1271 call, and pause() is owner-only.

## Reviewer notes

### Mechanism

Unverified code. Order entry points require the caller to be an allowlisted solver ('Only whitelisted solver can ...') and not paused (EnforcedPause), then recover the order signer with the ecrecover precompile; no ERC-1271 selector is in the code. pause() reverts OwnableUnauthorizedAccount for a plain address and succeeds from the owner 0xb4af...0b40, an account without code and nonce 630. The contract is not paused at the block and holds no ETH. Recoveries seen up to block 22,421,870 came back mostly as one address (0x2002...d830).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: selector 0x1626ba7e is absent.
- Ruled out: An upgrade path: the tool reads the code as not upgradeable; the fix is the owner pausing.
- Ruled out: The solver allowlist as a barrier: allowlisted solver 0x2002…d830 is itself an EIP-7702-delegated ECDSA account a quantum attacker could control.

### Questions

- Which addresses are allowlisted solvers on 0xbb4c20cb237f3629d1afc3ecb3e84148fa426c12 (SolverAdded/Removed logs to block 26,438,999)?

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
