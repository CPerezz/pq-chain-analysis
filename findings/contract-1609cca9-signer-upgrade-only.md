---
id: contract-1609cca9-signer-upgrade-only
format: 2
title: Smart account's owner key can only be replaced by upgrading its code
status: candidate
severity: INFORMATIONAL
justification: Signed calls stop once the owner's account takes real code; only a self-authorized upgrade replaces
  the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1609cca90126a4f51b4800418ba5bbd81d4b9ac6'
  code: verified
  code_url: https://etherscan.io/address/0x5147ce3947a407c95687131be01a2b8d55fd0a40#code
  proxy_of: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  copies: 1515
  family: 775f9f4e73d3d81e75569bdf23921cf7
value:
  usd: 3452
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before the owner's account takes real code, authorize an upgrade to post-quantum verification, or move the
  funds out.
evidence_level: bytecode
checks:
- id: slot0
  storage: '0x1609cca90126a4f51b4800418ba5bbd81d4b9ac6'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000005147ce3947a407c95687131be01a2b8d55fd0a40'
  says: the proxy's slot 0 points to implementation 0x5147ce3947a407c95687131be01a2b8d55fd0a40
  for:
  - action
  - evidence-1
  - proxy_of
  - what
- id: setuponce
  call: '0x1609cca90126a4f51b4800418ba5bbd81d4b9ac6'
  data: '0xd1f57894000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Initialized already
  says: the proxy's own one-time setup already ran and refuses to run again, before ever reaching the implementation
  for:
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x1609cca90126a4f51b4800418ba5bbd81d4b9ac6'
  fn: getOwner()(address)
  is: '0x546dea49678c1ad9968cd5248fc79b5842ddd60c'
  says: the stored owner at the block
  for:
  - evidence-3
  - what
  - whose
- id: isowner
  call: '0x1609cca90126a4f51b4800418ba5bbd81d4b9ac6'
  fn: isOwner(address)(bool)
  args:
  - '0x546dea49678c1ad9968cd5248fc79b5842ddd60c'
  is: true
  says: this address is recognised as the account's owner
  for:
  - whose
- id: owncode
  code: '0x546dea49678c1ad9968cd5248fc79b5842ddd60c'
  is: empty
  says: the owner has no code
  for:
  - evidence-3
- id: ecrec
  bytecode: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  has: 20604051602081039080840390855afa
  says: a signature is recovered by a call to the ECDSA precompile
  for:
  - evidence-2
  - justification
  - what
- id: onlyself
  bytecode: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  has: 5b33301461
  says: several state-changing functions require the caller to be the account's own address (CALLER == ADDRESS)
  for:
  - action
- id: noxfer
  selector: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  fn: transferOwnership(address)
  absent: true
  says: no transferOwnership function is dispatched
  for:
  - evidence-2
  - justification
  - what
- id: nosetowner
  selector: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  fn: setOwner(address)
  absent: true
  says: no setOwner function is dispatched
  for:
  - evidence-2
  - justification
  - what
- id: nochange
  selector: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  fn: changeOwner(address)
  absent: true
  says: no changeOwner function is dispatched
  for:
  - evidence-2
  - justification
  - what
- id: pasttx
  tx: '0x78a53dc58c168dc9289fbb5d01637101649073d9793e25aeb184a852583a5080'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: a user operation recovering this owner's signature, routed through the entry point, succeeded
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1609cca90126a4f51b4800418ba5bbd81d4b9ac6'
  is: '1912822458258276266'
  says: the account holds 1.91 ETH
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-1609cca9, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3: the 1.91 ETH is held by the account, not by its owner (owner balance 0, nonce 0);
    say ''the account holds 1.91 ETH; its owner has sent no transaction itself'' (the card was edited after this
    answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Biconomy-style SmartAccountV2 proxy (1,515 copies; the card is this address''s 1.91 ETH): user
    operations need the stored owner''s ECDSA signature; no setter replaces the owner and the owner cannot act directly
    (entry point, self and module gates reject it), but it can authorize an upgrade before migrating, which the
    old card denied. Re-rated HIGH to INFORMATIONAL, PQ-17. The refuter objected only that evidence-3 gave the account''s
    ETH to its owner; the reader reworded it and the card passed again.'
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every fact and check re-read at the block holds; code now names the backed proxy_of '0x5147ce3, verified on Sourcify or Blockscout (#1114)"
  claims: "25b1bb682987e828571ffb3c9b0f13eb259e6d0019f4670d06723100cd33c5c7"
related: []
---

## What happens

This smart account forwards every call to a shared implementation and executes a user operation only when it recovers the stored owner's ECDSA signature. No function can replace that owner; once its account takes real code, the recovery fails for good, and nothing stored here can move again.

## Evidence

- [The account's code](https://etherscan.io/address/0x1609cca90126a4f51b4800418ba5bbd81d4b9ac6) is a proxy whose one-time setup already ran; calling it again reverts "Initialized already".
- [The shared implementation](https://etherscan.io/address/0x5147ce3947a407c95687131be01a2b8d55fd0a40) recovers signatures with the ECDSA precompile; none of its 30 dispatched functions sets a new owner.
- The stored owner has signed 10 recoveries, the latest in a [user operation](https://etherscan.io/tx/0x78a53dc58c168dc9289fbb5d01637101649073d9793e25aeb184a852583a5080) that succeeded; the account holds 1.91 ETH, and its owner has sent no transaction.

## Reviewer notes

### Mechanism

0x1609cca9... is a minimal proxy whose own tiny dispatcher recognises only masterCopy() and a one-time setup(address,bytes); setup already ran (storage slot 0 holds the implementation 0x5147ce39...), and calling it again reverts "Initialized already" before the implementation is ever reached, so the proxy can never be pointed elsewhere by that path. Every other call falls through to a delegatecall into 0x5147ce39..., which stores the account's owner at slot 2 (set once, during that same one-time setup) and recovers a user operation's or isValidSignature's signature with ecrecover, requiring it to match that stored owner. None of the implementation's 30 dispatched functions is a setter for the owner (transferOwnership, setOwner and changeOwner are all absent from its selectors); several owner-adjacent functions, including one that can point the account at a new implementation, are gated by requiring the caller to be the account itself (CALLER==ADDRESS), reachable only through an internal call the stored owner authorizes by signing. So the only way to give this account a post-quantum verification scheme is for the still-unmigrated owner to authorize, by its own ECDSA-signed call, an upgrade to a different implementation; once that owner's account itself has real code, ecrecover no longer matches it, no self-call can be authorized, and whatever the account holds is stuck.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,515 addresses run this code.
- Ruled out: an owner-setting function: transferOwnership(address), setOwner(address) and changeOwner(address) are all absent from the implementation's selectors; the dispatcher has 30 functions and the only place storage slot 2 is written is the one-time setup, which the proxy itself blocks from running twice.
- Ruled out: an external admin upgrade: the proxy has no admin and no upgrade function of its own; only the implementation's self-gated path (CALLER==ADDRESS) can repoint it, which needs the current owner's own signed call.
- Ruled out: breaks by itself: the recovery is a call to the precompile forwarding remaining gas, not a fixed amount.
- Ruled out: the owner already with code: the stored owner is an empty account with no code at the block.
- Ruled out: path closed for good: the owner is a live, unmigrated key that can still authorize an upgrade; the account is dormant (no call in the 90 days before the block) but not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: code names the implementation the backed proxy_of runs, #1114.
