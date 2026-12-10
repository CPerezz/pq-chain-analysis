---
id: contract-446b48af-affiliate-signer
format: 2
title: Liquidity manager trusts one ECDSA key to approve affiliate fee shares
status: confirmed
severity: LOW
justification: A forged approval only routes an affiliate share of the forger's own fees; no pooled funds pass through it.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x446b48af88fd6a8155bbf5700b9347eb1842cb08'
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xe0ec0b1a25db7ebde247b97375bfe7345f99db4775f33ab5403d9206503b8a87.sol
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: '0xdc7d75fbd4168e2056bd06a7a7d163dc3808ccd8'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move affiliate approvals to a post-quantum scheme in the next deployment; this contract's check is fixed in its code.
evidence_level: bytecode
checks:
- id: signer
  call: '0x446b48af88fd6a8155bbf5700b9347eb1842cb08'
  fn: affiliateSigner()(address)
  is: '0x4ff8966445ff24df981876f10d26229503668f09'
  says: the affiliate signer is 0x4ff89664
  for:
  - what
  - evidence-2
- id: signer-nonce
  nonce: '0x4ff8966445ff24df981876f10d26229503668f09'
  is: 0
  says: the signer key has never sent a transaction
  for:
  - notes
- id: setter
  selector: '0x446b48af88fd6a8155bbf5700b9347eb1842cb08'
  fn: setAffiliateSigner(address)
  says: the owner can replace the key
  for:
  - notes
- id: set-tx
  tx: '0x527e8513df212ee41c327b9bf8896b8eac1000620705a0ffeef9779afceaf201'
  to: '0x446b48af88fd6a8155bbf5700b9347eb1842cb08'
  ok: 'true'
  says: the owner set the affiliate signer
  for:
  - notes
- id: lib
  bytecode: '0x446b48af88fd6a8155bbf5700b9347eb1842cb08'
  has: 73e60d15911ede7a86a44d333af66c2781e4848f0f
  says: the check is a library at a constant address
  for:
  - what
  - evidence-2
  - action
- id: lib-fn
  bytecode: '0x446b48af88fd6a8155bbf5700b9347eb1842cb08'
  has: 63071aefe1
  says: the contract calls library function 0x071aefe1
  for:
  - what
  - evidence-2
- id: caller
  bytecode: '0x446b48af88fd6a8155bbf5700b9347eb1842cb08'
  has: 7fdb61488c27839d5a4f962063779bc53a2a837562c17109b902bd2c9f7a1cdf6260248201523360448201
  says: the caller is passed as the trader of the signed pairing
  for:
  - what
  - justification
  - evidence-2
- id: payout
  bytecode: '0x446b48af88fd6a8155bbf5700b9347eb1842cb08'
  has: 63895d9d5f
  says: fees are split through library function 0x895d9d5f
  for:
  - what
  - justification
- id: bps
  call: '0x446b48af88fd6a8155bbf5700b9347eb1842cb08'
  fn: affiliateShareBps()(uint256)
  is: 1000
  says: the affiliate takes 1,000 basis points, one tenth, of the fee
  for:
  - justification
  - notes
- id: bps-cap
  bytecode: '0xe60d15911ede7a86a44d333af66c2781e4848f0f'
  has: 826127101115
  says: the fee split refuses a share above 10,000 basis points
  for:
  - justification
  - notes
- id: split-scale
  bytecode: '0xe60d15911ede7a86a44d333af66c2781e4848f0f'
  has: 9394612710910990
  says: the affiliate's part is the fee amount scaled by the share against 10,000
  for:
  - justification
  - notes
- id: badsig
  bytecode: '0xe60d15911ede7a86a44d333af66c2781e4848f0f'
  has: 4146465f4241445f534947
  says: the library reverts with AFF_BAD_SIG on a wrong signer
  for:
  - what
  - evidence-1
- id: recover
  bytecode: '0xe60d15911ede7a86a44d333af66c2781e4848f0f'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the library recovers the signer with ECDSA
  for:
  - what
  - evidence-1
sources:
- who: parithosh:01a25a43-beea
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: affiliateShareBps is 1,000 and 895d9d5f splits the amount the calling trader's swap pays, 1,000/10,000 to the affiliate and the rest to the trader, so no pooled funds pass through"
  claims: "3d41270ea1f9f8cb235a2a7143e77162bf84b800c67c8bee711c089c3fb94f93"
related: []
---

## What happens

This liquidity manager lets a trader name an affiliate who then receives a share of the trader's swap fees. The pairing must be signed by one stored key, checked with ECDSA. A quantum computer that recovers that key could approve affiliates of its choosing for its own trades.

## Evidence

- The [decompiled check](code/0xe0ec0b1a25db7ebde247b97375bfe7345f99db4775f33ab5403d9206503b8a87.sol) recovers an ECDSA signer over trader, affiliate and deadline and reverts with AFF_BAD_SIG unless it is the affiliate signer.
- The [contract](https://etherscan.io/address/0x446b48af88fd6a8155bbf5700b9347eb1842cb08#code) passes its stored affiliate signer, and the caller as the trader, to that check.

## Reviewer notes

### Mechanism

f278d3ea delegatecalls library 0xe60d1591 071aefe1(signer=slot 0x0a, domain, trader=CALLER, affiliate, deadline, r, vs): AFF_EXPIRED, AFF_SELF (trader is affiliate), AFF_NO_SIGNER, then ECDSA recovery of a compact signature and AFF_BAD_SIG. The affiliate is then paid through 895d9d5f(token, trader, affiliate, amount, bps, id): it sends amount x bps / 10000 to the affiliate and the rest to the trader, and refuses a share above 10,000. The share is therefore part of the swap fee the calling trader pays, and the trader of the pairing is the caller, so a forged approval can only name an affiliate for the forger's own swaps. The contract is not a proxy; the library address is a constant. Owner 0xdc7d75fb set the signer at block 26,490,256.

### Checks

- eth_getCode at block 26,590,000: 23,906 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,590,000: 0xdc7d75fbd4168e2056bd06a7a7d163dc3808ccd8
- Sourcify/Blockscout for 0x446b48af88fd6a8155bbf5700b9347eb1842cb08: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out an ERC-1271 path: the library only compares the recovered address.
- Ruled out pooled funds through this check: it only decides who receives the affiliate share of a fee the caller pays.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment written from decompiled code, disassembly and Blockscout reads for issue #562. Rated LOW: the check guards an auxiliary fee share.
- 2026-12-09: the open question answered at block 26,590,000: affiliateShareBps is 1,000 (call), and 895d9d5f splits the amount the calling trader's swap pays, 1,000/10,000 to the affiliate and the rest to the trader, so no pooled funds reach this check. Confirmed, LOW.
