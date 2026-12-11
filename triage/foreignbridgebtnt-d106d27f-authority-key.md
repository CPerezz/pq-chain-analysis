---
id: foreignbridgebtnt-d106d27f-authority-key
format: 2
title: ForeignBridgeBTNT would release BTNT on one authority key's ECDSA signature
status: candidate
severity: MEDIUM
justification: No authority is set today, but the owner can add only ECDSA authorities, so a safe release path needs a new bridge.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xd106d27f3c7ffbc9bb01f22517f6115e3893933a"
  name: "ForeignBridgeBTNT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd106d27f3c7ffbc9bb01f22517f6115e3893933a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb00e51a4c1caee5749aabd76cdcd3b07b77a2223"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Add no ECDSA authority; to bridge again, drain the BTNT while paused and deploy one that checks post-quantum signatures.
evidence_level: source
checks:
- id: caller
  source: '0xd106d27f3c7ffbc9bb01f22517f6115e3893933a'
  file: contracts/ForeignBridgeBTNT.sol
  line: 37
  has: ) external onlyAuthority() {
  says: only an authority may call promiseUnlocking
  for:
  - what
  - evidence-1
- id: recover
  source: '0xd106d27f3c7ffbc9bb01f22517f6115e3893933a'
  file: contracts/ForeignBridgeBTNT.sol
  line: 41
  has: require(isAuthority[recoverSigner(authorityMessage, authoritySignature)] == true, "WRONG_AUTHORITY_SIGNATURE");
  says: the authority signature is recovered and must belong to an authority
  for:
  - what
  - evidence-1
  - justification
- id: pay
  source: '0xd106d27f3c7ffbc9bb01f22517f6115e3893933a'
  file: contracts/ForeignBridgeBTNT.sol
  line: 44
  has: btntToken.safeTransfer(recipient, amount);
  says: the call sends BTNT to the recipient named
  for:
  - what
  - evidence-2
  - justification
- id: held
  call: '0xc45dbdf28844fdb1482c502897d433ac08d6ccd0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd106d27f3c7ffbc9bb01f22517f6115e3893933a'
  is: 33323688260000000000000000
  says: the bridge holds 33,323,688.26 BTNT
  for:
  - what
  - evidence-2
- id: paused
  call: '0xd106d27f3c7ffbc9bb01f22517f6115e3893933a'
  fn: paused()(bool)
  is: 'false'
  says: the bridge is not paused
  for:
  - notes
- id: setter
  source: '0xd106d27f3c7ffbc9bb01f22517f6115e3893933a'
  file: contracts/ForeignBridgeBTNT.sol
  line: 48
  has: function addAuthority(address authorityAddress) external onlyOwner returns(bool){
  says: the owner adds authorities, which are ECDSA keys
  for:
  - evidence-3
  - notes
- id: drain
  source: '0xd106d27f3c7ffbc9bb01f22517f6115e3893933a'
  file: contracts/ForeignBridgeBTNT.sol
  line: 86
  has: function drainTokens(uint _amount) external whenPaused onlyOwner(){
  says: the owner can drain BTNT while the bridge is paused
  for:
  - evidence-3
  - action
- id: noupgrade
  source: '0xd106d27f3c7ffbc9bb01f22517f6115e3893933a'
  file: contracts/ForeignBridgeBTNT.sol
  line: 10
  has: contract ForeignBridgeBTNT is Ownable, Pausable {
  says: the bridge inherits no upgrade mechanism
  for:
  - evidence-3
  - justification
- id: noauthority
  call: '0xd106d27f3c7ffbc9bb01f22517f6115e3893933a'
  fn: getauthorityList()(address[])
  is: []
  says: no authority has ever been added at the block, so no key can call or sign promiseUnlocking
  for:
  - what
  - evidence-1
  - justification
  - action
- id: onlysetter
  source: '0xd106d27f3c7ffbc9bb01f22517f6115e3893933a'
  file: contracts/ForeignBridgeBTNT.sol
  line: 52
  has: authorityList.push(authorityAddress);
  says: addAuthority, the only setter of isAuthority, always appends to the list
  for:
  - what
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This bridge sends BTNT to a recipient when an authority calls promiseUnlocking with an authority's ECDSA signature over the release. No authority is set, so the path is dormant; if the owner adds one, a quantum attacker who derives that key can send and sign the call, paying out the bridge's BTNT.

## Evidence

- [promiseUnlocking](https://etherscan.io/address/0xd106d27f3c7ffbc9bb01f22517f6115e3893933a#code) takes calls only from an authority and recovers an authority's signature; the authority list is empty.
- It then [sends BTNT](https://etherscan.io/address/0xd106d27f3c7ffbc9bb01f22517f6115e3893933a#code) to the recipient named; the bridge holds about 33.3 million BTNT.
- The [bridge](https://etherscan.io/address/0xd106d27f3c7ffbc9bb01f22517f6115e3893933a#code) has no upgrade; the owner adds ECDSA authorities and can drain BTNT while paused.

## Reviewer notes

### Mechanism

promiseUnlocking (ForeignBridgeBTNT.sol 36-46) is onlyAuthority (37), recovers the signer of the prefixed hash of recipient, amount, transaction hash, bridge and block value and requires isAuthority (41), refuses a repeat, and transfers BTNT to the recipient (44). One authority key both sends and signs, so forging it alone suffices. addAuthority (48) is onlyOwner and is the only way to set isAuthority, and it always appends to authorityList; getauthorityList() returns an empty list at the block, so no address is an authority and promiseUnlocking cannot run. The path reopens only if owner 0xb00e51a4 calls addAuthority. promiseUnlocking does not check the pause. drainTokens (86-89) lets the owner move BTNT out while paused; the contract inherits Ownable and Pausable, with no upgrade. Whose BTNT this is was not read. Rated MEDIUM (exposure rubric, step 3): addAuthority can only install another ECDSA key, and no other path pays recipients (drainTokens pays only the owner), so the fix is a new deployment.

### Checks

- eth_getCode at block 26,600,000: 5,605 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0xb00e51a4c1caee5749aabd76cdcd3b07b77a2223
- Sourcify/Blockscout for 0xd106d27f3c7ffbc9bb01f22517f6115e3893933a: verified, name ForeignBridgeBTNT
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Project left empty: no check names the team.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: second reader (task #1578): path found dormant (the authority list is empty); MEDIUM kept (step 3), since the only setter installs another ECDSA key and no other path pays recipients.

### Questions

- Whose BTNT does the bridge hold: users who bridged in, or the operator's reserve? The bridge has no deposit function on this chain.
