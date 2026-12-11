---
id: binancepeggytoken-9be89d2a-minter-key
format: 2
title: Binance's BBTC mints from one owner EOA a quantum attacker could forge
status: candidate
severity: MEDIUM
justification: One EOA owner can mint and has not finished minting; the token is upgradeable, so a fix needs an upgrade or a PQ owner.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x9be89d2a4cd102d8fecc6bf9da793be995c22541"
  name: "BinancePeggyToken"
  project: binance
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9be89d2a4cd102d8fecc6bf9da793be995c22541#code
  proxy_of: "0x9f344834752cb3a8c54c3ddcd41da4042b10d0b9"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x6a0b3611214d5001fa5efae91b7222a316c12b52"
value:
  usd: 135908353
  whose: mixed
  basis: market-cap
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the token to a mint that verifies post-quantum signatures, or move ownership to a PQ account; the owner EOA mints today.
evidence_level: source
primitive: ecrecover
checks:
- id: mint-owner
  source: '0x9f344834752cb3a8c54c3ddcd41da4042b10d0b9'
  file: BinancePeggyToken.sol
  lines: [372, 375]
  has: require(msg.sender == owner);
  says: mint is limited to the owner
  for: [what, justification, evidence-1]
- id: mint
  source: '0x9f344834752cb3a8c54c3ddcd41da4042b10d0b9'
  file: BinancePeggyToken.sol
  lines: [383, 397]
  has: hasMintPermission
  says: mint takes the hasMintPermission and canMint guards
  for: [what, evidence-1]
- id: not-finished
  source: '0x9f344834752cb3a8c54c3ddcd41da4042b10d0b9'
  file: BinancePeggyToken.sol
  line: 364
  has: bool public mintingFinished = false;
  says: minting is not finished in the code
  for: [what, justification]
- id: owner
  call: '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  fn: owner()(address)
  is: '0xd183f2bbf8b28d9fec8367cb06fe72b88778c86b'
  says: the owner is 0xd183f2bbf8b28d9fec8367cb06fe72b88778c86b
  for: [what, justification, evidence-2, action]
- id: owner-eoa
  code: '0xd183f2bbf8b28d9fec8367cb06fe72b88778c86b'
  is: empty
  says: the owner has no code
  for: [what, justification, evidence-2]
- id: minting
  call: '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  fn: mintingFinished()(bool)
  is: false
  says: minting is still open at the block
  for: [what, justification]
- id: supply
  call: '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  fn: totalSupply()(uint256)
  is: '290000000000'
  says: 2,900 BBTC are outstanding
  for: [evidence-3, what]
- id: name
  call: '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  fn: name()(string)
  is: 'Binance Wrapped BTC'
  says: the token's on-chain name is Binance Wrapped BTC
  for: [project]
- id: admin-eoa
  code: '0x6a0b3611214d5001fa5efae91b7222a316c12b52'
  is: empty
  says: the proxy admin has no code
  for: [admin, action]
- id: upgrade
  source: '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  file: AdminUpgradeabilityProxy.sol
  line: 262
  has: 'function upgradeTo(address newImplementation) external ifAdmin {'
  says: the proxy admin can replace the implementation
  for: [admin, action]
- id: impl
  storage: '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x0000000000000000000000009f344834752cb3a8c54c3ddcd41da4042b10d0b9'
  says: the implementation slot holds BinancePeggyToken
  for: [proxy_of, what]
- id: admin-slot
  storage: '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: '0x0000000000000000000000006a0b3611214d5001fa5efae91b7222a316c12b52'
  says: the admin slot holds 0x6a0b3611
  for: [admin, notes]
- id: btc-price
  call: '0xf4030086522a5beea4988f8ca5b36dbc97bee88c'
  data: '0xfeaf968c'
  is: '0x0000000000000000000000000000000000000000000000070000000000006bcf0000000000000000000000000000000000000000000000000000044328ddbcd9000000000000000000000000000000000000000000000000000000006b18ca6c000000000000000000000000000000000000000000000000000000006b18cab30000000000000000000000000000000000000000000000070000000000006bcf'
  says: BTC/USD is $46,864.95 at the block
  for: [justification, notes]
sources:
- who: "skylenet:T-01a26390-9365-75ba-89e4-13210dced431, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

BBTC is Binance's wrapped BTC. Its mint accepts calls only from the owner, and the owner and the proxy admin are EOAs with no code. The owner has not finished minting. A quantum attacker who derives the owner key mints BBTC without limit and can upgrade the token.

## Evidence

- [mint](https://etherscan.io/address/0x9f344834752cb3a8c54c3ddcd41da4042b10d0b9#code) requires `msg.sender == owner` and `mintingFinished` is false.
- [The owner](https://etherscan.io/address/0x9be89d2a4cd102d8fecc6bf9da793be995c22541) is 0xd183f2bbf8b28d9fec8367cb06fe72b88778c86b, an account with no code; the proxy admin is also an EOA.
- [BBTC](https://etherscan.io/token/0x9be89d2a4cd102d8fecc6bf9da793be995c22541) has 2,900 tokens outstanding, an upper bound of about $136M at the block's BTC price, not funds held.

## Reviewer notes

### Mechanism

BBTC is a ZeppelinOS AdminUpgradeabilityProxy at 0x9be89d2a whose implementation slot holds BinancePeggyToken 0x9f344834. mint(to,amount) (BinancePeggyToken lines 383-397) carries hasMintPermission, which requires msg.sender == owner (lines 372-375), and canMint, which reads mintingFinished (line 364). owner() at the block is 0xd183f2bbf8b28d9fec8367cb06fe72b88778c86b, an account with no code; mintingFinished() is false. The proxy admin slot holds 0x6a0b3611, also an account with no code, and AdminUpgradeabilityProxy.upgradeTo is ifAdmin (line 262). So one secp256k1 key mints without a cap and a second key can replace the implementation. A quantum attacker needs the owner's public key, which is known because the address has sent transactions. No mint appears in the 90-day window, but the path is open and the owner has not finished minting.

### Checks

- Header facts read at block 26,590,000: proxy 0x9be89d2a, implementation 0x9f344834, ZeppelinOS admin 0x6a0b3611, upgradeable yes, name BinancePeggyToken.
- Ruled out: a contract owner or admin. owner() answers 0xd183f2bb and the admin slot answers 0x6a0b3611; eth_getCode is empty at both at the block.
- Ruled out: a closed mint. mintingFinished() is false and there is no other guard on mint beyond the owner and the flag.
- The value is the token's whole supply at the block's BTC/USD price (2,900 BBTC, $46,864.95 per BTC); the contract holds no ETH or priced tokens itself.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26,590,000; judgment written from the verified source, the owner and admin calls, and the supply.
