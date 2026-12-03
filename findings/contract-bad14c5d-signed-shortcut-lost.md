---
id: contract-bad14c5d-signed-shortcut-lost
format: 2
title: Miniswap LP holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbad14c5d13211547339e7f428f5ca9d9999c266f'
  code: decompiled
  code_url: code/0x2001304bf616da600219655e6abd778ca3f2f1010cc88580654601a1a68e8c9c.sol
  copies: 49
  family: 807314c9b926577ffedd20ce59d8f31a
  upgradeable: 'no'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0xbad14c5d13211547339e7f428f5ca9d9999c266f'
  has: 855afa1580156116d6573d
  says: permit's recovery is a STATICCALL given all gas but 1/64; a failed call reverts
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xbad14c5d13211547339e7f428f5ca9d9999c266f'
  has: 6001600160a01b0381161580159061170c5750886001600160a01b0316816001600160a01b0316145b61175d57
  says: permit goes on only if the recovered address is not zero and equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-revert
  call: '0xbad14c5d13211547339e7f428f5ca9d9999c266f'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'MiniswapV2: INVALID_SIGNATURE'
  says: 'a permit whose signature does not recover to the owner reverts with MiniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
- id: approve
  call: '0xbad14c5d13211547339e7f428f5ca9d9999c266f'
  data: '0x095ea7b300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: any holder can approve a spender by a direct call with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbad14c5d13211547339e7f428f5ca9d9999c266f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xbad14c5d13211547339e7f428f5ca9d9999c266f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: mint-open
  call: '0xbad14c5d13211547339e7f428f5ca9d9999c266f'
  data: '0x6a6278420000000000000000000000001111111111111111111111111111111111111111'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'MiniswapV2: INSUFFICIENT_LIQUIDITY_MINTED'
  says: mint from a plain address passes any caller check and fails only for want of tokens sent
  for:
  - what
- id: name
  call: '0xbad14c5d13211547339e7f428f5ca9d9999c266f'
  fn: name()(string)
  args: []
  is: Miniswap LP V2
  says: the token's name is Miniswap LP V2
  for:
  - what
- id: token0
  call: '0xbad14c5d13211547339e7f428f5ca9d9999c266f'
  fn: token0()(address)
  args: []
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: token0 of the pair is USDT
  for:
  - what
- id: token1
  call: '0xbad14c5d13211547339e7f428f5ca9d9999c266f'
  fn: token1()(address)
  args: []
  is: '0xfa3f22356086381247b5b08d656909158ffd29a1'
  says: token1 of the pair is 0xfa3f2235...29a1
  for:
  - what
- id: mbsv-sym
  call: '0xfa3f22356086381247b5b08d656909158ffd29a1'
  fn: symbol()(string)
  args: []
  is: mBSV
  says: token1's symbol is mBSV
  for:
  - what
- id: factory
  call: '0xbad14c5d13211547339e7f428f5ca9d9999c266f'
  fn: factory()(address)
  args: []
  is: '0x1e2c2102cf8efcaaaf20ffe926469ec7cd0d0f6e'
  says: the pair's factory is 0x1e2c2102...0f6e
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbad14c5d13211547339e7f428f5ca9d9999c266f'
  is: '536629'
  says: the pair holds 0.536629 USDT
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbad14c5d13211547339e7f428f5ca9d9999c266f'
  is: '0'
  says: the pair holds no ETH
  for:
  - notes
- id: reserves
  call: '0xbad14c5d13211547339e7f428f5ca9d9999c266f'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '536629'
  - '29167395012151527'
  - '1742911547'
  says: the reserves last changed at timestamp 1742911547 (2025-03-25)
  for:
  - what
- id: supply
  call: '0xbad14c5d13211547339e7f428f5ca9d9999c266f'
  fn: totalSupply()(uint256)
  args: []
  is: '1000'
  says: the LP token supply is 1,000 base units
  for:
  - what
- id: zero-holds
  call: '0xbad14c5d13211547339e7f428f5ca9d9999c266f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds all 1,000 LP units
  for:
  - what
- id: copy-code
  code: '0x9356aa59443470badd93ae888108872c85a98e06'
  is: contract
  bytes: 8873
  says: the copy 0x9356aa59...8e06 has code of the same size
  for:
  - notes
- id: copy-name
  call: '0x9356aa59443470badd93ae888108872c85a98e06'
  fn: name()(string)
  args: []
  is: Miniswap LP V2
  says: the copy is also named Miniswap LP V2
  for:
  - notes
- id: copy-factory
  call: '0x9356aa59443470badd93ae888108872c85a98e06'
  fn: factory()(address)
  args: []
  is: '0x1e2c2102cf8efcaaaf20ffe926469ec7cd0d0f6e'
  says: the copy comes from the same factory
  for:
  - notes
- id: copy-reserves
  call: '0x9356aa59443470badd93ae888108872c85a98e06'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '1013305259497507624713'
  - '10623737761'
  - '1792876751'
  says: the copy's reserves were updated at timestamp 1792876751 (2026-10-24)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-bad14c5d, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified UniV2-fork pair ''Miniswap LP V2'' (USDT/mBSV; 49 copies, richest 0x9356...8e06 left
    to the family card): permit requires a nonzero recovery == owner, no ERC-1271; approve does the same act. Dormant:
    all 1,000 LP units at the zero address, reserves last changed 2025-03-25 (stored timestamp proves none after);
    mint is open to anyone, so holders can appear. Holds 0.536629 USDT (priced), so not dropped as unused. Re-rated
    LOW -> INFORMATIONAL PQ-19, liveness, candidate. The author first proposed a removal; the reader sent it back
    under AGENTS.md 242-246; the refuter agreed with the dormant notice.'
related: []
---

## What happens

This Miniswap LP V2 pair (USDT/mBSV) accepts a permit only if an ECDSA signature recovers to the named owner. A holder whose account takes real code (not an EIP-7702 delegation) loses permit, keeps approve. Reserves last changed 2025-03-25; only the zero address holds LP; anyone can add liquidity.

## Evidence

- [Runtime code](https://etherscan.io/address/0xbad14c5d13211547339e7f428f5ca9d9999c266f#code): permit requires a nonzero recovered address equal to the owner; approve needs no signature.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-fork pair code, 8,873 bytes (name Miniswap LP V2, symbol MINI LP V2; token0 USDT, token1 mBSV 0xfa3f22356086381247b5b08d656909158ffd29a1; factory 0x1e2c2102cf8efcaaaf20ffe926469ec7cd0d0f6e), read from my own disassembly with the decompiler as a lead. permit (0xd505accf) builds the EIP-712 digest with nonces[owner]++, recovers with the precompile given all gas but 1/64 (a failed call reverts), and requires recovered != 0 and recovered == owner, else 'MiniswapV2: INVALID_SIGNATURE'. approve (0x095ea7b3) sets the caller's own allowance. No ERC-1271 path. The pair has no owner and no upgrade path; nothing can change the check. At the block the LP totalSupply is 1,000 and the zero address holds all of it (the minimum liquidity locked at the first mint), so no one holds an LP token today. getReserves reports a last update at timestamp 1742911547 (2025-03-25). mint (0x6a627842) has no caller check: called from a plain address with nothing sent it reaches the liquidity computation and reverts with 'MiniswapV2: INSUFFICIENT_LIQUIDITY_MINTED', so anyone who sends both tokens can mint LP again and would then hold tokens that permit covers.

### Checks

- Header facts: this address alone, at block 26,438,999; 49 addresses run this code.
- Ruled out: Unused address: it holds 0.536629 USDT, a priced token, so the unused-address rule does not drop it, though the dossier counts no call to it in the 90 days to the block.
- Ruled out: A path closed for good: mint is open to anyone, so new LP holders can appear and sign permits.
- Ruled out: An ERC-1271 route for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: A stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can approve directly, so this is the signed-shortcut notice.
- Ruled out: A failure with nobody migrating: the recovery gets all gas but 1/64, not a fixed amount; the dossier lists no replay.
- Ruled out: whose: left empty; nobody but the zero address holds LP units at the block, so the 0.536629 USDT backs only the locked minimum liquidity.
- Ruled out: Copies: 49 addresses run this code; the richest, 0x9356aa59443470badd93ae888108872c85a98e06 (also Miniswap LP V2, same factory), updated its reserves on 2026-10-24; pairs of Uniswap V2 forks get no copy rows.
- Ruled out: Conflict with the filed card bad14c5d-signed-shortcut-lost (LOW, $42,949, 6,171 transactions): those figures are the family's over 49 addresses; a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: Verified source: none on Etherscan or Sourcify.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
