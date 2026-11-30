---
id: mintrich20nftcontract-0c0c75cc-fixed-signer
format: 2
title: MintRich token's reward fees lock if its fixed rewards signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the rewards signer moves to real code; the signer is a constant and the clone is fixed.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c0c75cc2e7a157ed22232044a4007fac8070fc3'
  name: MintRich20NFTContract
  project: mintrich
  code: verified
  code_url: https://etherscan.io/address/0x8daaebb56a513bf51b87749a69f8a9fe8c5a34f7#code
  proxy_of: '0x8daaebb56a513bf51b87749a69f8a9fe8c5a34f7'
  copies: 25
  family: f156689abcea35e180b070976a99163a
  upgradeable: 'no'
value:
  usd: 578
  whose: users
  basis: held
activity:
  txs_90d: 4
impact: funds-locked
action: Pay out pending reward fees before moving the rewards signer to real code; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: ecr
  source: '0x8daaebb56a513bf51b87749a69f8a9fe8c5a34f7'
  file: src/rich/MintRich20NFTContract.sol
  line: 242
  has: require(_verfySigner(recipient, totalRewards, _v, _r, _s) == REWARDS_SIGNER, "Invalid signer");
  says: a claim needs the recovered signer to equal REWARDS_SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x8daaebb56a513bf51b87749a69f8a9fe8c5a34f7'
  file: src/rich/MintRich20NFTContract.sol
  lines:
  - 248
  - 255
  has: recipient.sendValue(toClaim);
  says: a valid claim sends the claimer's share of the unclaimed fees
  for:
  - action
  - evidence-1
  - what
  - whose
- id: signer
  source: '0x8daaebb56a513bf51b87749a69f8a9fe8c5a34f7'
  file: src/rich/MintRichCommonStorage.sol
  line: 23
  has: address internal constant REWARDS_SIGNER = 0xD23430aA3546c245c03eC1d3a2ab5D80CD98607E;
  says: the rewards signer is a constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signercode
  code: '0xd23430aa3546c245c03ec1d3a2ab5d80cd98607e'
  is: empty
  says: the rewards signer is an ordinary key at the block
  for:
  - action
- id: clone
  code: '0x0c0c75cc2e7a157ed22232044a4007fac8070fc3'
  is: contract
  bytes: 45
  says: a 45-byte EIP-1167 clone with a fixed implementation
  for:
  - justification
  - what
- id: closed
  call: '0x0c0c75cc2e7a157ed22232044a4007fac8070fc3'
  fn: salePhase()(uint8)
  is: '1'
  says: the sale is CLOSED
  for:
  - what
- id: sellgate
  source: '0x8daaebb56a513bf51b87749a69f8a9fe8c5a34f7'
  file: src/rich/MintRich20NFTContract.sol
  line: 42
  has: require(salePhase == SalePhase.PUBLIC, "Public sale ended");
  says: buy and sell stop once the sale is closed
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0c0c75cc2e7a157ed22232044a4007fac8070fc3'
  is: '320137066880418211'
  says: the contract holds 0.32 ETH
  for:
  - what
- id: pool
  call: '0x0c0c75cc2e7a157ed22232044a4007fac8070fc3'
  fn: totalFees()(uint256)
  is: '341736750831884209'
  says: fees collected; minus claimedFees 0.0216 ETH this equals the balance
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-0c0c75cc, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MintRich20 NFT clone, sale closed: its 0.32 ETH of fees leave only through reward claims signed
    by the constant REWARDS_SIGNER, so they lock if that key''s account takes real code. Re-rated HIGH to INFORMATIONAL,
    PQ-17. Refuter agreed with no objection (claims also pass through a live router, which changes nothing).'
related: []
---

## What happens

This MintRich token's sale is closed and it holds 0.32 ETH of trading fees. Those fees leave only through reward claims signed by one key fixed in the code. If that key's account takes real code, no claim passes and the fees stay locked; an EIP-7702 delegation keeps working.

## Evidence

- [claimRewards](https://etherscan.io/address/0x8daaebb56a513bf51b87749a69f8a9fe8c5a34f7#code) requires the recovered signer to equal the constant REWARDS_SIGNER before sending fees.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of 0x8daaebb5. claimRewards (MintRich20NFTContract.sol 232-256), callable only by the router 0x6441d367, recovers an EIP-712 signature with ECDSA.recover and requires it to equal REWARDS_SIGNER, a constant (MintRichCommonStorage.sol 23), then pays claimer up to totalFees - claimedFees. At the block salePhase is CLOSED, so buy and sell (checkSalePhase) revert; processSaleClosed is admin-only and spends saleBalance(), not the fee pool. The ETH balance (0.32 ETH) matches totalFees - claimedFees to within a few thousand wei, so it is the reward fee pool.

### Checks

- Header facts: this address alone, at block 26,438,999; 25 addresses run this code.
- Ruled out: an ERC-1271 path for the signer: ECDSA.recover only (line 265).
- Ruled out: a setter or upgrade for REWARDS_SIGNER: it is a constant in a fixed clone.
- Ruled out: the ERC-20 permit: holders can approve directly, a separate shortcut, not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
