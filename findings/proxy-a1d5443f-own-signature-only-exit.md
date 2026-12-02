---
id: proxy-a1d5443f-own-signature-only-exit
format: 2
title: 'ApeX USDC StarkEx: forced trades need party B''s ECDSA signature'
status: candidate
severity: INFORMATIONAL
justification: A user who moves its own account to real code loses this; pending funds can still be withdrawn without
  a signature.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa1d5443f2fb80a5a55ac804c948b45ce4c52dcbb'
  name: Proxy
  code: verified
  code_url: https://etherscan.io/address/0xa1d5443f2fb80a5a55ac804c948b45ce4c52dcbb#code
  copies: 1
value:
  usd: 1068548
  basis: held
activity: {}
impact: liveness
action: Tell users who move their accounts to real code that they can no longer sign as party B of a forced trade.
evidence_level: source
checks:
- id: ecdsa
  source: '0x31e2d974bac547101413c24c23443ad488423f64'
  file: src/perpetual/interactions/ForcedTrades.sol
  lines:
  - 191
  - 195
  has: require(signer == starkKeyBOwner, "INVALID_SIGNATURE");
  says: a forced trade recovers party B's signature with ecrecover and requires B's registered Ethereum key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tradefrozen
  source: '0x31e2d974bac547101413c24c23443ad488423f64'
  file: src/perpetual/interactions/ForcedTrades.sol
  line: 60
  has: external notFrozen onlyKeyOwner(starkKeyA)
  says: party A sends the request itself, and it reverts while frozen
  for:
  - what
- id: fw
  source: '0x31e2d974bac547101413c24c23443ad488423f64'
  file: src/perpetual/interactions/ForcedWithdrawals.sol
  line: 37
  has: external notFrozen onlyKeyOwner(starkKey)
  says: a forced withdrawal is a direct call by the key owner, with no signature
  for:
  - what
- id: withdraw
  source: '0x1bc9c618b7fa6b5efaad31dc801eb55c608b9310'
  file: src/interactions/Withdrawals.sol
  line: 123
  has: function withdraw(uint256 ownerKey, uint256 assetType) external {
  says: withdraw pays out pending funds with no signature
  for:
  - justification
  - what
- id: sub4
  storage: '0xa1d5443f2fb80a5a55ac804c948b45ce4c52dcbb'
  slot: '0x2eca6469c5988648711d819e241e59ec9e94a879e5d491ce337260f9e7541412'
  is: '0x00000000000000000000000031e2d974bac547101413c24c23443ad488423f64'
  says: the forced actions code runs in subcontract 4
  for:
  - what
- id: sub2
  storage: '0xa1d5443f2fb80a5a55ac804c948b45ce4c52dcbb'
  slot: '0x8a1ea6ccfdf9f988bdc16303c81231f9b192785454b34880c28e5c30362354c5'
  is: '0x0000000000000000000000001bc9c618b7fa6b5efaad31dc801eb55c608b9310'
  says: the withdrawal code runs in subcontract 2
  for:
  - notes
- id: frozen
  call: '0xa1d5443f2fb80a5a55ac804c948b45ce4c52dcbb'
  fn: isFrozen()(bool)
  is: true
  says: the exchange is frozen at the block
  for:
  - what
- id: escape
  call: '0xa1d5443f2fb80a5a55ac804c948b45ce4c52dcbb'
  fn: escape(uint256,uint256,uint256)
  args:
  - 1
  - 1
  - 1
  reverts_with: ESCAPE_LACKS_PROOF
  says: escape is routed and needs only a proof, no signature, to move funds to pending
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a1d5443f-3, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: StarkEx StarkPerpetual (ApeX/edgeX), frozen at the block: a forced trade needs party B''s own ECDSA
    signature from its registered Ethereum address, so a user whose account takes code cannot be party B; forced
    trades and forced withdrawals already revert while frozen, and users exit by escape (a proof, no signature)
    and then withdraw. Moved to own-signature-only-exit, INFORMATIONAL PQ-16 (candidate: whether a live governor
    can unfreeze is open). Corrected per the refuter twice (frozen state; escape); the third round agreed.'
related: []
---

## What happens

A forced trade needs party B's ECDSA signature from B's registered Ethereum address. A user with real code cannot sign; forced trades and forced withdrawals already revert while frozen. While frozen, a user exits by escape (a proof, no signature) and then withdraw, not a forced withdrawal.

## Evidence

- [validatePartyBSignature](https://etherscan.io/address/0x31e2d974bac547101413c24c23443ad488423f64#code) recovers B's signature with ecrecover and compares it with B's registered key.

## Reviewer notes

### Mechanism

The proxy delegates to a dispatcher; subcontract 4 (ForcedTrades.sol) has forcedTradeRequest, sent by party A (notFrozen onlyKeyOwner(starkKeyA), line 60), which calls validatePartyBSignature: ecrecover over the action hash and expiry, compared with getEthKey(starkKeyB) (lines 191-195). forcedWithdrawalRequest (line 37) and withdraw in subcontract 2 need no signature. The exchange is frozen at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: registration: registerEthAddress checks a Stark-curve signature, not ecrecover.
- Ruled out: an ERC-1271 path for party B: none.
- Ruled out: forced withdrawal as a current exit: notFrozen, reverts while frozen (fw check).

### Questions

- Who are the governors at the block (governance logs), and is any a live key that could unfreeze the exchange?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
