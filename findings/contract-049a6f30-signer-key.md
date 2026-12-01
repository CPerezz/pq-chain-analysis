---
id: contract-049a6f30-signer-key
format: 2
title: Maker wallet signs Permit2 transfers with one forgeable ECDSA owner key
status: candidate
severity: LOW
justification: 'LOW: the manager can call setOwner to install an owner with real code, which no ECDSA signature
  matches.'
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x049a6f30a91cdad18473739a69f957175acb83d3'
  code: decompiled
  code_url: code/0xd2ad20750df5523588f0349342f21f460ea9a2f2e0aa4cc03239d90a204a77e9.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x595744b06ee5df7c88b65ef5894fae36f2fc4a59'
value:
  usd: 55874
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Call setOwner with an owner account that has real code and a post-quantum manager; quote from a new wallet.
evidence_level: bytecode
checks:
- id: sel-1271
  selector: '0x049a6f30a91cdad18473739a69f957175acb83d3'
  fn: isValidSignature(bytes32,bytes)
  says: the ERC-1271 function is in the code
  for:
  - what
- id: rec
  bytecode: '0x049a6f30a91cdad18473739a69f957175acb83d3'
  has: 60015afa15610e
  says: the code calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x049a6f30a91cdad18473739a69f957175acb83d3'
  has: 0d1a565b1603610aef57630b135d3f60e11b
  says: the recovered address is compared with slot 0 and the magic value 0x1626ba7e is returned on a match
  for:
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x049a6f30a91cdad18473739a69f957175acb83d3'
  fn: owner()(address)
  is: '0x595744b06ee5df7c88b65ef5894fae36f2fc4a59'
  says: the owner key
  for:
  - evidence-1
  - what
- id: owner-eoa
  code: '0x595744b06ee5df7c88b65ef5894fae36f2fc4a59'
  is: empty
  says: the owner is an ECDSA key with no code
  for:
  - what
- id: mgr
  storage: '0x049a6f30a91cdad18473739a69f957175acb83d3'
  slot: '0x1'
  is: '0x000000000000000000000000da01030801473ab96af1b6121251bad6f9dcb114'
  says: slot 1 holds the manager
  for:
  - action
  - justification
- id: mgr-eoa
  nonce: '0xda01030801473ab96af1b6121251bad6f9dcb114'
  min: 87
  says: the manager is a live key
  for:
  - justification
- id: set-by-mgr
  call: '0x049a6f30a91cdad18473739a69f957175acb83d3'
  fn: setOwner(address,address)()
  args:
  - '0x049a6f30a91cdad18473739a69f957175acb83d3'
  - '0x049a6f30a91cdad18473739a69f957175acb83d3'
  from: '0xda01030801473ab96af1b6121251bad6f9dcb114'
  is: ''
  says: the manager can call setOwner
  for:
  - action
  - evidence-3
  - justification
- id: set-by-other
  call: '0x049a6f30a91cdad18473739a69f957175acb83d3'
  fn: setOwner(address,address)()
  args:
  - '0x049a6f30a91cdad18473739a69f957175acb83d3'
  - '0x049a6f30a91cdad18473739a69f957175acb83d3'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x1f6078af'
  says: others cannot call setOwner
  for:
  - evidence-3
  - justification
- id: withdraw-mgr
  call: '0x049a6f30a91cdad18473739a69f957175acb83d3'
  fn: withdrawETH()()
  from: '0xda01030801473ab96af1b6121251bad6f9dcb114'
  is: ''
  says: the manager withdraws the wallet's ETH to itself
  for:
  - whose
- id: aave-bal
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x049a6f30a91cdad18473739a69f957175acb83d3'
  is: '298635418250867788858'
  says: the wallet holds about 298.6 AAVE
  for:
  - evidence-2
  - what
  - whose
- id: aave-p2
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: allowance(address,address)(uint256)
  args:
  - '0x049a6f30a91cdad18473739a69f957175acb83d3'
  - '0x000000000022d473030f116ddee9f6b43ac78ba3'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: Permit2 may spend all of the wallet's AAVE
  for:
  - evidence-2
  - what
- id: set-by-owner
  call: '0x049a6f30a91cdad18473739a69f957175acb83d3'
  fn: setOwner(address,address)()
  args:
  - '0x049a6f30a91cdad18473739a69f957175acb83d3'
  - '0x049a6f30a91cdad18473739a69f957175acb83d3'
  from: '0x595744b06ee5df7c88b65ef5894fae36f2fc4a59'
  is: ''
  says: the owner key can call setOwner itself
  for:
  - evidence-3
  - what
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review16)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: r-049a6f30, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3/what-3: setOwner passes for the owner as well as the manager (CALLER == slot 0 or
    slot 1); a forged owner key can install itself as manager and withdraw all tokens and ETH, not only sign Permit2
    transfers. Severity LOW stands; the card should say owner or manager can call setOwner. (the card was edited
    after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Quantum exposure (PQ-12): an unverified quoting wallet answers ERC-1271 by recovering its stored
    owner''s ECDSA key, and Permit2 may spend all its AAVE; a forged owner key can also call setOwner itself. The
    live manager can set the owner to an account with code, which no ECDSA signature matches: one known operator
    changes a setting, LOW. Re-rated MEDIUM to LOW. The refuter objected that setOwner also accepts the owner key;
    the reader added that with its check, and the card passed.'
related: []
---

## What happens

This wallet holds AAVE and lets Permit2 spend all of it. It answers ERC-1271 by recovering an ECDSA signature and comparing it with its stored owner key. Whoever recovers the owner key from its public signatures can sign Permit2 transfers of its tokens, or call setOwner to take the wallet.

## Evidence

- The [wallet](https://etherscan.io/address/0x049a6f30a91cdad18473739a69f957175acb83d3#code) recovers with ECDSA in isValidSignature and returns the magic value when the result equals slot 0, the owner.
- [Permit2](https://etherscan.io/address/0x000000000022d473030f116ddee9f6b43ac78ba3) may spend all of the wallet's AAVE.
- setOwner succeeds from the owner key or the [manager](https://etherscan.io/address/0xda01030801473ab96af1b6121251bad6f9dcb114) and reverts for others.

## Reviewer notes

### Mechanism

Unverified, not a proxy, no DELEGATECALL upgrade path. isValidSignature (0x1626ba7e) decodes the signature, recovers it through the ecrecover precompile (PUSH1 1 GAS STATICCALL at 0xe3f), loads slot 0 (the owner, owner() = 0x595744b0..., an EOA with nonce 0) and returns 0x1626ba7e only when they are equal; there is no code check and no ERC-1271 forwarding. Slot 1 holds a manager, 0xda010308... (EOA, nonce 87). setOwner(address,address) writes slots 0 and 1 and accepts the owner or the manager as caller (eth_call from the manager succeeds; from another address it reverts with 0x1f6078af). withdrawETH and the token withdrawal pay the manager. Permit2 accepts ERC-1271 for a signer with code, so a forged owner signature moves any token the wallet approved to Permit2: its AAVE is approved for the maximum. An owner address that holds real code has no private key, so no recovered address can equal it: one setOwner call by the manager or owner removes the forgeable path, at the cost of the wallet's ERC-1271 quotes.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an upgrade path: no proxy slots and no DELEGATECALL found by the tool.
- Ruled out: the deposit path: it requires the caller to equal slot 11, which is zero at the block.

### Questions

- The wallet received no call in the 90 days to the block and its last recovery was at block 24,394,198; is it retired by its operator?

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
