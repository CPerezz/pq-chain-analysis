---
id: nestvaultoft-0342ee79-dvn-share-mint
format: 2
title: "Plume Nest vault mints shares on forgeable DVN signatures"
status: confirmed
severity: MEDIUM
justification: "A forged delivery mints vault shares redeemable for its USDC; the delegate can switch DVNs."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x0342ee795e7864319fb8d48651b47febf1163c34"
  name: "NestVaultOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0342ee795e7864319fb8d48651b47febf1163c34#code
  proxy_of: "0xdb033c355dc11ebf48f9fac51e17874cf860dfba"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xd7036e717c4e009b93064a18292e127183c69bed"
value:
  usd: 199063
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move the receive config to DVNs that verify post-quantum signatures, once such DVNs exist."
evidence_level: source
checks:
- id: c1
  source: "0xdb033c355dc11ebf48f9fac51e17874cf860dfba"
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
  args: ["0x0342ee795e7864319fb8d48651b47febf1163c34"]
  is: 4805593499
  says: "the vault holds 4,806 USDC"
  for:
  - what
  - evidence-1
  - whose
- id: c3
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x0342ee795e7864319fb8d48651b47febf1163c34", 30370]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the receive library for eid 30370"
  for:
  - evidence-2
  - notes
- id: c4
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000000342ee795e7864319fb8d48651b47febf1163c3400000000000000000000000000000000000000000000000000000000000076a2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "the ULN config for eid 30370 needs 3 required DVNs and no optional ones"
  for:
  - what
  - justification
- id: c5
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x0342ee795e7864319fb8d48651b47febf1163c34"]
  is: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  says: "the endpoint delegate that can change the OApp's config"
  for:
  - justification
  - action
- id: r1
  call: "0x0342ee795e7864319fb8d48651b47febf1163c34"
  fn: "share()(address)"
  is: "0x593ccca4c4bf58b7526a4c164ceef4003c6388db"
  says: "the vault's shares are the token 0x593ccca4"
  for:
  - what
  - notes
- id: r2
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x593ccca4c4bf58b7526a4c164ceef4003c6388db"]
  is: 199062799576
  says: "the share token holds 199,063 USDC"
  for:
  - what
  - evidence-1
  - notes
- id: r3
  call: "0xe04ed3c5b41b4f0b82f952d14aec5598b1092b15"
  fn: "isCapabilityPublic(address,bytes4)(bool)"
  args: ["0x0342ee795e7864319fb8d48651b47febf1163c34", "0x77a84317"]
  is: true
  says: "anyone may call instantRedeem"
  for:
  - what
  - evidence-1
- id: r4
  source: "0xdb033c355dc11ebf48f9fac51e17874cf860dfba"
  file: "contracts/libraries/nest-vault/NestVaultRedeemLogic.sol"
  line: 188
  has: "uint256 amountReceived = shareToken.safeExit(assetToken, address(this), _assets, _shares);"
  says: "instantRedeem pays out of the share token through exit"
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
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: c1 source line 124 shows _credit mints shares with no assets in; r2-r4 show public instantRedeem pays the share token's 199,063 USDC; c3-c4 show 3 required DVNs for eid 30370, PQ-5's named case"
  claims: "1f5b65118e298bd4d56b2a8336f5440637de6ecb59f88a8678a19eb4e69d69d0"
related:
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This Nest vault mints shares when LayerZero delivers a transfer from eid 30370. Anyone may redeem shares at once with instantRedeem, paid from the share token's 199,063 USDC. A forged delivery from DVNs that check ECDSA keys would mint shares that take that USDC.

## Evidence

- [_credit](https://etherscan.io/address/0xdb033c355dc11ebf48f9fac51e17874cf860dfba#code) mints shares with no assets in; [instantRedeem](https://etherscan.io/address/0x0342ee795e7864319fb8d48651b47febf1163c34#code) is public and pays from the share token's 199,063 USDC.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 3 required DVNs for messages from eid 30370.

## Reviewer notes

### Mechanism

NestVaultOFT (implementation 0xdb033c35) is a NestVaultCore with OFTCoreUpgradeable. _credit (line 122-125) calls SHARE.enter with zero assets, minting shares to the recipient. Shares redeem through instantRedeem (NestVaultCore.sol line 342), which the vault's authority 0xe04ed3c5 makes public: executeInstantRedeem calls shareToken.exit (NestVaultRedeemLogic.sol line 188), which pays USDC out of the share token 0x593ccca4, then pays the holder. requestRedeem, which an operator fulfils, is also public here. For eid 30370, its busiest source over the 90 days to the block, ReceiveUln302 requires DVNs 0x38027580, 0x589dedbd, 0xa59ba433 and no optional ones; the endpoint delegate 0xa08a0dc4 can change that config.

### Checks

- eth_getCode at block 26,588,000: 793 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xdb033c355dc11ebf48f9fac51e17874cf860dfba
- EIP-1967 admin slot at block 26,588,000: 0xd7036e717c4e009b93064a18292e127183c69bed
- Sourcify/Blockscout for 0x0342ee795e7864319fb8d48651b47febf1163c34: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0xdb033c355dc11ebf48f9fac51e17874cf860dfba: verified, name NestVaultOFT
- value at block 26,588,000: 0.00 ETH + 1 priced token = $4,805
- Found for issue #404 from XATU traces of lzReceive calls by EndpointV2, blocks 25,940,000 to 26,588,000.
- Value basis escrow: the 199,063 USDC sit in the share token 0x593ccca4, which instantRedeem draws on; the vault's own balance is not counted.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #404; proposed MEDIUM.
- 2026-12-09: redeem path and value basis added for issue #404 (lead, 2026-12-09: minting shares counts as a release).
