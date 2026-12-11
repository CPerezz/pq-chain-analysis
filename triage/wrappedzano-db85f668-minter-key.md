---
id: wrappedzano-db85f668-minter-key
format: 2
title: Wrapped Zano mints from one owner EOA a quantum attacker could forge
status: candidate
severity: MEDIUM
justification: One EOA owner is the minter and can mint without a cap; the token cannot be upgraded, so a new deployment is needed.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xdb85f6685950e285b1e611037bebe5b34e2b7d78"
  name: "WrappedZano"
  project: zano
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdb85f6685950e285b1e611037bebe5b34e2b7d78#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x206c52b78141498e74ff074301ea90888c40c178"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a new wZANO whose mint is a contract that verifies post-quantum signatures, and migrate holders.
evidence_level: source
primitive: ecrecover
checks:
- id: mint-owner
  source: '0xdb85f6685950e285b1e611037bebe5b34e2b7d78'
  file: contracts/3_Ballot.sol
  lines: [13, 15]
  has: function mint(address to, uint256 amount) public onlyOwner {
  says: mint is limited to the owner and has no cap
  for: [what, justification, evidence-1]
- id: owner
  call: '0xdb85f6685950e285b1e611037bebe5b34e2b7d78'
  fn: owner()(address)
  is: '0x206c52b78141498e74ff074301ea90888c40c178'
  says: the owner is 0x206c52b78141498e74ff074301ea90888c40c178
  for: [what, justification, evidence-2, action]
- id: owner-eoa
  code: '0x206c52b78141498e74ff074301ea90888c40c178'
  is: empty
  says: the owner has no code
  for: [what, justification, evidence-2]
- id: supply
  call: '0xdb85f6685950e285b1e611037bebe5b34e2b7d78'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: 1,000,000 WZANO are outstanding
  for: [evidence-3, what]
- id: name
  call: '0xdb85f6685950e285b1e611037bebe5b34e2b7d78'
  fn: name()(string)
  is: 'Wrapped Zano'
  says: the token's on-chain name is Wrapped Zano
  for: [project]
- id: no-impl
  storage: '0xdb85f6685950e285b1e611037bebe5b34e2b7d78'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [upgradeable, notes]
- id: no-upgrade
  selector: '0xdb85f6685950e285b1e611037bebe5b34e2b7d78'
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

Wrapped Zano mints only for its owner, an EOA with no code. A quantum attacker who derives that key mints WZANO without limit; the token cannot be upgraded, so the fix is a new deployment.

## Evidence

- [mint](https://etherscan.io/address/0xdb85f6685950e285b1e611037bebe5b34e2b7d78#code) is `onlyOwner` and has no supply cap.
- [The owner](https://etherscan.io/address/0xdb85f6685950e285b1e611037bebe5b34e2b7d78) is 0x206c52b78141498e74ff074301ea90888c40c178, an account with no code.
- [WZANO](https://etherscan.io/token/0xdb85f6685950e285b1e611037bebe5b34e2b7d78) has 1,000,000 tokens outstanding; no USD value is stated.

## Reviewer notes

### Mechanism

Wrapped Zano is a plain ERC20 at 0xdb85f668. The constructor mints 10,000 to the deployer (3_Ballot line 10), and mint(to,amount) (lines 13-15) is onlyOwner and calls _mint without a cap. owner() at the block is 0x206c52b78141498e74ff074301ea90888c40c178, an account with no code. The token is not a proxy and has no upgrade function, so the only fix is a new deployment and a holder migration. A quantum attacker needs the owner's public key, which is known because the address has sent transactions. No mint appears in the 90-day window, but the path is open.

### Checks

- Header facts read at block 26,590,000: no proxy, no upgrade function, owner 0x206c52b7, name WrappedZano.
- Ruled out: a contract owner. owner() answers 0x206c52b7 and eth_getCode there is empty at the block.
- Ruled out: a cap or a closed mint. The source has no cap and no finish flag; totalSupply is 1,000,000.
- The value is left at what the contract holds, $0; its supply is 1,000,000 WZANO, but no on-chain price feed is available at the block.

### Questions

- What is WZANO's market value at the block? No on-chain price feed is available, so the card states no USD value.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26,590,000; judgment written from the verified source, the owner call, and the supply.
