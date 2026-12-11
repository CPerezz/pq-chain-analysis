---
id: basetoken-c98a910e-minter-key
format: 2
title: Wrapped ILCOIN mints from one owner EOA a quantum attacker could forge
status: candidate
severity: MEDIUM
justification: One EOA owner holds MINTER_ROLE and can mint 95,000,000 more under the 2,500,000,000 cap; the token cannot be upgraded.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xc98a910ede52e7d5308525845f19e17470dbccf7"
  name: "BaseToken"
  project: ilcoin
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc98a910ede52e7d5308525845f19e17470dbccf7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x365eec11cd58e124e7437adf068935806e3e6aa2"
value:
  usd: 1700000
  whose: mixed
  basis: market-cap
activity:
  txs_90d:
  last:
impact: funds-loss
action: Grant MINTER_ROLE to a contract that verifies post-quantum signatures, revoke the EOA, and move ownership to a PQ account.
evidence_level: source
primitive: ecrecover
checks:
- id: mint-role
  source: '0xc98a910ede52e7d5308525845f19e17470dbccf7'
  file: BaseToken.sol
  lines: [1995, 1997]
  has: function mint(address to, uint256 value) public canMint onlyMinter {
  says: mint is limited to MINTER_ROLE and to the open-minting window
  for: [what, justification, evidence-1]
- id: only-minter
  source: '0xc98a910ede52e7d5308525845f19e17470dbccf7'
  file: BaseToken.sol
  lines: [1878, 1881]
  has: 'require(hasRole(MINTER_ROLE, _msgSender()), "Roles: caller does not have the MINTER role");'
  says: only MINTER_ROLE can call mint
  for: [what, justification]
- id: roles
  source: '0xc98a910ede52e7d5308525845f19e17470dbccf7'
  file: BaseToken.sol
  lines: [1872, 1876]
  has: _setupRole(MINTER_ROLE, _msgSender());
  says: the constructor gives the deployer the admin and minter roles
  for: [what, justification]
- id: can-mint
  source: '0xc98a910ede52e7d5308525845f19e17470dbccf7'
  file: BaseToken.sol
  lines: [1919, 1922]
  has: 'require(!_mintingFinished, "ERC20Base: minting is finished");'
  says: minting is open until the finish flag is set
  for: [what, justification]
- id: owner
  call: '0xc98a910ede52e7d5308525845f19e17470dbccf7'
  fn: owner()(address)
  is: '0x365eec11cd58e124e7437adf068935806e3e6aa2'
  says: the owner is 0x365eec11cd58e124e7437adf068935806e3e6aa2
  for: [what, justification, evidence-2, action]
- id: owner-eoa
  code: '0x365eec11cd58e124e7437adf068935806e3e6aa2'
  is: empty
  says: the owner has no code
  for: [what, justification, evidence-2]
- id: minter-role-owner
  call: '0xc98a910ede52e7d5308525845f19e17470dbccf7'
  fn: hasRole(bytes32,address)(bool)
  args: ['0xf0887ba65ee2024ea881d91b74c2450ef19e1557f03bed3ea9f16b037cbe2dc9', '0x365eec11cd58e124e7437adf068935806e3e6aa2']
  is: true
  says: the owner holds MINTER_ROLE
  for: [what, justification]
- id: admin-role-owner
  call: '0xc98a910ede52e7d5308525845f19e17470dbccf7'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0x365eec11cd58e124e7437adf068935806e3e6aa2']
  is: true
  says: the owner holds DEFAULT_ADMIN_ROLE and can grant or revoke roles
  for: [action, justification]
- id: cap
  call: '0xc98a910ede52e7d5308525845f19e17470dbccf7'
  fn: cap()(uint256)
  is: '250000000000000000'
  says: the supply cap is 2,500,000,000 WILC
  for: [justification, notes]
- id: supply
  call: '0xc98a910ede52e7d5308525845f19e17470dbccf7'
  fn: totalSupply()(uint256)
  is: '240500000000000000'
  says: 2,405,000,000 WILC are outstanding
  for: [evidence-3, what]
- id: minting
  call: '0xc98a910ede52e7d5308525845f19e17470dbccf7'
  fn: mintingFinished()(bool)
  is: false
  says: minting is still open at the block
  for: [what, justification]
- id: name
  call: '0xc98a910ede52e7d5308525845f19e17470dbccf7'
  fn: name()(string)
  is: 'Wrapped ILCOIN'
  says: the token's on-chain name is Wrapped ILCOIN
  for: [project]
- id: no-impl
  storage: '0xc98a910ede52e7d5308525845f19e17470dbccf7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [upgradeable, notes]
- id: no-upgrade
  selector: '0xc98a910ede52e7d5308525845f19e17470dbccf7'
  fn: upgradeTo(address)
  absent: true
  says: the token has no upgradeTo function
  for: [upgradeable, action]
sources:
- who: "skylenet:T-01a26390-9365-75ba-89e4-13210dced431, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Wrapped ILCOIN mints through MINTER_ROLE. The owner is an EOA with no code and holds MINTER_ROLE and DEFAULT_ADMIN_ROLE; the supply is capped at 2,500,000,000 and 2,405,000,000 is outstanding. A quantum attacker deriving the owner key mints the remaining 95,000,000 and can grant the role to others.

## Evidence

- [mint](https://etherscan.io/address/0xc98a910ede52e7d5308525845f19e17470dbccf7#code) is `canMint onlyMinter`, and minting is not finished.
- [The owner](https://etherscan.io/address/0xc98a910ede52e7d5308525845f19e17470dbccf7) is 0x365eec11cd58e124e7437adf068935806e3e6aa2, an account with no code that holds both roles.
- [WILC](https://etherscan.io/token/0xc98a910ede52e7d5308525845f19e17470dbccf7) has 2,405,000,000 tokens outstanding, an upper bound of about $1.7M at the 2026-12-11 market price, not funds held.

## Reviewer notes

### Mechanism

Wrapped ILCOIN is a plain ERC20 at 0xc98a910e. mint(to,value) (BaseToken lines 1995-1997) carries canMint, which reads _mintingFinished (lines 1919-1922), and onlyMinter, which requires MINTER_ROLE (lines 1878-1881). The constructor gives DEFAULT_ADMIN_ROLE, MINTER_ROLE and OPERATOR_ROLE to the deployer (lines 1872-1876). owner() at the block is 0x365eec11cd58e124e7437adf068935806e3e6aa2, an account with no code, and it holds MINTER_ROLE and DEFAULT_ADMIN_ROLE. The ERC20Capped check caps the supply at 2.5B (cap() 250,000,000,000,000,000 at 8 decimals), of which 2.405B is outstanding, so the key can mint 95M more and grant the role to others. The token is not a proxy and has no upgrade function; the fix is a role change to a post-quantum verifier and a new owner.

### Checks

- Header facts read at block 26,590,000: no proxy, no upgrade function, owner 0x365eec11, name BaseToken.
- Ruled out: a contract owner. owner() answers 0x365eec11 and eth_getCode there is empty at the block.
- Ruled out: a closed or unlimited mint. mintingFinished() is false and the cap leaves 95M of headroom.
- The value is a market cap: 2.405B WILC at about $0.0007074 on 2026-12-11, about $1.7M; the contract holds no ETH or priced tokens itself. The block price is not established.

### Questions

- What was WILC's price at the block? The card's market cap uses the 2026-12-11 market price, not a block price.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26,590,000; judgment written from the verified source, the owner and role calls, the cap and the supply.
