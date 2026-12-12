---
id: cybergorillas-1e1b4e12-permit-signature
format: 2
title: A quantum computer can forge CyberGorillas permits and take any token
status: candidate
severity: HIGH
justification: A forged permit approves a thief and moves the holder's token; the contract cannot be upgraded.
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  name: "CyberGorillas"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1e1b4e127a510cafa6d0eaec024a4319a5e18821#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x920c45c8b55ef02ecccd7e321e45077d858aec31"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a replacement collection that refuses ECDSA permits for accounts with real code and asks them through ERC-1271 only.
evidence_level: source
sources:
- who: "skylenet:T-01a265ec-d446-77f7-b7e3-98c34460a671"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews: []
related: [cybergorillas-1e1b4e12-signed-shortcut-lost]
checks:
- id: permit-recover
  source: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  file: contracts/ERC721.sol
  line: 203
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for: [what, evidence-1]
- id: permit-owner
  source: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  file: contracts/ERC721.sol
  line: 207
  has: require(recoveredAddress == owner || isApprovedForAll[owner][recoveredAddress], "INVALID_SIGNER");
  says: permit accepts the token's owner or an approved operator as signer
  for: [what]
- id: permit-approve
  source: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  file: contracts/ERC721.sol
  line: 210
  has: getApproved[tokenId] = spender;
  says: a valid permit approves the spender for that token
  for: [what]
- id: permitall-recover
  source: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  file: contracts/ERC721.sol
  line: 236
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permitAll recovers the signer with ecrecover
  for: [what]
- id: permitall-approve
  source: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  file: contracts/ERC721.sol
  line: 244
  has: isApprovedForAll[owner][operator] = true;
  says: a valid permitAll approves an operator for all the owner's tokens
  for: [what]
- id: no-1271
  bytecode: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  has: "1626ba7e"
  absent: true
  says: the final ERC-1271 selector is absent from the code
  for: [what]
- id: no-1271-legacy
  bytecode: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  has: "20c13b0b"
  absent: true
  says: the legacy ERC-1271 selector is absent from the code
  for: [what]
- id: no-upgrade
  bytecode: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  has: "3659cfe6"
  absent: true
  says: the code has no upgradeTo selector
  for: [what]
- id: no-upgrade-call
  bytecode: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  has: "4f1ef286"
  absent: true
  says: the code has no upgradeToAndCall selector
  for: [what]
- id: contract
  code: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  is: contract
  bytes: 11418
  says: the address runs an 11,418-byte contract with no proxy
  for: [what]
- id: owner
  call: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  fn: owner()(address)
  is: "0x920c45c8b55ef02ecccd7e321e45077d858aec31"
  says: the owner is an EOA that cannot change the code
  for: [what, action]
- id: supply
  call: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  fn: totalSupply()(uint256)
  is: 2411
  says: 2,411 tokens exist
  for: [evidence-2, notes]
- id: holder
  call: "0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"
  fn: ownerOf(uint256)(address)
  args: [1]
  is: "0x18e9c370e0eed38964e9fea88533154a89fd7ecb"
  says: a user other than the contract holds token 1
  for: [evidence-2, notes]
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ["0x1e1b4e127a510cafa6d0eaec024a4319a5e18821"]
  is: 0
  says: the contract holds no ETH
  for: [notes]
---

## What happens

CyberGorillas holders approve a spender by signing a permit or permitAll with ECDSA. A quantum computer that derives a holder's key from its public key forges that signature, approves itself and moves the token. The contract cannot be upgraded.

## Evidence

- [permit](https://etherscan.io/address/0x1e1b4e127a510cafa6d0eaec024a4319a5e18821#code) recovers the holder with ecrecover and sets the approval; the code has no ERC-1271 path.
- [2,411 tokens](https://etherscan.io/address/0x1e1b4e127a510cafa6d0eaec024a4319a5e18821#readContract) exist, each held by a user whose approval a forged signature could set.

## Reviewer notes

### Mechanism

permit (contracts/ERC721.sol lines 180-213) builds an EIP-712 digest from the spender, token id, nonce and deadline, calls ecrecover (203), requires the recovered address to be the token's owner or an approved operator (207), then writes getApproved (210). permitAll (215-247) does the same for an owner argument (236) and sets isApprovedForAll (244). Neither function asks the signer's code: both ERC-1271 selectors are absent from the runtime code. The contract is not upgradeable: no EIP-1967 slot, no upgrade selector, and owner() is an EOA (0x920c45c8b55ef02ecccd7e321e45077d858aec31) that cannot change the code. A quantum computer derives a holder's key from its public key, signs a permit for a spender it controls, and moves the token with transferFrom.

### Checks

- Read at block 26,438,999 through the gateway: permit and permitAll source, the two ecrecover calls, the owner/operator checks and the approval writes.
- The runtime code has neither ERC-1271 selector and neither upgrade selector; the address is an 11,418-byte contract, not a proxy.
- totalSupply() is 2,411 and ownerOf(1) is a user, so the tokens at stake are the holders'.
- The contract holds no ETH and no priced token; value.usd stays 0 while the exposure is the holders' tokens.

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26,438,999; rated HIGH as a PQ-1 discovery from lane reader-71's reading of #1539.
