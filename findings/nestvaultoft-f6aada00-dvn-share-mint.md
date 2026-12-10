---
id: nestvaultoft-f6aada00-dvn-share-mint
format: 2
title: "Plume Nest vault mints shares on forgeable DVN signatures"
status: confirmed
severity: MEDIUM
justification: "A forged delivery mints vault shares, but holders cannot start a redemption at the block; the delegate can switch DVNs."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xf6aada00bc2a206f06bce86ddd8348b70daa1059"
  name: "NestVaultOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf6aada00bc2a206f06bce86ddd8348b70daa1059#code
  proxy_of: "0xd282fb66e56cf2873a75fbb2e15d785c5901c0b2"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xcd36e49aaaea5af1683a122b44dd1f2f4c6e65da"
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move the receive config to DVNs that verify post-quantum signatures, once such DVNs exist."
evidence_level: source
checks:
- id: c1
  source: "0xd282fb66e56cf2873a75fbb2e15d785c5901c0b2"
  file: "contracts/NestVaultOFT.sol"
  line: 124
  has: "SHARE.enter(address(0), ERC20(address(0)), 0, _to, _amountLD);"
  says: "_credit mints shares with no assets in"
  for:
  - what
  - evidence-1
- id: c2
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf6aada00bc2a206f06bce86ddd8348b70daa1059"]
  is: 1000000
  says: "the vault holds 1 USDC"
  for:
  - what
  - evidence-1
  - whose
- id: c3
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xf6aada00bc2a206f06bce86ddd8348b70daa1059", 30370]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the receive library for eid 30370"
  for:
  - evidence-2
  - notes
- id: c4
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000f6aada00bc2a206f06bce86ddd8348b70daa105900000000000000000000000000000000000000000000000000000000000076a2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "the ULN config for eid 30370 needs 3 required DVNs and no optional ones"
  for:
  - what
  - justification
- id: c5
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xf6aada00bc2a206f06bce86ddd8348b70daa1059"]
  is: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  says: "the endpoint delegate that can change the OApp's config"
  for:
  - justification
  - action
- id: r1
  call: "0xf6aada00bc2a206f06bce86ddd8348b70daa1059"
  fn: "share()(address)"
  is: "0xdddd73f5df1f0dc31373357beac77545dc5a6f3f"
  says: "the vault's shares are the token 0xdddd73f5"
  for:
  - what
  - notes
- id: r2
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xdddd73f5df1f0dc31373357beac77545dc5a6f3f"]
  is: 35842184126
  says: "the share token holds 35,842 USDC"
  for:
  - what
  - evidence-1
  - notes
- id: r3
  call: "0xbe4c092a785b5c929fb1d2eda63b41ccc497601f"
  fn: "isCapabilityPublic(address,bytes4)(bool)"
  args: ["0xf6aada00bc2a206f06bce86ddd8348b70daa1059", "0x77a84317"]
  is: false
  says: "instantRedeem is not public"
  for:
  - what
  - evidence-1
- id: r4
  call: "0xbe4c092a785b5c929fb1d2eda63b41ccc497601f"
  fn: "isCapabilityPublic(address,bytes4)(bool)"
  args: ["0xf6aada00bc2a206f06bce86ddd8348b70daa1059", "0x7d41c86e"]
  is: false
  says: "nor is requestRedeem"
  for:
  - what
  - evidence-1
- id: authority
  call: "0xf6aada00bc2a206f06bce86ddd8348b70daa1059"
  fn: "authority()(address)"
  is: "0xbe4c092a785b5c929fb1d2eda63b41ccc497601f"
  says: "the registry that decides who may call the vault"
  for:
  - what
  - notes
- id: roles-instant
  call: "0xbe4c092a785b5c929fb1d2eda63b41ccc497601f"
  fn: "getRolesWithCapability(address,bytes4)(bytes32)"
  args: ["0xf6aada00bc2a206f06bce86ddd8348b70daa1059", "0x77a84317"]
  is: "0x0000000000000000000000000000000000000000000000000000000000001080"
  says: "instantRedeem belongs to roles 7 and 12"
  for:
  - what
  - justification
  - notes
- id: roles-request
  call: "0xbe4c092a785b5c929fb1d2eda63b41ccc497601f"
  fn: "getRolesWithCapability(address,bytes4)(bytes32)"
  args: ["0xf6aada00bc2a206f06bce86ddd8348b70daa1059", "0x7d41c86e"]
  is: "0x0000000000000000000000000000000000000000000000000000000000001080"
  says: "requestRedeem belongs to the same two roles"
  for:
  - what
  - notes
- id: pull-instant
  source: "0xd282fb66e56cf2873a75fbb2e15d785c5901c0b2"
  file: "contracts/NestVaultCore.sol"
  line: 348
  has: "ERC20(address(SHARE)).safeTransferFrom(_owner, address(this), _shares);"
  says: "instantRedeem pulls the shares from their owner, so it needs that owner's approval"
  for:
  - what
  - justification
  - notes
- id: pull-request
  source: "0xd282fb66e56cf2873a75fbb2e15d785c5901c0b2"
  file: "contracts/NestVaultCore.sol"
  line: 291
  has: "ERC20(address(SHARE)).safeTransferFrom(_owner, address(this), _shares);"
  says: "requestRedeem pulls them the same way"
  for:
  - what
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25bf3-060b-7013-b9c9-10341d57cc08, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: Claims settled: _credit mints shares with zero assets (c1, NestVaultOFT.sol:124), eid 30370 delivery needs 3 required DVNs (c3, c4), redeem paths requiresAuth and not public (r3, r4); PQ-5 fits."
  claims: "6951c60a2493d5c7045e7cc407deda07e2a2cda66ba74d2d2636e10ef4bb40fc"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Holds at block 26,588,000. _credit calls SHARE.enter with zero assets (NestVaultOFT.sol:124), minting shares to the recipient. instantRedeem and requestRedeem are not public capabilities (isCapabilityPublic false) and the authority 0xbe4c092a gives both to roles 7 and 12 (getRolesWithCapability = 0x1080); both pull the shares with safeTransferFrom(_owner, ...) (NestVaultCore.sol 348 and 291), so a role holder can redeem only shares whose owner approved it - a forged mint to an attacker is not redeemable by a role holder without that approval, which is what the card claims, so funds-loss is not direct. Role membership is not enumerable on chain; the registry and the vault share the owner 0xa08a0dc4, and the delegate there can change the 3 required DVNs, so MEDIUM."
  claims: "6ff5b34037fe0c43a5d773327c06af1151bbdbd33a043c4bdafe3f41ef568062"
related:
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This Nest vault mints shares when LayerZero delivers a transfer from eid 30370. At the block a holder cannot start a redemption: instantRedeem and requestRedeem need a role. A forged mint reaches the share token's 35,842 USDC only if a role holder redeems it.

## Evidence

- [_credit](https://etherscan.io/address/0xd282fb66e56cf2873a75fbb2e15d785c5901c0b2#code) mints shares with no assets in; its [authority](https://etherscan.io/address/0xbe4c092a785b5c929fb1d2eda63b41ccc497601f#readContract) keeps instantRedeem and requestRedeem closed to holders.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 3 required DVNs for messages from eid 30370.

## Reviewer notes

### Mechanism

NestVaultOFT (implementation 0xd282fb66) is a NestVaultCore with OFTCoreUpgradeable. _credit (line 122-125) calls SHARE.enter with zero assets, minting shares to the recipient. Shares redeem through requestRedeem or instantRedeem (NestVaultCore.sol line 342), both requiresAuth; the vault's authority 0xbe4c092a makes neither public at the block, so only a role holder can start a redemption, which pays from the share token 0xdddd73f5. For eid 30370, its busiest source over the 90 days to the block, ReceiveUln302 requires DVNs 0x38027580, 0x589dedbd, 0xa59ba433 and no optional ones; the endpoint delegate 0xa08a0dc4 can change that config.

### Checks

- eth_getCode at block 26,588,000: 793 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xd282fb66e56cf2873a75fbb2e15d785c5901c0b2
- EIP-1967 admin slot at block 26,588,000: 0xcd36e49aaaea5af1683a122b44dd1f2f4c6e65da
- Sourcify/Blockscout for 0xf6aada00bc2a206f06bce86ddd8348b70daa1059: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0xd282fb66e56cf2873a75fbb2e15d785c5901c0b2: verified, name NestVaultOFT
- value at block 26,588,000: 0.00 ETH + 1 priced token = $1
- The authority 0xbe4c092a grants instantRedeem and requestRedeem to roles 7 and 12 (bitmask 0x1080) and to nobody publicly; both functions pull the shares with safeTransferFrom(_owner, ...) (NestVaultCore.sol 291 and 348), so a role holder can redeem only shares their owner has approved. A forged delivery minted to an attacker is therefore not redeemable by a role holder without the attacker's approval; role membership is not enumerable on chain, and the registry and the vault share the owner 0xa08a0dc4.
- Found for issue #404 from XATU traces of lzReceive calls by EndpointV2, blocks 25,940,000 to 26,588,000.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #404; proposed MEDIUM.
- 2026-12-09: redeem path and value basis added for issue #404 (lead, 2026-12-09: minting shares counts as a release).
- 2026-12-09: the two roles read from the registry and both functions shown to pull the shares from their owner; confirmed.
