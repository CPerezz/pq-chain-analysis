---
id: paradoxbridgeeth-7dfb4c9d-signer-key
format: 2
title: Paradox bridge releases locked PARA on one signer's ECDSA signature
status: candidate
severity: MEDIUM
justification: One forged signer key releases the tokens users locked; no upgrade, so a new bridge users move to is the fix.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667"
  name: "ParadoxBridgeETH"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x03db7c6aa9e0bdbfb85355097369c8fe2c8810dc"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Close the bridge and deploy one that checks post-quantum signatures for releases.
evidence_level: source
checks:
- id: recover
  source: '0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667'
  file: contracts/Bridge/ParadoxBridgeETH.sol
  line: 206
  has: messageHash.toEthSignedMessageHash().recover(signature) ==
  says: the claim signature is recovered with ECDSA and compared with the stored signer
  for:
  - what
  - evidence-1
  - justification
- id: verifyuse
  source: '0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667'
  file: contracts/Bridge/ParadoxBridgeETH.sol
  line: 130
  has: verify(
  says: claim requires that signature check
  for:
  - what
  - evidence-1
- id: release
  source: '0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667'
  file: contracts/Bridge/ParadoxBridgeETH.sol
  line: 143
  has: require(paradox.transfer(_sender, _amount));
  says: a signed claim releases the locked token to the signed sender
  for:
  - what
  - evidence-2
  - justification
- id: lock
  source: '0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667'
  file: contracts/Bridge/ParadoxBridgeETH.sol
  line: 74
  has: require(paradox.transferFrom(msg.sender, address(this), _amount));
  says: users lock their tokens to bridge them
  for:
  - whose
  - evidence-2
- id: setter
  source: '0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667'
  file: contracts/Bridge/ParadoxBridgeETH.sol
  line: 148
  has: function updateBridgeSigner(address _newSigner) external onlyOwner {
  says: the owner replaces the signer, with another ECDSA key
  for:
  - evidence-3
  - notes
- id: noupgrade
  source: '0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667'
  file: contracts/Bridge/ParadoxBridgeETH.sol
  line: 8
  has: contract ParadoxBridgeETH is Ownable {
  says: the bridge inherits no upgrade mechanism
  for:
  - evidence-3
  - justification
- id: held-prdx
  call: '0xa4bf9cee4ca4a870b922da7c76848c3eb222d942'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667'
  is: 524870881297214651000000
  says: The bridge holds 524,870 PRDX at the block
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

Users lock the Paradox token here, and the bridge releases it to the sender named in a claim signed by one stored ECDSA key. It holds 524,870 PRDX at the block. A quantum attacker who derives the signer key can release all of it.

## Evidence

- [verify](https://etherscan.io/address/0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667#code) recovers the claim signature with ECDSA and compares it with the stored bridge signer.
- [claim](https://etherscan.io/address/0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667#code) then transfers the signed amount to the signed sender; users' deposits lock the tokens.
- The [bridge](https://etherscan.io/address/0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667#code) has no upgrade; updateBridgeSigner installs only another ECDSA key.

## Reviewer notes

### Mechanism

claim (ParadoxBridgeETH.sol 113-146, when the bridge is open) rejects a signature the caller used before and calls verify (189-208): the message hash of sender, chains, amount and nonce, recovered with ECDSA, must equal bridgeSigner (206). It then transfers the token to _sender (143). deposit (63-80) locks users' tokens and sends a fee to the fee wallet (77). The bridge holds 524,870 PRDX at the block (check held-prdx). Every compiled function was read: the only code that moves tokens out is claim (signed, by the stored signer) and the deposit fee; the owner has no sweep or withdraw and no ETH is held. updateBridgeSigner (148) is onlyOwner; the contract inherits only Ownable. Rated MEDIUM (exposure rubric, step 3): no upgrade; the fix is a new bridge that the owner replaces the signer toward or users move to.

### Checks

- eth_getCode at block 26,600,000: 5,167 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x03db7c6aa9e0bdbfb85355097369c8fe2c8810dc
- Sourcify/Blockscout for 0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667: verified, name ParadoxBridgeETH
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0 (PRDX is unpriced; its balance is in the check held-prdx)
- Project left empty: no check names the team.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
