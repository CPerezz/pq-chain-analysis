---
id: contract-2e104fb2-pmm-vault-signer
format: 2
title: Market-maker vault trusts an operator ECDSA key a quantum computer could forge
status: candidate
severity: LOW
justification: The 2-of-5 owner Safe can unflag the operator with one setting; the operator cannot do it itself.
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e104fb25676c7c3e3a5a648865cca1db15dcc71'
  code: decompiled
  code_url: code/0x88bbffccccd4d989033df93971d0670168b913a81cd6169ebaf14594b5f14ea1.sol
  proxy_of: '0xbf95581001997a4ad56b741575cdf94820b2e113'
  copies: 1
  upgradeable: 'yes'
  admin: '0x88e0ab3351446461f16813899fc40cce2d85aceb'
value:
  usd: 663870
  whose: operator
  basis: held
activity:
  txs_90d: 18980
impact: funds-loss
action: Unflag the ECDSA operator with setOperator before migrating, then upgrade isValidSignature via the ProxyAdmin.
evidence_level: bytecode
checks:
- id: unset
  call: '0x2e104fb25676c7c3e3a5a648865cca1db15dcc71'
  data: '0x558a7297000000000000000000000000dd5ceab2c1a491f66535ead5426032d70a8464900000000000000000000000000000000000000000000000000000000000000000'
  from: '0x91fd09982efff951df4ff80e7e78fee1981ac51d'
  is: 0x
  says: a call from the owner Safe to setOperator(0xdd5ceab2, false) succeeds at the block
  for:
  - action
  - justification
- id: op-cannot-set
  call: '0x2e104fb25676c7c3e3a5a648865cca1db15dcc71'
  data: '0x558a7297000000000000000000000000dd5ceab2c1a491f66535ead5426032d70a8464900000000000000000000000000000000000000000000000000000000000000000'
  from: '0xdd5ceab2c1a491f66535ead5426032d70a846490'
  reverts_with: '0x118cdaa7000000000000000000000000dd5ceab2c1a491f66535ead5426032d70a846490'
  says: the operator itself cannot call setOperator (owner only)
  for:
  - justification
- id: ecrec
  bytecode: '0xbf95581001997a4ad56b741575cdf94820b2e113'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the implementation calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: opmap
  bytecode: '0xbf95581001997a4ad56b741575cdf94820b2e113'
  has: 81165f9081526002602052604090205490915060ff166108ca57
  says: the recovered address is looked up in the operator mapping (slot 2) and the magic value is returned only
    when its flag is set
  for:
  - evidence-1
  - justification
  - what
- id: isop
  call: '0x2e104fb25676c7c3e3a5a648865cca1db15dcc71'
  fn: isOperator(address)(bool)
  args:
  - '0xdd5ceab2c1a491f66535ead5426032d70a846490'
  is: true
  says: 0xdd5ceab2 is an operator
  for:
  - evidence-2
  - what
- id: op-nonce
  nonce: '0xdd5ceab2c1a491f66535ead5426032d70a846490'
  is: 83
  says: the operator has sent 83 transactions, which reveal its public key
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2e104fb25676c7c3e3a5a648865cca1db15dcc71'
  is: 471395201378
  says: the vault holds 471,395 USDC
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2e104fb25676c7c3e3a5a648865cca1db15dcc71'
  is: 182859303832
  says: the vault holds 182,859 USDT
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2e104fb25676c7c3e3a5a648865cca1db15dcc71'
  is: 5495236229051355517
  says: the vault holds 5.5 WETH
  for:
  - what
- id: allow-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: allowance(address,address)(uint256)
  args:
  - '0x2e104fb25676c7c3e3a5a648865cca1db15dcc71'
  - '0x9ab772204a845ae7192fc433b87055dc158a985e'
  is: 25174918582449
  says: 0x9ab77220 may spend about 25.2M of the vault's USDC
  for:
  - evidence-2
  - what
- id: allow-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: allowance(address,address)(uint256)
  args:
  - '0x2e104fb25676c7c3e3a5a648865cca1db15dcc71'
  - '0x9ab772204a845ae7192fc433b87055dc158a985e'
  is: 15059374857388
  says: 0x9ab77220 may spend about 15.1M of the vault's USDT
  for:
  - evidence-2
  - what
- id: s5-1271
  bytecode: '0x9ab772204a845ae7192fc433b87055dc158a985e'
  has: 631626ba7e
  says: the order contract calls isValidSignature (ERC-1271)
  for:
  - evidence-3
  - what
- id: s5-pull
  bytecode: '0x9ab772204a845ae7192fc433b87055dc158a985e'
  has: 7f23b872dd
  says: the order contract calls transferFrom
  for:
  - evidence-3
  - what
- id: owner
  call: '0x2e104fb25676c7c3e3a5a648865cca1db15dcc71'
  fn: owner()(address)
  is: '0x91fd09982efff951df4ff80e7e78fee1981ac51d'
  says: the vault's owner is Safe 0x91fd0998
  for:
  - action
  - justification
  - whose
- id: owner-only-send
  call: '0x2e104fb25676c7c3e3a5a648865cca1db15dcc71'
  data: '0x79a1c1570000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead'
  says: only the owner can send the vault's tokens out (multiSend reverts OwnableUnauthorizedAccount for others)
  for:
  - justification
  - whose
- id: admin-owner
  call: '0x88e0ab3351446461f16813899fc40cce2d85aceb'
  fn: owner()(address)
  is: '0x91fd09982efff951df4ff80e7e78fee1981ac51d'
  says: the same Safe owns the ProxyAdmin that can upgrade the vault
  for:
  - action
- id: safe-thr
  call: '0x91fd09982efff951df4ff80e7e78fee1981ac51d'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs 2 signatures
  for:
  - action
  - justification
- id: safe-owners
  call: '0x91fd09982efff951df4ff80e7e78fee1981ac51d'
  fn: getOwners()(address[])
  is:
  - '0xf37474647197dafed67e9e8955cfd4c3488bb63d'
  - '0xe893e2a572597115b9860a4424ec004b34af9a9c'
  - '0x544f54b979a4631e1391ec6fad8164cd30111491'
  - '0x2be56f64ce953c173f80c9c38cce8d41050b9bca'
  - '0x9af1025d4496b9339f568e6725da42b3acd35f96'
  says: the owner Safe has 5 owners
  for:
  - action
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review08 (bytecode, proxy slots, Safe reads, deployer siblings, token flows)
  date: 2026-11-17
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: RefuterB44b, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Re-rated for consistency with siblings 0xdd4bdbbb and 0x807cf9a7: the PMM vault''s operator key
    is ECDSA and forgeable, but the 2-of-5 owner Safe''s setOperator (checked live from the Safe) can unflag it,
    closing the forgeable path by a setting: LOW (previously settled MEDIUM on the reading that setOperator only
    swaps keys). Refuter agreed.'
related: []
---

## What happens

The vault holds about 471k USDC, 183k USDT and 5.5 WETH and lets an order contract spend its USDC and USDT. It approves any hash signed with an operator's ECDSA key; its operator has sent 83 transactions, so that public key is known. Whoever forges the key can sign orders that spend them.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xbf95581001997a4ad56b741575cdf94820b2e113#code) recovers an ECDSA signer and returns the ERC-1271 magic value only when that signer is flagged operator.
- The [vault](https://etherscan.io/address/0x2e104fb25676c7c3e3a5a648865cca1db15dcc71) flags 0xdd5ceab2… as operator and lets 0x9ab77220… spend its USDC and USDT.
- [0x9ab77220…](https://etherscan.io/address/0x9ab772204a845ae7192fc433b87055dc158a985e#code) asks makers through ERC-1271 and pulls their tokens with transferFrom.

## Reviewer notes

### Mechanism

Unverified EIP-1967 proxy; implementation 0xbf955810. isValidSignature(bytes32,bytes) (selector 0x1626ba7e) requires a signature of at least 65 bytes, calls the ecrecover precompile with all remaining gas (offset 0x1ec9: PUSH1 1 ... GAS STATICCALL), then reads mapping slot 2 (the operator flag that isOperator returns and setOperator 0x558a7297 writes, owner only) for the recovered address and returns 0x1626ba7e when set, else 0xffffffff (offsets 0x875-0x8cb). Reachability from the dispatcher: only isValidSignature reaches the recovery, and its path reads no CALLER. The vault approved 0x9ab77220 (an EIP-712 order contract whose bytecode calls isValidSignature on the maker and transferFrom) for about 25.2M USDC and 15.1M USDT; a forged operator signature therefore approves any order that contract settles with the vault as maker. Owner (OZ Ownable, ERC-7201 slot) is Safe 1.4.1 0x91fd0998 with threshold 2 of 5; the same Safe owns ProxyAdmin 0x88e0ab33. Operators can also call wrap/unwrap and take up to maxNum (0.1 ETH) of the vault's WETH as ETH once per 30 minutes (decompiled).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for an operator with code: the isValidSignature path holds only the ecrecover call and the slot-2 flag read (bytecode offsets 0x875-0x8cb, 0x1ec9).
- Ruled out: the old note's 'emptied on 2026-03-25': at block 26,438,999 the vault holds about 471k USDC, 183k USDT and 5.5 WETH.
- Ruled out: a CALLER branch that skips the recovery: isValidSignature's reachable code has no CALLER opcode.
- Ruled out: a direct path besides the signature: operators can unwrap at most 0.1 ETH of WETH to themselves every 30 minutes (decompiled), small next to the token inventory reached through orders.

### Questions

- Which addresses do OperatorSet(address,bool) events of 0x2e104fb25676c7c3e3a5a648865cca1db15dcc71 mark as operator up to block 26,438,999, and which are still set? Only 0xdd5ceab2c1a491f66535ead5426032d70a846490 is confirmed.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
