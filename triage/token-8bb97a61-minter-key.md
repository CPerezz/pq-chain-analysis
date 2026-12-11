---
id: token-8bb97a61-minter-key
format: 2
title: NexusBTC mints from one owner EOA a quantum attacker could forge
status: candidate
severity: MEDIUM
justification: One EOA is both owner and minter and can mint without a cap; a fix needs a new minter contract and a PQ owner.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x8bb97a618211695f5a6a889fac3546d1a573ea77"
  name: "Token"
  project: nexus
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8bb97a618211695f5a6a889fac3546d1a573ea77#code
  proxy_of: "0x2f4aac198df6351b4827adb0a4e1431b0ce50929"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x7e2679c764116845c437accf2109bce87690b408"
value:
  usd: 64814225
  whose: mixed
  basis: market-cap
activity:
  txs_90d:
  last:
impact: funds-loss
action: Set the minter to a contract that verifies post-quantum signatures and move ownership to a PQ account.
evidence_level: source
primitive: ecrecover
checks:
- id: set-minter
  source: '0x2f4aac198df6351b4827adb0a4e1431b0ce50929'
  file: contracts/Token.sol
  lines: [84, 90]
  has: function setMinter(address newMinter) public onlyOwner {
  says: the owner can set any minter
  for: [what, action]
- id: only-minter
  source: '0x2f4aac198df6351b4827adb0a4e1431b0ce50929'
  file: contracts/Token.sol
  lines: [92, 97]
  has: if (minter != _msgSender()) {
  says: mint is limited to the stored minter
  for: [what, justification, evidence-1]
- id: mint
  source: '0x2f4aac198df6351b4827adb0a4e1431b0ce50929'
  file: contracts/Token.sol
  lines: [99, 101]
  has: function mint(address to, uint256 amount) public onlyMinter {
  says: mint calls _mint with no cap
  for: [what, evidence-1]
- id: owner
  call: '0x8bb97a618211695f5a6a889fac3546d1a573ea77'
  fn: owner()(address)
  is: '0x8ada6d317a8b5e40875a9b6bb5401ec36368ee33'
  says: the owner is 0x8ada6d317a8b5e40875a9b6bb5401ec36368ee33
  for: [what, justification, evidence-2, action]
- id: minter
  call: '0x8bb97a618211695f5a6a889fac3546d1a573ea77'
  fn: minter()(address)
  is: '0x8ada6d317a8b5e40875a9b6bb5401ec36368ee33'
  says: the minter is the same address
  for: [what, justification, evidence-2]
- id: owner-eoa
  code: '0x8ada6d317a8b5e40875a9b6bb5401ec36368ee33'
  is: empty
  says: the owner and minter have no code
  for: [what, justification, evidence-2]
- id: supply
  call: '0x8bb97a618211695f5a6a889fac3546d1a573ea77'
  fn: totalSupply()(uint256)
  is: '138300000000'
  says: 1,383 NBTC are outstanding
  for: [evidence-3, what]
- id: paused
  call: '0x8bb97a618211695f5a6a889fac3546d1a573ea77'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for: [what, justification]
- id: name
  call: '0x8bb97a618211695f5a6a889fac3546d1a573ea77'
  fn: name()(string)
  is: 'NexusBTC'
  says: the token's on-chain name is NexusBTC
  for: [project]
- id: admin-contract
  code: '0x7e2679c764116845c437accf2109bce87690b408'
  is: contract
  says: the proxy admin is a contract, not a key
  for: [admin, notes]
- id: impl
  storage: '0x8bb97a618211695f5a6a889fac3546d1a573ea77'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000002f4aac198df6351b4827adb0a4e1431b0ce50929'
  says: the implementation slot holds Token 0x2f4aac19
  for: [proxy_of, what]
- id: admin-slot
  storage: '0x8bb97a618211695f5a6a889fac3546d1a573ea77'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000007e2679c764116845c437accf2109bce87690b408'
  says: the admin slot holds 0x7e2679c7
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

NexusBTC is a wrapped BTC. Its mint accepts calls only from the minter, and the minter and owner are the same EOA with no code. A quantum attacker who derives that key mints NBTC without limit; the owner can also replace the minter.

## Evidence

- [mint](https://etherscan.io/address/0x2f4aac198df6351b4827adb0a4e1431b0ce50929#code) is limited to the stored minter, and setMinter is onlyOwner.
- [The owner and minter](https://etherscan.io/address/0x8bb97a618211695f5a6a889fac3546d1a573ea77) are both 0x8ada6d317a8b5e40875a9b6bb5401ec36368ee33, an account with no code.
- [NBTC](https://etherscan.io/token/0x8bb97a618211695f5a6a889fac3546d1a573ea77) has 1,383 tokens outstanding, an upper bound of about $64.8M at the block's BTC price, not funds held.

## Reviewer notes

### Mechanism

NexusBTC is a TransparentUpgradeableProxy at 0x8bb97a61 whose implementation slot holds Token 0x2f4aac19. mint(to,amount) (Token lines 99-101) carries onlyMinter, which requires minter == msg.sender (lines 92-97), and _mint adds supply without a cap. setMinter (lines 84-90) is onlyOwner. At the block, owner() and minter() both answer 0x8ada6d317a8b5e40875a9b6bb5401ec36368ee33, an account with no code, and the token is not paused. The proxy admin slot holds the contract 0x7e2679c7, so the implementation can be replaced by that contract's controller, not by the minter key. A quantum attacker needs the owner's public key, which is known because the address has sent transactions. No mint appears in the 90-day window, but the path is open.

### Checks

- Header facts read at block 26,590,000: proxy 0x8bb97a61, implementation 0x2f4aac19, admin 0x7e2679c7, upgradeable yes, name Token.
- Ruled out: a separate minter key. minter() and owner() are the same address, and eth_getCode there is empty at the block.
- Ruled out: a paused or capped mint. paused() is false and the source has no supply cap.
- The value is the token's whole supply at the block's BTC/USD price (1,383 NBTC, $46,864.95 per BTC); the contract holds no ETH or priced tokens itself.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26,590,000; judgment written from the verified source, the owner and minter calls, and the supply.
