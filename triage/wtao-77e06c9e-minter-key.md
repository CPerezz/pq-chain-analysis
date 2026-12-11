---
id: wtao-77e06c9e-minter-key
format: 2
title: wTAO mints from one bridge EOA key a quantum attacker could forge
status: candidate
severity: MEDIUM
justification: One EOA holds BRIDGE_ROLE and minted in the window; the owner EOA can replace it, but a PQ verifier is not built.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44"
  name: "wTAO"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x9dd3d2a9c296378528ad3fce51aa428d301b1f48"
value:
  usd: 17226573
  whose: mixed
  basis: market-cap
activity:
  txs_90d:
  last:
impact: funds-loss
action: Set a new bridge that verifies post-quantum signatures, revoke the EOA bridge's role, and move ownership to a PQ account.
evidence_level: source
primitive: ecrecover
checks:
- id: bridge-role
  source: '0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44'
  file: contracts/wTAO.sol
  lines: [48, 49]
  has: 'require(hasRole(BRIDGE_ROLE, _msgSender()), "Caller is not the bridge");'
  says: bridgedTo mints only for BRIDGE_ROLE
  for: [what, justification, evidence-1]
- id: set-bridge
  source: '0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44'
  file: contracts/wTAO.sol
  lines: [42, 45]
  has: '_setupRole(BRIDGE_ROLE, _bridge);'
  says: setBridge is onlyOwner and grants BRIDGE_ROLE to any address
  for: [what, justification, action]
- id: mint
  source: '0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44'
  file: contracts/wTAO.sol
  lines: [53, 54]
  has: '_mint(_tos[i], _amounts[i]);'
  says: each bridgedTo entry mints wTAO to the named recipient
  for: [what, evidence-2]
- id: owner
  call: '0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44'
  fn: owner()(address)
  is: '0x9dd3d2a9c296378528ad3fce51aa428d301b1f48'
  says: the token owner is 0x9dd3d2a9c296378528ad3fce51aa428d301b1f48
  for: [what, justification, action]
- id: owner-eoa
  code: '0x9dd3d2a9c296378528ad3fce51aa428d301b1f48'
  is: empty
  says: the owner has no code
  for: [what, justification]
- id: bridge
  call: '0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x52ba824bfabc2bcfcdf7f0edbb486ebb05e1836c90e78047efeb949990f72e5f', '0x446314fa405387e43bd265494094b497e3854cc3']
  is: true
  says: the bridge role is held by 0x446314fa405387e43bd265494094b497e3854cc3
  for: [what, justification, evidence-2]
- id: bridge-eoa
  code: '0x446314fa405387e43bd265494094b497e3854cc3'
  is: empty
  says: the bridge role holder has no code
  for: [what, justification]
- id: admin-role
  call: '0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0x9dd3d2a9c296378528ad3fce51aa428d301b1f48']
  is: true
  says: the owner holds DEFAULT_ADMIN_ROLE
  for: [action, justification]
- id: revoke
  source: '0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 159
  has: 'function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {'
  says: the role admin can revoke the EOA bridge's role
  for: [action]
- id: supply
  call: '0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44'
  fn: totalSupply()(uint256)
  is: '115842186501523'
  says: 115,842.186501523 wTAO are outstanding
  for: [evidence-3, what]
- id: tao-price
  call: '0x1c88503c9a52ae6aae1f9bb99b3b7e9b8ab35459'
  data: '0xfeaf968c'
  is: '0x000000000000000000000000000000000000000000000002000000000000190100000000000000000000000000000000000000000000000000000003765d4070000000000000000000000000000000000000000000000000000000006b18af3a000000000000000000000000000000000000000000000000000000006b18af470000000000000000000000000000000000000000000000020000000000001901'
  says: TAO/USD is $148.7072472 at the block
  for: [justification, notes]
- id: mint-tx
  tx: '0x0e1368bebd56db6d0a281f9446ed746cb7ddedd13b19e4783a2281709020dc9e'
  to: '0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44'
  ok: true
  says: a bridgedTo transaction to wTAO succeeded at block 26,570,795
  for: [evidence-2, what]
- id: mint-log
  logs: '0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0x00000000000000000000000085d572495843d4d8cc1639e0e45abeb00eb79522']
  from: 26570795
  to: 26570795
  min: 1
  says: wTAO minted to 0x85d572495843d4d8cc1639e0e45abeb00eb79522 in that block
  for: [evidence-2, what]
- id: no-impl
  storage: '0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [upgradeable, notes]
- id: no-upgrade
  selector: '0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44'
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

wTAO is a wrapped TAO token. Its mint, bridgedTo, accepts calls only from BRIDGE_ROLE, which an address with no code holds and used in the window; the owner, another key with no code, can grant that role to any address. A quantum attacker who derives either key mints wTAO without limit.

## Evidence

- [bridgedTo](https://etherscan.io/address/0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44#code) requires BRIDGE_ROLE, and setBridge is onlyOwner.
- [This transaction](https://etherscan.io/tx/0x0e1368bebd56db6d0a281f9446ed746cb7ddedd13b19e4783a2281709020dc9e) called the token directly and minted 12.933806 wTAO.
- [wTAO](https://etherscan.io/token/0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44) has 115,842.186501523 tokens outstanding, a market cap of about $17.2M at the block's TAO price, not funds held.

## Reviewer notes

### Mechanism

wTAO is a plain ERC20 with AccessControl and Ownable. bridgedTo(string[],address[],uint256[]) (lines 48-60) requires hasRole(BRIDGE_ROLE, msg.sender) and calls _mint for each entry. At the block, BRIDGE_ROLE is held by 0x446314fa405387e43bd265494094b497e3854cc3, an account with no code, and owner() is 0x9dd3d2a9c296378528ad3fce51aa428d301b1f48, also without code. setBridge (lines 42-45) is onlyOwner and grants BRIDGE_ROLE to any address; the owner also holds DEFAULT_ADMIN_ROLE, so it can revoke the old bridge with revokeRole. The mint transaction 0x0e1368be called the token directly (tx.to is wTAO) and emitted a Transfer from the zero address to 0x85d57249; the guard means its caller was the bridge role holder. The token is not a proxy and has no upgrade function, so the only fix is a new bridge and a new owner, both controlled by keys today. A quantum attacker needs the bridge's public key, which is known because the address has sent transactions.

### Checks

- Header facts read at block 26,590,000: no proxy, no upgrade function, owner 0x9dd3d2a9, name wTAO.
- Ruled out: a contract bridge. hasRole(BRIDGE_ROLE, 0x446314fa) is true and eth_getCode there is empty at the block.
- Ruled out: a contract owner. owner() answers 0x9dd3d2a9 and eth_getCode there is empty.
- The value is the token's whole supply at the block's TAO/USD price (115,842.186501523 wTAO, $148.7072472 per TAO); the contract holds 3 priced tokens worth $923 itself, not the backing.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26,590,000; judgment written from the verified source, the role and owner calls, and the mint transaction.
