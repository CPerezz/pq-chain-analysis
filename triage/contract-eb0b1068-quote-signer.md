---
id: contract-eb0b1068-quote-signer
format: 2
title: Fee contract takes payments at prices signed by one ECDSA quote key
status: candidate
severity:
justification:
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xeb0b10682f876d177c7cae82ee8bcb896b2c83b9'
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xfa3af86489ff663b4da201e43680f9ceecfc8ef4ea9332ee92c7cec2073ab800.sol
  proxy_of: '0x0f705f788fe7495f1411e1b9ca7e337a81215042'
  copies: 1
  family:
  upgradeable: 'yes'
  admin:
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action:
evidence_level: bytecode
checks:
- id: impl
  storage: '0xeb0b10682f876d177c7cae82ee8bcb896b2c83b9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0f705f788fe7495f1411e1b9ca7e337a81215042'
  says: the EIP-1967 implementation slot points at the decompiled code
  for:
  - what
- id: signer-lookup
  bytecode: '0x0f705f788fe7495f1411e1b9ca7e337a81215042'
  has: 63926a2ede
  says: the quote signer comes from config call 0x926a2ede
  for:
  - what
  - evidence-1
- id: typehash
  bytecode: '0x0f705f788fe7495f1411e1b9ca7e337a81215042'
  has: 7f7cf24fd742e9fb59e6dee8c802efc95f416811c39eaa2b30d51b2d431bbacfea
  says: quotes use a fixed type hash
  for:
  - what
  - evidence-1
- id: domain
  bytecode: '0x0f705f788fe7495f1411e1b9ca7e337a81215042'
  has: 6c4f7065726174696e6746656573
  says: the signing domain is named OperatingFees
  for:
  - what
- id: recover
  bytecode: '0x0f705f788fe7495f1411e1b9ca7e337a81215042'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the contract recovers the quote signer with ECDSA
  for:
  - what
  - evidence-1
- id: revenue
  selector: '0x0f705f788fe7495f1411e1b9ca7e337a81215042'
  fn: withdrawRevenue()
  says: collected fees are revenue the operator withdraws
  for:
  - what
- id: upgrade
  selector: '0x0f705f788fe7495f1411e1b9ca7e337a81215042'
  fn: upgradeToAndCall(address,bytes)
  says: the contract is upgradeable
  for:
  - notes
sources:
- who: parithosh:01a25a43-beea
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract collects fees for promotions. A payer submits a price quote signed by a quote key, recovered with ECDSA, and the contract takes the quoted payment from that payer. A quantum computer that recovers the quote key could quote itself any price.

## Evidence

- The [decompiled payment function](code/0xfa3af86489ff663b4da201e43680f9ceecfc8ef4ea9332ee92c7cec2073ab800.sol) recovers the quote signer with ECDSA, requires the quote key and adds the payment to revenue.

## Reviewer notes

### Mechanism

8470d0f0: nonReentrant (transient), not paused, payer == msg.sender, deadline in the future, kind < 3 with day rules; config.926a2ede() returns a struct whose second word is the signer; digest typehash 0x7cf24fd7 over the order; OZ ECDSA.recover must equal the signer (else revert 0xa7932e6a); then the payment is taken (0x0dbc) and added to availableRevenue (slot 0x32). UUPS: upgradeToAndCall requires msg.sender == config.owner(). No transaction to it up to the block. Holds nothing.

### Checks

- eth_getCode at block 26,590,000: 163 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x0f705f788fe7495f1411e1b9ca7e337a81215042
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xeb0b10682f876d177c7cae82ee8bcb896b2c83b9: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x0f705f788fe7495f1411e1b9ca7e337a81215042: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out an ERC-1271 path: the recovered address is compared only.
- Ruled out pooled funds: the only transfer on this path takes the payer's own payment.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment written from decompiled code, disassembly and Blockscout reads for issue #562. Rated LOW: the check guards only the operator's fee income.

### Questions
- Where the account reads its quote key: its getter 0xb6c366bf returns the zero address at the block (and still today), and neither its code nor its implementation names a config contract. Whether payments can run at all, and so the rating, is not established.

- Is the implementation 0x0f705f788fe7495f1411e1b9ca7e337a81215042 upgradeable? The tool did not follow its upgrade path (its source is not verified); upgradeable says yes until a person reads it.
- What a paid promotion grants: if it releases anything of value besides fee income, LOW would not hold.
